TITLE Jogo da Velha - Em Assembly x86
.MODEL SMALL
.STACK 500h
INCLUDE macros.INC
.DATA
; ==================== SEÇÃO DE DADOS ====================

<<<<<<< Updated upstream
; --------------- Strings do Sistema ---------------
T_Principal DB 'Jogo da Velha$'           ; Título principal
T_TABULEIRO DB 'Tabuleiro do Jogo$'       ; Título do tabuleiro
OPCAO       DB 'Opcao (1-4): $'           ; Mensagem para selecionar opção
MSG_ERRO    DB 'Invalido! $'              ; Mensagem de erro genérica
MSG_VOLTAR  DB 'Pressione qualquer tecla...$' ; Mensagem para voltar
MSG_SAIR    DB 'Saindo...$'               ; Mensagem de saída
=======
;------------------Tabuleiro 3x3 (valores ASCII '1'..'9')------------------
TABULEIRO DB 9 DUP(' ')
<<<<<<< Updated upstream
>>>>>>> Stashed changes
=======
>>>>>>> Stashed changes

; --------------- Mensagens do Jogo ---------------
MSG_LINHA   DB 'Linha (1-3):$'            ; Solicita linha
MSG_COLUNA  DB 'Coluna (1-3):$'           ; Solicita coluna
MSG_JOGADOR DB 'Vez: $'                   ; Indica vez do jogador
MSG_VITORIA DB 'Venceu! $'                ; Mensagem de vitória
MSG_EMPATE  DB 'Empate!$'                 ; Mensagem de empate
MSG_POS_INV DB 'Invalida!$'               ; Posição inválida
MSG_CPU_JOG DB 'CPU jogando...$'          ; Indica jogada da CPU

<<<<<<< Updated upstream
; --------------- Modos de Jogo ---------------
MSG_MODOS   DB 'Selecione o modo:$'       ; Título seleção de modo
MSG_MODOPVP DB '1. Jogador vs Jogador$'   ; Modo Player vs Player
MSG_MODOPVC DB '2. Jogador vs CPU$'       ; Modo Player vs CPU

; --------------- Strings para Regras ---------------
REGRAS_LINHA1 DB '1. Jogadores revezam em turnos$'
REGRAS_LINHA2 DB '2. Jogadores: [X] e [O]$'
REGRAS_LINHA3 DB '3. [X] Sempre comeca$'
REGRAS_LINHA4 DB '4. Dois modos de jogo:$'
REGRAS_LINHA5 DB '   - [1] Jogador Vs Jogador$'
REGRAS_LINHA6 DB '   - [2] Jogador Vs Computador$'
REGRAS_LINHA7 DB '5. Modo [2] Jogador sempre comeca$'
REGRAS_LINHA8 DB '6. Digite linha (1-3) e coluna (1-3)$'
REGRAS_LINHA9 DB '7. Vence quem alinha (3) simbolos iguais:$'
REGRAS_LINHA10 DB '   - Horizontal$'
REGRAS_LINHA11 DB '   - Vertical$'
REGRAS_LINHA12 DB '   - Diagonal$'
REGRAS_LINHA13 DB '8. Empate se todas posicoes preenchidas$'
=======
;------------------Mensagens------------------
MSG_TITLE    DB 'JOGO DA VELHA (ASCII) $'
MSG_REGRA    DB 'Regras do Jogo da Velha$'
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
MSG_INSTRU   DB 'Digite o numero das linhas e as colunas para colocar X/O no tabuleiro:$'
MSG_INVALIDA  DB 13,10,'Posicao invalida ou ocupada! Pressione qualquer tecla...$'
MSG_OPCAO    DB 13,10,'Opcao invalida! Pressione qualquer tecla...$'
>>>>>>> Stashed changes

; --------------- Strings para Informações ---------------
INFO_NOME1 DB 'Julia T. Muramoto$'
INFO_RA1   DB 'RA: 25017890$'
INFO_NOME2 DB 'Leticia M. Muramoto$'
INFO_RA2   DB 'RA: 25009529$'

<<<<<<< Updated upstream
; --------------- Elementos Visuais ---------------
LINHA_SEPARADORA DB '---+---+---$'        ; Separador do tabuleiro
=======
TENT         DB 13,10,'Jogar novamente? (s/n): $'
INER         DB 13,10,'Input errado! Pressione qualquer tecla... $'
<<<<<<< Updated upstream
=======

ENDL         DB 13,10,'$'         ; usado por INT 21h AH=9 para pular linha
SEP          DB '- - -',13,10,'$' ; separador (terminado em $ para INT 21h AH=9)
TMP DB ?        ; buffer temporário usado pela CPU ao testar jogadas
SEP_BORDAS DB '---+---+---',13,10,'$'

>>>>>>> Stashed changes

ENDL         DB 13,10,'$'         ; usado por INT 21h AH=9 para pular linha
SEP          DB '- - -',13,10,'$' ; separador (terminado em $ para INT 21h AH=9)
TMP DB ?        ; buffer temporário usado pela CPU ao testar jogadas
SEP_BORDAS DB '---+---+---',13,10,'$'

>>>>>>> Stashed changes

; --------------- Sistema de Cores ---------------
COR_NORMAL    DB 07h  ; Cinza claro
COR_TITULO    DB 0Eh  ; Amarelo  
COR_MENU      DB 0Bh  ; Ciano
COR_X         DB 0Ch  ; Vermelho
COR_O         DB 0Ah  ; Verde
COR_TABULEIRO DB 0Eh  ; Amarelo
COR_ERRO      DB 0Ch  ; Vermelho
COR_SUCESSO   DB 0Ah  ; Verde
COR_SAIR      DB 0Ch  ; Vermelho

; --------------- Variáveis do Jogo ---------------
JOGADOR_ATUAL   DB 'X'      ; Jogador atual (X ou O)
VENCEDOR        DB 0        ; 0=ninguém, X, O, E=empate
JOGADAS         DB 0        ; Contador de jogadas
LINHA_IN        DB ?        ; Entrada do usuário - linha
COLUNA_IN       DB ?        ; Entrada do usuário - coluna
POSICAO_IN      DB ?        ; Posição calculada no tabuleiro (0-8)
OPCAO_ESCOL     DB ?        ; Opção escolhida no menu
MODO_JOGO       DB 1        ; 1 = PvP, 2 = PvCPU

; --------------- Tabuleiro ---------------
TABULEIRO_DATA DB '1','2','3','4','5','6','7','8','9' ; Tabuleiro 3x3

.CODE
; ==================== PROGRAMA PRINCIPAL ====================

<<<<<<< Updated upstream
; ---------------------------------------------------------
; PROCEDIMENTO: MAIN
; DESCRIÇÃO: Ponto de entrada do programa, loop principal
; ENTRADA: Nenhuma
; SAÍDA: Nenhuma (executa até sair)
; ---------------------------------------------------------
=======
; =================================================================
; AL = linha (0..2)
; AH = coluna (0..2)
; retorna BX = linha*3 + coluna
CALC_INDEX PROC
    PUSH_ALL
    
    MOV DL, AH      ; salvar coluna
    XOR AH, AH      ; AH=0 para MUL
    MOV DH, 3
    MUL DH          ; AX = linha * 3
    ADD AL, DL      ; AL = linha*3 + coluna
    XOR AH, AH
    MOV BX, AX
    
    POP_ALL
    RET
CALC_INDEX ENDP

; =================================================================
; PRINT_CHAR - imprime caractere em DL usando INT 21h AH=2
; =================================================================
PRINT_CHAR PROC
    PUSH_ALL
    MOV AH, 2
    INT 21h
    POP_ALL
    RET
PRINT_CHAR ENDP

; =================================================================
; PRINT_STRING - imprime string em DX terminada com '$' (INT 21h AH=9)
; =================================================================
PRINT_STRING PROC
    PUSH_ALL
    MOV AH, 9
    INT 21h
    POP_ALL
    RET
PRINT_STRING ENDP

; =================================================================
; AL = linha (0..2)
; AH = coluna (0..2)
; retorna BX = linha*3 + coluna
CALC_INDEX PROC
    PUSH_ALL
    
    MOV DL, AH      ; salvar coluna
    XOR AH, AH      ; AH=0 para MUL
    MOV DH, 3
    MUL DH          ; AX = linha * 3
    ADD AL, DL      ; AL = linha*3 + coluna
    XOR AH, AH
    MOV BX, AX
    
    POP_ALL
    RET
CALC_INDEX ENDP

