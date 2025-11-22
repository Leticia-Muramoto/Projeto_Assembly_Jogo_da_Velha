TITLE Jogo da Velha - Em Assembly x86
.MODEL SMALL
.STACK 500h
INCLUDE macros.INC

.DATA
;------------------Tabuleiro 3x3 (valores ASCII '1'..'9')------------------
TABULEIRO    DB '1','2','3','4','5','6','7','8','9'

;------------------Condições de vitória (8 padrões * 3 índices)------------------
COND_VIT     DB 0,1,2,  3,4,5,  6,7,8,  0,3,6,  1,4,7,  2,5,8,  0,4,8,  2,4,6

;------------------Mensagens------------------
MSG_TITLE    DB 'JOGO DA VELHA (ASCII) $'
MSG_REGRA    DB 'Regras do Jogo da Velha$',13,10,'$'
MSG_ESCOLHA  DB 'Exitem 2 modos: 1-Jogador vs Jogador, 2-Jogador vs Computador$'
REGRA1       DB '1. Jogadores revezarao turnos.$'
REGRA2       DB '2. Jogador 1 (X) inicia.$'
REGRA2_CPU   DB '2. Jogador (X) inicia, depois computador (O).$'
REGRA3       DB '3. Alinhe tres simbolos horizontal, vertical ou diagonal.$'
REGRA4       DB '4. Empate se todas posicoes preenchidas.$'
REGRA5       DB '5. Boa sorte!$'

MODEMSG      DB 'Escolha modo: 1 - 2 jogadores, 2 - vs COMPUTADOR: $'
MSG_INSTRU   DB 'Digite a posicao (1-9) para colocar X/O no tabuleiro:$'
MSG_INVALID  DB 13,10,'Posicao invalida ou ocupada! Pressione qualquer tecla...$'
MSG_OPCAO    DB 13,10,'Opcao invalida! Pressione qualquer tecla...$'

MSG_VIT1     DB 13,10,'Jogador 1 (X) venceu!$',13,10,'$'
MSG_VIT2     DB 13,10,'Jogador 2 (O) venceu!$',13,10,'$'
MSG_VIT_CPU  DB 13,10,'Computador (O) venceu!$',13,10,'$'
MSG_EMPATE   DB 13,10,'Empate! Ninguem venceu.$',13,10,'$'

TENT         DB 13,10,'Jogar novamente? (s/n): $'
INER         DB 13,10,'Input errado! Pressione qualquer tecla... $'
ENDL         DB 13,10,'$'

;------------------Flags / estado------------------
JOGADOR      DB '1'    ; '1' ou '2'
ATUAL        DB 'X'    ; 'X' ou 'O'
MOVES        DB 0      ; 0..9
DONE         DB 0      ; 0 = em jogo, 1 = acabou
DR           DB 0      ; 1 = empate
MODO         DB 1      ; 1 = 2 players, 2 = vs CPU

.CODE

; -------------------------
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX

    LIMPAR_TELA
    CALL EXIBIR_REGRAS
    CALL SELECIONAR_MODO
    CALL INICIALIZACAO
    CALL JOGO_LOOP

    MOV AH,4Ch
    INT 21h
MAIN ENDP

; -------------------------
EXIBIR_REGRAS PROC
    LIMPAR_TELA
    ; titulo
    MOV AH,9
    LEA DX, MSG_TITLE
    INT 21h
    PULAR_LINHA

    MOV AH,9
    LEA DX, MSG_REGRA
    INT 21h
    PULAR_LINHA

    MOV AH,9
    LEA DX, MSG_ESCOLHA
    INT 21h
    PULAR_LINHA

    MOV AH,9
    LEA DX, REGRA1
    INT 21h
    PULAR_LINHA

    MOV AH,9
    LEA DX, REGRA2
    INT 21h
    PULAR_LINHA

    MOV AH,9
    LEA DX, REGRA2_CPU
    INT 21h
    PULAR_LINHA

    MOV AH,9
    LEA DX, REGRA3
    INT 21h
    PULAR_LINHA

    MOV AH,9
    LEA DX, REGRA4
    INT 21h
    PULAR_LINHA

    MOV AH,9
    LEA DX, REGRA5
    INT 21h

    ESPERAR_TECLA
    INT 21h 
    CALL ESCOLHER_MODO

    RET
