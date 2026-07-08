.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV DL, 'A'      ; Start from letter A

PRINT_LOOP:
    MOV AH, 02H
    INT 21H          ; Print character in DL

    INC DL           ; Move to next letter

    CMP DL, 'Z'+1    ; Check if passed Z
    JNE PRINT_LOOP

    ; Exit program
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN