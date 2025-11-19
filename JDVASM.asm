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

;----------------Modo de Jogo------------------
    MODO_JOGO DB 0 ; Variável para armazenar o modo de jogo

;----------------Nível de Díficuldade-----------------------
    Nivel DB ''

;---------------Linhas da Tabela---------------
    L1 DB ' |   |   $'
    L2 DB '-------$'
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

;----------------Verifica quem ganhou de acordo com as flags ou se empatou------------------
    JOGADOR DB '$'
    COMPUTADORV DB '$'
    JOGADAS DB 0
    JOGADASF DB 0
    DR DB 0

;-------------TENTE NOVAMENTE---------------
    TENT DB 'Jogar novamente? (s/n): $'
    INER DB 32, 32, 32, 'Input errado! Pressione qualquer tecla... $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    LIMPAR_TELA

<<<<<<< Updated upstream
<<<<<<< Updated upstream
=======
=======
>>>>>>> Stashed changes
    LIMPAR_TELA

>>>>>>> Stashed changes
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
    RET
EXIBIR_REGRAS ENDP

<<<<<<< Updated upstream
<<<<<<< Updated upstream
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
    MOV JOGADASF, 0
    MOV DR, 0

    MOV P1, 49
    MOV P2, 50
    MOV P3, 51
    MOV P4, 52
    MOV P5, 53
    MOV P6, 54
    MOV P7, 55
    MOV P8, 56
    MOV P9, 57
    RET
INICIALIZACAO ENDP

JOGO_LOOP PROC
    LIMPAR_TELA
    CALL IMPRIMIR_TELA

JOGO:
    MOV AH, 9
    LEA DX, MSG_INSTRUCOES
    INT 21h

    LIMPAR_TELA
    CALL VENCER_COND
    
    CMP FIM, 49
    JE FIM_JOGO

    CMP JOGADAS, 57
    JNE PROX_JOGADA

    MOV FIM, 49

PROX_JOGADA:
    CALL TROCA_JOGADOR
    JMP JOGO

FIM_JOGO:
    CMP DR, 49
    JNE MOSTRAR_VENCEDOR

    MOV AH, 9
    LEA DX, MSG_EMPATE
    INT 21h

    JMP DENOVO

MOSTRAR_VENCEDOR:
    MOV AH, 9
    LEA DX, MSG
END MAIN 
=======
IMPRIMIR_TABELA PROC
    
END MAIN
>>>>>>> Stashed changes
=======
IMPRIMIR_TABELA PROC
    
END MAIN
>>>>>>> Stashed changes
