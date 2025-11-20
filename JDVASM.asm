title Jogo da Velha - Em Assembly x86
.MODEL SMALL
.STACK 500h
include macros.inc
.DATA 
;---------------------Tabuleiro---------------------
    TABULEIRO DB '1', '2', '3', '4', '5', '6', '7', '8', '9'

;------------------------Condições de vitória------------------------
    COND_VIT DB 0,1,2,  3,4,5,  6,7,8,  0,3,6,  1,4,7,  2,5,8,  0,4,8,  2,4,6

;---------------Regras do Jogo da Velha---------------
    MSG_REGRA DB 'Regras do Jogo da Velha$'
    MSG_ESCOLHA_MOD DB 'Exitem 2 modos de jogo (1  - Jogador1 vs Jogador2, 2  - Jogador vs Computador): $'
    REGRA1 DB '1. Jogadores revezarao turnos. $'
    REGRA2 DB '2. Jogador 1 (X) ira primeiro, seguido pelo jogador 2 (O). $'
    REGRA2_COMPUTADOR DB '2. Jogador (X) ira primeiro, seguido pelo computador (O). $'
    REGRA3 DB '3. O objetivo eh alinhar tres de seus simbolos horizontalmente, verticalmente ou diagonalmente. $'
    REGRA4 DB '4. O jogo termina quando um jogador vence ou todas as posicoes estao preenchidas, resultando em empate. $'
    REGRA5 DB '5. Boa Sorte! $'

;---------------Mensagens do Jogo da Velha---------------
    MODEMSG DB 'Escolha modo: 1 - 2 jogadores, 2 - vs COMPUTADOR: $'
    MSG_INSTRUCOES DB 'Digite a posicao para colocar O e X no tabuleiro:$'
    MSG_POSICAO_INVALIDA DB 'Posicao invalida! Tente novamente.$'

;-----------------------Fim----------------------
    MSG_VITORIA_JOGADOR1 DB 'Jogador 1 (X) venceu!$' 
    MSG_VITORIA_JOGADOR2 DB 'Jogador 2 (O) venceu!$' 
    MSG_VITORIA_COMPUTADOR DB 'Computador (O) venceu!$'
    MSG_EMPATE DB 'Empate! Ninguem venceu.$'

;---------------Verifica as Flags para ver o resultado de jogo---------------
    JOGADOR DB '1'  ; '1' = Jogador, '2' = Jogador / CPU
    ATUAL DB 'X'    ; 'X' ou 'O'
    MOVES DB 0      ; Contador de jogadas
    DONE DB 0       ; 0 = jogo em curso, 1 = terminou
    DR DB 0         ; 0 = não empate, 1 = empate
    MODO DB 1       ; 1 = 2 Jogadores, 2 = Vs CPU

;-------------TENTE NOVAMENTE---------------
    TENT DB 'Jogar novamente? (s/n): $'
    INER DB 32, 32, 32, 'Input errado! Pressione qualquer tecla... $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX


    LIMPAR_TELA
    CALL EXIBIR_REGRAS
    CALL SELECIONAR_MODO
    CALL INICIALIZACAO
    CALL JOGO_LOOP

    MOV AH, 4CH
    INT 21H
MAIN ENDP

EXIBIR_REGRAS PROC
;Procedimento para exibir as regras do jogo 
;entrada: nenhuma
;saida: nenhuma
    MOV AH, 02H
    MOV BH, 0
    MOV DH, 6
    MOV DL, 7
    INT 10H

    MOV AH, 9
    LEA DX, MSG_REGRA
    INT 21h
    PULAR_LINHA

    MOV AH, 9
    LEA DX, MSG_ESCOLHA_MOD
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
    LEA DX, REGRA2_COMPUTADOR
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

SELECIONAR_MODO PROC
    LIMPAR_TELA
    MOV AH, 9
    LEA DX, MODEMSG
    INT 21h

MODO:
    CALL GET_KEY_INPUT
    CMP AL, '1'
    JE MODO_1
    CMP AL, '2'
    JE MODO_2
    JMP MODO

MODO_1:
    MOV MODO, 1
    RET

MODO_2:
    MOV MODO, 2
    RET

SELECIONAR_MODO ENDP

INICIALIZACAO PROC
; Inicializa variáveis e a matriz
    MOV JOGADOR, '1'    ; Jogador 1 inicia o jogo
    MOV ATUAL, 'X'
    MOV MOVES, 0
    MOV DONE, 0
    MOV DR, 0

