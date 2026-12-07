        org $000000
        dc.l $00FFFF00,Start
        dcb.l 62,Exception
        org $000100
domestic_title: dc.b "MODE 5 3D ENGINE                               "
overseas_title: dc.b "MODE 5 3D ENGINE                               "
        dc.b "GM 00000000-00"
        dc.w $0000
        dc.b "J               "
        even
Exception: rte
