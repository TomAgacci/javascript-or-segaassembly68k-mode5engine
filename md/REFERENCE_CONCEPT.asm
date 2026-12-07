; Mode 5 Software Park - Sega Genesis / Mega Drive concept port
; Motorola 68000, GNU as / vasm-style syntax (adapt linker/startup as needed)
; Demonstrates: VDP setup, 16-bit pulse words, fixed-point camera yaw,
; center-origin wireframe projection, and a small park scene.

        cpu 68000

VDP_DATA        equ $C00000
VDP_CTRL        equ $C00004
Z80_BUSREQ      equ $A11100
Z80_RESET       equ $A11200
RAM_BASE        equ $FF0000

SCREEN_W        equ 320
SCREEN_H        equ 224
CENTER_X        equ 160
CENTER_Y        equ 112
FP_SHIFT        equ 8
NEAR_Z          equ 32

        org $000000
        dc.l $00FF0000
        dc.l Start
        dcb.l 62,0

Start:
        move    #$2700,sr
        lea     RAM_BASE,sp
        bsr     InitVDP
        bsr     LoadPalette
        clr.w   PulseStep
        clr.w   CameraYaw
        clr.l   FrameCounter

MainLoop:
        bsr     WaitVBlank
        bsr     UpdatePulse
        bsr     UpdateCamera
        bsr     ClearPlane
        bsr     DrawParkWireframe
        addq.l  #1,FrameCounter
        bra     MainLoop

; ------------------------------------------------------------
; Genesis VDP initialization, 320x224, plane A at $C000.
; ------------------------------------------------------------
InitVDP:
        lea     VDPRegs(pc),a0
        moveq   #18-1,d0
.ivdp:  move.w  (a0)+,VDP_CTRL
        dbra    d0,.ivdp
        rts

VDPRegs:
        dc.w $8004,$8134,$8230,$8338,$8407,$857C,$8600,$8700
        dc.w $8800,$8900,$8A00,$8B00,$8C81,$8D3F,$8E00,$8F02
        dc.w $9001,$9100

LoadPalette:
        move.l  #$C0000000,VDP_CTRL
        lea     Palette(pc),a0
        moveq   #15,d0
.pal:   move.w  (a0)+,VDP_DATA
        dbra    d0,.pal
        rts

Palette:
        dc.w $000,$112,$224,$262,$484,$2A4,$4C6,$6E8
        dc.w $EEE,$E82,$8A4,$4AE,$A86,$AAA,$CCC,$EEE

WaitVBlank:
.w0:    move.w  VDP_CTRL,d0
        btst    #3,d0
        beq.s   .w0
.w1:    move.w  VDP_CTRL,d0
        btst    #3,d0
        bne.s   .w1
        rts

; ------------------------------------------------------------
; Compressed 16-step zero-circle pulse families.
; Bit 15 = step 0, bit 0 = step 15.
; ------------------------------------------------------------
PulseWords:
        dc.w $8A8A,$A4A5,$C94A,$95A2

UpdatePulse:
        addq.w  #1,PulseClock
        cmpi.w  #4,PulseClock          ; one pulse update per 4 frames
        blo.s   .done
        clr.w   PulseClock
        addq.w  #1,PulseStep
        andi.w  #15,PulseStep
        move.w  PulseSector(pc),d0
        andi.w  #3,d0
        add.w   d0,d0
        lea     PulseWords(pc),a0
        move.w  (a0,d0.w),d1
        move.w  #15,d2
        sub.w   PulseStep(pc),d2
        lsr.w   d2,d1
        andi.w  #1,d1
        move.w  d1,PulseLevel
.done:  rts

; ------------------------------------------------------------
; Fixed-point camera. Replace this automatic sweep with joypad input.
; ------------------------------------------------------------
UpdateCamera:
        addq.w  #1,CameraYaw
        andi.w  #255,CameraYaw
        move.w  CameraYaw(pc),d0
        lsr.w   #6,d0
        andi.w  #3,d0
        move.w  d0,PulseSector
        rts

