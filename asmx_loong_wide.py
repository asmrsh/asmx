"""Bridge the LoongArch C ABI's indirect 256-bit values to typed IR."""

from dataclasses import replace

from asmx_ir import Function, Instruction
from asmx_types import Signature, VECTOR_TYPES, WIDE_VECTOR_TYPES, register_words
from asmx_vector import portable_halves


def physical_signature(contract):
    if not contract.has_wide_vectors:
        return contract
    hidden = ("u64",) if contract.result in WIDE_VECTOR_TYPES else ()
    params = tuple("u64" if kind in WIDE_VECTOR_TYPES else kind for kind in contract.parameters)
    return Signature((*hidden, *params), "void" if hidden else contract.result)


def parts(name, kind):
    if kind == "void":
        return ()
    return portable_halves(name, register_words(kind)) if kind in VECTOR_TYPES else (name,)


def invoke(callee, result, result_kind, arguments):
    outputs = parts(result, result_kind)
    return Instruction(1, "call", outputs[0] if outputs else "", tuple(arguments), callee,
                       upper=outputs[1] if len(outputs) > 1 else None, extra_outputs=outputs[2:])


def transfer(instructions, direction, buffer, value, kind):
    for i, word in enumerate(parts(value, kind)):
        if direction == "load":
            instructions.append(Instruction(1, "load64", word, (buffer, i * 8)))
        else:
            instructions.append(Instruction(1, "store64", "", (buffer, i * 8, word)))


def source_export(name, implementation, logical):
    """Give a lifted LoongArch implementation a target-native public entry point."""
    argument_names = tuple(f"arg{i}" for i in range(len(logical.parameters)))
    instructions, inputs = [], []
    indirect_result = logical.result in WIDE_VECTOR_TYPES
    if indirect_result:
        instructions.append(Instruction(1, "wide_buffer", "out", precision=logical.result))
        inputs.append("out")
    for i, (argument, kind) in enumerate(zip(argument_names, logical.parameters)):
        if kind in WIDE_VECTOR_TYPES:
            pointer = f"buf{i}"
            instructions.append(Instruction(1, "wide_buffer", pointer, precision=kind))
            transfer(instructions, "store", pointer, argument, kind)
            inputs.append(pointer)
        else:
            inputs.extend(parts(argument, kind))
    instructions.append(invoke(implementation, "value", "void" if indirect_result else logical.result, inputs))
    if indirect_result:
        transfer(instructions, "load", "out", "value", logical.result)
    instructions.append(Instruction(1, "ret", "", parts("value", logical.result)))
    return Function(name, argument_names, instructions, signature=logical)


def external_adapter(name, implementation, logical):
    """Call a target-native external function from the lifted LoongArch code."""
    argument_names = tuple(f"arg{i}" for i in range(len(logical.parameters)))
    instructions, inputs = [], []
    for i, (argument, kind) in enumerate(zip(argument_names, logical.parameters)):
        if kind in WIDE_VECTOR_TYPES:
            value = f"val{i}"
            transfer(instructions, "load", argument, value, kind)
            inputs.extend(parts(value, kind))
        else:
            inputs.extend(parts(argument, kind))
    instructions.append(invoke(name, "value", logical.result, inputs))
    physical = physical_signature(logical)
    if logical.result in WIDE_VECTOR_TYPES:
        transfer(instructions, "store", "out", "value", logical.result)
        argument_names = ("out", *argument_names)
    instructions.append(Instruction(1, "ret", "", parts("value", physical.result)))
    return Function(implementation, argument_names, instructions, signature=physical, internal=True)


def bind_wide_functions(functions, signatures, externals):
    names = {name: f"asmx.loong.wide${name}" for name, signature in (signatures | externals).items()
             if signature.has_wide_vectors}
    result = []
    for function in functions:
        instructions = [
            replace(inst, callee=names[inst.callee]) if inst.op in {"call", "tailcall"} and inst.callee in names else inst
            for inst in function.instructions
        ]
        if function.name in names:
            implementation = names[function.name]
            result.append(source_export(function.name, implementation, signatures[function.name]))
            function = replace(function, name=implementation, internal=True)
        result.append(replace(function, instructions=instructions))
    result.extend(external_adapter(name, names[name], signature) for name, signature in externals.items()
                  if name in names)
    return result
