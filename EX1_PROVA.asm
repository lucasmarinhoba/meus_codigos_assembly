.data
str: .asciz "Sobstitoi"         # No RARS, .asciiz também é aceito

.text
.globl main

main:

	la s0, str
	add a0, x0, s0
	addi t0, x0, 111            # t0 = 'o' (código ASCII 111)
	addi t1, x0, 117            # t1 = 'u' (código ASCII 117)
	jal ra, verifica
	
fim:
	add  a0, s0, x0             # endereço da string alterada
	addi a7, x0, 4              # imprime "Substitui"
	ecall
	addi a7, x0, 10             # encerra o programa
	ecall
	
verifica:

	lbu t2, 0(a0)
	beq t2, x0, fim
	beq t2, t0, substitui
	addi a0, a0, 1
	jal x0, verifica

substitui:
	
	sb t1, 0(a0)
	addi a0, a0, 1
	jal x0, verifica

#VERSAO PROCEDIMENTO
.data
str: .asciz "Sobstitoi"

.text
.globl main

main:
    la   s0, str
    add  a0, x0, s0
    addi a1, x0, 111            # x = 'o' (argumento em a1)
    addi a2, x0, 117            # y = 'u' (argumento em a2)
    jal  ra, verifica

fim:
    add  a0, s0, x0             # endereço da string alterada
    addi a7, x0, 4              # imprime "Substitui"
    ecall
    addi a7, x0, 10             # encerra o programa
    ecall

verifica:
    lbu  t2, 0(a0)
    beq  t2, x0, retorno        # encontrou '\0' -> volta para a linha do fim
    beq  t2, a1, substitui      # se caractere == x, vai para substitui
    addi a0, a0, 1              # CORRIGIDO: avança 1 byte a partir de a0
    jal  x0, verifica

substitui:
    sb   a2, 0(a0)
    addi a0, a0, 1              # CORRIGIDO: avança 1 byte a partir de a0
    jal  x0, verifica

retorno:
    jalr x0, ra, 0              # retorna para fim:
