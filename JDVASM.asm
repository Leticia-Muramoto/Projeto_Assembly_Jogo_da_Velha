TITLE Jogo da Velha - Em Assembly x86
.MODEL SMALL
.STACK 500h
INCLUDE macros.INC

.DATA
;-----------------Título--------------------------------------------------------------------------------------------------------------------------------------
;---------------Visual do Menu--------------------------------------------------------------------------------------------------------------------------------
MENU_DATA:
            DB 201, 19 DUP(205), 187, '$'               ;╔═══════════════════╗
            DB 186, '  Menu do Jogo  ', 186, '$'        ;║    Menu do Jogo   ║
            DB 186, 19 DUP(' '), 186, '$'               ;║                   ║
            DB 186, ' 1. Regras do Jogo ', 186, '$'     ;║ 1. Regras do Jogo ║
            DB 186, ' 2. Modo de Jogo ', 186, '$'       ;║ 2. Modo de Jogo   ║
            DB 186, ' 3. Informacoes ', 186, '$'        ;║ 3. Informacoes    ║
            DB 186, ' 4. Sair ', 186, '$'               ;║ 4. Sair           ║
            DB 200, 19 DUP(205), 186, '$'               ;╚═══════════════════╝

;----------------Mensagens de Controle do Menu---------------------------------------------------------------------------------------------------------------
OPCAO       DB 'Selecione uma opcao (1-4):$'
MSG_ERRO    DB 'Opcao invalida! Precione qualquer tecla...$'
MSG_OPCAO1  DB 'Voce selecionou: Regras do Jogo$'
MSG_OPCAO2  DB 'Voce selecionou: Modo de Jogo$'
MSG_OPCAO3  DB 'Voce selecionou: Iniciar Jogo$'
MSG_OPCAO4  DB 'Saindo do programa...$'
MSG_VOLTAR  DB 'Precionar qualquer tecla para voltar ao menu...$'

;-----------------Mensagens do Jogo-------------------------------------------------------------------------------------------------------------------------
MSG_LINHA   DB 'Digite a linha (1-3):$'
MSG_COLUNA  DB 'Digite a coluna (1-3):$'
MSG_JOGADOR DB 'Vez do jogador:$'
MSG_VITORIA DB 'Jogador # venceu!$'
MSG_EMPATE  DB 'Empate!$'
MSG_POS_INV DB 'Posicao invalida! Tente novamente.$'

;--------------------Variáveis do Jogo----------------------------------------------------------------------------------------------------------------------
JOGADOR_1   DB 'X'      ;X começa
VENCEDOR    DB 0        ;0 = ninguém, 'X', 'O', 'E'=empate
JOGADAS     DB 0        ;Contador de jogadas
LINHA_IN    DB ?        ;Entrada do usuário (linha)
COLUNA_IN   DB ?        ;ENtrada do usuário (coluna)
POSICAO_IN  DB ?        ;Posição calculada (1-9)

;---------------Variáveis Para Armazenar Dados--------------------------------------------------------------------------------------------------------------
OPCAO_ESCOL DB ?
OPCAO_MODO  DB ?
OPCAO_NIVEL DB ?

