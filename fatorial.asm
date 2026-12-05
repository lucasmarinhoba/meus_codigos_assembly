.text 
.globl main

main:
    addi a0, x0, 4
    jal ra, fatorial

fim:
    jal x0, fim

fatorial:
    addi sp, sp, -8
    sw ra, 4(sp)
    sw a0, 0(sp)

    beq a0, x0, caso_base
    addi a0, a0, -1
    jal ra, fatorial

    lw t0, 0(sp)
    mul a0, a0, t0
    jal x0, retorno

caso_base:
    addi a0, x0, 1
    jal x0, retorno

retorno:
    lw ra, 4(sp)
    addi sp, sp, 8
    jalr x0, ra, 0