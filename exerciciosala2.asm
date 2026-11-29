.data
msg_soma: .asciz "Soma: "
msg_sub:  .asciz "\nDiferenca: "
msg_mul:  .asciz "\nMultiplicacao: "
msg_div:  .asciz "\nDivisao: "

.text
main:
    # a = 20, b = 4
    addi t0, x0, 20
    addi t1, x0, 4

    # OPERAÇÕES
    add t2, t0, t1   # t2 = soma = 24
    sub t3, t0, t1   # t3 = diferenca = 16
    mul t4, t0, t1   # t4 = multiplicacao = 80
    div t5, t0, t1   # t5 = divisao = 5

    # EXIBIR SOMA
    addi a7, x0, 4
    la a0, msg_soma
    ecall
    addi a7, x0, 1
    add a0, x0, t2
    ecall

    # EXIBIR DIFERENÇA
    addi a7, x0, 4
    la a0, msg_sub
    ecall
    addi a7, x0, 1
    add a0, x0, t3
    ecall

    # EXIBIR MULTIPLICAÇÃO
    addi a7, x0, 4
    la a0, msg_mul
    ecall
    addi a7, x0, 1
    add a0, x0, t4
    ecall

    # EXIBIR DIVISÃO
    addi a7, x0, 4
    la a0, msg_div
    ecall
    addi a7, x0, 1
    add a0, x0, t5
    ecall

    # FIM DO PROGRAMA
    addi a7, x0, 10
    ecall