;----------------------Telas de Conteúdos para cada Opção---------------------------------------------------------------------------------------------------
;----------------Visual das Regras---------------------------------------------------------------------------------------------------------------------------
REGRAS_DATA:
            DB 201, 48 DUP(205), 187, '$'                                         ;╔══════════════════════════════════════════════════════════════════════╗
            DB 186, 'Regras do Jogo', 186, '$'                                    ;║                        REGRAS DO JOGO                                ║
            DB 186, 48 DUP(' '), 186, '$'                                         ;║                                                                      ║ 
            DB 186, '1. Jogadores revezam em turnos$'                             ;║ 1. Jogadores revezam em turnos                                       ║
            DB 186, '2. Jogadores: [X] e [O] $'                                   ;║ 2. Jogadores: [X] e [O]                                              ║
            DB 186, '3. [X] Sempre comeca$'                                       ;║ 3. [X] Sempre comeca                                                 ║
            DB 186, '4. Dois modo de jogo$'                                       ;║ 4. Dois modos de jogo:                                               ║
            DB 186, '   - [1] Jogador Vs Jogador$'                                ;║    - [1] Jogador Vs Jogador                                          ║ 
            DB 186, '   - [2] Jogador Vs Computador$'                             ;║    - [2] Jogador Vs Computador                                       ║ 
            DB 186, '5. Modo [2] Jogador sempre comeca$'                          ;║ 5. Modo [2] Jogador sempre comeca                                    ║
            DB 186, '6. Digite linha (1-3) e coluna (1-3)$'                       ;║ 6. Digite linha (1-3) e coluna (1-3)                                 ║
            DB 186, '7. Vence quem alinha 3 simbolos iguais:$'                    ;║ 7. Vence quem alinha (3) simbolos iguais:                            ║
            DB 186, '   - Horizontal$'                                            ;║    - Horizontal                                                      ║ 
            DB 186, '   - Vertical$'                                              ;║    - Vertical                                                        ║ 
            DB 186, '   - Diagonal$'                                              ;║    - Diagonal                                                        ║ 
            DB 186, '6. Empate se todas posicoes preenchidas$'                    ;║ 8. Empate se todas posicoes preenchidas                              ║
            DB 200, 48 DUP(205), 186, '$'                                         ;╚══════════════════════════════════════════════════════════════════════╝

;---------------Visual do Modo de Jogo--------------------------------------------------------------------------------------------------------------------------
MODO_DATA:
            DB 201, 28 DUP(205), 187, '$'                           ;╔══════════════════════════╗
            DB 186, 'Modo de Jogo', 186, '$'                        ;║       Modo de Jogo       ║
            DB 186, 28 DUP(' '), 186, '$'                           ;║                          ║
            DB 186, '1. Jogador Vs Jogador', 186, '$'               ;║ 1. Jogador Vs Jogador    ║
            DB 186, '2. Jogador Vs Computador', 186, '$'            ;║ 2. Jogador Vs Computador ║
            DB 200, 28 DUP(205), 187, '$'                           ;╚══════════════════════════╝ 

;-------------------------Informações---------------------------------------------------------------------------------------------------------------------------------
INFORMACOES_DATA:
            DB 201, 39 DUP(205), 187, '$'                                        ;╔═══════════════════════════════════════════════════╗
            DB 186, 'Informacoes', 186, '$'                                      ;║                 Informações                       ║
            DB 186, 39 DUP(' '), 186, '$'                                        ;║                                                   ║
            DB 186, 'Assembly x86', 186, '$'                                     ;║                 Assembly x86                      ║
            DB 186, 'Data: 09/10/2025', 186, '$'                                 ;║                Data: 09/10/2025                   ║
            DB 186, 39 DUP(' '), 186, '$'                                        ;║                                                   ║
            DB 186, 'Desenvolvido por: Julia Tiemi Muramoto', 186, '$'           ;║      Desenvolvido por: Julia Tiemi Muramoto       ║
            DB 186, 'RA: 25017890', 186, '$'                                     ;║                 RA: 25017890                      ║
            DB 186, 'Turma Pratica: 0101', 186, '$'                              ;║              Turma Pratica: 0101                  ║
            DB 186, 39 DUP(' '), 186, '$'                                        ;║                                                   ║
            DB 186, 'Desenvolvido por: Leticia Mayumi Muramoto', 186, '$'        ;║      Desenvolvido por: Leticia Mayumi Muramoto    ║ 
            DB 186, 'RA: 25009529', 186, '$'                                     ;║                 RA: 25009529                      ║
            DB 186, 'Turma Pratica: 0101', 186, '$'                              ;║              Turma Pratica: 0101                  ║
            DB 186, 39 DUP(205), 186, '$'                                        ;╚═══════════════════════════════════════════════════╝

