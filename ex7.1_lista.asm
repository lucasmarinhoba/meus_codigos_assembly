.text
.globl main

# int a = 3;  -> t1
# int b = 4;  -> t2
# int n = 0;  -> t3
# int m = 10; -> t4

main:
    addi t1, x0, 3          # a = 3
    addi t2, x0, 4          # b = 4
    addi t4, x0, 10         # m = 10
    add  t3, x0, x0         # n = 0

    bge  t2, t4, else       # se b >= m, vai para else
    bge  t3, t1, else       # se n >= a, vai para else

    add  t3, x0, t2         # CORRIGIDO: n = b (atribuição usando x0)
    jal  x0, fim            # pula o bloco else

else:
    add  t3, x0, t4         # CORRIGIDO: n = m (atribuição usando x0)

fim:
    # Opcional: descomente as 3 linhas abaixo para imprimir n no console
    add  a0, t3, x0
    addi a7, x0, 1
    ecall

    addi a7, x0, 10         # serviço 10 = Exit
    ecall