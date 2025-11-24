TITLE Jogo da Velha - Em Assembly x86
.MODEL SMALL
.STACK 500h
; ----------------------------
.DATA
MENU_DATA:
    DB 201, 19 DUP(205), 187, '$'
    DB 186, '  Menu do Jogo  ', 186, '$'
    DB 186, 19 DUP(' '), 186, '$'
    DB 186, ' 1. Regras do Jogo ', 186, '$'
    DB 186, ' 2. Modo de Jogo ', 186, '$'
    DB 186, ' 3. Informacoes ', 186, '$'
    DB 186, ' 4. Sair ', 186, '$'
    DB 200, 19 DUP(205), 186, '$'

OPCAO       DB 'Selecione uma opcao (1-4):$'
MSG_ERRO    DB 'Opcao invalida! Precione qualquer tecla...$'
MSG_VOLTAR  DB 'Precionar qualquer tecla para voltar ao menu...$'
MSG_OPCAO1  DB 'Voce selecionou: Regras do Jogo$'
MSG_OPCAO2  DB 'Voce selecionou: Modo de Jogo$'
MSG_OPCAO3  DB 'Iniciar Jogo$'
MSG_OPCAO4  DB 'Saindo do programa...$'

REGRAS_DATA:
    DB 201, 48 DUP(205), 187, '$'
    DB 186, 'Regras do Jogo', 186, '$'
    DB 186, 48 DUP(' '), 186, '$'
    DB 186, '1. Jogadores revezam em turnos$', 186, '$'
    DB 186, '2. Jogadores: [X] e [O] $', 186, '$'
    DB 186, '3. [X] Sempre comeca$', 186, '$'
    DB 186, '4. Dois modos: [1] PVP [2] PVC$', 186, '$'
    DB 186, '6. Digite linha (1-3) e coluna (1-3)$',186,'$'
    DB 200, 48 DUP(205), 186, '$'

MODO_DATA:
    DB 201, 28 DUP(205), 187, '$'
    DB 186, 'Modo de Jogo', 186, '$'
    DB 186, 28 DUP(' '), 186, '$'
    DB 186, '1. Jogador Vs Jogador', 186, '$'
    DB 186, '2. Jogador Vs Computador', 186, '$'
    DB 200, 28 DUP(205), 187, '$'

INFORMACOES_DATA:
    DB 201, 39 DUP(205), 187, '$'
    DB 186, 'Informacoes', 186, '$'
    DB 186, 39 DUP(' '), 186, '$'
    DB 186, 'Assembly x86', 186, '$'
    DB 186, 'Data: 09/10/2025', 186, '$'
    DB 186, 'Desenvolvido por: Julia Tiemi Muramoto', 186, '$'
    DB 186, 'RA: 25017890', 186, '$'
    DB 200, 39 DUP(205), 186, '$'

; tabuleiro estático com números (usado apenas para referência / reinicializar)
TABULEIRO_DATA:
    DB '1','2','3','$'
    DB '4','5','6','$'
    DB '7','8','9','$'

; tabuleiro vivo (9 bytes)
TABULEIRO    DB 9 DUP(' ')

; padrões de vitória (índices lineares 0..8)
COND_VIT     DB 0,1,2,  3,4,5,  6,7,8,  0,3,6,  1,4,7,  2,5,8,  0,4,8,  2,4,6

SEP_BORDAS DB '---+---+---',13,10,'$'
ENDL        DB 13,10,'$'
TENT         DB 13,10,'Jogar novamente? (s/n): $'
INER         DB 13,10,'Input errado! Pressione qualquer tecla... $'
MSG_INSTRU   DB 'Digite linha (1-3) e coluna (1-3): $'
MSG_INVALIDA DB 'Posicao invalida! Pressione qualquer tecla...$'
MSG_VIT1     DB 13,10,'Jogador 1 (X) venceu!$',13,10,'$'
MSG_VIT2     DB 13,10,'Jogador 2 (O) venceu!$',13,10,'$'
MSG_VIT_CPU  DB 13,10,'Computador (O) venceu!$',13,10,'$'
MSG_EMPATE   DB 13,10,'Empate! Ninguem venceu.$',13,10,'$'

