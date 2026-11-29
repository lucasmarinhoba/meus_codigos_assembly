.data
A: .word 10, 20, 30, 40, 50
B: .space 20                # Espaço para 5 inteiros (20 bytes)

.text
.globl main

main:
    la t0, A                # Endereço de A
    addi t1, x0, 5          # Tamanho do vetor

empilha:
    beq t1, x0, desempilha  # Se zerou, vai desempilhar
    lw t2, 0(t0)            # Lê A[i]
    addi sp, sp, -4         # Abre espaço na pilha
    sw t2, 0(sp)            # Empilha o valor
    addi t0, t0, 4          # Próximo elemento de A
    addi t1, t1, -1         # Atualiza contador
    jal x0, empilha

desempilha:
    la t3, B                # Endereço de B
    addi t1, x0, 5          # Reinicia contador

loop:
    beq t1, x0, exibir      # Quando terminar de gravar B, vai exibir
    lw t2, 0(sp)            # Desempilha
    addi sp, sp, 4          # Libera espaço na pilha
    sw t2, 0(t3)            # Grava em B
    addi t3, t3, 4          # Próximo elemento de B
    addi t1, t1, -1         # Atualiza contador
    jal x0, loop

exibir:
    la a0, A                # 📍 Passa endereço de A
    addi a1, x0, 5          # 🔢 Passa tamanho 5
    jal ra, imprime_vetor   # 🚀 Imprime vetor A

    la a0, B                # 📍 Passa endereço de B
    addi a1, x0, 5          # 🔢 Passa tamanho 5
    jal ra, imprime_vetor   # 🚀 Imprime vetor B

fim:
    jal x0, fim             # 🛑 Encerra o programa

# --- Função reutilizável ---
imprime_vetor:
    add t0, a0, x0           # Copia o endereço inicial para t0

loop_imprime:
    beq a1, x0, fim_imprime  # Se o contador zerou, termina
    lw a0, 0(t0)             # 🔢 Carrega o número atual em a0
    addi a7, x0, 1           # Serviço 1: imprimir inteiro
    ecall                    # Imprime o número

    addi a0, x0, 32          # ␣ Código ASCII do espaço
    addi a7, x0, 11          # Serviço 11: imprimir caractere
    ecall                    # Imprime o espaço

    addi t0, t0, 4           # Próximo elemento
    addi a1, a1, -1          # Diminui o contador
    jal x0, loop_imprime

fim_imprime:
    addi a0, x0, 10          # ↵ Código ASCII da quebra de linha (\n)
    addi a7, x0, 11          # Serviço 11: imprimir caractere
    ecall                    # Quebra a linha no console
    jalr x0, ra, 0           # Retorna para quem chamou a função