PulseWords: dc.w $8A8A,$A4A5,$C94A,$95A2
UpdatePulse:
        addq.w  #1,PulseClock
        cmpi.w  #4,PulseClock
        blo.s   .done
        clr.w   PulseClock
        addq.w  #1,PulseStep
        andi.w  #15,PulseStep
        move.w  PlayerAngle(pc),d0
        lsr.w   #6,d0
        andi.w  #3,d0
        add.w   d0,d0
        lea     PulseWords(pc),a0
        move.w  (a0,d0.w),PulseWord
        move.w  #15,d1
        sub.w   PulseStep(pc),d1
        move.w  PulseWord(pc),d0
        lsr.w   d1,d0
        andi.w  #1,d0
        move.w  d0,PulseLevel
.done:  rts
