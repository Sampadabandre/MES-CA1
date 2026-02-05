ORG 0000H
CLR A              ; A = 00H
ORL A, #40H        ; Set bit6 → 0100 0000
ORL A, #20H        ; Set bit5 → 0110 0000
ORL A, #10H        ; Set bit4 → 0111 0000
ORL A, #08H        ; Set bit3 → 0111 1000 = 78H

SJMP $

END