EXIBIR_REGRAS ENDP

; -------------------------
SELECIONAR_MODO PROC
    LIMPAR_TELA
    MOV AH,9
    LEA DX, MODEMSG
    INT 21h

SELECIONAR_LOOP:
    TECLA
    CMP AL,'1'
    JE SET_MODE_1
    CMP AL,'2'
    JE SET_MODE_2

    ; inválido
    MOV AH,9
    LEA DX, MSG_OPCAO
    INT 21h
    ESPERAR_TECLA
    JMP SELECIONAR_LOOP

SET_MODE_1:
    MOV MODO,1
    RET
SET_MODE_2:
    MOV MODO,2
    RET
SELECIONAR_MODO ENDP

; -------------------------
INICIALIZACAO PROC
    ; inicializa estado
    MOV JOGADOR,'1'
    MOV ATUAL,'X'
    MOV MOVES,0
    MOV DONE,0
    MOV DR,0

    ; reset tabuleiro para '1'..'9'
    MOV AL,'1'
    XOR SI,SI
    MOV CX,9
INILOP:
    MOV [TABULEIRO + SI], AL
    INC AL
    INC SI
    LOOP INILOP
    RET
INICIALIZACAO ENDP

; -------------------------
JOGO_LOOP PROC
    ; desenha pela primeira vez (limpa e mostra)
    LIMPAR_TELA
    CALL EXIBIR_TABULEIRO

MAIN_LOOP:
    ; se modo == 2 e jogador atual for '2', CPU joga
    MOV AL, MODO
    CMP AL,2
    JNE HUMANO_VEZ
    MOV AL, JOGADOR
    CMP AL,'2'
    JE CPU_VEZ

HUMANO_VEZ:
    MOV AH,9
    LEA DX, MSG_INSTRU
    INT 21h
    CALL INPUT
    JMP APOS_JOGADA

CPU_VEZ:
    CALL CPU_JOGADA
    JMP APOS_JOGADA

APOS_JOGADA:
    ; sempre limpar e redesenhar em local fixo para evitar deslocamento
    LIMPAR_TELA
    CALL EXIBIR_TABULEIRO

    ; checar vitória
    CALL IS_WIN
    CMP AL,1
    JE FIM_VITORIA

    ; checar empate
    MOV AL, MOVES
    CMP AL,9
    JL CONTINUAR_JOGO
    ; empate
    MOV DR,1
    MOV DONE,1
    JMP FIM_EMPATE

CONTINUAR_JOGO:
    CALL TROCA_JOGADOR
    JMP MAIN_LOOP

FIM_VITORIA:
    MOV DONE,1
    CALL MOSTRAR_VENCEDOR
    JMP PERGUNTA_REINICIAR

FIM_EMPATE:
    MOV AH,9
    LEA DX, MSG_EMPATE
    INT 21h
    JMP PERGUNTA_REINICIAR

PERGUNTA_REINICIAR:
    MOV AH,9
    LEA DX, TENT
    INT 21h
    CMP AL,'n'
    JE SAI
    CMP AL,'N'
    JE SAI
    CMP AL,'s'
    JE REINICIA
    CMP AL,'S'
    JE REINICIA

    MOV AH,9
    LEA DX, INER
    INT 21h
    ESPERAR_TECLA
    JMP PERGUNTA_REINICIAR

REINICIA:
    CALL INICIALIZACAO
    JMP JOGO_LOOP

SAI:
    RET
JOGO_LOOP ENDP

