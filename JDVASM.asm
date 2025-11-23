TITLE Jogo da Velha - Em Assembly x86
.MODEL SMALL
.STACK 500h
INCLUDE macros.INC

.DATA
;------------------Constantes------------------
NIVEL DB 3  ; 1-Facil, 2-Medio, 3-Dificil

;------------------Tabuleiro 3x3 (valores ASCII '1'..'9')------------------
TABULEIRO    DB '1', '2', '3', '4', '5', '6', '7', '8', '9'

;------------------Condições de vitória (8 padrões * 3 índices)------------------
COND_VIT     DB 0,1,2,  3,4,5,  6,7,8,  0,3,6,  1,4,7,  2,5,8,  0,4,8,  2,4,6

;------------------Mensagens------------------
MSG_TITLE    DB 'JOGO DA VELHA (ASCII) $'
MSG_REGRA    DB 'Regras do Jogo da Velha$',13,10,'$'
MSG_ESCOLHA  DB 'Exitem 2 modos: 1-Jogador vs Jogador, 2-Jogador vs Computador$'
MSG_INFO_DIFICULDADE DB '- No modo contra a CPU, ha tres niveis de dificuldade: Facil, Medio e Dificil. $'
MSG_DIFICULDADE DB 'Escolha dificuldade do Computador: 1-Facil, 2-Medio, 3-Dificil$'
REGRA1       DB '1. Jogadores revezarao turnos.$'
REGRA2       DB '2. Jogador 1 (X) inicia.$'
REGRA2_CPU   DB '2. Jogador (X) inicia, depois computador (O).$'
REGRA3       DB '3. Alinhe tres simbolos horizontal, vertical ou diagonal.$'
REGRA4       DB '4. Empate se todas posicoes preenchidas.$'
REGRA5       DB '5. Boa sorte!$'

MODEMSG      DB 'Escolha modo: 1 - 2 jogadores, 2 - vs COMPUTADOR: $'
MSG_INSTRU   DB 'Digite a posicao (1-9) para colocar X/O no tabuleiro:$'
MSG_INVALIDA  DB 13,10,'Posicao invalida ou ocupada! Pressione qualquer tecla...$'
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
    MOV AL, MODO
    CMP AL,2
    JNE SKIP_DIFICULDADE
    CALL SELECIONAR_DIFICULDADES

SKIP_DIFICULDADE:
    CALL INICIALIZACAO
    CALL JOGO_LOOP

    MOV AH,4Ch
    INT 21h
MAIN ENDP

; -------------------------
EXIBIR_REGRAS PROC
    LIMPAR_TELA
    ; titulo
    MOV AH, 9
    LEA DX, MSG_TITLE
    INT 21h
    PULAR_LINHA

    MOV AH, 9
    LEA DX, MSG_REGRA
    INT 21h
    PULAR_LINHA

    MOV AH, 9
    LEA DX, MSG_ESCOLHA
    INT 21h
    PULAR_LINHA

    MOV AH, 9
    LEA DX, MSG_INFO_DIFICULDADE
    INT 21h
    PULAR_LINHA

    MOV AH, 9
    LEA DX, REGRA1
    INT 21h
    PULAR_LINHA

    MOV AH, 9
    LEA DX, REGRA2
    INT 21h
    PULAR_LINHA

    MOV AH, 9
    LEA DX, REGRA2_CPU
    INT 21h
    PULAR_LINHA

    MOV AH, 9
    LEA DX, REGRA3
    INT 21h
    PULAR_LINHA

    MOV AH, 9
    LEA DX, REGRA4
    INT 21h
    PULAR_LINHA

    MOV AH, 9
    LEA DX, REGRA5
    INT 21h

    ESPERAR_TECLA

    RET
EXIBIR_REGRAS ENDP

; -------------------------
SELECIONAR_MODO PROC
    LIMPAR_TELA
    MOV AH, 9
    LEA DX, MODEMSG
    INT 21h

SELECIONAR_LOOP:
    CMP AL,'1'
    TECLA
    CMP AL, '1'
    JE SET_MODE_1
    CMP AL, '2'
    JE SET_MODE_2

    ; inválido
    MOV AH, 9
    LEA DX, MSG_OPCAO
    INT 21h
    ESPERAR_TECLA
    JMP SELECIONAR_LOOP

SET_MODE_1:
    MOV MODO, 1
    RET

SET_MODE_2:
    MOV MODO, 2
    RET
SELECIONAR_MODO ENDP

