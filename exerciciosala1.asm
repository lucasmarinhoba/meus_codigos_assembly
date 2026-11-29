.text
main:
    # a = 3
    li t0, 3

    # b = 4
    li t1, 4

    # m = 10
    li t2, 10

    # m = a
    mv t2, t0

    # Verifica se m > b (equivalente a b < m)
    # Se verdadeiro, desvia para faz_if
    bgt t2, t1, faz_if

    # Se a condição for falsa, pula o bloco if
    j fim_if

faz_if:
    # m = b
    mv t2, t1

fim_if:
    # Fim da estrutura condicional
    # O valor final de m permanece armazenado em t2