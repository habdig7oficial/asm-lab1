.data

maior: .ascii "\nMaior Valor: \0"
meio: .ascii "\nMeio Valor: \0"
menor: .ascii "\nMenor Valor: \0"
msg: .ascii "Insert a number: \0"

.text


# Print str 1-mal
li $v0, 4
la $a0, msg
syscall

# Get Int 1
li $v0, 5
syscall
move $s0, $v0

# Print str 2-mal
li $v0, 4
la $a0, msg
syscall

# Get Int 2
li $v0, 5
syscall
move $s1, $v0

# Print str 3-mal
li $v0, 4
la $a0, msg
syscall

# Get Int 3
li $v0, 5
syscall
move $s2, $v0

## Maior para s0
blt $s0, $s1, s0n # $s0 > $s1
blt $s0, $s2, s0n  # E $s0 > $s2
li $v0, 4
la $a0, maior
syscall
jal print_s0

s0n:

## Maior para s1
blt $s1, $s0, s1n # $s1 > $s0
blt $s1, $s2, s1n  # E $s1 > $s1
li $v0, 4
la $a0, maior
syscall
jal print_s1


s1n: 

## Maior para s2
blt $s2, $s0, s2n # $s1 > $s0
blt $s2, $s1, s2n  # E $s1 > $s1
li $v0, 4
la $a0, maior
syscall
jal print_s2

s2n:

## Menor s0
bgt $s0, $s1, s0nm # $s0 > $s1
bgt $s0, $s2, s0nm  # E $s0 > $s2
li $v0, 4
la $a0, menor
syscall
jal print_s0

s0nm:

## Menor s1
bgt $s1, $s0, s1nm # $s0 > $s1
bgt $s1, $s2, s1nm  # E $s0 > $s2
li $v0, 4
la $a0, menor
syscall
jal print_s1

s1nm:

## Menor s2
bgt $s2, $s0, s2nm # $s0 > $s1
bgt $s2, $s1, s2nm  # E $s0 > $s2
li $v0, 4
la $a0, menor
syscall
jal print_s2

s2nm:

## Meio s0
blt $s0, $s1, s0m # $s0 > $s1
bgt $s0, $s2, s0m  # E $s0 > $s2
li $v0, 4
la $a0, meio
syscall
jal print_s0

s0m:

## Meio s1
blt $s1, $s0, s1m # $s0 > $s1
bgt $s1, $s2, s1m  # E $s0 > $s2
li $v0, 4
la $a0, meio
syscall
jal print_s1

s1m:

## Meio s2
blt $s2, $s0, s2m # $s0 > $s1
bgt $s2, $s1, s2m  # E $s0 > $s2
li $v0, 4
la $a0, meio
syscall
jal print_s2

s2m:

## end Programm
end:
	li $v0, 10
	syscall

print_s0:
	# Print $s0
	li $v0, 1
	move $a0, $s0
	syscall
	jr $ra
	
print_s1:
	# Print $s0
	li $v0, 1
	move $a0, $s1
	syscall
	jr $ra
	
print_s2:
	# Print $s0
	li $v0, 1
	move $a0, $s2
	syscall
	jr $ra
