InitAudio:
        move.w  #$0100,Z80_BUSREQ
.wait:  btst    #0,Z80_BUSREQ
        bne.s   .wait
        move.w  #$0100,Z80_RESET
        move.b  #0,Z80_RAM
        move.w  #$0000,Z80_RESET
        move.w  #$0000,Z80_BUSREQ
        rts
AudioCommand:
        ; d0.b command byte to shared Z80 RAM mailbox.
        move.w  #$0100,Z80_BUSREQ
.w:     btst    #0,Z80_BUSREQ
        bne.s   .w
        move.b  d0,Z80_RAM
        move.w  #$0000,Z80_BUSREQ
        rts