; -------------------------
INPUT PROC
INPUT_LOOP:
    ; validar '1'..'9'
    CMP AL,'1'
    JB INVALID_INPUT
    CMP AL,'9'
    JA INVALID_INPUT

    ; converter para índice (0..8)
    MOV BL, AL
    SUB BL,'1'        ; BL = 0..8
    XOR BH,BH
    MOV SI, OFFSET TABULEIRO
    ADD SI, BX
    MOV DL, [SI]
    ; se DL está entre '1' e '9' => livre
    CMP DL,'1'
    JB INVALID_OR_OCCUPIED
    CMP DL,'9'
    JA INVALID_OR_OCCUPIED

    ; ocupa com ATUAL
    MOV AL, ATUAL
    MOV [SI], AL
    INC MOVES
    RET

INVALID_OR_OCCUPIED:
    MOV DH, AL
    ;CALL POSICAO_VAZIA

    CMP AL,'0'
    JE INPUT
    RET

INPUT:
    MOV AH, 9
    LEA DX, MSG_POSICAO_INVALIDA
    INT 21h
    JMP INPUT
VALIDA_JOGADA ENDP

EXIBIR_TABULEIRO PROC
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 3
    MOV DL, 5
    INT 10h

    MOV DL, P1
    MOV AH, 2
    INT 21h

    MOV AH,9
    LEA DX, MSG_INVALID
    INT 21h
    ESPERAR_TECLA
    JMP INPUT_LOOP

INVALID_INPUT:
    MOV AH,9
    LEA DX, MSG_INVALID
    INT 21h
    ESPERAR_TECLA
    JMP INPUT_LOOP
INPUT ENDP

; -------------------------
EXIBIR_TABULEIRO PROC
    ; posiciona cursor (linha 3, col 10)
    MOV AH,02h
    MOV BH,0
    MOV DH,3
    MOV DL,10
    INT 10h

    ; Título (centraliza aproximação)
    MOV AH,9
    LEA DX, MSG_TITLE
    INT 21h
    PULAR_LINHA

    ; linha 1: 0 | 1 | 2
    MOV DL, [TABULEIRO + 0]
    MOV AH,2
    INT 21h
    MOV AH,2
    MOV DL,' '
    INT 21h
    MOV AH,2
    MOV DL,'|'
    INT 21h
    MOV AH,2
    MOV DL,' '
    INT 21h
    MOV DL, [TABULEIRO + 1]
    MOV AH,2
    INT 21h
    MOV AH,2
    MOV DL,' '
    INT 21h
    MOV AH,2
    MOV DL,'|'
    INT 21h
    MOV AH,2
    MOV DL,' '
    INT 21h
    MOV DL, [TABULEIRO + 2]
    MOV AH,2
    INT 21h

    PULAR_LINHA

    ; separador
    MOV AH,2
    MOV DL,'-'
    INT 21h
    MOV AH,2
    MOV DL,'-'
    INT 21h
    MOV AH,2
    MOV DL,'-'
    INT 21h
    PULAR_LINHA

    ; linha 2: 3 | 4 | 5
    MOV DL, [TABULEIRO + 3]
    MOV AH,2
    INT 21h
    MOV AH,2
    MOV DL,' '
    INT 21h
    MOV AH,2
    MOV DL,'|'
    INT 21h
    MOV AH,2
    MOV DL,' '
    INT 21h
    MOV DL, [TABULEIRO + 4]
    MOV AH,2
    INT 21h
    MOV AH,2
    MOV DL,' '
    INT 21h
    MOV AH,2
    MOV DL,'|'
    INT 21h
    MOV AH,2
    MOV DL,' '
    INT 21h
    MOV DL, [TABULEIRO + 5]
    MOV AH,2
    INT 21h

    PULAR_LINHA

    ; separador
    MOV AH,2
    MOV DL,'-'
    INT 21h
    MOV AH,2
    MOV DL,'-'
    INT 21h
    MOV AH,2
    MOV DL,'-'
    INT 21h
    PULAR_LINHA

    ; linha 3: 6 | 7 | 8
    MOV DL, [TABULEIRO + 6]
    MOV AH,2
    INT 21h
    MOV AH,2
    MOV DL,' '
    INT 21h
    MOV AH,2
    MOV DL,'|'
    INT 21h
    MOV AH,2
    MOV DL,' '
    INT 21h
    MOV DL, [TABULEIRO + 7]
    MOV AH,2
    INT 21h
    MOV AH,2
    MOV DL,' '
    INT 21h
    MOV AH,2
    MOV DL,'|'
    INT 21h
    MOV AH,2
    MOV DL,' '
    INT 21h
    MOV DL, [TABULEIRO + 8]
    MOV AH,2
    INT 21h

    PULAR_LINHA
    RET