;---------------------------Tabuleiro do Jogo----------------------------------------------------------------------------------------------------------------------------
TABUREIRO_DATA:
            DB '1' '2' '3'
            DB '4' '5' '6'
            DB '7' '8' '9'

.CODE

; -------------------------
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX

MENU_PRINCIPAL:
    LIMPAR_TELA       ;Macro de limpar tela
    CALL EXIBIR_MENU
    CALL LER_OPCAO 
    CALL PROCESSAR_OPCAO
    JMP MENU_PRINCIPAL      ;Volta ao menu (exceto se sair)
MAIN ENDP

;------------------Procedimentos----------------------------------------------------------------------------------------
EXIBIR_MENU PROC
;PROCEDIMENTO: Imprimir menu linha por linha
;ENTRADA: Rótulos com os dados do menu
;SAÍDA: Menu impresso na tela
    PUSH SI
    PUSH CX 
    PUSH DX 
    PUSH AX 
    LEA SI, MENU_DATA       ;Aponta para o início do menu
    MOV CX, 8       ;Número total de linhas do menu (contador)
    MOV DH, 8     ;Linha iniciar do menu (linha 8) 

PROXIMA_LINHA_MENU:
    PUSH CX         ;Salva contador 
    PUSH DX       ;Salva coordenadas atuais 
    MOV DL, 30     ;Centralizar coluna
    CALL POSICIONAR_CURSOR    
    MOV DX, SI      ;Endereço da linha atual
    MOV AH, 9
    INT 21h 
    ADD SI, 20      ;Avançar para a próxima linha nos dados 
    POP DX      ;Restaura coordenadas (DH tem linha atual)
    POP CX      ;Restaura contador 
    INC DH         ;Próxima linha na tela
    LOOP PROXIMA_LINHA_MENU
    POP AX 
    POP DX 
    POP CX 
    POP SI 
    RET 
EXIBIR_MENU ENDP

LER_OPCAO PROC 
;PROCEDIMENTO: Lê e valida a opção digitada
;ENTRADA: Nenhuma
;SAÍDA: AL = Opção válida (1-4)
LER_OPCAO_DN:
;Posiciona o cursor abaixo do menu
    MOV DH, 17    ;Linha 17  
    MOV DL, 25    ;Coluna 25
    CALL POSICIONAR_CURSOR

;Mostra mensagem de opções
    LEA DX, OPCAO
    MOV AH, 9 
    INT 21h 
    MOV AH, 1 
    INT 21h 

;Valida se é 1, 2, 3 ou 4 
    CMP AL, '1'
    JB OPCAO_INVALIDA 
    CMP AL, '4'
    JA OPCAO_INVALIDA

;Opção válida - armazena e retorna
    MOV OPCAO, AL       ;Salva opção na variável
    RET 

OPCAO_INVALIDA:
;Mostrar mensagem de erro
;Posição do cursor
    MOV DH, 19
    MOV DL, 20 
    CALL POSICIONAR_CURSOR
    LEA DX, MSG_ERRO
    MOV AH, 9 
    INT 21h 
    CALL AGUARDAR_TECLA

;Limpa área de opção
;Posição do cursor
    MOV DH, 17
    MOV DL, 25

    CALL POSICIONAR_CURSOR
    CALL LIMPAR_LINHA

    JMP LER_OPCAO_DN        ;Tentar novamente
LER_OPCAO ENDP

PROCESSAR_OPCAO PROC 
;PROCEDIMENTO: Executa opção escolhida
;ENTRADA: OPCAO = caractere '1' a '4'
;SAÍDA: Nenhuma (pode finalizar o programa)
    MOV AL, OPCAO       ;Carregar opção escolhida
    CMP AL, '1'
    JE EXECUTAR_OPCAO1
    CMP AL, '2'
    JE EXECUTAR_OPCAO2
    CMP AL, '3'
    JE EXECUTAR_OPCAO3 
    CMP AL, '4'
    JE EXECUTAR_OPCAO4
    RET

