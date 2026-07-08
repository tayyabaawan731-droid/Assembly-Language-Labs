org 100h

; Ask for first letter of name
lea dx, msg
mov ah, 9
int 21h

; Take input character into AL
mov ah, 1
int 21h

; Get previous character
dec al

; Print newline first
mov dl, 13
mov ah, 2
int 21h
mov dl, 10
mov ah, 2
int 21h

; Print the previous character
mov dl, al
mov ah, 2
int 21h

; Exit program
mov ah, 4ch
int 21h

msg db 'Enter the first letter of your name: $'