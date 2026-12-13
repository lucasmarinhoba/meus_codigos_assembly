.text
.globl main

main:
    addi a0, x0, 6          # n = 6 (fib(6) = 8)
    jal  ra, fibonacci      # chama fibonacci(6)

fim:
    addi a7, x0, 1          # imprime o resultado em a0 (8)
    ecall
    addi a7, x0, 10         # encerra o programa no RARS
    ecall

fibonacci:
    addi sp, sp, -12
    sw   ra, 8(sp)          # salva endereço de retorno
    sw   a0, 4(sp)          # salva n original

    # Caso base: se n for menor que 2 (0 ou 1)
    addi t0, x0, 2
    blt  a0, t0, caso_base

    # Primeira recursão: fib(n - 1)
    addi a0, a0, -1
    jal  ra, fibonacci
    sw   a0, 0(sp)          # guarda o resultado de fib(n - 1) na pilha

    # Segunda recursão: fib(n - 2)
    lw   a0, 4(sp)          # recupera o n original da pilha
    addi a0, a0, -2
    jal  ra, fibonacci

    # Soma os dois resultados
    lw   t0, 0(sp)          # recupera fib(n - 1)
    add  a0, a0, t0         # a0 = fib(n - 2) + fib(n - 1)
    jal  x0, retorno

caso_base:
    # Como fib(0) = 0 e fib(1) = 1, o resultado já está em a0
    jal  x0, retorno

retorno:
    lw   ra, 8(sp)          # restaura endereço de retorno
    addi sp, sp, 12         # libera os 12 bytes da pilha
    jalr x0, ra, 0          # volta para quem chamou