; =================================================================
; PRINT_CHAR - imprime caractere em DL usando INT 21h AH=2
; =================================================================
PRINT_CHAR PROC
    PUSH_ALL
    MOV AH, 2
    INT 21h
    POP_ALL
    RET
PRINT_CHAR ENDP

; =================================================================
; PRINT_STRING - imprime string em DX terminada com '$' (INT 21h AH=9)
; =================================================================
PRINT_STRING PROC
    PUSH_ALL
    MOV AH, 9
    INT 21h
    POP_ALL
    RET
PRINT_STRING ENDP

; -------------------------
>>>>>>> Stashed changes
MAIN PROC
    ; Inicializa segmentos de dados
    MOV AX, @DATA
    MOV DS, AX
    MOV ES, AX

MENU_PRINCIPAL:
    ; Loop principal do menu
    LIMPAR_TELA        ; Limpa a tela
    CALL EXIBIR_MENU_SIMPLES ; Exibe menu principal
    CALL LER_OPCAO          ; Lê opção do usuário
    CALL PROCESSAR_OPCAO    ; Executa opção escolhida
    JMP MENU_PRINCIPAL      ; Volta ao menu (loop infinito)
MAIN ENDP

; ==================== PROCEDIMENTOS DO SISTEMA ====================

; ---------------------------------------------------------
; PROCEDIMENTO: EXIBIR_MENU_SIMPLES
; DESCRIÇÃO: Exibe o menu principal centralizado
; ENTRADA: Nenhuma
; SAÍDA: Menu exibido na tela
; ---------------------------------------------------------
EXIBIR_MENU_SIMPLES PROC
    LIMPAR_TELA
<<<<<<< Updated upstream
<<<<<<< Updated upstream
    
    ; Título do menu (amarelo)
    MOV DH, 5
    MOV DL, 33
    CALL POS_CURSOR
    MOV AL, COR_TITULO
    MOV DX, OFFSET T_Principal
    CALL PRINT_STR_COR
    
    ; Opção 1 - Regras (ciano)
    MOV DH, 7
    MOV DL, 30
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV AH, 02h
    MOV DL, '1'
    CALL IMPRIMIR_CARACTERE
    MOV DL, '.'
    CALL IMPRIMIR_CARACTERE
    MOV DL, ' '
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'R'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'E'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'G'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'R'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'A'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'S'
    CALL IMPRIMIR_CARACTERE
    
    ; Opção 2 - Jogar (ciano)
    MOV DH, 8
    MOV DL, 30
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV AH, 02h
    MOV DL, '2'
    CALL IMPRIMIR_CARACTERE
    MOV DL, '.'
    CALL IMPRIMIR_CARACTERE
    MOV DL, ' '
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'J'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'O'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'G'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'A'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'R'
    CALL IMPRIMIR_CARACTERE
    
    ; Opção 3 - Informações (ciano)
    MOV DH, 9
    MOV DL, 30
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV AH, 02h
    MOV DL, '3'
    CALL IMPRIMIR_CARACTERE
    MOV DL, '.'
    CALL IMPRIMIR_CARACTERE
    MOV DL, ' '
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'I'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'N'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'F'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'O'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'R'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'M'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'A'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'C'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'O'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'E'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'S'
    CALL IMPRIMIR_CARACTERE
    
    ; Opção 4 - Sair (vermelho)
    MOV DH, 10
    MOV DL, 30
    CALL POS_CURSOR
    MOV AL, COR_SAIR
    MOV AH, 02h
    MOV DL, '4'
    CALL IMPRIMIR_CARACTERE
    MOV DL, '.'
    CALL IMPRIMIR_CARACTERE
    MOV DL, ' '
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'S'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'A'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'I'
    CALL IMPRIMIR_CARACTERE
    MOV DL, 'R'
    CALL IMPRIMIR_CARACTERE
    
=======
=======
>>>>>>> Stashed changes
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
    LEA DX, MSG_INFO_DIFICULDADE
    INT 21h
    PULAR_LINHA

    MOV AH,9
    LEA DX, REGRA1
    INT 21h
    PULAR_LINHA

    ; Mostra regra correta baseada no modo
    MOV AL, MODO
    CMP AL, 2
    JE SHOW_CPU_RULE
    
    MOV AH,9
    LEA DX, REGRA2
    INT 21h
    PULAR_LINHA
    JMP SHOW_OTHER_RULES
    
SHOW_CPU_RULE:
    MOV AH,9
    LEA DX, REGRA2_CPU
    INT 21h
    PULAR_LINHA

SHOW_OTHER_RULES:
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
<<<<<<< Updated upstream
>>>>>>> Stashed changes
=======
>>>>>>> Stashed changes
    RET
EXIBIR_MENU_SIMPLES ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: EXIBIR_REGRAS_SIMPLES
; DESCRIÇÃO: Exibe as regras detalhadas do jogo
; ENTRADA: Nenhuma
; SAÍDA: Regras exibidas na tela
; ---------------------------------------------------------
EXIBIR_REGRAS_SIMPLES PROC
    LIMPAR_TELA
    
    ; Título
    MOV DH, 3
    MOV DL, 35
    CALL POS_CURSOR
    MOV AL, COR_TITULO
    MOV DX, OFFSET T_Principal
    CALL PRINT_STR_COR
    
    ; Exibe todas as regras detalhadas
    MOV DH, 5
    MOV DL, 20
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET REGRAS_LINHA1
    CALL PRINT_STR_COR
    
    MOV DH, 6
    MOV DL, 20
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET REGRAS_LINHA2
    CALL PRINT_STR_COR
    
    MOV DH, 7
    MOV DL, 20
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET REGRAS_LINHA3
    CALL PRINT_STR_COR
    
    MOV DH, 8
    MOV DL, 20
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET REGRAS_LINHA4
    CALL PRINT_STR_COR
    
    MOV DH, 9
    MOV DL, 20
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET REGRAS_LINHA5
    CALL PRINT_STR_COR
    
    MOV DH, 10
    MOV DL, 20
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET REGRAS_LINHA6
    CALL PRINT_STR_COR
    
    MOV DH, 11
    MOV DL, 20
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET REGRAS_LINHA7
    CALL PRINT_STR_COR
    
    MOV DH, 12
    MOV DL, 20
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET REGRAS_LINHA8
    CALL PRINT_STR_COR
    
    MOV DH, 13
    MOV DL, 20
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET REGRAS_LINHA9
    CALL PRINT_STR_COR
    
    MOV DH, 14
    MOV DL, 20
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET REGRAS_LINHA10
    CALL PRINT_STR_COR
    
    MOV DH, 15
    MOV DL, 20
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET REGRAS_LINHA11
    CALL PRINT_STR_COR
    
    MOV DH, 16
    MOV DL, 20
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET REGRAS_LINHA12
    CALL PRINT_STR_COR
    
    MOV DH, 17
    MOV DL, 20
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET REGRAS_LINHA13
    CALL PRINT_STR_COR
    
    ; Mensagem para voltar
    MOV DH, 20
    MOV DL, 25
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET MSG_VOLTAR
    CALL PRINT_STR_COR
    CALL AGUARDAR_TECLA
    RET
EXIBIR_REGRAS_SIMPLES ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: POS_CURSOR
; DESCRIÇÃO: Posiciona o cursor em coordenadas específicas
; ENTRADA: DH = linha, DL = coluna
; SAÍDA: Cursor posicionado
; ---------------------------------------------------------
POS_CURSOR PROC
    MOV AH, 02h      ; Função posicionar cursor
    MOV BH, 00h      ; Página de vídeo 0
    INT 10h          ; Chama interrupção de vídeo
    RET
POS_CURSOR ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: PRINT_STR
; DESCRIÇÃO: Imprime string terminada em '$'
; ENTRADA: DX = offset da string
; SAÍDA: String impressa na tela
; ---------------------------------------------------------
PRINT_STR PROC
    MOV AH, 09h      ; Função imprimir string
    INT 21h          ; Chama interrupção DOS
    RET
PRINT_STR ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: LER_OPCAO
; DESCRIÇÃO: Lê e valida opção do menu (1-4)
; ENTRADA: Nenhuma
; SAÍDA: AL = opção válida, OPCAO_ESCOL = opção
; ---------------------------------------------------------
LER_OPCAO PROC 
    ; Posiciona cursor para entrada
    MOV DH, 12
    MOV DL, 30
    CALL POS_CURSOR
    
    ; Mostra prompt
    MOV AL, COR_MENU
    MOV DX, OFFSET OPCAO
    CALL PRINT_STR_COR
    
    ; Lê caractere do teclado
    MOV AH, 01h
    INT 21h
    
    ; Valida se é 1, 2, 3 ou 4
    CMP AL, '1'
    JB OPCAO_ERRADA   ; Se menor que '1'
    CMP AL, '4'
    JA OPCAO_ERRADA   ; Se maior que '4'
    
    ; Opção válida - armazena
    MOV OPCAO_ESCOL, AL
    RET 

