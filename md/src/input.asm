PAD_UP equ 0
PAD_DOWN equ 1
PAD_LEFT equ 2
PAD_RIGHT equ 3
PAD_B equ 4
PAD_C equ 5
PAD_A equ 6
PAD_START equ 7
InitInput:
        move.b  #$40,IO_CTRL1
        move.b  #$40,IO_DATA1
        rts
ReadPad:
        move.w  PadNow(pc),PadPrev
        move.b  #$40,IO_DATA1
        nop
        move.b  IO_DATA1,d0
        move.b  #$00,IO_DATA1
        nop
        move.b  IO_DATA1,d1
        not.b   d0
        not.b   d1
        andi.w  #$003F,d0
        andi.w  #$0030,d1
        lsl.w   #2,d1
        or.w    d1,d0
        move.w  d0,PadNow
        move.w  PadPrev(pc),d1
        not.w   d1
        and.w   d0,d1
        move.w  d1,PadPress
        rts
