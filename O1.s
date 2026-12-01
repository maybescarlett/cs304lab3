	.file	"lab3p2.c"
	.text
	.globl	raise2pwr
	.type	raise2pwr, @function
raise2pwr:
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	movl	16(%esp), %ebx
	movl	20(%esp), %esi
	testl	%esi, %esi
	jle	.L6
	addl	$1, %esi
	movl	$1, %ecx
	movl	$1, %edx
	leal	-2(%ebx), %edi
	jmp	.L3
	.p2align 3
.L4:
	subl	$1, %eax
	cmpl	$1, %eax
	jne	.L4
	movl	%edi, %eax
	imull	%ecx, %eax
	leal	(%eax,%ecx,2), %ecx
.L5:
	addl	$1, %edx
	cmpl	%esi, %edx
	je	.L1
.L3:
	movl	%ebx, %eax
	cmpl	$1, %ebx
	jg	.L4
	jmp	.L5
.L6:
	movl	$1, %ecx
.L1:
	movl	%ecx, %eax
	popl	%ebx
	popl	%esi
	popl	%edi
	ret
	.size	raise2pwr, .-raise2pwr
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"output data is %d\n"
	.text
	.globl	get_pair
	.type	get_pair, @function
get_pair:
	pushl	%ebp
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	subl	$12, %esp
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	movl	32(%esp), %edi
	cmpl	$0, 36(%esp)
	jle	.L11
	movl	$1, %esi
	leal	.LC0@GOTOFF(%ebx), %ebp
.L13:
	pushl	-4(%edi,%esi,8)
	pushl	-8(%edi,%esi,8)
	call	raise2pwr
	pushl	%eax
	pushl	%ebp
	call	printf@PLT
	addl	$1, %esi
	addl	$16, %esp
	cmpl	%esi, 36(%esp)
	jge	.L13
.L11:
	addl	$12, %esp
	popl	%ebx
	popl	%esi
	popl	%edi
	popl	%ebp
	ret
	.size	get_pair, .-get_pair
	.globl	main
	.type	main, @function
main:
	leal	4(%esp), %ecx
	andl	$-16, %esp
	pushl	-4(%ecx)
	pushl	%ebp
	movl	%esp, %ebp
	pushl	%ecx
	subl	$44, %esp
	movl	%gs:20, %eax
	movl	%eax, -12(%ebp)
	xorl	%eax, %eax
	movl	$2, -36(%ebp)
	movl	$4, -32(%ebp)
	movl	$5, -28(%ebp)
	movl	$3, -24(%ebp)
	movl	$6, -20(%ebp)
	movl	$2, -16(%ebp)
	pushl	$3
	leal	-36(%ebp), %eax
	pushl	%eax
	call	get_pair
	addl	$16, %esp
	movl	-12(%ebp), %eax
	subl	%gs:20, %eax
	jne	.L19
	movl	-4(%ebp), %ecx
	leave
	leal	-4(%ecx), %esp
	ret
.L19:
	call	__stack_chk_fail_local
	.size	main, .-main
	.globl	mul_op
	.type	mul_op, @function
mul_op:
	movl	4(%esp), %eax
	movl	8(%esp), %ecx
	cmpl	$1, %ecx
	jle	.L20
	movl	%ecx, %edx
	.p2align 3
.L22:
	subl	$1, %edx
	cmpl	$1, %edx
	jne	.L22
	subl	$2, %ecx
	imull	%eax, %ecx
	leal	(%ecx,%eax,2), %eax
.L20:
	ret
	.size	mul_op, .-mul_op
	.section	.text.__x86.get_pc_thunk.bx,"axG",@progbits,__x86.get_pc_thunk.bx,comdat
	.globl	__x86.get_pc_thunk.bx
	.hidden	__x86.get_pc_thunk.bx
	.type	__x86.get_pc_thunk.bx, @function
__x86.get_pc_thunk.bx:
	movl	(%esp), %ebx
	ret
	.hidden	__stack_chk_fail_local
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