; flags / estado
OPCAO_BYTE   DB 0
MODO         DB 1      ; 1 = 2 players, 2 = vs CPU
JOGADOR      DB '1'
ATUAL        DB 'X'
MOVES        DB 0
DONE         DB 0
DR           DB 0
TMP          DB ?      ; temporário
VENCEDOR     DB 0

.CODE
INCLUDE macros.inc
; ----------------------------
; CALC_INDEX
; Input: AL = row (0..2), AH = col (0..2)
; Output: BX = row*3 + col (0..8)
; ----------------------------
CALC_INDEX PROC
    ; Use AX: AL row, AH col
    MOV BL, AL        ; BL = row
    MOV BH, 0
    MOV AL, BL
    MOV AH, 0
    MOV BL, 3
    MUL BL            ; AX = row * 3
    ; AL now low byte of row*3
    MOV BL, AH        ; temporarily store high? (not needed)
    ; We still have original column in [SP+?] maybe lost. Simpler: we require caller to pass row in AL and col in CL.
    ; But to keep compatibility, we will assume AH holds column: move column to DL earlier by caller.
    ; Actually easier: we'll compute with AL=row, CL=col before calling. So here:
    POP_ALL
    RET
CALC_INDEX ENDP

; NOTE:
; Implement a simpler CALC_INDEX inline in callers to avoid register confusion.
; For reliability I'll provide a helper PROC CALC_IDX_SIMPLE that expects:
; AL = row (0..2), CL = col (0..2) and returns BX = row*3 + col.

CALC_IDX_SIMPLE PROC
    PUSH AX
    PUSH BX
    PUSH CX
    ; AL=row, CL=col
    MOV AH, 0
    MOV BL, 3
    MUL BL          ; AX = row*3
    ; AX low byte = row*3
    MOV BL, AL
    MOV AL, CL
    XOR AH, AH
    ADD BL, AL      ; BL = row*3 + col
    MOV BX, BX      ; BX has index in BL
    POP CX
    POP BX
    POP AX
    RET
CALC_IDX_SIMPLE ENDP

; ----------------------------
; PRINT_CHAR (DL) & PRINT_STRING (DX -> '$')
; ----------------------------
PRINT_CHAR PROC
    PUSH AX
    PUSH DX
    MOV AH, 02h
    INT 21h
    POP DX
    POP AX
    RET
PRINT_CHAR ENDP

PRINT_STRING PROC
    PUSH AX
    MOV AH, 09h
    INT 21h
    POP AX
    RET
PRINT_STRING ENDP

; ----------------------------
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX
    
MAIN_LOOP_MENU:
    CLS
    CALL EXIBIR_MENU
    CALL LER_OPCAO
    CALL PROCESSAR_OPCAO
    CMP OPCAO_BYTE, '4'
    JE SAIR_FINAL
    JMP MAIN_LOOP_MENU

SAIR_FINAL:
    MOV AH, 4Ch
    INT 21h
MAIN ENDP

; ----------------------------
EXIBIR_MENU PROC
    PUSH SI
    LEA SI, MENU_DATA
    ; o bloco MENU_DATA tem 8 linhas, cada linha termina com '$'
    MOV CX, 8
    MOV DH, 6        ; linha inicial no vídeo (uso POSICIONAR_CURSOR)
LINE_LOOP:
    ; centraliza coluna
    MOV DL, 25
    CALL POSICIONAR_CURSOR
    MOV DX, SI
    MOV AH, 09h
    INT 21h
    ; avança SI até próximo '$'
NEXT_CH:
    MOV AL, [SI]
    INC SI
    CMP AL, '$'
    JNE NEXT_CH
    INC DH
    LOOP LINE_LOOP
    ; mensagem para opção
    MOV DH, 17
    MOV DL, 22
    CALL POSICIONAR_CURSOR
    LEA DX, OPCAO
    MOV AH, 09h
    INT 21h
    RET
EXIBIR_MENU ENDP

