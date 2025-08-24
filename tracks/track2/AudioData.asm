    device zxspectrum48
    org $C000

Start

PT3Player  INCLUDE "VT1-mfx.asm"

PT3Init     = PT3Player+3 	; hl = tune
PT3Play     = PT3Player+5
PT3Mute     = PT3Player+8
PT3Set      = PT3Player+10  	; store 8 bit value here. bit 0 = 1 no loop.

        EXPORT PT3Init		; export so that we can use these within the code (the make file names the exported symbol file)
        EXPORT PT3Play
        EXPORT PT3Mute
        EXPORT PT3Set

Track2	    incbin "MMGingamejingle.pt3"	; audio data for first AY
        EXPORT Track2
End
	SAVEBIN "./tracks/Track2.bin",Start,End-Start
