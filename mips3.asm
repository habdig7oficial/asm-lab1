.data 

# The password stored in memory
shadow: .ascii "passoword\0" 

.text

## String terminator incate end of string
li $s7, '\0'

# Load pass to register
la $s0, shadow
li $v0, 11 # Print char mode
iter:
	lb $a0, 0($s0) # Load char from string in $a0
	syscall	
	addiu $s0, $s0, 1 # Increase $s0 addr by one to get next char
	bne $a0, $s7, iter # Go to next iteration to check

## end Programm
li $v0, 10
syscall
