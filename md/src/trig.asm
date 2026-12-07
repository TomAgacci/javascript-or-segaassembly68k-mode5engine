GetSin:
        andi.w  #$00FF,d0
        add.w   d0,d0
        lea     SinTable(pc),a0
        move.w  (a0,d0.w),d0
        ext.l   d0
        asl.l   #2,d0
        rts
GetCos:
        addi.w  #64,d0
        bra     GetSin