OPCAO_ERRADA:
    ; Mostra mensagem de erro
    MOV DH, 14
    MOV DL, 30
    CALL POS_CURSOR
    MOV AL, COR_ERRO
    MOV DX, OFFSET MSG_ERRO
    CALL PRINT_STR_COR
    CALL AGUARDAR_TECLA
    JMP LER_OPCAO    ; Tenta novamente
LER_OPCAO ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: PROCESSAR_OPCAO
; DESCRIÇÃO: Executa a opção escolhida no menu
; ENTRADA: OPCAO_ESCOL = opção (1-4)
; SAÍDA: Nenhuma (pode finalizar programa)
; ---------------------------------------------------------
PROCESSAR_OPCAO PROC 
    MOV AL, OPCAO_ESCOL
    
    ; Verifica qual opção foi escolhida
    CMP AL, '1'
    JE OP1           ; Regras
    CMP AL, '2'
    JE OP2           ; Jogar
    CMP AL, '3'
    JE OP3           ; Informações
    CMP AL, '4'
    JE OP4           ; Sair
    RET

OP1:
    CALL EXIBIR_REGRAS_SIMPLES
    RET 
OP2:
    CALL SELECIONAR_MODO
    RET
OP3:
    CALL EXIBIR_INFO_SIMPLES
    RET
OP4:
    ; Sai do programa
    LIMPAR_TELA
    MOV DH, 12
    MOV DL, 35
    CALL POS_CURSOR
    MOV AL, COR_SAIR
    MOV DX, OFFSET MSG_SAIR
    CALL PRINT_STR_COR
    CALL AGUARDAR_TECLA
    MOV AH, 4Ch      ; Termina programa
    INT 21h 
PROCESSAR_OPCAO ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: SELECIONAR_MODO
; DESCRIÇÃO: Permite escolher entre PvP e PvCPU
; ENTRADA: Nenhuma
; SAÍDA: MODO_JOGO definido (1 ou 2)
; ---------------------------------------------------------
SELECIONAR_MODO PROC
    LIMPAR_TELA
<<<<<<< Updated upstream
<<<<<<< Updated upstream
    
    ; Exibe título
    MOV DH, 5
    MOV DL, 33
    CALL POS_CURSOR
    MOV AL, COR_TITULO
    MOV DX, OFFSET MSG_MODOS
    CALL PRINT_STR_COR
    
    ; Exibe opções de modo
    MOV DH, 7
    MOV DL, 30
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET MSG_MODOPVP
    CALL PRINT_STR_COR
    
    MOV DH, 8
    MOV DL, 30
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET MSG_MODOPVC
    CALL PRINT_STR_COR
    
    ; Lê escolha do usuário
    MOV DH, 10
    MOV DL, 30
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET OPCAO
    CALL PRINT_STR_COR
    
    MOV AH, 01h
    INT 21h
    
    ; Processa escolha
    CMP AL, '1'
    JE MODO_PVP
    CMP AL, '2'
    JE MODO_PVCPU
    
    ; Opção inválida
    MOV DH, 12
    MOV DL, 30
    CALL POS_CURSOR
    MOV AL, COR_ERRO
    MOV DX, OFFSET MSG_ERRO
    CALL PRINT_STR_COR
    CALL AGUARDAR_TECLA
    JMP SELECIONAR_MODO  ; Tenta novamente
    
MODO_PVP:
    MOV MODO_JOGO, 1     ; Player vs Player
    JMP INICIAR_J
MODO_PVCPU:
    MOV MODO_JOGO, 2     ; Player vs CPU
INICIAR_J:
    CALL INICIAR_JOGO    ; Inicia o jogo
    RET
SELECIONAR_MODO ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: EXIBIR_INFO_SIMPLES
; DESCRIÇÃO: Exibe informações dos desenvolvedores
; ENTRADA: Nenhuma
; SAÍDA: Informações exibidas na tela
; ---------------------------------------------------------
EXIBIR_INFO_SIMPLES PROC
    LIMPAR_TELA
    
    ; Título
    MOV DH, 5
    MOV DL, 32
    CALL POS_CURSOR
    MOV AL, COR_TITULO
    MOV DX, OFFSET T_Principal
    CALL PRINT_STR_COR
    
    ; Desenvolvedora 1
    MOV DH, 7
    MOV DL, 25
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET INFO_NOME1
    CALL PRINT_STR_COR
    
    ; RA 1
    MOV DH, 8
    MOV DL, 25
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET INFO_RA1
    CALL PRINT_STR_COR
    
    ; Desenvolvedora 2
    MOV DH, 10
    MOV DL, 25
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET INFO_NOME2
    CALL PRINT_STR_COR
    
    ; RA 2
    MOV DH, 11
    MOV DL, 25
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET INFO_RA2
    CALL PRINT_STR_COR
    
    ; Mensagem para voltar
    MOV DH, 14
    MOV DL, 25
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET MSG_VOLTAR
    CALL PRINT_STR_COR
    CALL AGUARDAR_TECLA
    RET
EXIBIR_INFO_SIMPLES ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: AGUARDAR_TECLA
; DESCRIÇÃO: Aguarda pressionamento de qualquer tecla
; ENTRADA: Nenhuma
; SAÍDA: Nenhuma (espera entrada)
; ---------------------------------------------------------
AGUARDAR_TECLA PROC
    MOV AH, 00h      ; Função ler tecla
    INT 16h          ; Chama interrupção de teclado
    RET
AGUARDAR_TECLA ENDP

; ==================== SISTEMA DE CORES ====================

; ---------------------------------------------------------
; PROCEDIMENTO: DEFINIR_COR
; DESCRIÇÃO: Define a cor do texto
; ENTRADA: AL = código da cor
; SAÍDA: Cor definida
; ---------------------------------------------------------
DEFINIR_COR PROC
    MOV AH, 09h
    MOV BH, 00h
    MOV BL, AL      ; Cor em BL
    MOV CX, 1       ; Apenas 1 caractere
    INT 10h
=======
=======
>>>>>>> Stashed changes
    MOV AH,9
    LEA DX, MODEMSG
    INT 21h

SELECIONAR_LOOP:
    TECLA
    CMP AL,'1'
    JE SET_MODE_1
    CMP AL,'2'
    JE SET_MODE_2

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

SELECIONAR_DIFICULDADES PROC
    LIMPAR_TELA
    MOV AH,9
    LEA DX, MSG_DIFICULDADE
    INT 21h
    PULAR_LINHA

DIF_LOOP:
    TECLA
    CMP AL,'1'
    JE SET_FACIL
    CMP AL,'2'
    JE SET_MEDIO
    CMP AL,'3'
    JE SET_DIFICIL

    MOV AH,9
    LEA DX, MSG_OPCAO
    INT 21h
    ESPERAR_TECLA
    JMP DIF_LOOP

SET_FACIL:
    MOV NIVEL,1
    RET
SET_MEDIO:
    MOV NIVEL,2
    RET
SET_DIFICIL:
    MOV NIVEL,3
    RET
SELECIONAR_DIFICULDADES ENDP

; -------------------------
INICIALIZACAO PROC
    MOV JOGADOR,'1'
    MOV ATUAL,'X'
    MOV MOVES,0
    MOV DONE,0
    MOV DR,0

    ; Inicializa tabuleiro com espaços vazios
    MOV SI, 0
    MOV CX, 9
INILOP:
    MOV [TABULEIRO + SI], ' '
    INC SI
    LOOP INILOP
    RET
INICIALIZACAO ENDP

; -------------------------
JOGO_LOOP PROC
MAIN_LOOP:
    LIMPAR_TELA
    CALL EXIBIR_TABULEIRO

        ; Verifica se o jogo acabou
        MOV AL, DONE
        CMP AL, 1
        JNE SKIP_FIM_JOGO
        JMP FIM_JOGO
    SKIP_FIM_JOGO:
        MOV AL, MODO
        CMP AL,2
        JNE JOGADOR1_VEZ
        MOV AL, JOGADOR
        CMP AL,'2'
        JE CPU_VEZ

JOGADOR1_VEZ:
    MOV AH,9
    LEA DX, MSG_INSTRU
    INT 21h
    CALL INPUT
    JMP APOS_JOGADA

CPU_VEZ:
    CALL CPU_JOGADA