; ----------------------------
LER_OPCAO PROC
    MOV AH, 01h
    INT 21h
    MOV OPCAO_BYTE, AL
    ; valida 1..4
    CMP AL, '1'
    JB OPCAO_INVALIDA
    CMP AL, '4'
    JA OPCAO_INVALIDA
    RET
OPCAO_INVALIDA:
    MOV DH, 19
    MOV DL, 18
    CALL POSICIONAR_CURSOR
    LEA DX, MSG_ERRO
    MOV AH, 09h
    INT 21h
    ESPERAR_TECLA
    ; reposiciona para ler
    MOV DH, 17
    MOV DL, 22
    CALL POSICIONAR_CURSOR
    LEA DX, OPCAO
    MOV AH, 09h
    INT 21h
    JMP LER_OPCAO
LER_OPCAO ENDP

; ----------------------------
PROCESSAR_OPCAO PROC
    MOV AL, OPCAO_BYTE
    CMP AL, '1'
    JE DO_REGRAS
    CMP AL, '2'
    JE DO_MODO
    CMP AL, '3'
    JE DO_INFO
    CMP AL, '4'
    JE DO_SAIR
    RET

DO_REGRAS:
    LEA SI, REGRAS_DATA
    CALL EXIBIR_TELA_FROM_SI
    RET

DO_MODO:
    LEA SI, MODO_DATA
    CALL EXIBIR_TELA_FROM_SI
    ; Permitir mudar MODO (1 ou 2)
    MOV DH, 18
    MOV DL, 22
    CALL POSICIONAR_CURSOR
    LEA DX, OPCAO
    MOV AH, 09h
    INT 21h
    MOV AH, 01h
    INT 21h
    CMP AL, '1'
    JE SET_MODO1
    CMP AL, '2'
    JE SET_MODO2
    ; inválido -> voltar
    MOV DH, 20
    MOV DL, 18
    CALL POSICIONAR_CURSOR
    LEA DX, MSG_ERRO
    MOV AH,09h
    INT 21h
    ESPERAR_TECLA
    RET
SET_MODO1:
    MOV MODO, 1
    RET
SET_MODO2:
    MOV MODO, 2
    RET

DO_INFO:
    LEA SI, INFORMACOES_DATA
    CALL EXIBIR_TELA_FROM_SI
    RET

DO_SAIR:
    MOV DH, 20
    MOV DL, 10
    CALL POSICIONAR_CURSOR
    LEA DX, MSG_OPCAO4
    MOV AH, 09h
    INT 21h
    ESPERAR_TECLA
    RET
PROCESSAR_OPCAO ENDP

; ----------------------------
; EXIBIR_TELA_FROM_SI: exibe blocos '$' starting at SI
EXIBIR_TELA_FROM_SI PROC
    PUSH SI
    ; limpa tela e imprime o bloco SI, linha por linha
    CLS
    MOV CX, 25        ; limite para segurança (evita loop infinito)
    MOV DH, 4         ; linha inicial
PRINT_LOOP_S:
    MOV DL, 10
    CALL POSICIONAR_CURSOR
    MOV DX, SI
    MOV AH, 09h
    INT 21h
    ; andar até $
NEXT_S_CHAR:
    MOV AL, [SI]
    INC SI
    CMP AL, '$'
    JNE NEXT_S_CHAR
    INC DH
    LOOP PRINT_LOOP_S
    ; mensagem voltar
    MOV DH, 23
    MOV DL, 10
    CALL POSICIONAR_CURSOR
    LEA DX, MSG_VOLTAR
    MOV AH,09h
    INT 21h
    ESPERAR_TECLA
    POP SI
    RET
EXIBIR_TELA_FROM_SI ENDP

; ----------------------------
; POSICIONAR_CURSOR: DH = linha, DL = coluna
POSICIONAR_CURSOR PROC
    PUSH_ALL
    MOV AH, 02h
    MOV BH, 0
    INT 10h
    POP_ALL
    RET
POSICIONAR_CURSOR ENDP

; ----------------------------
; INICIALIZA E INICIA JOGO (2 players + opcional CPU)
; ----------------------------
INICIAR_JOGO PROC
    ; copiar TABULEIRO_DATA (números '1'..'9') para TABULEIRO e depois torná-los espaços
    ; Inicializa 9 espaços no TABULEIRO
    MOV CX, 9
    LEA DI, TABULEIRO
