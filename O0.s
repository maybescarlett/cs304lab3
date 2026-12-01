	.file	"lab3p2.c"
	.text
	.globl	main
	.type	main, @function
main:
	leal	4(%esp), %ecx
	andl	$-16, %esp
	pushl	-4(%ecx)
	pushl	%ebp
	movl	%esp, %ebp
	pushl	%ecx
	subl	$36, %esp
	call	__x86.get_pc_thunk.ax
	addl	$_GLOBAL_OFFSET_TABLE_, %eax
	movl	%gs:20, %eax
	movl	%eax, -12(%ebp)
	xorl	%eax, %eax
	movl	$2, -36(%ebp)
	movl	$4, -32(%ebp)
	movl	$5, -28(%ebp)
	movl	$3, -24(%ebp)
	movl	$6, -20(%ebp)
	movl	$2, -16(%ebp)
	movl	$3, -40(%ebp)
	subl	$8, %esp
	pushl	-40(%ebp)
	leal	-36(%ebp), %eax
	pushl	%eax
	call	get_pair
	addl	$16, %esp
	nop
	movl	-12(%ebp), %eax
	subl	%gs:20, %eax
	je	.L2
	call	__stack_chk_fail_local
.L2:
	movl	-4(%ebp), %ecx
	leave
	leal	-4(%ecx), %esp
	ret
	.size	main, .-main
	.section	.rodata
.LC0:
	.string	"output data is %d\n"
	.text
	.globl	get_pair
	.type	get_pair, @function
get_pair:
	pushl	%ebp
	movl	%esp, %ebp
	pushl	%ebx
	subl	$20, %esp
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	movl	$1, -16(%ebp)
	jmp	.L4
.L5:
	movl	8(%ebp), %eax
	addl	$4, %eax
	movl	(%eax), %edx
	movl	8(%ebp), %eax
	movl	(%eax), %eax
	subl	$8, %esp
	pushl	%edx
	pushl	%eax
	call	raise2pwr
	addl	$16, %esp
	movl	%eax, -12(%ebp)
	subl	$8, %esp
	pushl	-12(%ebp)
	leal	.LC0@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	addl	$8, 8(%ebp)
	addl	$1, -16(%ebp)
.L4:
	movl	-16(%ebp), %eax
	cmpl	12(%ebp), %eax
	jle	.L5
	nop
	nop
	movl	-4(%ebp), %ebx
	leave
	ret
	.size	get_pair, .-get_pair
	.globl	raise2pwr
	.type	raise2pwr, @function
raise2pwr:
	pushl	%ebp
	movl	%esp, %ebp
	subl	$24, %esp
	call	__x86.get_pc_thunk.ax
	addl	$_GLOBAL_OFFSET_TABLE_, %eax
	movl	$1, -12(%ebp)
	movl	$1, -16(%ebp)
	jmp	.L7
.L8:
	subl	$8, %esp
	pushl	8(%ebp)
	pushl	-12(%ebp)
	call	mul_op
	addl	$16, %esp
	movl	%eax, -12(%ebp)
	addl	$1, -16(%ebp)
.L7:
	movl	-16(%ebp), %eax
	cmpl	12(%ebp), %eax
	jle	.L8
	movl	-12(%ebp), %eax
	leave
	ret
	.size	raise2pwr, .-raise2pwr
	.globl	mul_op
	.type	mul_op, @function
mul_op:
	pushl	%ebp
	movl	%esp, %ebp
	subl	$16, %esp
	call	__x86.get_pc_thunk.ax
	addl	$_GLOBAL_OFFSET_TABLE_, %eax
	movl	8(%ebp), %eax
	movl	%eax, -4(%ebp)
	jmp	.L11
.L12:
	movl	8(%ebp), %eax
	addl	%eax, -4(%ebp)
	subl	$1, 12(%ebp)
.L11:
	cmpl	$1, 12(%ebp)
	jg	.L12
	movl	-4(%ebp), %eax
	leave
	ret
	.size	mul_op, .-mul_op
	.section	.text.__x86.get_pc_thunk.ax,"axG",@progbits,__x86.get_pc_thunk.ax,comdat
	.globl	__x86.get_pc_thunk.ax
	.hidden	__x86.get_pc_thunk.ax
	.type	__x86.get_pc_thunk.ax, @function
__x86.get_pc_thunk.ax:
	movl	(%esp), %eax
	ret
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
