# Assembly RISC-V — Arquitetura de Computadores

Repositório criado para armazenar códigos, exercícios de sala e anotações desenvolvidos na disciplina de **Arquitetura de Computadores**.

## 📌 Conteúdos Abordados

- Operações aritméticas e lógicas (`add`, `addi`, etc.)
- Controle de fluxo e saltos (`jal`, `jalr`, desvios condicionais)
- Convenção de chamada de funções (uso de registradores `a0–a7`, `s0–s11`, `t0–t6` e `ra`)
- Manipulação de memória e gerenciamento da pilha (`sp`, `sw`, `lw`)

## 🛠️ Ferramentas Utilizadas

- **Arquitetura:** RISC-V (32 bits)
- **Simulador:** [RARS (RISC-V Assembler and Runtime Simulator)](https://github.com/TheThirdOne/rars)
- **Editor:** Visual Studio Code

## ▶️ Como Executar

1. Baixe e abra o simulador **RARS** (requer Java instalado).
2. No menu superior, vá em **File > Open** e selecione o arquivo `.asm` desejado.
3. Clique em **Run > Assemble** (`F3`) para montar o código.
4. Execute passo a passo (`F7`) ou rode o programa inteiro (`F5`) para acompanhar os registradores e a memória.

## 📂 Estrutura do Repositório

```text
meus_codigos_assembly/
├── exerciciosala2.asm   # Exemplo de chamada de função e uso da pilha
└── README.md
Repositório de estudos — Ciência de Dados e Inteligência Artificial (UFPB).
