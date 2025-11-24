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
    INT 10h

    MOV AH, 02h
    MOV BH, 0
    MOV DH, 0
    MOV DL, 0
    INT 10h
ENDM

ESPERAR_TECLA MACRO
    MOV AH, 08h
    INT 21h
ENDM

TECLA MACRO
    MOV AH, 08h
    INT 21h
ENDM
