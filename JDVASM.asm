title Jogo da Velha - Em Assembly x86
.MODEL SMALL
.STACK 100h
include macros.inc
.DATA 
;---------------Regras do Jogo da Velha---------------
    MSG_REGRA DB 'Regras do Jogo da Velha$'
    MSG_ESCOLHA_MOD DB 'Escolha o modo de jogo (0  - Jogador1 vs Jogador2, 1  - Jogador vs Computador): $'
    REGRA1 DB '1. Jogadores revezarao turnos. $'
    REGRA2 DB '2. Jogador 1 (X) ira primeiro, seguido pelo jogador 2 (O). $'
    REGRA2_COMPUTADOR DB '2. Jogador (X) ira primeiro, seguido pelo computador (O). $'
    REGRA3 DB '3. O objetivo eh alinhar tres de seus simbolos horizontalmente, verticalmente ou diagonalmente. $'
    REGRA4 DB '4. O jogo termina quando um jogador vence ou todas as posicoes estao preenchidas, resultando em empate. $'
    REGRA5 DB '5. Boa Sorte! $'

;---------------Mensagens do Jogo da Velha---------------
    MSG_INSTRUCOES DB 'Digite a posicao que para colocar O e X no tabuleiro:$'
    MSG_VEZ_JOGADOR1 DB 'Vez do Jogador 1 (X): $'
    MSG_VEZ_JOGADOR2 DB 'Vez do Jogador 2 (O): $'
    MSG_VEZ_COMP DB 'Vez do Computador (O): $'
    MSG_POSICAO_INVALIDA DB 'Posicao invalida! Tente novamente.$'

;-----------------------Fim----------------------
    MSG_VITORIA_JOGADOR1 DB 'Jogador 1 (X) venceu!$' 
    MSG_VITORIA_JOGADOR2 DB 'Jogador 2 (O) venceu!$' 
    MSG_VITORIA_COMPUTADOR DB 'Computador (O) venceu!$'
    MSG_EMPATE DB 'Empate! Ninguem venceu.$'
    MSG_TENTEDENOVO DB 'Digite 0 ou 1:$'

;----------------Modo de Jogo------------------
    MODO_JOGO DB 0 ; Variável para armazenar o modo de jogo - 0 = JvJ, 1 = JvC

;---------------Linhas da Tabela---------------
    L1 DB '   |   |   $'
    L2 DB '-----------$'
    N1 DB ' | $'
    
;----------------PosiÇões do Tabuleiro----------------
    P1 DB '1$'
    P2 DB '2$'
    P3 DB '3$'
    P4 DB '4$'
    P5 DB '5$'
    P6 DB '6$'
    P7 DB '7$'
    P8 DB '8$'
    P9 DB '9$'

;---------------Verifica as Flags para ver o resultado de jogo---------------
    JOGADOR DB 50, '$'
    JOGADAS DB 0
    DONE DB 0
    DR DB 0

;-------------TENTE NOVAMENTE---------------
    TENT DB 'Jogar novamente? (s/n): $'
    INER DB 32, 32, 32, 'Input errado! Pressione qualquer tecla... $'

;--------------ENDL--------------
    ENDL DB 10,13, '$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX


    LIMPAR_TELA
    CALL EXIBIR_REGRAS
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
    CALL ESCOLHER_MODO
    ESPERAR_TECLA
    RET
EXIBIR_REGRAS ENDP

ESCOLHER_MODO PROC
    MOV AH, 9
    LEA DX, MSG_ESCOLHA_MOD
    INT 21h

LER_MODO:
    MOV AH, 1
    INT 21h

    CMP AL, '0'
    JE JVJ

    CMP AL, '1'
    JE JVC

    PULAR_LINHA

    MOV AH,9 
    LEA DX,MSG_TENTEDENOVO
    INT 21h 
    JMP LER_MODO 

JVJ:
    MOV MODO_JOGO, 0
    RET

JVC:
    MOV MODO_JOGO, 1
    RET
ESCOLHER_MODO ENDP

INICIALIZACAO PROC
    LIMPAR_TELA
    MOV JOGADOR, 50
    MOV JOGADAS, 0
    MOV DONE, 0
    MOV DR, 0

    MOV P1, '1'
    MOV P2, '2'
    MOV P3, '3'
    MOV P4, '4'
    MOV P5, '5'
    MOV P6, '6'
    MOV P7, '7'
    MOV P8, '8'
    MOV P9, '9'
    RET
INICIALIZACAO ENDP

JOGO_LOOP PROC
    LIMPAR_TELA
    ;CALL EXIBIR_TABULEIRO

JOGO:
    MOV AH, 9
    LEA DX, MSG_INSTRUCOES
    INT 21h

    CALL VALIDA_JOGADA
    LIMPAR_TELA
    ;CALL EXIBIR_TABULEIRO
    ;CALL VENCER_COND
    
    ;CMP FIM, 49
    JE FIM_JOGO

    CMP JOGADAS, 57
    JNE PROX_JOGADA

    MOV DONE, 49

PROX_JOGADA:
    CALL TROCA_JOGADOR
    JMP JOGO

FIM_JOGO:
    CMP DR, 49
    JNE MOSTRAR_VENCEDOR

    MOV AH, 9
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