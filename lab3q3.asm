
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.STACK 100H

.CODE
MAIN PROC

    MOV AX, 10
    MOV BX, 5

    CALL ADD_NUMS

    CMP CX, 15
    JE YES

    MOV DL, 'N'
    JMP PRINT

YES:
    MOV DL, 'Y'

PRINT:
    MOV AH, 2
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP

ADD_NUMS PROC
    MOV CX, AX
    ADD CX, BX
    RET
ADD_NUMS ENDP

END MAIN

ret




