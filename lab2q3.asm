org 100h

; Read 3 consecutive characters
mov ah, 1
int 21h
mov bl, al      ; store 1st letter in BL

mov ah, 1
int 21h
mov cl, al      ; store 2nd letter in CL

mov ah, 1
int 21h
mov dl, al      ; store 3rd letter in DL

; Print newline
mov ah, 2
mov dl, 13
int 21h
mov dl, 10
int 21h

; Print all 3 characters
mov ah, 2
mov dl, bl
int 21h         ; print 1st letter

mov dl, cl
int 21h         ; print 2nd letter

mov dl, dl
int 21h         ; print 3rd letter

mov ah, 4ch     ; exit
int 21h