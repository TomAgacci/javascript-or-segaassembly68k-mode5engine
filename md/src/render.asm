RenderFrame:
        bsr     ClearFrame
        clr.w   RenderWalls
        clr.w   RenderColumns
        bsr     RenderBSP
        bsr     RenderSprites
        bsr     DrawHUD
        rts
ClearFrame:
        lea     FRAMEBUFFER,a0
        move.w  #$2222,d0
        move.w  #(320*224/8)-1,d1
.c:     move.l  d0,(a0)+
        move.l  d0,(a0)+
        dbra    d1,.c
        lea     DEPTHBUFFER,a0
        move.w  #$7FFF,d0
        move.w  #VIEW_COLS-1,d1
.z:     move.w  d0,(a0)+
        dbra    d1,.z
        rts
RenderSubsector:
        lea     SubsectionsCompat(pc),a0
        move.w  #0,d0
        move.w  #LineDefCount-1,d7
.l:     move.w  d0,-(sp)
        bsr     RenderLineDef
        move.w  (sp)+,d0
        addq.w  #1,d0
        dbra    d7,.l
        rts
SubsectionsCompat: dc.w 0
