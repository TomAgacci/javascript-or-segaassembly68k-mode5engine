; vertex x,z in integer world units
Vertices:
        dc.w -64,-64, 64,-64, 64,64, -64,64
        dc.w -20,10, 20,10, 20,46, -20,46
; v0,v1,frontSector,backSector($ffff=solid),texture
LineDefs:
        dc.w 0,1,0,$FFFF,1
        dc.w 1,2,0,$FFFF,1
        dc.w 2,3,0,$FFFF,1
        dc.w 3,0,0,$FFFF,1
        dc.w 4,5,0,$FFFF,2
        dc.w 5,6,0,$FFFF,2
        dc.w 6,7,0,$FFFF,2
        dc.w 7,4,0,$FFFF,2
LineDefCount equ 8
; floor height, ceiling height, floor color, ceiling color
Sectors: dc.w 0,64,3,2
; child pointers use high bit for subsector
BSPNodes:
        dc.w 0,0, 1,0, $8000,$8000
Subsectors:
        dc.w 0,LineDefCount
