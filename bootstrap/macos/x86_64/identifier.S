    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_character_classes         ## -- Begin function asmx_character_classes
    .p2align	4
_asmx_character_classes:                ## @asmx_character_classes
## %bb.0:                               ## %entry
    leaq	-48(%rdi), %rax
    xorl	%ecx, %ecx
    cmpq	$10, %rax
    setb	%cl
    movq	%rdi, %rax
    orq	$32, %rax
    addq	$-97, %rax
    cmpq	$26, %rax
    setb	%al
    cmpq	$95, %rdi
    sete	%dl
    orb	%al, %dl
    movzbl	%dl, %eax
    leaq	(%rcx,%rax,2), %rax
    retq
                                        ## -- End function
.subsections_via_symbols
