PUSH_ALL MACRO
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
ENDM

POP_ALL MACRO 
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
ENDM

PULAR_LINHA MACRO 
    MOV AH,2
    MOV DL,10
    INT 21h
ENDM

LIMPAR_TELA MACRO 
    MOV AX, 0600h     ;rolar a tela pra cima
    MOV BH, 07h    ;atributo de mudar a cor(fundo preto e letra em branco)
    MOV CX, 0000h      
    MOV DX, 184Fh
    INT 10h
ENDM 
