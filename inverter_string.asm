.data
str: .asciz "ola mundo"

.text
.globl main

main:

    la   a0, str                # carrega o endereço de str

    addi t0, a0, 0              # t0 = ponteiro para percorrer a string
    addi t1, x0, 0              # t1 = contador de caracteres

# 1. Empilha todos os caracteres da string
empilha:
    lbu  t2, 0(t0)              # lê 1 byte (caractere) da string
    beq  t2, x0, prepara_volta  # se for '\0', terminou de empilhar

    addi sp, sp, -4             # reserva 4 bytes na pilha
    sw   t2, 0(sp)              # empilha o caractere

    addi t0, t0, 1              # avança o ponteiro da string
    addi t1, t1, 1              # contador++
    jal  x0, empilha            # volta pro início do loop

# 2. Desempilha de volta na string (invertendo a ordem)
prepara_volta:
    addi t0, a0, 0              # reseta t0 para o início da string

desempilha:
    beq  t1, x0, imprime        # se contador == 0, terminou de desempilhar

    lw   t2, 0(sp)              # desempilha o caractere
    addi sp, sp, 4              # libera os 4 bytes da pilha

    sb   t2, 0(t0)              # grava 1 byte de volta na string
    addi t0, t0, 1              # avança na string
    addi t1, t1, -1             # contador--
    jal  x0, desempilha         # repete o loop

# 3. Imprime a string invertida e encerra o programa
imprime:
    addi a7, x0, 4              # syscall 4 = print_string (endereço já está em a0)
    ecall

    addi a7, x0, 10             # syscall 10 = exit
    ecall