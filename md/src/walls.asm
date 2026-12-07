RenderLineDef:
        ; d0=line index. Fetch endpoints, transform, clip, project, draw columns.
        mulu.w  #10,d0
        lea     LineDefs(pc),a0
        move.w  (a0,d0.w),d1
        move.w  2(a0,d0.w),d2
        lea     Vertices(pc),a1
        add.w   d1,d1
        add.w   d1,d1
        move.w  (a1,d1.w),d3
        move.w  2(a1,d1.w),d4
        add.w   d2,d2
        add.w   d2,d2
        move.w  (a1,d2.w),d5
        move.w  2(a1,d2.w),d6
        ; Minimal projection placeholder maps x directly and depth by z.
        addi.w  #160,d3
        addi.w  #160,d5
        move.w  d3,d0
        move.w  d5,d1
        cmp.w   d1,d0
        ble.s   .ordered
        exg     d0,d1
.ordered:
        moveq   #0,d2
        cmpi.w  #0,d0
        bge.s   .x0
        moveq   #0,d0
.x0:    cmpi.w  #319,d1
        ble.s   .x1
        move.w  #319,d1
.x1:    bsr     DrawWallSpan
        addq.w  #1,RenderWalls
        rts
DrawWallSpan:
        ; d0=x0,d1=x1. Draw coarse vertical columns into framebuffer staging memory.
.loop:  cmp.w   d1,d0
        bgt.s   .done
        move.w  d0,d3
        asr.w   #1,d3
        lea     DEPTHBUFFER,a0
        add.w   d3,d3
        cmpi.w  #64,(a0,d3.w)
        ble.s   .next
        move.w  #64,(a0,d3.w)
        bsr     DrawColumn
        addq.w  #1,RenderColumns
.next:  addq.w  #2,d0
        bra.s   .loop
.done:  rts
DrawColumn:
        ; Coarse 4bpp tile-buffer mark for the preview engine.
        lea     FRAMEBUFFER,a0
        move.w  d0,d4
        mulu.w  #112,d4
        adda.l  d4,a0
        move.w  #55,d5
.d:     move.b  #$AA,(a0)
        adda.w  #2,a0
        dbra    d5,.d
        rts
