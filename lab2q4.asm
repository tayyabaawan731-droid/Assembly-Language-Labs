org 100h

; Part 1: Read capital letter and print lowercase
lea dx, msg1
mov ah, 9
int 21h           ; print "Enter capital letter: "

mov ah, 1
int 21h           ; read capital letter into AL, e.g. 'A'

add al, 32        ; convert A-Z to a-z. 'A'=65, +32 = 'a'=97
mov dl, al
mov ah, 2
int 21h           ; print lowercase letter

; New line
mov dl, 13
mov ah, 2
int 21h
mov dl, 10
mov ah, 2
int 21h

; Part 2: Read lowercase letter and print uppercase
lea dx, msg2
mov ah, 9
int 21h           ; print "Enter lowercase letter: "

mov ah, 1
int 21h           ; read lowercase letter into AL, e.g. 'a'

sub al, 32        ; convert a-z to A-Z. 'a'=97, -32 = 'A'=65
mov dl, al
mov ah, 2
int 21h           ; print uppercase letter

mov ah, 4ch       ; exit
int 21h

msg1 db 'Enter capital letter: $'
msg2 db 'Enter lowercase letter: $'