SELECIONAR_DIFICULDADES PROC
    ; limpa tela e mostra a mensagem de dificuldade
    LIMPAR_TELA
    MOV AH, 9
    LEA DX, MSG_DIFICULDADE
    INT 21h
    PULAR_LINHA

DIF_LOOP:
    TECLA
    CMP AL, '1'
    JE SET_FACIL
    CMP AL, '2'
    JE SET_MEDIO
    CMP AL, '3'
    JE SET_DIFICIL

    ; opção inválida -> mostra aviso e pede novamente
    MOV AH, 9
    LEA DX, MSG_OPCAO
    INT 21h
    ESPERAR_TECLA
    JMP SELECIONAR_DIFICULDADES

SET_FACIL:
    MOV NIVEL, 1
    RET

SET_MEDIO:
    MOV NIVEL, 2
    RET

SET_DIFICIL:
    MOV NIVEL, 3
    RET
SELECIONAR_DIFICULDADES ENDP


; -------------------------
INICIALIZACAO PROC
    ; inicializa estado
    MOV JOGADOR, '1'
    MOV ATUAL, 'X'
    MOV MOVES, 0
    MOV DONE, 0
    MOV DR, 0

    ; reset tabuleiro para '1'..'9'
    MOV AL, '1'
    XOR SI, SI
    MOV CX, 9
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
    CMP AL, 2
    JNE JOGADOR1_VEZ
    MOV AL, JOGADOR
    CMP AL, '2'
    JE CPU_VEZ

JOGADOR1_VEZ:
    MOV AH, 9
    LEA DX, MSG_INSTRU
    INT 21h
    CALL INPUT
    JMP APOS_JOGADA

CPU_VEZ:
    CALL CPU_JOGADA
    JMP APOS_JOGADA

APOS_JOGADA:
    ; redesenha sempre após qualquer jogada (humano ou CPU)
    LIMPAR_TELA
    CALL EXIBIR_TABULEIRO

CONTINUA_APOS_DESENHO:
    ; checar vitória
    CALL IS_WIN
    CMP AL, 1
    JE FIM_VITORIA

    ; checar empate
    MOV AL, MOVES
    CMP AL, 9
    JL CONTINUAR_JOGO
    ; empate
    MOV DR, 1
    MOV DONE, 1
    JMP FIM_EMPATE

CONTINUAR_JOGO:
    CALL TROCA_JOGADOR
    JMP MAIN_LOOP

FIM_VITORIA:
    MOV DONE, 1
    CALL MOSTRAR_VENCEDOR
    JMP PERGUNTA_REINICIAR

FIM_EMPATE:
    MOV AH, 9
    LEA DX, MSG_EMPATE
    INT 21h
    JMP PERGUNTA_REINICIAR

PERGUNTA_REINICIAR:
    MOV AH, 9
    LEA DX, TENT
    INT 21h
    TECLA
    CMP AL, 'n'
    JE SAI
    CMP AL, 'N'
    JE SAI
    CMP AL, 's'
    JE REINICIA
    CMP AL, 'S'
    JE REINICIA

    MOV AH, 9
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
    TECLA
    ; validar '1'..'9'
    CMP AL, '1'
    JB INPUT_INVALIDO
    CMP AL, '9'
    JA INPUT_INVALIDO

    ; converter para índice (0..8)
    MOV BL, AL
    SUB BL, '1'        ; BL = 0..8
    XOR BH, BH
    MOV SI, OFFSET TABULEIRO
    ADD SI, BX
    MOV DL, [SI]
    ; se DL está entre '1' e '9' => livre
    CMP DL,'1'
    JB INVALID_OR_OCCUPIED
    CMP DL, '9'
    JA INVALID_OR_OCCUPIED

    ; ocupa com ATUAL
    MOV AL, ATUAL
    MOV [SI], AL
    INC MOVES
    RET

INVALID_OR_OCCUPIED:
    MOV AH, 9
    LEA DX, MSG_INVALIDA
    INT 21h
    TECLA
    JMP INPUT_LOOP

INPUT_INVALIDO:
    MOV AH, 9
    LEA DX, MSG_INVALIDA
    INT 21h
    TECLA
    JMP INPUT_LOOP

INPUT ENDP