EXIBIR_TABULEIRO ENDP

; -------------------------
; IS_WIN: varre COND_VIT e verifica se existe tripla igual (X ou O)
; Retorna AL=1 se vitória, AL=0 caso contrário
IS_WIN PROC
    PUSH SI
    PUSH DI
    PUSH BX

    MOV CX,8
    LEA DI, COND_VIT

CHECK_LOOP:
    ; índice A
    MOV BL, [DI]
    XOR BH,BH
    MOV SI, OFFSET TABULEIRO
    ADD SI, BX
    MOV AL, [SI]      ; valor A

    ; índice B
    MOV BL, [DI+1]
    XOR BH,BH
    MOV SI, OFFSET TABULEIRO
    ADD SI, BX
    CMP AL, [SI]
    JNE NEXT_PAT

    ; índice C
    MOV BL, [DI+2]
    XOR BH,BH
    MOV SI, OFFSET TABULEIRO
    ADD SI, BX
    CMP AL, [SI]
    JNE NEXT_PAT

    ; se iguais, verificar X ou O
    CMP AL,'X'
    JE ISWIN_TRUE
    CMP AL,'O'
    JE ISWIN_TRUE

NEXT_PAT:
    ADD DI,3
    LOOP CHECK_LOOP

    MOV AL,0
    POP BX
    POP DI
    POP SI
    RET

ISWIN_TRUE:
    MOV AL,1
    POP BX
    POP DI
    POP SI
    RET
IS_WIN ENDP

; -------------------------
MOSTRAR_VENCEDOR PROC
    ; JOGADOR indica quem fez a jogada vencedora (último a jogar)
    MOV AL, JOGADOR
    CMP AL,'1'
    JE V1
    ; se jogador != '1', pode ser '2' (humano ou CPU)
    MOV AL, MODO
    CMP AL,2
    JE V_CPU
    ; jogador 2 humano
    LEA DX, MSG_VIT2
    MOV AH,9
    INT 21h
    RET

V_CPU:
    LEA DX, MSG_VIT_CPU
    MOV AH,9
    INT 21h
    RET

V1:
    LEA DX, MSG_VIT1
    MOV AH,9
    INT 21h
    RET
MOSTRAR_VENCEDOR ENDP

; -------------------------
TROCA_JOGADOR PROC
    MOV AL, JOGADOR
    CMP AL,'1'
    JE SET_2
    MOV JOGADOR,'1'
    MOV ATUAL,'X'
    RET
SET_2:
    MOV JOGADOR,'2'
    MOV ATUAL,'O'
    RET
TROCA_JOGADOR ENDP

; -------------------------
; CPU_JOGADA: heurística média
CPU_JOGADA PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI

    ; CL = cpu char, CH = opponent char
    MOV AL, ATUAL
    MOV CL, AL
    ; define oponente em CH
    MOV CH, 'X'
    CMP AL,'X'
    JE OPP_IS_O
    MOV CH, 'X'
    ; se AL == 'X', CH = 'O'
OPP_IS_O:
    CMP AL,'X'
    JE SET_CH_O
    JMP CPU_CONT2
SET_CH_O:
    MOV CH,'O'
CPU_CONT2:

    ; 1) tentar ganhar: simula cada célula vazia
    XOR SI,SI
