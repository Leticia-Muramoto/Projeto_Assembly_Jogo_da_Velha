title Jogo da Velha - Em Assembly x86
.MODEL SMALL
.STACK 500h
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
    MSG_VITORIA_JOGADOR1 DB 'Jogador 1 (X) venceu!$' 
    MSG_VITORIA_JOGADOR2 DB 'Jogador 2 (O) venceu!$' 
    MSG_VITORIA_COMPUTADOR DB 'Computador (O) venceu!$'
    MSG_EMPATE DB 'Empate! Ninguem venceu.$'

;------------------String importane usada ao decorrer do programa----------------------
    PQT DB 'Pressiona qualquer tecla para continuar...$'
    FIM DB 0
    ENDL DB 13,10,'$'

;----------------Modo de Jogo------------------
    MODO_JOGO DB 0 ; Variável para armazenar o modo de jogo

;---------------Linhas da Tabela---------------
    L1 DB '   |   |   $'
    L2 DB '-----------$'
    N1 DB ' | $'

;-----------------MARCAÇÃO ATUAL-----------------
    ATUAL DB 88
    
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

;-------------TENTE NOVAMENTE---------------
    TENT DB 'Jogar novamente? (s/n): $'
    INER DB 32, 32, 32, 'Input errado! Pressione qualquer tecla... $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX


    LIMPAR_TELA

    CALL EXIBIR_REGRAS
    ;CALL INICIALIZACAO
    ;CALL JOGO_LOOP
    
    MOV AH, 4CH
    INT 21H
MAIN ENDP

EXIBIR_REGRAS PROC
;Procedimento para exibir as regras do jogo 
;entrada: nenhuma
;saida: nenhuma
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
    RET
EXIBIR_REGRAS ENDP

END MAIN