APOS_JOGADA:
    ; Checar vitória
    CALL IS_WIN
    CMP AL,1
    JE FIM_VITORIA

    ; Checar empate
    MOV AL, MOVES
    CMP AL, 9
    JL CONTINUAR_JOGO
    MOV DR,1
    MOV DONE,1
    JMP FIM_EMPATE

CONTINUAR_JOGO:
    CALL TROCA_JOGADOR
    JMP MAIN_LOOP

FIM_VITORIA:
    MOV DONE,1
    LIMPAR_TELA
    CALL EXIBIR_TABULEIRO
    CALL MOSTRAR_VENCEDOR
    JMP PERGUNTA_REINICIAR

FIM_EMPATE:
    LIMPAR_TELA
    CALL EXIBIR_TABULEIRO
    MOV AH,9
    LEA DX, MSG_EMPATE
    INT 21h
    JMP PERGUNTA_REINICIAR

FIM_JOGO:
    ; Já mostrou resultado, só pergunta reiniciar
    JMP PERGUNTA_REINICIAR

PERGUNTA_REINICIAR:
    MOV AH,9
    LEA DX, TENT
    INT 21h
    TECLA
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
    JMP MAIN_LOOP

SAI:
    RET
JOGO_LOOP ENDP

; -------------------------
INPUT PROC
    ; ler linha
LER_LINHA:
    MOV AH,1
    INT 21h
    CMP AL,'1'
    JB LER_LINHA
    CMP AL,'3'
    JA LER_LINHA
    SUB AL,'1'      ; Converter para 0-2
    MOV BL,AL       ; BL = linha (0..2)

    ; ler coluna
LER_COLUNA:
    MOV AH,1
    INT 21h
    CMP AL,'1'
    JB LER_COLUNA
    CMP AL,'3'
    JA LER_COLUNA
    SUB AL,'1'      ; Converter para 0-2
    MOV BH,AL       ; BH = coluna (0..2)

    ; converter linha+coluna para índice
    MOV AL,BL       ; linha
    MOV AH,BH       ; coluna
    CALL CALC_INDEX ; BX = índice linear

    ; verificar se a casa está vazia
    MOV AL,[TABULEIRO+BX]
    CMP AL,' '      ; espaço é casa livre
    JNE POS_OCUPADA
    
    ; jogar - CORREÇÃO: usar DL que contém ATUAL
    MOV DL, ATUAL
    MOV [TABULEIRO+BX], DL
    INC MOVES
    RET

POS_OCUPADA:
    MOV AH,9
    LEA DX, MSG_INVALIDA
    INT 21h
    ESPERAR_TECLA
    JMP INPUT
INPUT ENDP

; -------------------------
EXIBIR_TABULEIRO PROC
    ; linha 0
    MOV AL,0
    MOV AH,0
    CALL PRINT_CELL
    MOV DL,'|'
    CALL PRINT_CHAR

    MOV AL,0
    MOV AH,1
    CALL PRINT_CELL
    MOV DL,'|'
    CALL PRINT_CHAR

    MOV AL,0
    MOV AH,2
    CALL PRINT_CELL
    CALL NOVA_LINHA

    ; separador
    MOV DX, OFFSET SEP_BORDAS
    CALL PRINT_STRING

    ; linha 1
    MOV AL,1
    MOV AH,0
    CALL PRINT_CELL
    MOV DL,'|'
    CALL PRINT_CHAR

    MOV AL,1
    MOV AH,1
    CALL PRINT_CELL
    MOV DL,'|'
    CALL PRINT_CHAR

    MOV AL,1
    MOV AH,2
    CALL PRINT_CELL
    CALL NOVA_LINHA

    ; separador
    MOV DX, OFFSET SEP_BORDAS
    CALL PRINT_STRING

    ; linha 2
    MOV AL,2
    MOV AH,0
    CALL PRINT_CELL
    MOV DL,'|'
    CALL PRINT_CHAR
<<<<<<< Updated upstream

    MOV AL,2
    MOV AH,1
    CALL PRINT_CELL
    MOV DL,'|'
    CALL PRINT_CHAR

    MOV AL,2
    MOV AH,2
    CALL PRINT_CELL
    CALL NOVA_LINHA

>>>>>>> Stashed changes
=======

    MOV AL,2
    MOV AH,1
    CALL PRINT_CELL
    MOV DL,'|'
    CALL PRINT_CHAR

    MOV AL,2
    MOV AH,2
    CALL PRINT_CELL
    CALL NOVA_LINHA

>>>>>>> Stashed changes
    RET
DEFINIR_COR ENDP

<<<<<<< Updated upstream
<<<<<<< Updated upstream
; ---------------------------------------------------------
; PROCEDIMENTO: IMPRIMIR_CARACTERE
; DESCRIÇÃO: Imprime caractere com cor
; ENTRADA: DL = caractere, AL = cor
; SAÍDA: Caractere impresso com cor
; ---------------------------------------------------------
IMPRIMIR_CARACTERE PROC
    PUSH AX
    CALL DEFINIR_COR
    MOV AH, 02h
    INT 21h
    POP AX
    RET
IMPRIMIR_CARACTERE ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: PRINT_STR_COR
; DESCRIÇÃO: Imprime string com cor
; ENTRADA: DX = offset string, AL = cor
; SAÍDA: String colorida impressa
; ---------------------------------------------------------
PRINT_STR_COR PROC
    PUSH SI
    MOV SI, DX
IMPRIMIR_LOOP:
    MOV DL, [SI]
    CMP DL, '$'
    JE FIM_IMPRIMIR
    CALL IMPRIMIR_CARACTERE
    INC SI
    JMP IMPRIMIR_LOOP
FIM_IMPRIMIR:
    POP SI
    RET
PRINT_STR_COR ENDP

; ==================== LÓGICA DO JOGO DA VELHA ====================

; ---------------------------------------------------------
; PROCEDIMENTO: INICIAR_JOGO
; DESCRIÇÃO: Loop principal do jogo da velha
; ENTRADA: MODO_JOGO definido
; SAÍDA: Nenhuma (executa até fim do jogo)
; ---------------------------------------------------------
INICIAR_JOGO PROC 
    CALL INIC_TABULEIRO  ; Inicializa tabuleiro

JOGO_LOOP: 
; Loop principal do jogo
    LIMPAR_TELA 
    
    CALL IMPRIMIR_TAB    ; Mostra tabuleiro
    CALL VERIFICAR_FIM   ; Verifica se jogo acabou
    CMP VENCEDOR, 0 
    JNE FIM_JOGO         ; Se tem vencedor ou empate
    
; Decide de quem é a vez
    CMP MODO_JOGO, 2
    JNE VEZ_JOGADOR      ; Modo PvP - sempre jogador
    CMP JOGADOR_ATUAL, 'O'
    JE VEZ_CPU           ; Modo PvCPU - CPU joga como 'O'
    
VEZ_JOGADOR:
    CALL MOSTRAR_VEZ     ; Mostra vez do jogador
    CALL LER_JOGADA      ; Lê jogada do usuário
    JMP PROCESSAR_J

VEZ_CPU:
    CALL JOGADA_CPU      ; CPU faz jogada

PROCESSAR_J:
    CALL PROCESSAR_JOGADA ; Registra jogada no tabuleiro
    CALL ALTERNAR_JOGADOR ; Passa vez para outro jogador
    JMP JOGO_LOOP        ; Continua loop

FIM_JOGO: 
    CALL MOSTRAR_RESULTADO ; Mostra resultado final
    CALL AGUARDAR_TECLA
    RET 
INICIAR_JOGO ENDP 

; ==================== INTELIGÊNCIA ARTIFICIAL DA CPU ====================

; ---------------------------------------------------------
; PROCEDIMENTO: JOGADA_CPU
; DESCRIÇÃO: Executa estratégia de jogo da CPU
; ENTRADA: Tabuleiro atual
; SAÍDA: POSICAO_IN = posição escolhida (0-8)
; LÓGICA: Prioridade: 1-Vencer, 2-Bloquear, 3-Centro, 4-Cantos, 5-Aleatório
; ---------------------------------------------------------
JOGADA_CPU PROC
    ; Mostra mensagem indicando jogada da CPU
    MOV DH, 18
    MOV DL, 30
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET MSG_CPU_JOG
    CALL PRINT_STR_COR
    
    ; Pequena pausa para visualização
    MOV CX, 0FFFFh