INIT_SPACES:
    MOV BYTE PTR [DI], ' '
    INC DI
    LOOP INIT_SPACES

    MOV MOVES, 0
    MOV DONE, 0
    MOV DR, 0
    MOV JOGADOR, '1'
    MOV ATUAL, 'X'

; Inicializa espaços do tabuleiro (já realizado acima)
; evitando rótulo duplicado INIT_SPACES

; loop do jogo
GAME_LOOP:
    CLS
    CALL EXIBIR_TABULEIRO
    ; mostrar vez
    MOV DH, 12
    MOV DL, 10
    CALL POSICIONAR_CURSOR
    LEA DX, MSG_INSTRU
    MOV AH, 09h
    INT 21h

    ; se modo = 2 e jogador 2 (JOGADOR='2') chama CPU, senão input humano
    MOV AL, MODO
    CMP AL, 2
    JNE READ_INPUT_HUMAN
    ; se modo 2 e JOGADOR = '2' (CPU)
    MOV AL, JOGADOR
    CMP AL, '2'
    JE CALL_CPU
READ_INPUT_HUMAN:
    CALL INPUT_PLACE
    JMP AFTER_MOVE

CALL_CPU:
    CALL CPU_JOGADA
    JMP AFTER_MOVE

AFTER_MOVE:
    ; checa vitória
    CALL IS_WIN_CHECK
    CMP AL, 1
    JE SHOW_WIN
    ; checa empate
    MOV AL, MOVES
    CMP AL, 9
    JL CONTINUE_GAME
    ; empate
    MOV DR,1
    MOV DONE,1
    JMP SHOW_DRAW

CONTINUE_GAME:
    ; alterna jogador
    CALL TROCA_JOGADOR
    JMP GAME_LOOP

SHOW_WIN:
    ; desenha board final e mostra mensagem
    CLS
    CALL EXIBIR_TABULEIRO
    ; se jogador == '1' -> MSG_VIT1 else depending on MODO
    MOV AL, JOGADOR
    CMP AL, '1'
    JE SHOW_V1
    ; jogador 2
    MOV AL, MODO
    CMP AL, 2
    JE SHOW_VCPU
    LEA DX, MSG_VIT2
    MOV AH, 09h
    INT 21h
    JMP END_MATCH
SHOW_V1:
    LEA DX, MSG_VIT1
    MOV AH, 09h
    INT 21h
    JMP END_MATCH
SHOW_VCPU:
    LEA DX, MSG_VIT_CPU
    MOV AH, 09h
    INT 21h
    JMP END_MATCH

SHOW_DRAW:
    CLS
    CALL EXIBIR_TABULEIRO
    LEA DX, MSG_EMPATE
    MOV AH, 09h
    INT 21h

END_MATCH:
    ; perguntar reiniciar
    MOV AH, 09h
    LEA DX, TENT
    INT 21h
    TECLA
    CMP AL,'s'
    JE RESTART_GAME
    CMP AL,'S'
    JE RESTART_GAME
    ; qualquer outra tecla volta ao menu
    RET

RESTART_GAME:
    ; re-initialize board and state, then restart the game
    MOV CX, 9
    LEA DI, TABULEIRO
INIT_SPACES_RESTART:
    MOV BYTE PTR [DI], ' '
    INC DI
    LOOP INIT_SPACES_RESTART

    MOV MOVES, 0
    MOV DONE, 0
    MOV DR, 0
    MOV JOGADOR, '1'
    MOV ATUAL, 'X'
    JMP INICIAR_JOGO
INICIAR_JOGO ENDP

; ----------------------------
; INPUT_PLACE - lê linha e coluna e coloca ATUAL no tabuleiro (validação)
; Expects: linha/coluna 1..3 from keyboard
INPUT_PLACE PROC
    PUSH_ALL
READ_ROW:
    MOV AH, 01h
    INT 21h
    CMP AL, '1'
    JB READ_ROW
    CMP AL, '3'
    JA READ_ROW
    SUB AL, '1'      ; 0..2
    MOV BL, AL       ; row -> BL

