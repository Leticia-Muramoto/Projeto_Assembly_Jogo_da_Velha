; ---------------------------------------------------------
; PROCEDIMENTO: LIMPAR_TELA
; DESCRIÇÃO: Limpa toda a tela do console
; ENTRADA: Nenhuma
; SAÍDA: Tela limpa
; ---------------------------------------------------------
LIMPAR_TELA MACRO
; Usa interrupção de vídeo para rolar tela
    MOV AH, 0600h     ; AH=06 (scroll), AL=00 (linhas)  
    MOV BH, 07h     ; Atributo (cor)
    MOV CX, 0000h  ; Canto superior esquerdo (0,0)
    MOV DX, 184Fh   ; Canto inferior direito (24,79)
    INT 10h

; Reposiciona cursor no topo
    MOV AH, 02h      ; Função posicionar cursor
    MOV BH, 00h      ; Página 0
    MOV DX, 0000h    ; Linha 0, coluna 0
    INT 10h
ENDM



