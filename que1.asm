ORG 0000H

MOV A, #10
MOV B, #100
MUL AB          ; B:A = 03E8H (1000)

ADD A, #78
JNC SKIP
INC B           ; handle carry

SKIP: SJMP SKIP
END