; -------------------------
EXIBIR_TABULEIRO PROC
    ; posiciona cursor (linha 3, col 10)
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 3
    MOV DL, 10
    INT 10h

    ; Título (centraliza aproximação)
    MOV AH, 9
    LEA DX, MSG_TITLE
    INT 21h
    PULAR_LINHA

    ; linha 1: 0 | 1 | 2
    MOV DL, [TABULEIRO + 0]
    MOV AH, 2
    INT 21h

    MOV DL, ' '
    MOV AH, 2
    INT 21h
    MOV DL, '|'
    MOV AH, 2
    INT 21h
    MOV DL, ' '
    MOV AH, 2
    INT 21h

    MOV DL, [TABULEIRO + 1]
    MOV AH, 2
    INT 21h
    MOV DL, ' '
    MOV AH, 2
    INT 21h
    MOV DL, '|'
    MOV AH, 2
    INT 21h
    MOV DL, ' '
    MOV AH, 2
    INT 21h
    MOV DL, [TABULEIRO + 2]
    MOV AH, 2
    INT 21h


    PULAR_LINHA

    ; separador
    MOV AH, 2
    MOV DL, '-'
    INT 21h
    MOV AH, 2
    MOV DL, '-'
    INT 21h
    MOV AH, 2
    MOV DL, '-'
    INT 21h
    PULAR_LINHA

    ; linha 2: 3 | 4 | 5
    MOV DL, [TABULEIRO + 3]
    MOV AH, 2
    INT 21h
    MOV AH, 2
    MOV DL, ' '
    INT 21h
    MOV AH, 2
    MOV DL, '|'
    INT 21h
    MOV AH, 2
    MOV DL, ' '
    INT 21h
    MOV DL, [TABULEIRO + 4]
    MOV AH, 2
    INT 21h
    MOV AH, 2
    MOV DL, ' '
    INT 21h
    MOV AH, 2
    MOV DL, '|'
    INT 21h
    MOV AH, 2
    MOV DL, ' '
    INT 21h
    MOV DL, [TABULEIRO + 5]
    MOV AH, 2
    INT 21h

    PULAR_LINHA

    ; separador
    MOV AH, 2
    MOV DL, '-'
    INT 21h
    MOV AH, 2
    MOV DL, '-'
    INT 21h
    MOV AH, 2
    MOV DL, '-'
    INT 21h
    PULAR_LINHA

    ; linha 3: 6 | 7 | 8
    MOV DL, [TABULEIRO + 6]
    MOV AH, 2
    INT 21h
    MOV AH, 2
    MOV DL, ' '
    INT 21h
    MOV AH, 2
    MOV DL, '|'
    INT 21h
    MOV AH, 2
    MOV DL, ' '
    INT 21h
    MOV DL, [TABULEIRO + 7]
    MOV AH, 2
    INT 21h
    MOV AH, 2
    MOV DL,' '
    INT 21h
    MOV AH, 2
    MOV DL, '|'
    INT 21h
    MOV AH, 2
    MOV DL, ' '
    INT 21h
    MOV DL, [TABULEIRO + 8]
    MOV AH, 2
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

    MOV CX, 8
    LEA DI, COND_VIT

CHECK_LOOP:
    ; índice A
    MOV BL, [DI]
    XOR BH, BH
    MOV SI, OFFSET TABULEIRO
    ADD SI, BX
    MOV AL, [SI]      ; valor A

    ; índice B
    MOV BL, [DI + 1]
    XOR BH, BH
    MOV SI, OFFSET TABULEIRO
    ADD SI, BX
    CMP AL, [SI]
    JNE NEXT_PAT

    ; índice C
    MOV BL, [DI + 2]
    XOR BH, BH
    MOV SI, OFFSET TABULEIRO
    ADD SI, BX
    CMP AL, [SI]
    JNE NEXT_PAT

    ; se iguais, verificar X ou O
    CMP AL, 'X'
    JE ISWIN_TRUE
    CMP AL, 'O'
    JE ISWIN_TRUE
    JMP NEXT_PAT_CLEAN

NEXT_PAT:
    MOV AL, 0 
    ADD DI, 3
    LOOP CHECK_LOOP

    MOV AL, 0
    POP BX
    POP DI
    POP SI
    RET

NEXT_PAT_CLEAN:
    MOV AL, 0
    JMP NEXT_PAT

ISWIN_TRUE:
    MOV AL, 1
    POP BX
    POP DI
    POP SI
    RET
IS_WIN ENDP

; -------------------------
MOSTRAR_VENCEDOR PROC
    ; JOGADOR indica quem fez a jogada vencedora (último a jogar)
    MOV AL, JOGADOR
    CMP AL, '1'
    JE V1
    ; se jogador != '1', pode ser '2' (humano ou CPU)
    MOV AL, MODO
    CMP AL, 2
    JE V_CPU
    ; jogador 2 humano
    LEA DX, MSG_VIT2
    MOV AH, 9
    INT 21h
    RET

V_CPU:
    LEA DX, MSG_VIT_CPU
    MOV AH, 9
    INT 21h
    RET