PAUSA_CPU:
    LOOP PAUSA_CPU
    
    ; Estratégia em ordem de prioridade:
    MOV POSICAO_IN, -1   ; Inicializa como inválida
    
    ; 1. Tenta vencer (completar linha/coluna/diagonal)
    CALL CPU_TENTA_VENCER
    CMP POSICAO_IN, -1
    JNE FIM_CPU_JOGADA   ; Se encontrou, usa esta jogada
    
    ; 2. Tenta bloquear jogador (impedir vitória)
    CALL CPU_BLOQUEIA_JOGADOR
    CMP POSICAO_IN, -1
    JNE FIM_CPU_JOGADA
    
    ; 3. Joga no centro se disponível
    CALL CPU_JOGAR_CENTRO
    CMP POSICAO_IN, -1
    JNE FIM_CPU_JOGADA
    
    ; 4. Joga em canto vazio
    CALL CPU_JOGAR_CANTO
    CMP POSICAO_IN, -1
    JNE FIM_CPU_JOGADA
    
    ; 5. Joga em qualquer posição livre (fallback)
    CALL CPU_JOGAR_ALEATORIO
    
FIM_CPU_JOGADA:
    RET
JOGADA_CPU ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: CPU_TENTA_VENCER
; DESCRIÇÃO: Procura oportunidade de vencer o jogo
; ENTRADA: Tabuleiro atual
; SAÍDA: POSICAO_IN = posição para vencer, ou -1 se não encontrou
; LÓGICA: Verifica linhas com 2 'O' e uma posição vazia
; ---------------------------------------------------------
CPU_TENTA_VENCER PROC
    MOV POSICAO_IN, -1
    
    ; Verifica linhas para vencer
    MOV SI, OFFSET TABULEIRO_DATA
    MOV CX, 3           ; 3 linhas para verificar
    MOV DL, 0           ; Posição inicial (linha 1)
    
VER_LINHA_VENCER:
    ; Conta quantos 'O' tem na linha atual
    MOV BL, 0           ; Contador de 'O'
    CMP BYTE PTR [SI], 'O'
    JNE CHECK1_V
    INC BL
CHECK1_V:
    CMP BYTE PTR [SI+1], 'O'
    JNE CHECK2_V
    INC BL
CHECK2_V:
    CMP BYTE PTR [SI+2], 'O'
    JNE CHECK_COUNT_V
    INC BL
    
CHECK_COUNT_V:
    ; Se tem 2 'O', procura posição vazia para completar
    CMP BL, 2
    JNE PROX_LINHA_V
    
    ; Verifica cada posição da linha
    CMP BYTE PTR [SI], 'X'
    JE CHECK_POS1_V
    CMP BYTE PTR [SI], 'O'
    JE CHECK_POS1_V
    ; Posição 0 vazia - usa para vencer
    MOV POSICAO_IN, DL
    JMP FIM_VENCER
    
CHECK_POS1_V:
    CMP BYTE PTR [SI+1], 'X'
    JE CHECK_POS2_V
    CMP BYTE PTR [SI+1], 'O'
    JE CHECK_POS2_V
    ; Posição 1 vazia
    MOV AL, DL
    INC AL
    MOV POSICAO_IN, AL
    JMP FIM_VENCER
    
CHECK_POS2_V:
    CMP BYTE PTR [SI+2], 'X'
    JE PROX_LINHA_V
    CMP BYTE PTR [SI+2], 'O'
    JE PROX_LINHA_V
    ; Posição 2 vazia
    MOV AL, DL
    ADD AL, 2
    MOV POSICAO_IN, AL
    JMP FIM_VENCER
    
PROX_LINHA_V:
    ; Próxima linha
    ADD SI, 3
    ADD DL, 3
    LOOP VER_LINHA_VENCER
    
FIM_VENCER:
    RET
CPU_TENTA_VENCER ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: CPU_BLOQUEIA_JOGADOR
; DESCRIÇÃO: Procura e bloqueia jogadas de vitória do oponente
; ENTRADA: Tabuleiro atual
; SAÍDA: POSICAO_IN = posição para bloquear, ou -1
; ---------------------------------------------------------
CPU_BLOQUEIA_JOGADOR PROC
    MOV POSICAO_IN, -1
    
    ; Verifica linhas para bloquear
    MOV SI, OFFSET TABULEIRO_DATA
    MOV CX, 3
    MOV DL, 0
    
VER_LINHA_BLOQUEAR:
    ; Conta quantos 'X' tem na linha atual
    MOV BL, 0
    CMP BYTE PTR [SI], 'X'
    JNE CHECK1_B
    INC BL
CHECK1_B:
    CMP BYTE PTR [SI+1], 'X'
    JNE CHECK2_B
    INC BL
CHECK2_B:
    CMP BYTE PTR [SI+2], 'X'
    JNE CHECK_COUNT_B
    INC BL
    
CHECK_COUNT_B:
    ; Se tem 2 'X', procura posição vazia para bloquear
    CMP BL, 2
    JNE PROX_LINHA_B
    
    ; Verifica cada posição da linha
    CMP BYTE PTR [SI], 'X'
    JE CHECK_POS1_B
    CMP BYTE PTR [SI], 'O'
    JE CHECK_POS1_B
    ; Posição 0 vazia - usa para bloquear
    MOV POSICAO_IN, DL
    JMP FIM_BLOQUEAR
    
CHECK_POS1_B:
    CMP BYTE PTR [SI+1], 'X'
    JE CHECK_POS2_B
    CMP BYTE PTR [SI+1], 'O'
    JE CHECK_POS2_B
    ; Posição 1 vazia
    MOV AL, DL
    INC AL
    MOV POSICAO_IN, AL
    JMP FIM_BLOQUEAR
    
CHECK_POS2_B:
    CMP BYTE PTR [SI+2], 'X'
    JE PROX_LINHA_B
    CMP BYTE PTR [SI+2], 'O'
    JE PROX_LINHA_B
    ; Posição 2 vazia
    MOV AL, DL
    ADD AL, 2
    MOV POSICAO_IN, AL
    JMP FIM_BLOQUEAR
    
PROX_LINHA_B:
    ADD SI, 3
    ADD DL, 3
    LOOP VER_LINHA_BLOQUEAR
    
FIM_BLOQUEAR:
    RET
CPU_BLOQUEIA_JOGADOR ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: CPU_JOGAR_CENTRO
; DESCRIÇÃO: Joga no centro se disponível
; ENTRADA: Tabuleiro atual
; SAÍDA: POSICAO_IN = 4 (centro) ou -1
; ---------------------------------------------------------
CPU_JOGAR_CENTRO PROC
    MOV POSICAO_IN, -1
    ; Verifica se o centro (posição 4) está livre
    MOV SI, OFFSET TABULEIRO_DATA
    ADD SI, 4
    CMP BYTE PTR [SI], '5'  ; Centro ainda tem '5' (não jogado)?
    JNE FIM_CPU_CENTRO
    MOV POSICAO_IN, 4       ; Joga no centro
FIM_CPU_CENTRO:
    RET
CPU_JOGAR_CENTRO ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: CPU_JOGAR_CANTO
; DESCRIÇÃO: Joga em algum canto vazio
; ENTRADA: Tabuleiro atual
; SAÍDA: POSICAO_IN = posição do canto ou -1
; LÓGICA: Verifica cantos 0, 2, 6, 8 em ordem
; ---------------------------------------------------------
CPU_JOGAR_CANTO PROC
    MOV POSICAO_IN, -1
    
    ; Verifica canto 0 (superior esquerdo)
    MOV SI, OFFSET TABULEIRO_DATA
    CMP BYTE PTR [SI], '1'  ; Ainda tem '1'?
    JNE CHECK_CANTO2
    MOV POSICAO_IN, 0
    JMP FIM_CPU_CANTO
    
CHECK_CANTO2:
    ; Verifica canto 2 (superior direito)
    MOV SI, OFFSET TABULEIRO_DATA
    ADD SI, 2
    CMP BYTE PTR [SI], '3'
    JNE CHECK_CANTO3
    MOV POSICAO_IN, 2
    JMP FIM_CPU_CANTO
    
CHECK_CANTO3:
    ; Verifica canto 6 (inferior esquerdo)
    MOV SI, OFFSET TABULEIRO_DATA
    ADD SI, 6
    CMP BYTE PTR [SI], '7'
    JNE CHECK_CANTO4
    MOV POSICAO_IN, 6
    JMP FIM_CPU_CANTO
    
CHECK_CANTO4:
    ; Verifica canto 8 (inferior direito)
    MOV SI, OFFSET TABULEIRO_DATA
    ADD SI, 8
    CMP BYTE PTR [SI], '9'
    JNE FIM_CPU_CANTO
    MOV POSICAO_IN, 8
    
