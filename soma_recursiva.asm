.text
.globl main

main:
	addi a0,x0,5
	jal ra,soma
	
fim:
    addi a7, x0, 1
    ecall
    addi a7, x0, 10     # serviço 10 = Exit (encerrar programa)
    ecall               # executa a parada

soma:

	addi sp, sp , -8
	sw a0, 4(sp)
	sw ra, 0(sp)
	
	beq a0,x0, caso_base
	addi a0, a0, -1
	jal ra, soma
	
	lw t0, 4(sp)
	add a0, t0, a0
	jal x0, retorno
	
caso_base:
	
	jal x0, retorno
	
retorno:
	
	lw ra, 0(sp)
	addi sp, sp, 8
	jalr x0, ra, 0