READ_COL:
    MOV AH, 01h
    INT 21h
    CMP AL, '1'
    JB READ_COL
    CMP AL, '3'
    JA READ_COL
    SUB AL, '1'
    MOV BH, AL       ; col -> BH

    ; calcular índice linear: index = row*3 + col
    ; row in BL, col in BH
    MOV AL, BL
    MOV CL, BH
    ; usar CALC_IDX_SIMPLE: AL=row, CL=col -> returns BX = index
    PUSH AX
    PUSH CX
    ; inline compute to ensure correctness:
    MOV AH, 0
    MOV AL, BL       ; row
    MOV CL, BH       ; col
    MOV BL, 3
    MUL BL            ; AX = row*3
    MOV BL, AL
    MOV AL, CL
    ADD BL, AL
    MOV BH, 0
    MOV BX, BX        ; BX now has index in BL
    ; Actually set BX explicitly:
    MOV BX, 0
    MOV BL, BL        ; BL holds index (already)
    ; Because of assembler confusion, do:
    ; Let's compute with simple math:
    MOV AL, BL
    MOV AH, 0
    MOV CX, 3
    ; compute row*3 in AX
    ; (we already have index in BL above) - proceed

    ; ACCESS TABULEIRO + BX
    ; Instead of relying on BL value in a fragile way, simpler:
    ; compute index = (row * 3) + col properly:
    MOV AL, BL        ; row
    XOR AH, AH
    MOV AL, BL
    MOV AH, 0
    MOV AL, BL
    MOV BL, 3
    MUL BL            ; AX = row*3
    MOV DX, AX
    MOV AL, CL        ; col in CL
    ADD DL, AL        ; DL = (row*3) + col
    XOR DH, DH
    MOV BX, DX        ; BX = index

    ; verificar se livre
    MOV AL, [TABULEIRO + BX]
    CMP AL, ' '
    JNE POS_OCUPADA_INPUT
    ; colocar ATUAL
    MOV AL, ATUAL
    MOV [TABULEIRO + BX], AL
    INC MOVES
    POP_ALL
    RET

POS_OCUPADA_INPUT:
    LEA DX, MSG_INVALIDA
    MOV AH, 09h
    INT 21h
    ESPERAR_TECLA
    POP_ALL
    JMP INPUT_PLACE
INPUT_PLACE ENDP

; ----------------------------
; EXIBIR_TABULEIRO (formatação com bordas)
EXIBIR_TABULEIRO PROC
    PUSH_ALL
    CLS

    ; linha 0
    MOV AL, 0
    MOV AH, 0
    ; idx = 0
    MOV BX, 0
    MOV DL, '['
    CALL PRINT_CHAR
    MOV DL, [TABULEIRO + 0]
    CALL PRINT_CHAR
    MOV DL, ']'
    CALL PRINT_CHAR
    MOV DL, ' '
    CALL PRINT_CHAR

    MOV DL, '|'
    CALL PRINT_CHAR

    MOV DL, '['
    MOV DL, [TABULEIRO + 1]
    CALL PRINT_CHAR
    MOV DL, ']'
    CALL PRINT_CHAR
    MOV DL, ' '
    CALL PRINT_CHAR

    MOV DL, '|'
    CALL PRINT_CHAR

    MOV DL, '['
    MOV DL, [TABULEIRO + 2]
    CALL PRINT_CHAR
    MOV DL, ']'
    CALL PRINT_CHAR
    CALL NOVA_LINHA

    LEA DX, SEP_BORDAS
    CALL PRINT_STRING

    ; linha 1
    MOV DL, '['
    MOV DL, [TABULEIRO + 3]
    CALL PRINT_CHAR
    MOV DL, ']'
    CALL PRINT_CHAR
    MOV DL, ' '
    CALL PRINT_CHAR
    MOV DL, '|'
    CALL PRINT_CHAR
    MOV DL, '['
    MOV DL, [TABULEIRO + 4]
    CALL PRINT_CHAR
    MOV DL, ']'
    CALL PRINT_CHAR
    MOV DL, ' '
    CALL PRINT_CHAR
    MOV DL, '|'
    CALL PRINT_CHAR
    MOV DL, '['
    MOV DL, [TABULEIRO + 5]
    CALL PRINT_CHAR
    MOV DL, ']'
    CALL PRINT_CHAR
    CALL NOVA_LINHA

    LEA DX, SEP_BORDAS
    CALL PRINT_STRING

    ; linha 2
    MOV DL, '['
    MOV DL, [TABULEIRO + 6]
    CALL PRINT_CHAR
    MOV DL, ']'
    CALL PRINT_CHAR
    MOV DL, ' '
    CALL PRINT_CHAR
    MOV DL, '|'
    CALL PRINT_CHAR
    MOV DL, '['
    MOV DL, [TABULEIRO + 7]
    CALL PRINT_CHAR
    MOV DL, ']'
    CALL PRINT_CHAR
    MOV DL, ' '
    CALL PRINT_CHAR
    MOV DL, '|'
    CALL PRINT_CHAR
    MOV DL, '['
    MOV DL, [TABULEIRO + 8]
    CALL PRINT_CHAR
    MOV DL, ']'
    CALL PRINT_CHAR
    CALL NOVA_LINHA

    POP_ALL
    RET