FIM_CPU_CANTO:
    RET
CPU_JOGAR_CANTO ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: CPU_JOGAR_ALEATORIO
; DESCRIÇÃO: Encontra primeira posição livre
; ENTRADA: Tabuleiro atual
; SAÍDA: POSICAO_IN = primeira posição livre encontrada
; LÓGICA: Percorre tabuleiro procurando números (1-9)
; ---------------------------------------------------------
CPU_JOGAR_ALEATORIO PROC
    ; Encontra primeira posição livre
    MOV CX, 9              ; 9 posições para verificar
    MOV DL, 0              ; Posição inicial
    MOV SI, OFFSET TABULEIRO_DATA
    
PROCURAR_LIVRE:
    ; Verifica se é um número (indica posição livre)
    CMP BYTE PTR [SI], '1'
    JB PROX_POS           ; Se < '1', ocupada
    CMP BYTE PTR [SI], '9'
    JA PROX_POS           ; Se > '9', ocupada
    
    ; Encontrou posição livre
    MOV POSICAO_IN, DL
    JMP FIM_CPU_ALEATORIO
    
PROX_POS:
    ; Próxima posição
    INC SI
    INC DL
    LOOP PROCURAR_LIVRE
    
FIM_CPU_ALEATORIO:
    RET
CPU_JOGAR_ALEATORIO ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: INIC_TABULEIRO
; DESCRIÇÃO: Reinicializa o tabuleiro para estado inicial
; ENTRADA: Nenhuma
; SAÍDA: Tabuleiro resetado, variáveis reiniciadas
; ---------------------------------------------------------
INIC_TABULEIRO PROC  
    ; Preenche tabuleiro com números 1-9
    MOV SI, OFFSET TABULEIRO_DATA
    MOV AL, '1'           ; Começa com '1'
    MOV CX, 9             ; 9 posições
    
REINICIAR_LOOP: 
    MOV [SI], AL          ; Coloca número na posição
    INC AL                ; Próximo número
    INC SI                ; Próxima posição
    LOOP REINICIAR_LOOP
    
    ; Reinicia variáveis do jogo
    MOV JOGADOR_ATUAL, 'X' ; X começa
    MOV VENCEDOR, 0       ; Sem vencedor
    MOV JOGADAS, 0        ; Zero jogadas
    RET 
INIC_TABULEIRO ENDP 

; ---------------------------------------------------------
; PROCEDIMENTO: IMPRIMIR_TAB
; DESCRIÇÃO: Exibe o tabuleiro formatado e colorido na tela
; ENTRADA: Tabuleiro atual
; SAÍDA: Tabuleiro exibido com cores
; ---------------------------------------------------------
IMPRIMIR_TAB PROC
    ; Título do tabuleiro (amarelo)
    MOV DH, 5 
    MOV DL, 35 
    CALL POS_CURSOR
    MOV AL, COR_TITULO
    MOV DX, OFFSET T_TABULEIRO
    CALL PRINT_STR_COR
    
    ; Imprime linha 1 (posições 0,1,2) - estrutura amarela
    MOV DH, 7
    MOV DL, 35
    CALL POS_CURSOR
    MOV SI, OFFSET TABULEIRO_DATA
    CALL IMPRIMIR_LINHA_TAB_COR
    
    ; Linha separadora (amarela)
    MOV DH, 8
    MOV DL, 35
    CALL POS_CURSOR
    MOV AL, COR_TABULEIRO
    MOV DX, OFFSET LINHA_SEPARADORA
    CALL PRINT_STR_COR
    
    ; Imprime linha 2 (posições 3,4,5)
    MOV DH, 9
    MOV DL, 35
    CALL POS_CURSOR
    MOV SI, OFFSET TABULEIRO_DATA
    ADD SI, 3
    CALL IMPRIMIR_LINHA_TAB_COR
    
    ; Linha separadora (amarela)
    MOV DH, 10
    MOV DL, 35
    CALL POS_CURSOR
    MOV AL, COR_TABULEIRO
    MOV DX, OFFSET LINHA_SEPARADORA
    CALL PRINT_STR_COR
    
    ; Imprime linha 3 (posições 6,7,8)
    MOV DH, 11
    MOV DL, 35
    CALL POS_CURSOR
    MOV SI, OFFSET TABULEIRO_DATA
    ADD SI, 6
    CALL IMPRIMIR_LINHA_TAB_COR
    
    RET 
IMPRIMIR_TAB ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: IMPRIMIR_LINHA_TAB_COR
; DESCRIÇÃO: Exibe uma linha do tabuleiro formatada e colorida
; ENTRADA: SI = início da linha no tabuleiro
; SAÍDA: Linha exibida no formato " X | X | X " com cores
; ---------------------------------------------------------
IMPRIMIR_LINHA_TAB_COR PROC
    ; Primeira célula: " X "
    MOV AL, COR_TABULEIRO  ; Estrutura em amarelo
    MOV DL, ' '
    CALL IMPRIMIR_CARACTERE
    
    MOV DL, [SI]           ; Caractere da posição
    CALL DEFINIR_COR_CELULA ; Define cor baseada no conteúdo
    CALL IMPRIMIR_CARACTERE
    
    MOV AL, COR_TABULEIRO  ; Volta para cor da estrutura
    MOV DL, ' '
    CALL IMPRIMIR_CARACTERE
    
    ; Separador: "|"
    MOV DL, '|'
    CALL IMPRIMIR_CARACTERE
    
    ; Segunda célula: " X "
    MOV DL, ' '
    CALL IMPRIMIR_CARACTERE
    
    MOV DL, [SI+1]         ; Segundo caractere
    CALL DEFINIR_COR_CELULA
    CALL IMPRIMIR_CARACTERE
    
    MOV AL, COR_TABULEIRO  ; Volta para cor da estrutura
    MOV DL, ' '
    CALL IMPRIMIR_CARACTERE
    
    ; Separador: "|"
    MOV DL, '|'
    CALL IMPRIMIR_CARACTERE
    
    ; Terceira célula: " X "
    MOV DL, ' '
    CALL IMPRIMIR_CARACTERE
    
    MOV DL, [SI+2]         ; Terceiro caractere
    CALL DEFINIR_COR_CELULA
    CALL IMPRIMIR_CARACTERE
    
    MOV AL, COR_TABULEIRO  ; Volta para cor da estrutura
    MOV DL, ' '
    CALL IMPRIMIR_CARACTERE
    
    RET
IMPRIMIR_LINHA_TAB_COR ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: DEFINIR_COR_CELULA
; DESCRIÇÃO: Define a cor apropriada para cada célula do tabuleiro
; ENTRADA: DL = caractere da célula ('X', 'O' ou número)
; SAÍDA: AL = cor definida
; ---------------------------------------------------------
DEFINIR_COR_CELULA PROC
    CMP DL, 'X'
    JE COR_X_CELL
    CMP DL, 'O' 
    JE COR_O_CELL
    MOV AL, COR_NORMAL  ; Números em cinza claro
    RET
COR_X_CELL:
    MOV AL, COR_X       ; X em vermelho
    RET
COR_O_CELL:
    MOV AL, COR_O       ; O em verde
    RET
DEFINIR_COR_CELULA ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: MOSTRAR_VEZ
; DESCRIÇÃO: Exibe de quem é a vez de jogar
; ENTRADA: JOGADOR_ATUAL
; SAÍDA: Mensagem exibida
; ---------------------------------------------------------
MOSTRAR_VEZ PROC
    MOV DH, 13
    MOV DL, 32 
    CALL POS_CURSOR
    MOV AL, COR_NORMAL
    MOV DX, OFFSET MSG_JOGADOR 
    CALL PRINT_STR_COR
    
    ; Define cor baseada no jogador atual
    CMP JOGADOR_ATUAL, 'X'
    JE COR_JOGADOR_X
    MOV AL, COR_O  ; Verde para O
    JMP IMPRIMIR_JOGADOR
COR_JOGADOR_X:
    MOV AL, COR_X  ; Vermelho para X
IMPRIMIR_JOGADOR:
    MOV AH, 02h
    MOV DL, JOGADOR_ATUAL
    CALL IMPRIMIR_CARACTERE
    RET 
