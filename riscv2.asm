.data
A: .word 10, 20, 30, 40, 50

.text

.globl main
main:

	la a0, A
	addi a1, x0, 5
	jal ra, soma

fim:

	addi a7, x0, 1
	ecall
	addi a7, x0, 10     # serviço 10 = Exit (encerrar programa)
	ecall
soma:
	addi sp,sp, -8
	sw ra, 0(sp)
	beq a1, x0, caso_base
	lw t0, 0(a0)
	sw t0, 4(sp)
	addi a0, a0, 4
	addi a1, a1, -1
	jal ra, soma
	
	lw t1, 4(sp)
	add a0, a0, t1
	jal x0, retorno

caso_base:
	add a0, x0, x0
	jal x0, retorno

retorno:
	lw ra, 0(sp)
	addi sp, sp, 8
	jalr x0, ra, 0
	
	
	
	