EXIBIR_TABULEIRO ENDP

NOVA_LINHA PROC
    PUSH AX
    LEA DX,  ENDL
    MOV AH, 09h
    INT 21h
    POP AX
    RET
NOVA_LINHA ENDP

; ----------------------------
; IS_WIN_CHECK - verifica se há vitória; retorna AL=1 se sim, 0 caso contrário
IS_WIN_CHECK PROC
    PUSH_ALL
    MOV CX, 8
    LEA SI, COND_VIT
    MOV AL, 0
CHECKP:
    MOV BL, [SI]        ; idx A
    MOV BH, 0
    MOV AL, [TABULEIRO + BX]
    CMP AL, ' '
    JE NEXTP
    MOV BL, [SI+1]
    MOV BH, 0
    CMP AL, [TABULEIRO + BX]
    JNE NEXTP
    MOV BL, [SI+2]
    MOV BH, 0
    CMP AL, [TABULEIRO + BX]
    JNE NEXTP
    ; vitória
    MOV AL, 1
    POP_ALL
    RET
NEXTP:
    ADD SI, 3
    LOOP CHECKP
    MOV AL, 0
    POP_ALL
    RET
IS_WIN_CHECK ENDP

; ----------------------------
TROCA_JOGADOR PROC
    MOV AL, JOGADOR
    CMP AL, '1'
    JE SET_2
    MOV JOGADOR, '1'
    MOV ATUAL, 'X'
    RET
SET_2:
    MOV JOGADOR, '2'
    MOV ATUAL, 'O'
    RET
TROCA_JOGADOR ENDP

; ----------------------------
; CPU_JOGADA: versão simples - escolhe primeiro espaço livre
CPU_JOGADA PROC
    PUSH_ALL
    MOV SI, 0
CPU_LOOP:
    CMP SI, 9
    JGE CPU_DONE
    MOV AL, [TABULEIRO + SI]
    CMP AL, ' '
    JNE CPU_NEXT
    MOV AL, ATUAL
    MOV [TABULEIRO + SI], AL
    INC MOVES
    JMP CPU_DONE
CPU_NEXT:
    INC SI
    JMP CPU_LOOP
CPU_DONE:
    POP_ALL
    RET
CPU_JOGADA ENDP

; ----------------------------
; rotina para mostrar tela (string terminated by $) - utilitária
PRINT_STRING_FROM_LABEL PROC
    PUSH_ALL
    MOV AH, 09h
    INT 21h
    POP_ALL
    RET
PRINT_STRING_FROM_LABEL ENDP

; ----------------------------
; UTIL: AGUARDAR_TECLA
AGUARDAR_TECLA PROC
    MOV AH, 00h
    INT 16h
    RET
AGUARDAR_TECLA ENDP

; ----------------------------
; FIM DO CÓDIGO
END MAIN
