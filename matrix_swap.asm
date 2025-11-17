; matrix_swap.asm
; Programa 8086 (TASM/MASM) - Lê N x N inteiros, troca elementos acima da
; diagonal principal pelos elementos abaixo da diagonal principal.
; Possui 3 procedimentos genéricos: ReadMatrix, SwapAboveBelowDiagonal, PrintMatrix
; Também inclui procedimentos auxiliares: ReadInteger, PrintInteger
;
; Montagem: TASM/MASM e execução em DOS/Emulador (DOSBox, e.g.)

.MODEL SMALL
.STACK 100h
.DATA
; Defina o tamanho da matriz (constante N)
N        EQU 4                ; Alterar conforme necessário (N <= 16 recomendado)

prompt_elem db 'Digite inteiro e pressione ENTER: $'
crlf db 13,10,'$'
matrixLabel db 'Matriz original:',13,10,'$'
matrixLabel2 db 'Matriz apos troca:',13,10,'$'

; Buffer para leitura com AH=0Ah: [maxlen][len][chars...]
inputBuf db 6,0,6 dup(?)

; Espaço para matriz: N*N palavras (word)
matrix dw N*N dup(0)

; constantes
ten dw 10
minusSign db '-' ; para saída

.CODE

; ---------------------------------------------------------------
; Prototipos (apenas para clareza — MASM/TASM não requer declaração)
; ReadInteger -> retorna valor em AX (palavra com sinal)
; PrintInteger -> recebe valor em AX (ou BX) e imprime
; ReadMatrix -> preenche matriz em `matrix`
; SwapAboveBelowDiagonal -> realiza troca
; PrintMatrix -> imprime matriz armazenada em `matrix`
; ---------------------------------------------------------------

MAIN PROC
    ; Inicializa segmento de dados
    mov ax,@DATA
    mov ds,ax

    ; Mostrar mensagem e ler matriz
    lea dx, matrixLabel
    mov ah,09h
    int 21h

    call ReadMatrix        ; preenche `matrix` (usa N)

    ; Mostrar matriz original
    lea dx, crlf
    mov ah,09h
    int 21h
    lea dx, matrixLabel
    mov ah,09h
    int 21h
    call PrintMatrix

    ; Trocar elementos acima/abaixo da diagonal
    call SwapAboveBelowDiagonal

    ; Mostrar matriz resultado
    lea dx, crlf
    mov ah,09h
    int 21h
    lea dx, matrixLabel2
    mov ah,09h
    int 21h
    call PrintMatrix

    ; Finaliza programa
    mov ah,4Ch
    int 21h
MAIN ENDP

; ---------------------------------------------------------------
; ReadInteger
; Lê caracteres do teclado até CR, converte em número com sinal
; Entrada: nenhum
; Saída: AX = valor (word com sinal)
; Registros preservados: AX, CX, DX, SI temporariamente salvos
; Observações: suporta números negativos com '-' no começo
; ---------------------------------------------------------------
ReadInteger PROC
    ; ReadInteger usando DOS buffered input (AH=0Ah)
    ; Retorna: AX = valor lido (com sinal)
    push bx
    push cx
    push dx
    push si
    push di
    push bp

    lea dx, inputBuf
    mov ah, 0Ah
    int 21h               ; inputBuf+1 = len, inputBuf+2.. = chars

    lea si, inputBuf
    mov cl, [si+1]        ; cl = número de caracteres
    add si, 2             ; si -> primeiro caractere

    xor ax, ax            ; acumulador em AX
    xor di, di            ; DI = sinal flag (0 positivo, 1 negativo)
    cmp cl, 0
    je .ret_zero

    mov al, [si]
    cmp al, '-'
    jne .check_plus
    mov di, 1
    inc si
    dec cl
    jmp .start_parse
.check_plus:
    mov al, [si]
    cmp al, '+'
    jne .start_parse
    inc si
    dec cl
.start_parse:
    ; BP = contador de caracteres (usamos BX temporariamente)
    xor bx, bx
    mov bl, cl
    mov bp, bx            ; bp = cl
.parse_loop:
    cmp bp, 0
    je .parse_done
    mov dl, [si]
    cmp dl, '0'
    jb .skip_char
    cmp dl, '9'
    ja .skip_char
    xor cx, cx
    mov cl, [si]
    sub cl, '0'           ; CX = digit (0..9)
    mov bx, 10
    mul bx                ; DX:AX = AX * BX
    add ax, cx            ; AX = old*10 + digit
