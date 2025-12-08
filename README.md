# 🧮 Calculadora de Ponto Flutuante (Assembly x64)

> Implementação de uma calculadora em Assembly x86-64 capaz de processar números de ponto flutuante, desenvolvida para a disciplina de Linguagens de Montagem.

![Badge Assembly](https://img.shields.io/badge/Language-Assembly%20x64-red?logo=linux&logoColor=white)
![Badge NASM](https://img.shields.io/badge/Assembler-NASM-blue)
![Badge GCC](https://img.shields.io/badge/Linker-GCC-green)
![Badge Academic](https://img.shields.io/badge/Type-Academic%20Project-orange)

## 🏫 Sobre o Projeto

Este trabalho foi proposto na disciplina de **Linguagens de Montagem** da **Universidade Estadual do Oeste do Paraná (Unioeste)**.

O objetivo é criar um programa que receba dois operandos de ponto flutuante e um operador via linha de comando, realize o cálculo e registre o resultado em um arquivo de saída.

### Funcionalidades
* **Operações Básicas:** Soma (`+`), Subtração (`-`), Multiplicação (`*` ou `x`) e Divisão (`/`).
* **Ponto Flutuante:** Suporte a números reais (float/double).
* **Entrada por Argumento:** Os valores são passados diretamente na execução do programa.
* **Persistência:** Os resultados são salvos em um arquivo de texto (`saida.txt`).

## 📂 Estrutura do Projeto

```bash
Calculadora---Assembly/
├── trab2.asm       # Código fonte principal
├── saida.txt       # Arquivo de log com os resultados
├── trab2.o         # Arquivo objeto
├── trab2.x         # Executável final
└── README.md       # Documentação
```

## 🛠️ Como Compilar e Executar

Para rodar este projeto, você precisará do **NASM** e do **GCC** (para linkar com a biblioteca padrão do C).

### Passo a passo

1.  **Clone o repositório:**
    ```bash
    git clone https://github.com/yVinicin/Calculadora---Assembly.git
    cd Calculadora---Assembly
    ```

2.  **Monte o código (Assemble):**
    ```bash
    nasm -f elf64 trab2.asm
    ```

3.  **Ligação (Link):**
    Utilizamos o GCC para linkar, pois o código faz chamadas à biblioteca C (libc) e matemática (libm).
    ```bash
    gcc -m64 -no-pie trab2.o -o trab2.x -lm
    ```

4.  **Execute:**
    O formato de execução requer os argumentos na ordem: `VALOR1 OPERADOR VALOR2`.
    ```bash
    ./trab2.x 10.5 + 5.5
    ```
    *Exemplo de saída no arquivo `saida.txt`: `10.50 + 5.50 = 16.00`*
