ORG 0000H
MOV 40H, #12H
MOV 41H, #0FFH
MOV 42H, #34H
MOV 43H, #0FFH
MOV 44H, #56H
MOV 45H, #78H
MOV 46H, #0FFH
MOV 47H, #9AH

MOV R0, #40H	; Read pointer
MOV R1, #40H	; Write pointer

SCAN:
    MOV A, @R0
    CJNE A, #0FFH, COPY
    SJMP SKIP

COPY:
    MOV @R1, A
    INC R1

SKIP:
    INC R0
    CJNE R0, #48H, SCAN

FILL:
    CJNE R1, #48H, ZERO
    SJMP DONE

ZERO:
    MOV @R1, #00H
    INC R1
    SJMP FILL

DONE:
    SJMP DONE
END
