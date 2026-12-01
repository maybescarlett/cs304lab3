main:
	pushl	%ebp
	movl	%esp, %ebp
	subl	$36, %esp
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
	leave
	ret
get_pair:
	pushl	%ebp
	movl	%esp, %ebp
	subl	$24, %esp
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
	addl	$8, 8(%ebp)
	addl	$1, -16(%ebp)
.L4:
	movl	-16(%ebp), %eax
	cmpl	12(%ebp), %eax
	jle	.L5
	leave
	ret
raise2pwr:
	pushl	%ebp
	movl	%esp, %ebp
	subl	$24, %esp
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
mul_op:
	pushl	%ebp
	movl	%esp, %ebp
	subl	$16, %esp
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
