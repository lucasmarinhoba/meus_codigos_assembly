.text

.globl main

main:

addi a0, x0, 8
addi a1, x0, 12

jal ra,soma

fim:
    jal x0, fim    # Salta para o próprio rótulo fim (laço infinito para encerrar o programa)
soma:

addi sp,sp, -8 #criacao da pilha
sw s0, 4(sp) #insere o registrador na pilha (memoria) (o topo é -8, entao como ele foi inserido primeiro, ele vai pro fundo da pilha, ou seja, fica entre -4 e 0
sw ra, 0(sp)

add s0, a1, a0    # Soma os argumentos (a1 + a0) e guarda em s0
add a0, s0, x0    # Copia o resultado para a0 (retorno da função) antes de restaurar s0

lw s0, 4(sp) # restaura o registrador s0 com o valor guardado na memoria em sw s0, 4(sp)
lw ra, 0(sp)

addi sp, sp, 8 #libera a pilha

jalr x0,ra,0