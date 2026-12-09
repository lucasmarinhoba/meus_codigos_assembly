.data

str: .asciz "ola mundo"

.text

.globl main

main:
	la a0, str
	addi, t0, a0, 0
	addi t0, a0, 0 
	addi t1, x0, 0  
	jal ra, empilha

empilha:
    addi sp, sp, -8             # abre a pilha sempre na entrada
    sw   ra, 4(sp)              # salva ra em 4(sp)

    lbu  t2, 0(t0)              # lê o caractere atual
    beq  t2, x0, caso_base      # se for '\0', vai pro caso_base

    sw   t2, 0(sp)              # salva o caractere em 0(sp)
    addi t0, t0, 1              # avança o ponteiro de leitura
    jal  ra, empilha           # chamada recursiva

desempilha:
    lw   t2, 0(sp)              # recupera o caractere de 0(sp)
    sb   t2, 0(t1)              # grava na string
    addi t1, t1, 1              # avança o ponteiro de escrita
    jal  x0, retorno            # pula o caso_base e vai fechar a pilha

caso_base:
    addi t1, a0, 0              # prepara t1 no início da string

retorno:
    lw   ra, 4(sp)              # restaura ra
    addi sp, sp, 8              # libera a pilha
    jalr x0, ra, 0              # retorna