.skip_char:
    inc si
    dec bp
    jmp .parse_loop
.parse_done:
    cmp di, 1
    jne .ret_ok
    neg ax
.ret_ok:
    pop bp
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    ret
.ret_zero:
    xor ax, ax
    pop bp
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    ret
ReadInteger ENDP

; ---------------------------------------------------------------
; PrintInteger
; Imprime número com sinal. Entrada: AX contém valor a imprimir
; Registros preservados: BX,CX,DX
; ---------------------------------------------------------------
PrintInteger PROC
    push bx
    push cx
    push dx

    ; Entrada: AX contém o valor a imprimir
    cmp ax, 0
    jge .positive
    ; negativo
    mov dl, '-'
    mov ah, 02h
    int 21h
    neg ax
.positive:
    cmp ax, 0
    jne .has_digits
    ; imprimir '0'
    mov dl, '0'
    mov ah, 02h
    int 21h
    jmp .done_print
.has_digits:
    xor cx, cx
.div_loop:
    xor dx, dx
    mov bx, 10
    div bx                ; AX = AX / 10 ; DX = remainder
    push dx
    inc cx
    cmp ax, 0
    jne .div_loop
.print_digits:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop .print_digits
.done_print:
    pop dx
    pop cx
    pop bx
    ret
PrintInteger ENDP

; ---------------------------------------------------------------
; ReadMatrix
; Lê N x N inteiros do teclado e armazena na memória em `matrix`.
; Endereço base: label `matrix` (word array)
; Procedimento genérico: usa constante N
; ---------------------------------------------------------------
ReadMatrix PROC
    push ax
    push bx
    push cx
    push dx
    push si

    lea si, matrix    ; ponteiro base para matriz
    xor di, di        ; row index i = 0
.row_loop:
    mov bx, 0         ; column index j = 0
.col_loop:
    ; opcional: prompt
    lea dx, prompt_elem
    mov ah, 09h
    int 21h
    ; ler inteiro (AX)
    call ReadInteger
    mov [si], ax
    add si, 2
    inc bx
    cmp bx, N
    jl .col_loop
    inc di
    cmp di, N
    jl .row_loop

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
ReadMatrix ENDP

; ---------------------------------------------------------------
; SwapAboveBelowDiagonal
; Troca elementos acima da diagonal pelos elementos abaixo (i<j)
; matrix é N x N, armazenada em palavras, ordem row-major
; índice (i,j) -> offset = ((i*N) + j) * 2
; ---------------------------------------------------------------
SwapAboveBelowDiagonal PROC
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push bp

    lea bx, matrix    ; BX = base address of matrix
    xor di, di        ; i = 0
.outer_i:
    mov cx, di
    inc cx            ; j = i + 1
    cmp cx, N
    jge .next_i
.inner_j:
    ; offset1 = ((i*N) + j) * 2  -> use SI
    mov ax, di
    mov bp, N
    mul bp            ; AX = i*N
    add ax, cx        ; AX = i*N + j
    shl ax, 1         ; byte offset
    mov si, ax

    ; offset2 = ((j*N) + i) * 2  -> use DX
    mov ax, cx
    mov bp, N
    mul bp            ; AX = j*N
    add ax, di
    shl ax, 1
    mov dx, ax

    ; carregar valores e trocar
    mov ax, [bx+si]   ; AX = matrix[i][j]
    mov bp, [bx+dx]   ; BP = matrix[j][i]
    mov [bx+si], bp   ; matrix[i][j] = old matrix[j][i]
    mov [bx+dx], ax   ; matrix[j][i] = old matrix[i][j]

    inc cx
    cmp cx, N
    jl .inner_j
.next_i:
    inc di
    cmp di, N
    jl .outer_i

    pop bp
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
SwapAboveBelowDiagonal ENDP

; ---------------------------------------------------------------
; PrintMatrix
; Imprime a matriz armazenada em `matrix`.
; ---------------------------------------------------------------
PrintMatrix PROC
    push ax
    push bx
    push cx
    push dx
    push si

    lea si, matrix
    mov cx,N
.row_print:
    mov bx,N
.col_print:
    mov ax, [si]
    call PrintInteger
    ; imprimir espaço
    mov dl,' '
    mov ah,02h
    int 21h
    add si,2
    dec bx
    jnz .col_print
    ; nova linha
    lea dx, crlf
    mov ah,09h
    int 21h
    dec cx
    jnz .row_print

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
PrintMatrix ENDP

END MAIN