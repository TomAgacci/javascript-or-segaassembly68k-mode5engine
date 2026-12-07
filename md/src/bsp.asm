RenderBSP:
        clr.w   BSPTop
        move.w  #0,d0
        bsr     PushBSP
.loop:  bsr     PopBSP
        bcs.s   .done
        btst    #15,d0
        bne.s   .subsector
        ; Single-node demo; production version classifies player against partition.
        ori.w   #$8000,d0
        bsr     PushBSP
        bra.s   .loop
.subsector:
        andi.w  #$7FFF,d0
        bsr     RenderSubsector
        bra.s   .loop
.done:  rts
PushBSP:
        move.w  BSPTop(pc),d1
        cmpi.w  #31,d1
        bge.s   .out
        add.w   d1,d1
        lea     BSPStack(pc),a0
        move.w  d0,(a0,d1.w)
        addq.w  #1,BSPTop
.out:   rts
PopBSP:
        tst.w   BSPTop
        beq.s   .empty
        subq.w  #1,BSPTop
        move.w  BSPTop(pc),d1
        add.w   d1,d1
        lea     BSPStack(pc),a0
        move.w  (a0,d1.w),d0
        andi    #$FE,ccr
        rts
.empty: ori     #1,ccr
        rts
