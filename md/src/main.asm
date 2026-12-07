Start:
        move    #$2700,sr
        lea     $00FFFF00,sp
        bsr     InitVDP
        bsr     InitInput
        bsr     InitAudio
        bsr     InitEngine
        move    #$2000,sr
.loop:  bsr     WaitVBlank
        bsr     ReadPad
        bsr     UpdatePulse
        bsr     UpdatePlayer
        bsr     RenderFrame
        bsr     UploadFrame
        addq.l  #1,FrameCount
        bra     .loop
InitEngine:
        move.l  #0,PlayerX
        move.l  #0,PlayerY
        move.l  #$00180000,PlayerZ
        clr.w   PlayerAngle
        clr.w   PlayerSector
        clr.l   FrameCount
        rts
