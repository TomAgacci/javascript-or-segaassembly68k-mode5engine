RenderSprites:
        clr.w   VisibleSprites
        lea     SpriteThings(pc),a0
        moveq   #SpriteCount-1,d7
.loop:  move.w  (a0)+,d0
        move.w  (a0)+,d1
        move.w  (a0)+,d2
        ; Production version transforms, depth-sorts and clips billboard columns.
        addq.w  #1,VisibleSprites
        dbra    d7,.loop
        rts
SpriteThings:
        dc.w 0,96,0
        dc.w -24,140,1
        dc.w 24,140,1
SpriteCount equ 3