V1:
    LEA DX, MSG_VIT1
    MOV AH, 9
    INT 21h
    RET
MOSTRAR_VENCEDOR ENDP

; -------------------------
TROCA_JOGADOR PROC
    MOV AL, JOGADOR
    CMP AL,'1'
    JE SET_2
    MOV JOGADOR, '1'
    MOV ATUAL, 'X'
    RET

SET_2:
    MOV JOGADOR, '2'
    MOV ATUAL, 'O'
    RET
TROCA_JOGADOR ENDP

; -------------------------

CPU_JOGADA PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI

    ;-------------------------------------------------------
    ; Define símbolos
    ; CL = CPU (O)
    ; CH = Jogador (X)
    ;-------------------------------------------------------
    MOV AL, ATUAL
    MOV CL, AL       ; CPU joga com ATUAL
    CMP CL, 'X'
    JE SET_HUMANO_O
    MOV CH, 'X'
    JMP NIVEL_SELECT

SET_HUMANO_O:
    MOV CH, 'O'

;-------------------------------------------------------
; Seleção do nível
;-------------------------------------------------------
NIVEL_SELECT:
    MOV AL, NIVEL
    CMP AL, 1
    JE NIVEL_FACIL
    CMP AL, 2
    JE NIVEL_MEDIO
    JMP NIVEL_DIFICIL


;=======================================================
;===================      FÁCIL      ===================
;=======================================================
NIVEL_FACIL:
    XOR SI, SI
FAC_LOOP:
    CMP SI, 9
    JNE FAC_CONTINUE
    JMP CPU_FAIL

FAC_CONTINUE:
    MOV DL,[TABULEIRO + SI]
    CMP DL, '1'
    JB FAC_NEXT
    CMP DL, '9'
    JA FAC_NEXT

    MOV [TABULEIRO + SI], CL
    INC MOVES
    JMP CPU_DONE

FAC_NEXT:
    INC SI
    JMP FAC_LOOP


;=======================================================
;===================      MÉDIO      ===================
;=======================================================
NIVEL_MEDIO:
    ; bloquear apenas
    XOR SI, SI
MED_LOOP:
    CMP SI, 9
    JE NIVEL_FACIL

    MOV DL, [TABULEIRO + SI]
    CMP DL, '1'
    JB MED_NEXT
    CMP DL, '9'
    JA MED_NEXT

    MOV [TABULEIRO + SI], CH
    CALL IS_WIN
    CMP AL, 1
    JE BLOQUEIA

    MOV [TABULEIRO + SI], DL
    JMP MED_NEXT

BLOQUEIA:
    MOV [TABULEIRO + SI], CL
    INC MOVES
    JMP CPU_DONE

MED_NEXT:
    MOV [TABULEIRO + SI], DL
    INC SI
    JMP MED_LOOP


;=======================================================
;===================     DIFÍCIL      ===================
;=======================================================
NIVEL_DIFICIL:

;=======================================================
; 1) TENTAR VENCER
;=======================================================
    XOR SI, SI
TRY_WIN:
    CMP SI,9
    JE TRY_BLOCK

    MOV DL, [TABULEIRO + SI]
    CMP DL, '1'
    JB WIN_NEXT
    CMP DL, '9'
    JA WIN_NEXT

    MOV [TABULEIRO + SI], CL
    CALL IS_WIN
    CMP AL, 1
    JE WIN_DO

    MOV [TABULEIRO + SI], DL
WIN_NEXT:
    INC SI
    JMP TRY_WIN

WIN_DO:
    INC MOVES
    JMP CPU_DONE


;=======================================================
; 2) BLOQUEAR
;=======================================================
TRY_BLOCK:
    XOR SI, SI
TRY_BLOCK2:
    CMP SI, 9
    JE TRY_CENTER

    MOV DL,[TABULEIRO + SI]
    CMP DL, '1'
    JB BLOCK_NEXT
    CMP DL, '9'
    JA BLOCK_NEXT

    MOV [TABULEIRO + SI], CH
    CALL IS_WIN
    CMP AL, 1
    JE BLOCK_DO

    MOV [TABULEIRO + SI], DL
BLOCK_NEXT:
    INC SI
    JMP TRY_BLOCK2

BLOCK_DO:
    MOV [TABULEIRO+SI],CL
    INC MOVES
    JMP CPU_DONE


;=======================================================
; 3) PEGAR CENTRO
;=======================================================
TRY_CENTER:
    MOV DL, [TABULEIRO + 4]
    CMP DL, '1'
    JB TRY_OPP_CORNER
    CMP DL, '9'
    JA TRY_OPP_CORNER
    MOV [TABULEIRO + 4], CL
    INC MOVES
    JMP CPU_DONE


