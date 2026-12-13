.text
.globl main

main:
	addi a0, x0, 6
	jal ra, fibo

fim:

	addi a7, x0, 1         
	ecall
	addi a7, x0, 10        
	ecall

fibo:
	addi sp, sp, -12
	sw ra, 4(sp)
	sw a0, 8(sp)
	
	addi t0, x0, 2
	blt a0, t0, caso_base
	
	addi a0, a0, -1
	jal ra, fibo
	sw a0, 0(sp)
	
	lw a0, 8(sp)
	addi a0, a0, -2
	jal ra, fibo
	
	lw t0, 0(sp)
	add a0, t0, a0
	jal x0, retorno
	
caso_base:

	jal  x0, retorno

retorno:

	lw   ra, 4(sp)         
	addi sp, sp, 12        
	jalr x0, ra, 0          
	
	 