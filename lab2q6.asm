org 100h

; Store three numbers in AX, BX, CX
mov ax, 15      
mov bx, 28
mov cx, 22

; Compare AX and BX
cmp ax, bx
jg ax_bigger    

; BX >= AX, so compare BX and CX
cmp bx, cx
jg print_b      
jmp print_c     

ax_bigger:
; Now compare AX and CX
cmp ax, cx
jg print_a      
jmp print_c     

print_a:
mov dl, 'A'
jmp print_result

print_b:
mov dl, 'B'
jmp print_result

print_c:
mov dl, 'C'

print_result:
mov ah, 2
int 21h         

mov ah, 4ch  
int 21h