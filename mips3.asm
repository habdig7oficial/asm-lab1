.data 

msg: .ascii "Insert a password: \0"

# The password stored in memory
shadow: .ascii "1234\n\0" 
input: .space 100
msg_ok: .ascii "\nThe password is correct\n\0"
differ: .ascii "\nThe password is incorrect\n\0"

.text

get_str:
	# Print insert
	li $v0, 4
	la $a0, msg
	syscall
	
	# Read pass
	li $v0, 8 # Get str
	la $a0, input # Pipe to memory addr
	li $a1, 100 # Max str chars
	syscall

main: 
## String terminator indicate end of string
li $s7, '\0'

# Load pass to register
la $s0, shadow
la $s6, input
li $v0, 11 # Print char mode

iter:
	# Copy char from addres in memory
	lb $t0, 0($s6) # Load char from string in $t0
	lb $t1, 0($s0) # Load char from string in $s0
	lb $a0, 0($s6) # Load char from string in $s6
	syscall	
	
	addiu $s0, $s0, 1 # Increase $s0 addr by one to get next shadow char
	addiu $s6, $s6, 1 # Increase $s1 addr by one to get the next inputed char
	
	bne $t0, $t1, wrong ## password is falsch
	beq $t0, $s7, ok    # 
	beq $t0, $t1, iter # Go to next iteration to check

## end Programm
end:
li $v0, 10
syscall

ok:
	li $v0, 4
	la $a0, msg_ok
	syscall
	j end
wrong: 
	# Print that is wrong and jumps back to start
	li $v0, 4
	la $a0, differ
	syscall
	j get_str