.data
NUM1:   .word -6
NUM2:   .word 4
RESULT: .word 0

.text
.globl main
main:
	la t0, NUM1
	lw t1, 0(t0)            # t1 = NUM1
	la t0, NUM2
	lw t2, 0(t0)            # t2 = NUM2
	add t3, t2, x0          # t3 = contador (cópia de NUM2)
	add t4, x0, x0          # t4 = acumulador do resultado (começa em 0)

	beq t1, x0, fim         # se NUM1 == 0, resultado é 0
	beq t2, x0, fim         # se NUM2 == 0, resultado é 0
	blt t2, x0, loop_negativo
	jal x0, loop_positivo

loop_positivo:
	add t4, t4, t1          # soma NUM1 no acumulador
	addi t3, t3, -1         # decrementa contador até 0
	bge x0, t3, fim         # para quando 0 >= t3
	jal x0, loop_positivo

loop_negativo:
	sub t4, t4, t1          # subtrai NUM1 do acumulador
	addi t3, t3, 1          # incrementa contador até 0
	bge t3, x0, fim         # para quando t3 >= 0
	jal x0, loop_negativo

fim:
	la t0, RESULT
	sw t4, 0(t0)            # grava o resultado final em RESULT

	# Exibe o resultado no console
	add a0, t4, x0          # a0 = valor a ser impresso
	addi a7, x0, 1          # a7 = 1 (serviço PrintInt)
	ecall

	# Encerra o programa
	addi a7, x0, 10         # a7 = 10 (serviço Exit)
	ecall