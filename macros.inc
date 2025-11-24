<<<<<<< HEAD
; ------------------------------------
; MACROS PARA ASSEMBLY DOS 8086
; ------------------------------------

PUSH_ALL MACRO
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI
ENDM

POP_ALL MACRO
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
ENDM

PULAR_LINHA MACRO
    MOV AH, 02h
    MOV DL, 13      ; CR
    INT 21h
    MOV AH, 02h
    MOV DL, 10      ; LF
    INT 21h
ENDM

CLS MACRO
    MOV AH, 06h     
    MOV AL, 00h     
    MOV BH, 07h     
    MOV CX, 0000h  
    MOV DX, 184Fh   
=======
; ---------------------------------------------------------
; PROCEDIMENTO: LIMPAR_TELA
; DESCRIÇÃO: Limpa toda a tela do console
; ENTRADA: Nenhuma
; SAÍDA: Tela limpa
; ---------------------------------------------------------
LIMPAR_TELA MACRO
; Usa interrupção de vídeo para rolar tela
    MOV AH, 0600h     ; AH=06 (scroll), AL=00 (linhas)  
    MOV BH, 07h     ; Atributo (cor)
    MOV CX, 0000h  ; Canto superior esquerdo (0,0)
    MOV DX, 184Fh   ; Canto inferior direito (24,79)
>>>>>>> 4800e176014d1ef20215100c8968051d595bec9c
    INT 10h

; Reposiciona cursor no topo
    MOV AH, 02h      ; Função posicionar cursor
    MOV BH, 00h      ; Página 0
    MOV DX, 0000h    ; Linha 0, coluna 0
    INT 10h
ENDM


<<<<<<< HEAD
TECLA MACRO
    MOV AH, 08h
    INT 21h
ENDM
=======

>>>>>>> 4800e176014d1ef20215100c8968051d595bec9c