MOSTRAR_VEZ ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: LER_JOGADA
; DESCRIÇÃO: Lê e valida jogada do usuário
; ENTRADA: Nenhuma
; SAÍDA: LINHA_IN, COLUNA_IN, POSICAO_IN válidos
; ---------------------------------------------------------
LER_JOGADA PROC
LER_NOVA: 
    ; Lê linha
    MOV DH, 15
    MOV DL, 32 
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET MSG_LINHA
    CALL PRINT_STR_COR
    MOV AH, 01h
    INT 21h 
    SUB AL, '0'           ; Converte ASCII para número
    MOV LINHA_IN, AL 
    
    ; Lê coluna
    MOV DH, 16 
    MOV DL, 32 
    CALL POS_CURSOR
    MOV AL, COR_MENU
    MOV DX, OFFSET MSG_COLUNA 
    CALL PRINT_STR_COR
    MOV AH, 01h
    INT 21h 
    SUB AL, '0'
    MOV COLUNA_IN, AL 
    
    ; Valida entrada (1-3)
    CMP LINHA_IN, 1
    JB INVALIDA
    CMP LINHA_IN, 3 
    JA INVALIDA
    CMP COLUNA_IN, 1
    JB INVALIDA
    CMP COLUNA_IN, 3
    JA INVALIDA
    
    ; Calcula posição na matriz: (linha-1)*3 + (coluna-1)
    MOV AL, LINHA_IN
    DEC AL                ; linha-1 (0,1,2)
    MOV BL, 3 
    MUL BL                ; (linha-1)*3
    MOV BL, COLUNA_IN
    DEC BL                ; coluna-1 (0,1,2)
    ADD AL, BL            ; posição final (0-8)
    MOV POSICAO_IN, AL 
    
    ; Verifica se posição está livre
    MOV SI, OFFSET TABULEIRO_DATA
    MOV BL, POSICAO_IN
    MOV BH, 0 
    ADD SI, BX 
    MOV AL, [SI]
    CMP AL, 'X'
    JE OCUPADA
    CMP AL, 'O'
    JE OCUPADA
    RET                   ; Posição válida e livre

INVALIDA: 
OCUPADA:
    ; Trata entrada inválida ou posição ocupada
    MOV DH, 18
    MOV DL, 32 
    CALL POS_CURSOR
    MOV AL, COR_ERRO
    MOV DX, OFFSET MSG_POS_INV
    CALL PRINT_STR_COR
    CALL AGUARDAR_TECLA
    
    ; Redesenha tela para nova tentativa
    LIMPAR_TELA
    CALL IMPRIMIR_TAB
    CALL MOSTRAR_VEZ
    
    JMP LER_NOVA          ; Tenta novamente
LER_JOGADA ENDP 

; ---------------------------------------------------------
; PROCEDIMENTO: PROCESSAR_JOGADA
; DESCRIÇÃO: Registra jogada no tabuleiro
; ENTRADA: POSICAO_IN, JOGADOR_ATUAL
; SAÍDA: Tabuleiro atualizado, JOGADAS incrementado
; ---------------------------------------------------------
PROCESSAR_JOGADA PROC
    ; Encontra posição no tabuleiro
    MOV SI, OFFSET TABULEIRO_DATA
    MOV BL, POSICAO_IN
    MOV BH, 0 
    ADD SI, BX 
    
    ; Coloca símbolo do jogador na posição
    MOV AL, JOGADOR_ATUAL
    MOV [SI], AL
    
    ; Incrementa contador de jogadas
    INC JOGADAS
    RET
PROCESSAR_JOGADA ENDP 

; ---------------------------------------------------------
; PROCEDIMENTO: ALTERNAR_JOGADOR
; DESCRIÇÃO: Alterna entre jogadores X e O
; ENTRADA: JOGADOR_ATUAL
; SAÍDA: JOGADOR_ATUAL alternado
; ---------------------------------------------------------
ALTERNAR_JOGADOR PROC
    CMP JOGADOR_ATUAL, 'X'
    JE TROCAR_O
    MOV JOGADOR_ATUAL, 'X'  ; X joga
    RET 
TROCAR_O: 
    MOV JOGADOR_ATUAL, 'O'  ; O joga
    RET 
ALTERNAR_JOGADOR ENDP

; ---------------------------------------------------------
; PROCEDIMENTO: VERIFICAR_FIM
; DESCRIÇÃO: Verifica se o jogo terminou (vitória ou empate)
; ENTRADA: Tabuleiro atual, JOGADAS
; SAÍDA: VENCEDOR definido (X, O, E) ou 0 se continua
; ---------------------------------------------------------
VERIFICAR_FIM PROC 
    CALL VER_LINHAS      ; Verifica linhas
    CALL VER_COLUNAS     ; Verifica colunas
    CALL VER_DIAGONAIS   ; Verifica diagonais
    CALL VER_EMPATE      ; Verifica empate
    RET 
VERIFICAR_FIM ENDP 

; ---------------------------------------------------------
; PROCEDIMENTO: VER_LINHAS
; DESCRIÇÃO: Verifica se alguma linha está completa
; ENTRADA: Tabuleiro
; SAÍDA: VENCEDOR se linha completa
; ---------------------------------------------------------
VER_LINHAS PROC
    MOV SI, OFFSET TABULEIRO_DATA
    MOV CX, 3 
VER_LINHA: 
    ; Verifica se todos elementos da linha são iguais
    MOV AL, [SI]
    CMP AL, [SI+1]
    JNE PROX_LINHA
    CMP AL, [SI+2]
    JNE PROX_LINHA
    ; Linha completa - define vencedor
    MOV VENCEDOR, AL
    RET 
PROX_LINHA:
    ADD SI, 3            ; Próxima linha
    LOOP VER_LINHA
    RET
VER_LINHAS ENDP 

; ---------------------------------------------------------
; PROCEDIMENTO: VER_COLUNAS
; DESCRIÇÃO: Verifica se alguma coluna está completa
; ENTRADA: Tabuleiro
; SAÍDA: VENCEDOR se coluna completa
; ---------------------------------------------------------
VER_COLUNAS PROC
    MOV CX, 3 
VER_COL: 
    ; Verifica coluna (elementos separados por 3 posições)
    MOV SI, OFFSET TABULEIRO_DATA
    ADD SI, CX 
    DEC SI 
    MOV AL, [SI]         ; Elemento superior
    CMP AL, [SI+3]       ; Elemento do meio
    JNE PROX_COL
    CMP AL, [SI+6]       ; Elemento inferior
    JNE PROX_COL
    ; Coluna completa
    MOV VENCEDOR, AL
    RET
PROX_COL: 
    LOOP VER_COL
    RET 
VER_COLUNAS ENDP 

; ---------------------------------------------------------
; PROCEDIMENTO: VER_DIAGONAIS
; DESCRIÇÃO: Verifica diagonais principal e secundária
; ENTRADA: Tabuleiro
; SAÍDA: VENCEDOR se diagonal completa
; ---------------------------------------------------------
VER_DIAGONAIS PROC
    ; Diagonal principal (0,4,8)
    MOV SI, OFFSET TABULEIRO_DATA
    MOV AL, [SI]         ; Canto superior esquerdo
    CMP AL, [SI+4]       ; Centro
    JNE VER_DIAG_SEC
    CMP AL, [SI+8]       ; Canto inferior direito
    JNE VER_DIAG_SEC
    MOV VENCEDOR, AL
    RET

VER_DIAG_SEC: 
    ; Diagonal secundária (2,4,6)
    MOV SI, OFFSET TABULEIRO_DATA
    ADD SI, 2            ; Canto superior direito
    MOV AL, [SI]
    CMP AL, [SI+2]       ; Centro
    JNE FIM_DIAG
    CMP AL, [SI+4]       ; Canto inferior esquerdo
    JNE FIM_DIAG
    MOV VENCEDOR, AL 
FIM_DIAG: 
    RET
VER_DIAGONAIS ENDP 

; ---------------------------------------------------------
; PROCEDIMENTO: VER_EMPATE
; DESCRIÇÃO: Verifica se ocorreu empate
; ENTRADA: JOGADAS, VENCEDOR
; SAÍDA: VENCEDOR = 'E' se empate
; ---------------------------------------------------------
VER_EMPATE PROC
    CMP JOGADAS, 9       ; Todas posições preenchidas?
    JNE FIM_EMPATE 
    CMP VENCEDOR, 0      ; Ninguém venceu?
    JNE FIM_EMPATE 
    MOV VENCEDOR, 'E'    ; Empate
FIM_EMPATE:
    RET 
VER_EMPATE ENDP 

