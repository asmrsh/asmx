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


def invoke(callee, result, result_kind, arguments, signature=None):
    outputs = parts(result, result_kind)
    op = "call_indirect" if callee is None else "call"
    return Instruction(1, op, outputs[0] if outputs else "", tuple(arguments), callee,
                       upper=outputs[1] if len(outputs) > 1 else None, extra_outputs=outputs[2:], signature=signature)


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
    """Call target-native code through its name or a target-ABI function pointer."""
    argument_names = tuple(f"arg{i}" for i in range(len(logical.parameters)))
    instructions, inputs = [], []
    for i, (argument, kind) in enumerate(zip(argument_names, logical.parameters)):
        if kind in WIDE_VECTOR_TYPES:
            value = f"val{i}"
            transfer(instructions, "load", argument, value, kind)
            inputs.extend(parts(value, kind))
        else:
            inputs.extend(parts(argument, kind))
    pointer = ("fn",) if name is None else ()
    instructions.append(invoke(name, "value", logical.result, (*pointer, *inputs), logical))
    physical = physical_signature(logical)
    if logical.result in WIDE_VECTOR_TYPES:
        transfer(instructions, "store", "out", "value", logical.result)
        argument_names = ("out", *argument_names)
    instructions.append(Instruction(1, "ret", "", parts("value", physical.result)))
    if pointer:
        physical = replace(physical, parameters=("u64", *physical.parameters))
    return Function(implementation, (*pointer, *argument_names), instructions, signature=physical, internal=True)


def bind_wide_functions(functions, signatures, externals):
    names = {name: f"asmx.loong.wide${name}" for name, signature in (signatures | externals).items()
             if signature.has_wide_vectors}
    callbacks = {}
    result = []
    for function in functions:
        instructions = []
        for inst in function.instructions:
            if inst.op in {"call", "tailcall"} and inst.callee in names:
                inst = replace(inst, callee=names[inst.callee])
            elif inst.op in {"call_indirect", "tailcall_indirect"} and inst.signature.has_wide_vectors:
                logical = inst.signature
                if logical not in callbacks:
                    name = f"asmx.loong.wide.callback${len(callbacks)}"
                    callbacks[logical] = external_adapter(None, name, logical)
                bridge = callbacks[logical]
                inst = replace(inst, op=inst.op.removesuffix("_indirect"), callee=bridge.name,
                               signature=bridge.signature, source_call_signature=physical_signature(logical))
            instructions.append(inst)
        if function.name in names:
            implementation = names[function.name]
            result.append(source_export(function.name, implementation, signatures[function.name]))
            function = replace(function, name=implementation, internal=True)
        result.append(replace(function, instructions=instructions))
    result.extend(external_adapter(name, names[name], signature) for name, signature in externals.items()
                  if name in names)
    result.extend(callbacks.values())
    return result
