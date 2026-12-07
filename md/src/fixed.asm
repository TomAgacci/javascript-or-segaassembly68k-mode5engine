; d0.l * d1.l 16.16 -> d0.l
FixMul:
        movem.l d2-d3,-(sp)
        move.l  d0,d2
        swap    d2
        muls.w  d1,d2
        swap    d1
        muls.w  d0,d1
        swap    d0
        muls.w  d3,d0
        add.l   d1,d2
        move.l  d2,d0
        movem.l (sp)+,d2-d3
        rts
; d0.l / d1.l approximate 16.16 -> d0.l
FixDiv:
        tst.l   d1
        beq.s   .zero
        asl.l   #8,d0
        divs.w  d1,d0
        asl.l   #8,d0
        rts
.zero:  moveq   #0,d0
        rts
ClampWord:
        cmp.w   d1,d0
        bge.s   .lowok
        move.w  d1,d0
.lowok: cmp.w   d2,d0
        ble.s   .done
        move.w  d2,d0
.done:  rts
