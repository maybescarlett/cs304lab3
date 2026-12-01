	.file	"lab3p2.c"
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
	ret
	.size	main, .-main
	.text
	.p2align 4
	.globl	get_pair
	.type	get_pair, @function
get_pair:
	ret
	.size	get_pair, .-get_pair
	.p2align 4
	.globl	raise2pwr
	.type	raise2pwr, @function
raise2pwr:
	pushl	%esi
	pushl	%ebx
	movl	16(%esp), %ecx
	movl	12(%esp), %ebx
	testl	%ecx, %ecx
	jle	.L7
	addl	$1, %ecx
	movl	$1, %eax
	cmpl	$1, %ebx
	jle	.L4
	movl	$1, %edx
	subl	$2, %ebx
	.p2align 5
	.p2align 4
	.p2align 3
.L6:
	movl	%eax, %esi
	imull	%ebx, %esi
	leal	(%esi,%eax,2), %eax
	leal	1(%edx), %esi
	cmpl	%esi, %ecx
	je	.L4
	movl	%ebx, %esi
	addl	$2, %edx
	imull	%eax, %esi
	leal	(%esi,%eax,2), %eax
	cmpl	%edx, %ecx
	jne	.L6
.L4:
	popl	%ebx
	popl	%esi
	ret
.L7:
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
	jle	.L11
	subl	$2, %edx
	imull	%eax, %edx
	leal	(%edx,%eax,2), %eax
.L11:
	ret
	.size	mul_op, .-mul_op
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
