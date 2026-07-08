org 100h

; Store two numbers in AX and BX
mov ax, 10      ; change these values to test
mov bx, 10

; Compare AX and BX
cmp ax, bx      ; compare AX with BX
je equal        ; JE = Jump if Equal. If AX == BX, jump to equal

; If not equal, print 'N'
mov dl, 'N'
jmp print_result

equal:
; If equal, print 'Y'
mov dl, 'Y'

print_result:
mov ah, 2
int 21h         ; print character in DL

mov ah, 4ch     ; exit program
int 21h