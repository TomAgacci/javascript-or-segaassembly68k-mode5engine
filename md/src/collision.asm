UpdatePlayer:
        move.w  PadNow(pc),d0
        moveq   #0,d7
        btst    #PAD_C,d0
        beq.s   .normal
        move.l  #$00018000,d7
        bra.s   .speed
.normal:move.l  #$0000C000,d7
.speed: btst    #PAD_LEFT,d0
        beq.s   .right
        subq.w  #2,PlayerAngle
.right: btst    #PAD_RIGHT,d0
        beq.s   .move
        addq.w  #2,PlayerAngle
.move:  btst    #PAD_UP,d0
        beq.s   .back
        move.l  PlayerZ(pc),d1
        add.l   d7,d1
        move.l  d1,PlayerZ
.back:  btst    #PAD_DOWN,d0
        beq.s   .done
        move.l  PlayerZ(pc),d1
        sub.l   d7,d1
        move.l  d1,PlayerZ
.done:  andi.w  #255,PlayerAngle
        rts
