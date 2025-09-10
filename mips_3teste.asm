.data 

shadow: .ascii "passoword\0" 

.text

li $v0' 5
la $a0, shadow
syscall	