; ---------------------------------------------------------
; PROCEDIMENTO: MOSTRAR_RESULTADO
; DESCRIÇÃO: Exibe resultado final do jogo
; ENTRADA: VENCEDOR
; SAÍDA: Mensagem de vitória ou empate
; ---------------------------------------------------------
MOSTRAR_RESULTADO PROC
    LIMPAR_TELA
    
    CALL IMPRIMIR_TAB    ; Mostra tabuleiro final colorido
    
    MOV DH, 13
    MOV DL, 32
    CALL POS_CURSOR
    
    CMP VENCEDOR, 'E'
    JE MOSTRAR_EMP       ; Empate
    
    ; Vitória - usa cor do vencedor
    MOV AL, COR_SUCESSO
    MOV DX, OFFSET MSG_VITORIA
    CALL PRINT_STR_COR
    
    ; Mostra quem venceu com sua cor
    CMP VENCEDOR, 'X'
    JE COR_VENCEDOR_X
    MOV AL, COR_O
    JMP IMPRIMIR_VENCEDOR
COR_VENCEDOR_X:
    MOV AL, COR_X
IMPRIMIR_VENCEDOR:
    MOV AH, 02h
    MOV DL, VENCEDOR
    CALL IMPRIMIR_CARACTERE
    JMP FIM_RESULT

MOSTRAR_EMP: 
    ; Empate em cor de sucesso
    MOV AL, COR_SUCESSO
    MOV DX, OFFSET MSG_EMPATE
    CALL PRINT_STR_COR

FIM_RESULT:
    RET 
MOSTRAR_RESULTADO ENDP
=======
PRINT_CELL PROC
    PUSH_ALL

=======
PRINT_CELL PROC
    PUSH_ALL

>>>>>>> Stashed changes
    ; linha = AL, coluna = AH
    MOV BL, AL
    MOV BH, AH

    ; calcular índice
    MOV AL, BL
    MOV AH, BH
    CALL CALC_INDEX   ; BX = índice linear

    ; pegar o caractere
    MOV DL, [TABULEIRO + BX]
    CALL PRINT_CHAR

    POP_ALL
    RET
PRINT_CELL ENDP

NOVA_LINHA PROC
    PUSH AX
    LEA DX, ENDL
    MOV AH,9
    INT 21h
    POP AX
    RET
NOVA_LINHA ENDP

; -------------------------
; IS_WIN
; Retorna AL=1 se vitória, AL=0 caso contrário
IS_WIN PROC
    PUSH_ALL

    MOV CX,8
    LEA DI, COND_VIT

CHECK_LOOP:
    MOV BL, [DI]      ; índice A
    XOR BH, BH
    MOV AL, [TABULEIRO + BX]  ; valor A

    CMP AL, ' '       ; Se espaço, não pode ser vitória
    JE NEXT_PAT

    MOV BL, [DI+1]    ; índice B
    XOR BH, BH
    CMP AL, [TABULEIRO + BX]  ; compara com valor B
    JNE NEXT_PAT

    MOV BL, [DI+2]    ; índice C
    XOR BH, BH
    CMP AL, [TABULEIRO + BX]  ; compara com valor C
    JNE NEXT_PAT

    ; Se chegou aqui, temos três iguais e não são espaços
    MOV AL,1
    JMP ISWIN_EXIT

NEXT_PAT:
    ADD DI,3
    LOOP CHECK_LOOP

    MOV AL,0

ISWIN_EXIT:
    POP_ALL
    RET
IS_WIN ENDP

; -------------------------
MOSTRAR_VENCEDOR PROC
    MOV AL, JOGADOR
    CMP AL,'1'
    JE V1
    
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
CPU_JOGADA PROC
    PUSH_ALL

    MOV DL, ATUAL  ; DL = símbolo CPU ('O')
    MOV DH, 'X'    ; DH = símbolo humano ('X')

    MOV AL, NIVEL
    CMP AL, 1
    JE CPU_FACIL
    CMP AL, 2
    JE CPU_MEDIO
    JMP CPU_DIFICIL

; ----------------- FÁCIL: primeiro espaço livre -----------------
CPU_FACIL:
    XOR SI, SI         ; SI = índice linear 0..8
FAC_LOOP:
    CMP SI, 9
    JE FAC_NO_FREE     ; nenhum livre (não deve acontecer)
    
    MOV AL, [TABULEIRO + SI]
    CMP AL, ' '
    JNE FAC_NEXT
    
    ; Encontrou espaço livre - fazer jogada
    MOV [TABULEIRO + SI], DL
    INC MOVES
    JMP CPU_EXIT_OK
    
FAC_NEXT:
    INC SI
    JMP FAC_LOOP

; Saída local curta para evitar salto relativo longo
FAC_NO_FREE:
    ; Se não há espaços livres, marcar empate e encerrar jogo
    MOV DR, 1
    MOV DONE, 1
    POP_ALL
    RET

; --------------- MÉDIO: tenta bloquear jogada do humano ---------------
CPU_MEDIO:
    ; Primeiro tenta bloquear
    XOR SI, SI
MED_LOOP:
    CMP SI, 9
    JE CPU_FACIL     ; fallback para fácil se nada encontrado
    
    MOV AL, [TABULEIRO + SI]
    CMP AL, ' '
    JNE MED_NEXT
    
    ; Testar se humano venceria aqui
    MOV [TABULEIRO + SI], DH
    CALL IS_WIN
    CMP AL, 1
    JE MED_DO_BLOCK
    
    ; Restaurar espaço
    MOV [TABULEIRO + SI], ' '
    
MED_NEXT:
    INC SI
    JMP MED_LOOP

MED_DO_BLOCK:
    ; Bloquear colocando símbolo da CPU
    MOV [TABULEIRO + SI], DL
    INC MOVES
    JMP CPU_EXIT_OK

; ---------------- DIFÍCIL: tentar vencer -> bloquear -> centro -> corners/sides ----------------
CPU_DIFICIL:
    ; 1) Tentar vencer
    XOR SI, SI
TRY_WIN:
    CMP SI, 9
    JE TRY_BLOCK
    
    MOV AL, [TABULEIRO + SI]
    CMP AL, ' '
    JNE WIN_NEXT
    
    ; Testar vitória da CPU
    MOV [TABULEIRO + SI], DL
    CALL IS_WIN
    CMP AL, 1
    JE WIN_DO
    
    ; Restaurar
    MOV [TABULEIRO + SI], ' '
    
WIN_NEXT:
    INC SI
    JMP TRY_WIN

WIN_DO:
    INC MOVES
    JMP CPU_EXIT_OK

; 2) Bloquear humano
TRY_BLOCK:
    XOR SI, SI
TRY_BLOCK2:
    CMP SI, 9
    JE TRY_CENTER
    
    MOV AL, [TABULEIRO + SI]
    CMP AL, ' '
    JNE BLOCK_NEXT
    
    ; Testar bloqueio
    MOV [TABULEIRO + SI], DH
    CALL IS_WIN
    CMP AL, 1
    JE BLOCK_DO
    
    ; Restaurar
    MOV [TABULEIRO + SI], ' '
    
BLOCK_NEXT:
    INC SI
    JMP TRY_BLOCK2

BLOCK_DO:
    MOV [TABULEIRO + SI], DL
    INC MOVES
    JMP CPU_EXIT_OK

; 3) Pegar centro
TRY_CENTER:
    MOV AL, [TABULEIRO + 4]
    CMP AL, ' '
    JNE TRY_CORNERS
    MOV [TABULEIRO + 4], DL
    INC MOVES
    JMP CPU_EXIT_OK

; 4) Cantos livres
TRY_CORNERS:
    MOV SI, 0
    CMP [TABULEIRO + SI], ' '
    JE CORNER_DO
    
    MOV SI, 2
    CMP [TABULEIRO + SI], ' '
    JE CORNER_DO
    
    MOV SI, 6
    CMP [TABULEIRO + SI], ' '
    JE CORNER_DO
    
    MOV SI, 8
    CMP [TABULEIRO + SI], ' '
    JE CORNER_DO
    JMP TRY_SIDES

CORNER_DO:
    MOV [TABULEIRO + SI], DL
    INC MOVES
    JMP CPU_EXIT_OK

; 5) Lados livres
TRY_SIDES:
    MOV SI, 1
    CMP [TABULEIRO + SI], ' '
    JE SIDE_DO
    
    MOV SI, 3
    CMP [TABULEIRO + SI], ' '
    JE SIDE_DO
    
    MOV SI, 5
    CMP [TABULEIRO + SI], ' '
    JE SIDE_DO
    
    MOV SI, 7
    CMP [TABULEIRO + SI], ' '
    JE SIDE_DO
    JMP CPU_FACIL  ; Fallback

SIDE_DO:
    MOV [TABULEIRO + SI], DL
    INC MOVES

CPU_EXIT_OK:
    POP_ALL
    RET
CPU_JOGADA ENDP
>>>>>>> Stashed changes

END MAIN