; Resetar o tabuleiro para '1'..'9'
    MOV AL, '1'
    MOV SI, 0
    MOV CX, 9

INITLOOP:
    MOV [TABULEIRO + SI], SI
    INC AL
    INC SI
    LOOP INITLOOP
    RET

INICIALIZACAO ENDP

JOGO_LOOP PROC
COMECA_JOGO:
    LIMPAR_TELA
    ;CALL EXIBIR_TABULEIRO

JOGO:
    MOV AL, MODO
    CMP AL, 2
    JNE JOGADOR2_VEZ
    MOV AL, JOGADOR
    CMP AL, '2'
    JE CPU_VEZ

JOGADOR2_VEZ:
    MOV AH, 9
    LEA DX, MSG_INSTRUCOES
    INT 21h

<<<<<<< HEAD
    CALL INPUT
    JMP APOS_JOGADA

CPU_VEZ:
    CALL CPU_JOGADA
    JMP APOS_JOGADA

APOS_JOGADA:
    LIMPAR_TELA
    CALL EXIBIR_TABULEIRO
    CALL COND_VITO
=======
    CALL VALIDA_JOGADA
    LIMPAR_TELA
    ;CALL EXIBIR_TABULEIRO
    ;CALL VENCER_COND
    
    ;CMP FIM, 49
    JE FIM_JOGO
>>>>>>> 0a96711621aeab28138b88959a7a7ca4a51f49ef

    MOV AL, DONE
    CMP AL, 1
    JE FIM_JOGO_CHECK

    MOV AL, MOVES 
    CMP AL, 9
    JL PROX_TURNO

    MOV DR, 1
    MOV DONE, 1
    JMP FIM_JOGO_CHECK

PROX_TURNO:
    CALL TROCA_JOGADOR
    JMP JOGO

FIM_JOGO_CHECK:
    MOV AL, DR
    CMP AL, 1
    JE EXIBI_EMPATE

    MOV AH, 9
<<<<<<< HEAD
    LEA DX, MSG_VITORIA_JOGADOR1
=======
    LEA DX, MSG_EMPATE
    INT 21h

    ;JMP DENOVO

MOSTRAR_VENCEDOR:
    MOV AH, 9
    LEA DX, MSG_VITORIA_JOGADOR1
    INT 21h

    MOV AH,9
    LEA DX, MSG_VITORIA_JOGADOR2
    INT 21h

    MOV AH, 9
    LEA DX, MSG_VITORIA_COMPUTADOR
    INT 21h

TROCA_JOGADOR:
    MOV AH, 9
    LEA DX, TENT
    INT 21h

    ;TECLA

    CMP AL, 'n'
    JE SAI_JOGO

    CMP AL, 'N'
    JE SAI_JOGO

    CMP AL, 's'
    JE REINICIA

    CMP AL, 'S'
    JE REINICIA

    ;JMP DENOVO

REINICIA:
    CALL INICIALIZACAO
    CALL JOGO_LOOP

SAI_JOGO:
    RET
JOGO_LOOP ENDP

VALIDA_JOGADA PROC
    MOV AH, 1
    INT 21h

    MOV AH, 0
    MOV DH, 32
    CMP AL, '1'
   ; JB INPUT
    CMP AL, '9'
    ;JA INPUT

    MOV DH, AL
    ;CALL POSICAO_VAZIA

    CMP AL,'0'
    JE INPUT_PROC
    RET

INPUT_PROC:
    MOV AH, 9
    LEA DX, MSG_POSICAO_INVALIDA
    INT 21h
   ; JMP INPUT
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
    LEA DX, N1
    INT 21h

    MOV DL, P2
    MOV AH, 2
    INT 21h

    MOV AH, 9
    LEA DX, N1
    INT 21h

    MOV DL, P3
    MOV AH, 2
    INT 21h

    MOV AH, 02h
    MOV BH, 0
    MOV DH, 4
    MOV DL, 5
    INT 21h

    MOV AH, 9
    LEA DX, L2
    INT 21h

    MOV AH, 02h
    MOV BH, 0
    MOV DH, 5
    MOV DL, 5
    INT 10h

    MOV DL, P4
    MOV AH, 2
    INT 21h

    MOV AH, 9
    LEA DX, N1
    INT 21h

    MOV DL, P5
    MOV AH, 2
    INT 21h

    MOV AH, 9
    LEA DX, N1
    INT 21h

EXIBIR_TABULEIRO ENDP 
END MAIN
>>>>>>> 0a96711621aeab28138b88959a7a7ca4a51f49ef