;Execuções de opções
EXECUTAR_OPCAO1:
    LEA SI, MSG_OPCAO1
    MOV CX, 17
    CALL EXIBIR_TELA
    RET 

EXECUTAR_OPCAO2:
    LEA DX, MSG_OPCAO2
    MOV CX, 6
    CALL EXIBIR_TELA
    RET

EXECUTAR_OPCAO2_2:
    CALL INICIAR_JOGO
    RET

EXECUTAR_OPCAO3:
    LEA DX, MSG_OPCAO3
    MOV CX, 14
    CALL EXIBIR_TELA
    RET

EXECUTAR_OPCAO4:
    LIMPAR_TELA
    MOV DH, 12
    MOV DL, 35
    CALL POSICIONAR_CURSOR
    LEA DX, MSG_OPCAO4
    MOV AH, 9  
    INT 21h 
    CALL AGUARDAR_TECLA
    MOV AH, 4CH     ;Termina programa
    INT 21h 
PROCESSAR_OPCAO ENDP

;-------------------------Lógica do Jogo da Velha---------------------------------------------------------------------------------------
INICIAR_JOGO PROC 
    CALL INICIALIZAR_TABULEIRO 

JOGO_LOOP: 
    LIMPAR_TELA 
    CALL IMPRIPRIR_TABULEIRO
    CALL VERIFICAR_FIM_JOGO
    CMP VENCEDOR, 0 
    JNE FIM_JOGO
    CALL MOSTRAR_VEZ_JOGADOR 
    CALL LER_JOGADA
    CALL PROCESSAR_JOGADA
    CALL ALTERNAR_JAGADOR 
    JMP JOGO_LOOP

FIM_JOGO: 
    CALL MOSTRAR_RESULTADOS
    CALL AGUARDAR_TECLA
    RET 
INICIAR_JOGO ENDP 

INICIALIZAR_TABULEIRO PROC  
;Reinicia tabuleiro para '1' a '9'
    LEA SI, TABULEIRO_DATA


;------------------------Procedimentos Gerais----------------------------------------------------------------------------------------------
EXIBIR_TELA PROC                                             
    LIMPAR_TELA
    MOV DH, 3       ;Linha inicial
IMPRIMIR_TELA:
    PUSH CX 
    PUSH DX 
    MOV DL, 15      ;Coluna inicial
    CALL POSICIONAR_CURSOR
    MOV DX, SI   
    MOV AH, 9 
    INT 21h

;Calcular próximo offset baseado no complimento da linha atual
    MOV BX, SI
PROXIMO_CHAR:
    MOV AL, [BX]
    INC BX
    CMP AL, '$'
    JNE PROXIMO_CHAR
    MOV SI, BX        ;Aponta para próxima linha

;Mensagem voltar para o menu
;Posição do cursor
    MOV DH, 23
    MOV DL, 25
    CALL POSICIONAR_CURSOR
    LEA DX, MSG_VOLTAR
    MOV AH, 9 
    INT 21h 
    CALL AGUARDAR_TECLA
EXIBIR_TELA ENDP 

POSICIONAR_CURSOR proc
    push ax
    push bx
    mov ah, 02h
    mov bh, 00h
    int 10h
    pop bx
    pop ax
    ret
POSICIONAR_CURSOR endp

LIMPAR_LINHA PROC
    PUSH CX
    PUSH DX
    MOV CX, 50
LIMPAR_LOOP:
    MOV AH, 2
    MOV DL, ' '
    INT 21h
    LOOP LIMPAR_LOOP
    POP DX
    POP CX
    RET
LIMPAR_LINHA ENDP

AGUARDAR_TECLA PROC
;Aguarda qualquer tecla (espera ação do usuário)
    MOV AH, 0
    INT 16h     ;Função de pausas
    RET
AGUARDAR_TECLA ENDP

END MAIN