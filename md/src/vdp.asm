InitVDP:
        lea     VDPRegs(pc),a0
        moveq   #18-1,d0
.r:     move.w  (a0)+,VDP_CTRL
        dbra    d0,.r
        move.l  #$C0000000,VDP_CTRL
        lea     Palette(pc),a0
        moveq   #15,d0
.p:     move.w  (a0)+,VDP_DATA
        dbra    d0,.p
        rts
VDPRegs:
        dc.w $8004,$8134,$8230,$8338,$8407,$857C,$8600,$8700
        dc.w $8800,$8900,$8A00,$8B00,$8C81,$8D3F,$8E00,$8F02,$9001,$9100
WaitVBlank:
.a:     move.w  VDP_CTRL,d0
        btst    #3,d0
        beq.s   .a
.b:     move.w  VDP_CTRL,d0
        btst    #3,d0
        bne.s   .b
        rts
UploadFrame:
        ; Production path: configure VDP DMA from FRAMEBUFFER to VRAM tiles.
        ; Skeleton keeps the synchronization point explicit.
        rts
