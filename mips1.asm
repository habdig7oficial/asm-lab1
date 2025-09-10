.data
msg: .ascii "\nInsert 2 numbers in sequence: \n\0"
menu: .ascii "\n1. Soma\n2. Subtração\n3. Multiplicação\n4. Divisão\n5. Exit\n\n Insert Option: \0" 
err: .ascii "\nOpção Inválida\n \0"

endl: .ascii "\n\0"
null: .ascii "Division by 0 is forbidden \0"

.text


## Entrypoint
main:

	## Print Msg
	li $v0, 4
	la $a0, msg
	syscall
	
	## Get fisrt number
	addi $v0, $v0, 1
	syscall
	move $s0, $v0 ## Save $s0
	
	## Get the second number
	li $v0, 5
	syscall
	move $s1, $v0 ## Save $s1

	## Print Menu
	li $v0, 4
	la $a0, menu
	syscall
	
	## Get Option
	li $v0, 5
	syscall 
	
	## Check if select option is  equal $t0
	li $t0, 1
	beq $v0, $t0, sum
	
	li $t0, 2
	beq $v0, $t0, subtract
	
	li $t0, 3
	beq $v0, $t0, multiply
	
	li $t0, 4
	beq $v0, $t0, divide
	
	li $t0, 5
	beq $v0, $t0, exit
	
	## Invalid option
	li $v0, 4
	la $a0, err
	syscall
	
	j main ## j main always loop back to main
	
## Every operator print and then jump again to main
	
## Sum with add	
sum: 
	add $a0, $s0, $s1
	li $v0, 1
	syscall
	j main
	
## Substract with sub
subtract:
	sub $a0, $s0, $s1
	li $v0, 1
	syscall
	j main

# Multiply with mul
multiply:
	mul $a0, $s0, $s1
	li $v0, 1
	syscall
	j main
## Divide with div and store by default result in $HI and $LOW
divide:
	beq $s1, $zero, nullerr  ## if x / 0 redirect to error label 
	li $v0, 1
	div $s0, $s1
	mfhi $a0 ## Get result in $HI move to argument and syscall to print
	syscall
	
	## Print \n
	li $v0, 4
	la $a0, endl
	syscall
	li $v0, 1 ## Switch back to print int mode
	
	mflo $a0 ## Get rest in $LOW move to argument and syscall to print
	syscall
	j main
exit:
	## End Program
	li $v0, 10
	syscall
	
nullerr: 
	li $v0, 4
	la $a0, null
	syscall
	j main
	