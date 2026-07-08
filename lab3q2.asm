
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.STACK 100H

.CODE
MAIN PROC

    MOV CX, 1

L1:
    MOV DL, CL
    ADD DL, 48      ; Convert number to ASCII
    MOV AH, 2
    INT 21H

    MOV DL, ' '     ; Print space
    INT 21H

    ADD CX, 2
    CMP CX, 9
    JLE L1

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN

ret