TRY_WIN:
    CMP SI,9
    JE TRY_BLOCK
    MOV BX, SI
    MOV DL, [TABULEIRO + BX]
    CMP DL,'1'
    JB NEXT_WIN_SIM
    CMP DL,'9'
    JA NEXT_WIN_SIM
    ; simula CPU
    MOV [TABULEIRO + BX], CL
    CALL IS_WIN
    CMP AL,1
    JE CPU_WIN_PLACED
    ; restaura
    MOV [TABULEIRO + BX], DL
NEXT_WIN_SIM:
    INC SI
    JMP TRY_WIN

CPU_WIN_PLACED:
    INC MOVES
    JMP CPU_DONE

    ; 2) bloquear: simula jogada do oponente
TRY_BLOCK:
    XOR SI,SI
TRY_BLOCK_LOOP:
    CMP SI,9
    JE TRY_CENTER
    MOV BX, SI
    MOV DL, [TABULEIRO + BX]
    CMP DL,'1'
    JB NEXT_BLOCK_SIM
    CMP DL,'9'
    JA NEXT_BLOCK_SIM
    MOV [TABULEIRO + BX], CH
    CALL IS_WIN
    CMP AL,1
    JE CPU_DO_BLOCK
    MOV [TABULEIRO + BX], DL
NEXT_BLOCK_SIM:
    INC SI
    JMP TRY_BLOCK_LOOP

CPU_DO_BLOCK:
    MOV [TABULEIRO + BX], CL
    INC MOVES
    JMP CPU_DONE

    ; 3) centro
TRY_CENTER:
    MOV AL, [TABULEIRO + 4]
    CMP AL,'1'
    JB TRY_CORNERS
    CMP AL,'9'
    JA TRY_CORNERS
    MOV [TABULEIRO + 4], CL
    INC MOVES
    JMP CPU_DONE

    ; 4) cantos: 0,2,6,8
TRY_CORNERS:
    MOV AL, [TABULEIRO + 0]
    CMP AL,'1'
    JB C2
    CMP AL,'9'
    JA C2
    MOV [TABULEIRO + 0], CL
    INC MOVES
    JMP CPU_DONE
C2:
    MOV AL, [TABULEIRO + 2]
    CMP AL,'1'
    JB C6
    CMP AL,'9'
    JA C6
    MOV [TABULEIRO + 2], CL
    INC MOVES
    JMP CPU_DONE
C6:
    MOV AL, [TABULEIRO + 6]
    CMP AL,'1'
    JB C8
    CMP AL,'9'
    JA C8
    MOV [TABULEIRO + 6], CL
    INC MOVES
    JMP CPU_DONE
C8:
    MOV AL, [TABULEIRO + 8]
    CMP AL,'1'
    JB TRY_SIDES
    CMP AL,'9'
    JA TRY_SIDES
    MOV [TABULEIRO + 8], CL
    INC MOVES
    JMP CPU_DONE

    ; 5) lados: 1,3,5,7
TRY_SIDES:
    MOV AL, [TABULEIRO + 1]
    CMP AL,'1'
    JB S3
    CMP AL,'9'
    JA S3
    MOV [TABULEIRO + 1], CL
    INC MOVES
    JMP CPU_DONE
S3:
    MOV AL, [TABULEIRO + 3]
    CMP AL,'1'
    JB S5
    CMP AL,'9'
    JA S5
    MOV [TABULEIRO + 3], CL
    INC MOVES
    JMP CPU_DONE
S5:
    MOV AL, [TABULEIRO + 5]
    CMP AL,'1'
    JB S7
    CMP AL,'9'
    JA S7
    MOV [TABULEIRO + 5], CL
    INC MOVES
    JMP CPU_DONE
S7:
    MOV AL, [TABULEIRO + 7]
    CMP AL,'1'
    JB CPU_DONE
    CMP AL,'9'
    JA CPU_DONE
    MOV [TABULEIRO + 7], CL
    INC MOVES
    JMP CPU_DONE

CPU_DONE:
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
CPU_JOGADA ENDP

; -------------------------
END MAIN
