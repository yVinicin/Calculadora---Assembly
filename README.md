### Universidade Estadual do Oeste do Paraná
### Disciplina: Linguagens de Montagem

---

#### **Trabalho proposto:**
- Escreva um código em assembly que permita a entrada de dois operandos sinalizados em ponto-flutuante de precisão simples e uma operação aritmética. O programa deve retornar a resposta do cálculo de todas as execuções em um arquivo acumulativo.
- Detalhes podem ser encontrados no PDF [LM - Atividade Avaliativa 02 - 2024](https://github.com/yVinicin/Calculadora---Assembly/blob/main/LM%20-%20Atividade%20Avaliativa%2002%20-%202024.pdf).

---

### Uso:

Para montar:
```
nasm -f elf64 trab2.asm
```

Para linkar:
```
gcc -m64 -no-pie trab2.o -o trab2.x -lm
```

Para executar:
```
./trab2.x operando1 operador operando2
```
