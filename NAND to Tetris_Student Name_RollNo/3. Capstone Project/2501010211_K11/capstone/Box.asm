// Box.asm  -  K = 11
// Black box while any key is pressed, white when released.
// Starts at row 11, 20 rows tall, 64 pixels wide (4 word(s)) from the left edge.
// First word of row 11 = SCREEN + 32*11 = 16736

(MAIN)
    @KBD
    D=M
    @BLACK
    D;JNE           // key pressed -> black
    @color
    M=0             // no key -> white
    @DRAW
    0;JMP
(BLACK)
    @color
    M=-1
(DRAW)
    @16736
    D=A
    @addr
    M=D             // addr = first word of the box
    @20
    D=A
    @rows
    M=D             // rows = 20
(ROWLOOP)
    @4
    D=A
    @cols
    M=D             // cols = 4
(COLLOOP)
    @color
    D=M
    @addr
    A=M
    M=D             // RAM[addr] = color
    @addr
    M=M+1
    @cols
    MD=M-1
    @COLLOOP
    D;JGT
    @28
    D=A
    @addr
    M=D+M           // jump to the start of the next screen row (32 - 4)
    @rows
    MD=M-1
    @ROWLOOP
    D;JGT
    @MAIN
    0;JMP
