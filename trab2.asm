;===============================================================================================================
; Nome: Thalita Wiederkehr
; Nome: Vinicius Mattos Marcos
;
; Atividade Prática Avaliativa 02
;
; Montagem do código
; Montagem e Linkagem: nasm -f elf64 trab2.asm && gcc -m64 -no-pie trab2.o -o trab2.x -lm
; Execução: ./trab2.x operando1 operador operando2
;===============================================================================================================

extern printf
extern scanf
extern fprintf
extern fopen
extern fclose
extern atof

section .data
    ok      : db "%.2lf %c %.2lf = %.2lf", 10, 0  ; Formato para saída do cálculo correto
    nok     : db "%.2lf %c %.2lf = funcionalidade não disponível", 10, 0  ; Formato para saída de erro
    entrada : db "%f %c %f", 0  ; Formato para leitura de entrada
    saida   : db "saida.txt", 0  ; Nome do arquivo de saída
    append  : db "a+"  ; Modo de abertura do arquivo (anexar)
    eq      : db "equação: ", 0

section .bss
    op1 : resd 1  ; armazena o primeiro operando
    op  : resb 1  ; armazena o operador
    op2 : resd 1  ; armazena o segundo operando
    resultado : resd 1  ; armazena os resultados do arquivo de saída

section .text
    global main

; int main(int argc, char **argv)
; Função principal do programa
main:

    ; Stack-frame
    push rbp
    mov rbp, rsp

    ; Salva RDI e RSI na pilha para realizar a abertura do arquivo
    push rdi
    push rsi

    ; Abre o arquivo
    mov rdi, saida
    mov rsi, append
    call fopen
    mov [resultado], rax

    ; Retorna os valores RDI e RSI que haviam sido salvos na pilha    
    pop rsi
    pop rdi

    ; Verifica se o programa pegará os valores de ARGV[] ou por entrada do teclado
    cmp rdi, 4  
    jne read_scanf

    mov rbx, rsi 

    mov rdi, [rbx + 8]  ; operando1
    call atof           ; Converte o número de string para float
    cvtsd2ss xmm0, xmm0 ; Converte de Precisão Dupla para Precisão Simples
    movss [op1], xmm0   ; Armazena o número do operador1 em op1

    mov rcx, [rbx + 16] ; operador
    mov al, [rcx]
    mov [op], al

    mov rdi, [rbx + 24] ; operando2
    call atof           ; Converte o número de string para float
    cvtsd2ss xmm0, xmm0 ; Converte de Precisão Dupla para Precisão Simples
    movss [op2], xmm0   ; Armazena o número do operador2 em op2

    jmp continue

read_scanf:
    ; Imprime "equação: " no console
    xor rax, rax
    mov rdi, eq
    call printf
 
    ; Lê os operandos e o operador pelo teclado
    xor rax, rax
    mov rdi, entrada
    lea rsi, [op1]
    lea rdx, [op]
    lea rcx, [op2]
    call scanf

continue:
    movss xmm0, dword [op1]
    movss xmm1, dword [op2]
    movss xmm3, dword [op1]
    movss xmm4, dword [op2]

    ; Compara para escolher a operação
    mov r8b, [op]
    
    cmp r8b, 'a'
    je adi
    
    cmp r8b, 's' 
    je sub 

    cmp r8b, 'm'
    je mult 

    cmp r8b, 'd'
    je div 

; Realiza a chamada da função para adição
adi:
    mov r8b, "+"
    call adicao
    jmp solucaook

; Realiza a chamada da função para subtração
sub:
    mov r8b, "-"
    call subtracao
    jmp solucaook

; Realiza a chamada da função para multiplicação
mult:
    mov r8b, "*"
    call multiplicacao
    jmp solucaook

; Realiza a chamada da função para divisão
div:
    mov r8b, "/"

    ; Passa o zero para xmm5 e realiza a verificação da divisão por zero
    mov rcx, 0 
    cvtsi2ss xmm5, rcx
    
    ucomiss xmm1, xmm5 ; Compara xmm1 com zero
    je solucaonotok    ; Se for zero, pula para a menssagem de erro

    ; Senão, realiza a divisão
    call divisao
    jmp solucaook

; Função para adição
adicao:
    ; Stack-frame
    push rbp
    mov rbp, rsp

    addss xmm0, xmm1

    mov rsp, rbp
    pop rbp
    ret

; Função para subtração
subtracao:
    ; Stack-frame
    push rbp
    mov rbp, rsp

    subss xmm0, xmm1  

    mov rsp, rbp
    pop rbp
    ret

; Função para multiplicação
multiplicacao:
    ; Stack-frame
    push rbp
    mov rbp, rsp

    mulss xmm0, xmm1

    mov rsp, rbp
    pop rbp
    ret

; Função para divisão
divisao:
    ; Stack-frame
    push rbp
    mov rbp, rsp 

    divss xmm0, xmm1 

    mov rsp, rbp
    pop rbp
    ret

; Realiza a chamada da função para escrever solução correta
solucaook:
    call escrevesolucaoOK
    jmp fim

; Realiza a chamada da função para escrever solução indisponível
solucaonotok:
    call escrevesolucaoNOTOK
    jmp fim    

; Função para escrever resultado correto no arquivo
escrevesolucaoOK:
    ; Stack-frame
    push rbp
    mov rbp, rsp

    mov rax, 2
    mov rdi, qword[resultado]
    mov rsi, ok
    cvtss2sd xmm2, xmm0
    cvtss2sd xmm1, [op2]
    mov rdx, r8
    cvtss2sd xmm0, [op1]
    call fprintf

    mov rsp, rbp
    pop rbp
    ret
    
; Função para escrever erro no arquivo
escrevesolucaoNOTOK:
    ; Stack-frame
    push rbp
    mov rbp, rsp

    mov rax, 2
    mov rdi, qword[resultado]
    mov rsi, nok
    cvtss2sd xmm1, [op2]
    mov rdx, r8
    cvtss2sd xmm0, [op1]
    call fprintf
    
    mov rsp, rbp
    pop rbp
    ret

; Encerra o programa
fim:

    ; Fecha o arquivo
    mov rdi, qword[resultado]
    call fclose

    mov rsp, rbp   
    pop rbp

    mov rax, 60
    mov rdi, 0
    syscall
