
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.STACK 100H

.DATA
ARR DB '1','2','3','4','5','6','7','8','9'

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV SI, 0

L1:
    MOV DL, ARR[SI]
    MOV AH, 2
    INT 21H

    MOV DL, ' '
    INT 21H

    INC SI
    CMP SI, 9
    JL L1

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN

ret




