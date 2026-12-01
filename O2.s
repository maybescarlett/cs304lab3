	.file	"lab3p2.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"output data is %d\n"
	.text
	.p2align 4
	.globl	get_pair
	.type	get_pair, @function
get_pair:
	call	__x86.get_pc_thunk.ax
	addl	$_GLOBAL_OFFSET_TABLE_, %eax
	pushl	%ebp
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	subl	$28, %esp
	movl	52(%esp), %edx
	movl	48(%esp), %esi
	movl	%eax, 8(%esp)
	testl	%edx, %edx
	jle	.L1
	leal	.LC0@GOTOFF(%eax), %eax
	movl	$1, %edi
	movl	%eax, 12(%esp)
	.p2align 4
	.p2align 3
.L5:
	movl	-4(%esi,%edi,8), %ecx
	testl	%ecx, %ecx
	jle	.L7
	movl	-8(%esi,%edi,8), %ebx
	addl	$1, %ecx
	cmpl	$1, %ebx
	jle	.L7
	movl	$1, %edx
	movl	$1, %eax
	subl	$2, %ebx
	.p2align 5
	.p2align 4
	.p2align 3
.L4:
	movl	%eax, %ebp
	imull	%ebx, %ebp
	leal	0(%ebp,%eax,2), %eax
	leal	1(%edx), %ebp
	cmpl	%ecx, %ebp
	je	.L3
	movl	%eax, %ebp
	addl	$2, %edx
	imull	%ebx, %ebp
	leal	0(%ebp,%eax,2), %eax
	cmpl	%edx, %ecx
	jne	.L4
.L3:
	subl	$8, %esp
	addl	$1, %edi
	pushl	%eax
	pushl	24(%esp)
	movl	24(%esp), %ebx
	call	printf@PLT
	addl	$16, %esp
	cmpl	%edi, 52(%esp)
	jge	.L5
.L1:
	addl	$28, %esp
	popl	%ebx
	popl	%esi
	popl	%edi
	popl	%ebp
	ret
.L7:
	movl	$1, %eax
	jmp	.L3
	.size	get_pair, .-get_pair
	.section	.text.startup,"ax",@progbits
	.p2align 4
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
	leal	-36(%ebp), %eax
	movl	$2, -36(%ebp)
	movl	$4, -32(%ebp)
	movl	$5, -28(%ebp)
	movl	$3, -24(%ebp)
	movl	$6, -20(%ebp)
	movl	$2, -16(%ebp)
	pushl	$3
	pushl	%eax
	call	get_pair
	addl	$16, %esp
	movl	-12(%ebp), %eax
	subl	%gs:20, %eax
	jne	.L16
	movl	-4(%ebp), %ecx
	leave
	leal	-4(%ecx), %esp
	ret
.L16:
	call	__stack_chk_fail_local
	.size	main, .-main
	.text
	.p2align 4
	.globl	raise2pwr
	.type	raise2pwr, @function
raise2pwr:
	pushl	%esi
	pushl	%ebx
	movl	16(%esp), %ecx
	movl	12(%esp), %ebx
	testl	%ecx, %ecx
	jle	.L20
	addl	$1, %ecx
	movl	$1, %eax
	cmpl	$1, %ebx
	jle	.L17
	movl	$1, %edx
	subl	$2, %ebx
	.p2align 5
	.p2align 4
	.p2align 3
.L19:
	movl	%eax, %esi
	imull	%ebx, %esi
	leal	(%esi,%eax,2), %eax
	leal	1(%edx), %esi
	cmpl	%esi, %ecx
	je	.L17
	movl	%ebx, %esi
	addl	$2, %edx
	imull	%eax, %esi
	leal	(%esi,%eax,2), %eax
	cmpl	%edx, %ecx
	jne	.L19
.L17:
	popl	%ebx
	popl	%esi
	ret
.L20:
	movl	$1, %eax
	popl	%ebx
	popl	%esi
	ret
	.size	raise2pwr, .-raise2pwr
	.p2align 4
	.globl	mul_op
	.type	mul_op, @function
mul_op:
	movl	8(%esp), %edx
	movl	4(%esp), %eax
	cmpl	$1, %edx
	jle	.L24
	subl	$2, %edx
	imull	%eax, %edx
	leal	(%edx,%eax,2), %eax
.L24:
	ret
	.size	mul_op, .-mul_op
	.section	.text.__x86.get_pc_thunk.ax,"axG",@progbits,__x86.get_pc_thunk.ax,comdat
	.globl	__x86.get_pc_thunk.ax
	.hidden	__x86.get_pc_thunk.ax
	.type	__x86.get_pc_thunk.ax, @function
__x86.get_pc_thunk.ax:
	movl	(%esp), %eax
	ret
	.hidden	__stack_chk_fail_local
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
