.text
.globl main

main:
    addi a0, x0, 4          # n = 4 -> resultado esperado: 27
    jal  ra, func

fim:
    addi a7, x0, 1          # imprime o resultado em a0
    ecall
    addi a7, x0, 10         # serviço 10 = Exit
    ecall

func:
    addi sp, sp, -12
    sw   ra, 8(sp)
    sw   a0, 4(sp)

    beq  a0, x0, caso_base_0
    addi t0, x0, 1
    beq  a0, t0, caso_base_1

    # 1ª recursão: f(n - 1)
    addi a0, a0, -1
    jal  ra, func
    sw   a0, 0(sp)

    # 2ª recursão: f(n - 2)
    lw   a0, 4(sp)
    addi a0, a0, -2
    jal  ra, func

    lw   t0, 0(sp)          # t0 = f(n - 1)
    lw   t1, 4(sp)          # t1 = n

    addi t2, x0, 2
    rem  t2, t1, t2         # t2 = n % 2
    beq  t2, x0, par

impar:
    add  a0, t0, a0         # f(n - 1) + f(n - 2)
    add  a0, a0, t1         # f(n - 1) + f(n - 2) + n
    jal  x0, retorno

par:
    add  a0, a0, a0         # 2 * f(n - 2) sem usar slli
    add  a0, t0, a0         # f(n - 1) + 2 * f(n - 2)
    jal  x0, retorno

caso_base_0:
    addi a0, x0, 2
    jal  x0, retorno

caso_base_1:
    addi a0, x0, 3
    jal  x0, retorno

retorno:
    lw   ra, 8(sp)
    addi sp, sp, 12
    jalr x0, ra, 0