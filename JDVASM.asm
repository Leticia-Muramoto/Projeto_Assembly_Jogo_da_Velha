title Jogo da Velha - Em Assembly x86
.MODEL SMALL
.STACK 500h
include macros.inc
.DATA 
;---------------Regras do Jogo da Velha---------------
    MSG_REGRA DB 'Regras do Jogo da Velha$'
    MSG_ESCOLHA_MOD DB 'Escolha o modo de jogo (1  - Jogador1 vs Jogador2, 2- Jogador vs Computador): $'
    REGRA1 DB '1. Jogadores revezarão turnos. $'
    REGRA2 DB '2. Jogador 1 (X) irá primeiro, seguido pelo jogador 2 (O). $'
    REGRA2_COMPUTADOR DB '2. Jogador (X) irá primeiro, seguido pelo computador (O). $'
    REGRA3 DB '3. O objetivo é alinhar três de seus símbolos horizontalmente, verticalmente ou diagonalmente. $'
    REGRA4 DB '4. O jogo termina quando um jogador vence ou todas as posições estão preenchidas, resultando em eCALLmpate. $'
    REGRA1 DB '1. Jogadores revezarao turnos. $'
    REGRA2 DB '2. Jogador 1 (X) ira primeiro, seguido pelo jogador 2 (O). $'
    REGRA2_COMPUTADOR DB '2. Jogador (X) ira primeiro, seguido pelo computador (O). $'
    REGRA3 DB '3. O objetivo eh alinhar tres de seus simbolos horizontalmente, verticalmente ou diagonalmente. $'
    REGRA4 DB '4. O jogo termina quando um jogador vence ou todas as posições estao preenchidas, resultando em empate. $'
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

;---------------Tabuleiro Inicial---------------
    TABULEIRO DB   '   0   1   2'
                DB '0  _ | _ | _ '
                DB '  -----------'
                DB '1  _ | _ | _ '
                DB '  -----------'
                DB '2    |   |   '
    POSICOES DB '00','01','02','10','11','12','20','21','22' ; Representa as posicoes do tabuleiro

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    ; LIMPAR_TELA
    ;LIMPAR_TELA
    CALL EXIBIR_REGRAS
    ;CALL IMPRIMIR_TABELA
    ;CALL JOGO_LOOP
    ;CALL INICIALIZACAO

    MOV AH, 4CH
    INT 21H
MAIN ENDP

EXIBIR_REGRAS PROC
;Procedimento para exibir as regras do jogo 
;entrada: nenhuma
;saida: 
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
EXIBIR_REGRAS ENDP
end main