;=======================================================
; 4) CANTO OPOSTO 
;=======================================================
TRY_OPP_CORNER:

    ; humano no 0 -> pegar 8
    CMP [TABULEIRO + 0], CH
    JNE C2CHK
    MOV DL, [TABULEIRO + 8]
    CMP DL, '1'
    JB C2CHK
    CMP DL, '9'
    JA C2CHK
    MOV SI, 8
    MOV [TABULEIRO+SI],CL
    INC MOVES
    JMP CPU_DONE

C2CHK:
    CMP [TABULEIRO + 2], CH
    JNE C6CHK
    MOV DL, [TABULEIRO + 6]
    CMP DL, '1'
    JB C6CHK
    CMP DL, '9'
    JA C6CHK
    MOV SI, 6
    MOV [TABULEIRO + SI], CL
    INC MOVES
    JMP CPU_DONE

C6CHK:
    CMP [TABULEIRO + 6], CH
    JNE C8CHK
    MOV DL, [TABULEIRO + 2]
    CMP DL, '1'
    JB C8CHK
    CMP DL, '9'
    JA C8CHK
    MOV SI, 2
    MOV [TABULEIRO + SI], CL
    INC MOVES
    JMP CPU_DONE

C8CHK:
    CMP [TABULEIRO + 8], CH
    JNE TRY_CORNERS
    MOV DL,[TABULEIRO + 0]
    CMP DL, '1'
    JB TRY_CORNERS
    CMP DL, '9'
    JA TRY_CORNERS
    MOV SI, 0
    MOV [TABULEIRO + SI], CL
    INC MOVES
    JMP CPU_DONE


;=======================================================
; 5) CANTOS LIVRES
;=======================================================
TRY_CORNERS:
    MOV SI,0
TRY_CORNER_LOOP:
    CMP SI,9
    JE TRY_SIDES

    MOV DL, [TABULEIRO + SI]

    ; SI = 0,2,6,8
    CMP SI, 0
    JE IS_CORNER
    CMP SI, 2
    JE IS_CORNER
    CMP SI, 6
    JE IS_CORNER
    CMP SI, 8
    JE IS_CORNER
    JMP CORNER_NEXT

IS_CORNER:
    CMP DL, '1'
    JB CORNER_NEXT
    CMP DL, '9'
    JA CORNER_NEXT

    MOV [TABULEIRO + SI], CL
    INC MOVES
    JMP CPU_DONE

CORNER_NEXT:
    INC SI
    JMP TRY_CORNER_LOOP


;=======================================================
; 6) LADOS LIVRES
;=======================================================
TRY_SIDES:
    MOV SI, 1
TRY_SIDE_LOOP:
    CMP SI, 9
    JE CPU_FAIL

    MOV DL,[TABULEIRO + SI]
    CMP DL, '1'
    JB SIDE_NEXT
    CMP DL, '9'
    JA SIDE_NEXT

    MOV [TABULEIRO + SI], CL
    INC MOVES
    JMP CPU_DONE

SIDE_NEXT:
    INC SI
    JMP TRY_SIDE_LOOP


;=======================================================
; Falhou 
;=======================================================
CPU_FAIL:
    JMP CPU_DONE


;=======================================================
; FINALIZA
;=======================================================
CPU_DONE:

    ; Verifica se CPU já escreveu seu simbolo CL no tabuleiro
    XOR SI, SI         
    MOV BX, 0           
CHECK_MOVE_MADE:
    CMP SI, 9
    JE NAO_FOUND_MOVE
    MOV DL, [TABULEIRO + SI]
    CMP DL, CL
    JE MOVE_FOUND
    INC SI
    JMP CHECK_MOVE_MADE

MOVE_FOUND:
    MOV BX, 1        
   
    JMP FINALIZE_CPU

NAO_FOUND_MOVE:

    XOR SI, SI
FIND_FREE:
    CMP SI, 9
    JE FINALIZE_CPU   
    MOV DL, [TABULEIRO + SI]
    CMP DL, '1'
    JB NEXT_FREE
    CMP DL, '9'
    JA NEXT_FREE

    MOV [TABULEIRO + SI], CL
    INC MOVES
    JMP FINALIZE_CPU
NEXT_FREE:
    INC SI
    JMP FIND_FREE

FINALIZE_CPU:

    MOV JOGADOR, '2'
    MOV ATUAL, CL

    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET


CPU_JOGADA ENDP

END MAIN