    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_character_classes;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_character_classes          # -- Begin function asmx_character_classes
    .p2align	4
asmx_character_classes:                 # @asmx_character_classes
# %bb.0:                                # %entry
    leaq	-48(%rcx), %rax
    xorl	%edx, %edx
    cmpq	$10, %rax
    setb	%dl
    movq	%rcx, %rax
    orq	$32, %rax
    addq	$-97, %rax
    cmpq	$26, %rax
    setb	%al
    cmpq	$95, %rcx
    sete	%cl
    orb	%al, %cl
    movzbl	%cl, %eax
    leaq	(%rdx,%rax,2), %rax
    retq
                                        # -- End function
