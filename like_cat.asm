; this program reads data from the standard input stream
; and immediately writes it to the standard output
; stream until the end-of-file condition occurs

global _start

section .bss
char        resb    1
char_len    equ     $-char

string      resb    256

section .text
_start:
    xor     edi, edi
mainlp:
    mov     eax, 3              ; read call
    mov     ebx, 0              ; standart input
    mov     ecx, char
    mov     edx, char_len
    int     80h

    cmp     eax, 1              ; we check the input
    jne     eof_reached         ;  result for errors

    mov     al, [char]

	mov     [string+edi], al
	inc     edi

    cmp     eax, 10
    je      print_string

    jmp     mainlp

eof_reached:
    cmp     edi, 0              ; if zero characters are read,
    je      qmainlp             ;  go to the end of the program

print_string:
    mov     eax, 4              ; write call
    mov     ebx, 1              ; standart output
    mov     ecx, string
    mov     edx, edi
    int     80h
    
    jmp     _start

qmainlp:
    mov     eax, 1              ; _exit call
    mov     ebx, 0              ; success code
    int     80h