; ------------------------------------------------------------
; Tile-plane clear. A production port would DMA a blank tilemap.
; ------------------------------------------------------------
ClearPlane:
        move.l  #$40000003,VDP_CTRL
        move.w  #64*32-1,d0
.clr:   clr.w   VDP_DATA
        dbra    d0,.clr
        rts

; ------------------------------------------------------------
; Park scene: path, fountain, two skull markers, trees and arch forms.
; The HTML demo is the visual reference.  This assembly keeps the same
; pulse-word concept and a center-origin fixed-point projection pipeline.
; ------------------------------------------------------------
DrawParkWireframe:
        lea     ParkSegments(pc),a0
.next:  move.w  (a0)+,d0
        cmpi.w  #$7FFF,d0
        beq.s   .done
        move.w  (a0)+,d1
        move.w  (a0)+,d2
        move.w  (a0)+,d3
        move.w  (a0)+,d4
        move.w  (a0)+,d5
        ; Project endpoints. Inputs x/y/z are signed integer world units.
        ; ProjectPoint expects d0=x,d1=y,d2=z and returns d0=sx,d1=sy.
        movem.w d3-d5,-(sp)
        bsr     ProjectPoint
        move.w  d0,LineX0
        move.w  d1,LineY0
        movem.w (sp)+,d0-d2
        bsr     ProjectPoint
        move.w  d0,LineX1
        move.w  d1,LineY1
        bsr     DrawLineTiles
        bra.s   .next
.done:  rts

ProjectPoint:
        ; Lightweight perspective: sx = centerX + x*128/z
        ; sy = centerY - y*128/z. Near clamp prevents division overflow.
        cmpi.w  #NEAR_Z,d2
        bge.s   .zok
        move.w  #NEAR_Z,d2
.zok:   ext.l   d0
        asl.l   #7,d0
        divs.w  d2,d0
        addi.w  #CENTER_X,d0
        ext.l   d1
        asl.l   #7,d1
        divs.w  d2,d1
        neg.w   d1
        addi.w  #CENTER_Y,d1
        rts

DrawLineTiles:
        ; Compact placeholder: plot endpoints as bright plane-A cells.
        ; Replace with a Bresenham pixel/tile renderer or sprite line system.
        move.w  LineX0(pc),d0
        move.w  LineY0(pc),d1
        bsr     PlotCell
        move.w  LineX1(pc),d0
        move.w  LineY1(pc),d1
        bsr     PlotCell
        rts

PlotCell:
        asr.w   #3,d0
        asr.w   #3,d1
        cmpi.w  #0,d0
        blt.s   .out
        cmpi.w  #39,d0
        bgt.s   .out
        cmpi.w  #0,d1
        blt.s   .out
        cmpi.w  #27,d1
        bgt.s   .out
        mulu.w  #64,d1
        add.w   d0,d1
        add.w   d1,d1
        move.l  #$40000003,d2
        swap    d1
        or.l    d1,d2
        move.l  d2,VDP_CTRL
        move.w  #$2001,VDP_DATA
.out:   rts

; x0,y0,z0,x1,y1,z1 segment list. $7FFF terminates.
ParkSegments:
        dc.w -24,0,48,  -24,0,224
        dc.w  24,0,48,   24,0,224
        dc.w -16,0,96,   16,0,96
        dc.w -16,0,96,  -16,28,96
        dc.w  16,0,96,   16,28,96
        dc.w -16,28,96,  16,28,96
        dc.w -40,0,128, -40,40,128
        dc.w  40,0,128,  40,40,128
        dc.w -40,40,128, 40,40,128
        dc.w -28,12,72, -12,12,72
        dc.w  12,12,72,  28,12,72
        dc.w $7FFF

        even
PulseClock:     dc.w 0
PulseStep:      dc.w 0
PulseLevel:     dc.w 0
PulseSector:    dc.w 0
CameraYaw:      dc.w 0
LineX0:         dc.w 0
LineY0:         dc.w 0
LineX1:         dc.w 0
LineY1:         dc.w 0
FrameCounter:   dc.l 0
