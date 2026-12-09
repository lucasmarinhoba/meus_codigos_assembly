.data
entrada: .asciz "HArdwArE"      
saida:   .space 100              # Reserva 100 bytes em sequência para a nova string

.text
.globl main

main:
    la   s0, entrada             # s0 = endereço base da string de entrada
    la   s1, saida               # s1 = endereço base da string de saída

    # Limites da tabela ASCII para validação
    addi t3, x0, 65              # 'A' = 65
    addi t4, x0, 91              # 'Z' + 1 = 91
    addi t5, x0, 97              # 'a' = 97
    addi t6, x0, 123             # 'z' + 1 = 123

    # 1ª passagem: percorre até o '\0', conta n e valida cada caractere
    add  t0, s0, x0              # t0 = ponteiro móvel em entrada
    addi t1, x0, 0               # t1 = tamanho n da string

loop_valida:
    lbu  t2, 0(t0)               # lê 1 byte da memória (sem sinal)
    beq  t2, x0, prepara_inversao # se encontrou '\0' (0), fim da entrada

    blt  t2, t3, erro            # menor que 'A' (65) -> não é letra
    blt  t2, t4, char_valido     # entre 'A' (65) e 'Z' (90) -> maiúscula válida
    blt  t2, t5, erro            # entre 91 e 96 ([ \ ] ^ _ `) -> não é letra
    bge  t2, t6, erro            # maior que 'z' (122) -> não é letra

char_valido:
    addi t0, t0, 1               # avança 1 byte na memória
    addi t1, t1, 1               # n++
    jal  x0, loop_valida

    # 2ª passagem: lê entrada de trás para frente, inverte o caso e grava em saida
prepara_inversao:
    add  t5, s1, x0              # t5 = ponteiro móvel de escrita em saida

loop_inverte:
    beq  t1, x0, fim_sucesso     # se gravou todos os n caracteres, finaliza

    addi t0, t0, -1              # recua 1 byte em entrada (do último ao primeiro)
    lbu  t2, 0(t0)               # lê o caractere

    blt  t2, t4, para_minuscula  # se for menor que 91, é maiúscula ('A'..'Z')
    addi t2, t2, -32             # minúscula ('a'..'z') -> maiúscula
    jal  x0, grava_char

para_minuscula:
    addi t2, t2, 32              # maiúscula ('A'..'Z') -> minúscula

grava_char:
    sb   t2, 0(t5)               # grava o byte em sequência na memória
    addi t5, t5, 1               # avança 1 byte em saida
    addi t1, t1, -1              # decrementa caracteres restantes
    jal  x0, loop_inverte

fim_sucesso:
    sb   x0, 0(t5)               # finaliza a nova string com '\0'

    # Imprime a string de saída no console do RARS
    add  a0, s1, x0
    addi a7, x0, 4               # syscall 4: imprimir string (ASCIIZ)
    ecall

    add  a0, x0, x0              # a0 = 0 (execução válida)
    addi a7, x0, 10              # syscall 10: encerrar programa
    ecall

erro:
    addi a0, x0, 1               # a0 = 1 (caractere que não é letra)
    addi a7, x0, 10              # syscall 10: encerrar programa
    ecall