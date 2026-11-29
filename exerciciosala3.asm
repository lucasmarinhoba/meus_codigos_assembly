
.data
msg_soma: .asciz "Soma: "
msg_sub:  .asciz "\nSubtracao: "
msg_mul:  .asciz "\nMultiplicacao: "
msg_div:  .asciz "\nDivisao: "

.text
.globl main

main:
    # a = 10 e b = 20
    addi t0, x0, 10
    addi t1, x0, 20

    # SOMA
    add t2, t0, t1
    la a0, msg_soma
    addi a1, t2, 0
    jal ra, imprimir

    # SUBTRACAO
    sub t2, t0, t1
    la a0, msg_sub
    addi a1, t2, 0
    jal ra, imprimir

    # MULTIPLICACAO
    mul t2, t0, t1
    la a0, msg_mul
    addi a1, t2, 0
    jal ra, imprimir

    # DIVISAO
    div t2, t1,t0
    la a0, msg_div
    addi a1, t2, 0
    jal ra, imprimir

    # Encerrar programa
    addi a7, x0, 10
    ecall


# PROCEDIMENTO DE IMPRESSAO
imprimir:
    # Imprimir mensagem
    addi a7, x0, 4
    ecall

    # Imprimir resultado
    addi a0, a1, 0
    addi a7, x0, 1
    ecall

    jalr x0, 0(ra)
