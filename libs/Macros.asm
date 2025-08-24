;===========================================================================
;   Select processor speed
;===========================================================================
	MACRO SetNormal:nextreg TURBO_CONTROL_REGISTER,%00:ENDM
	MACRO Set7mhz:nextreg TURBO_CONTROL_REGISTER,%01:ENDM
	MACRO Set14mhz:nextreg TURBO_CONTROL_REGISTER,%10:ENDM
	MACRO Set28mhz:nextreg TURBO_CONTROL_REGISTER,%11:ENDM
;===========================================================================
; a = select sprite
;===========================================================================
	MACRO SelectSprite_A
		nextreg SPRITE_SELECT_REGISTER,a
	ENDM
;===========================================================================
; a = select sprite - use for DMA etc.
; use with 4bit sprites.
;===========================================================================
	MACRO SelectSpriteImage_A
		rrca			; move so bit 7 is low bit 0
		nextreg SPRITE_SELECT_REGISTER,a
	ENDM	
;===========================================================================
; a = sprite to turn off
;===========================================================================
	MACRO TurnSpriteOff
		nextreg SPRITE_SELECT_REGISTER,a
		nextreg SPRITE_PATTERN_ENABLE_REGISTER,0
	ENDM
;===========================================================================
; set offsets of layer 2
;===========================================================================
	MACRO SetLayer2XOffset:nextreg LAYER2_XOFFSET_REGISTER,a:ENDM
	MACRO SetLayer2YOffset:nextreg LAYER2_YOFFSET_REGISTER,a:ENDM
;===========================================================================
; clear ULA
;===========================================================================
	MACRO ClearULA
		xor a
		ld de,$4000
		ld bc,$1800
		call DMAFill
	ENDM
;===========================================================================
; a = attribute to clear to
;===========================================================================
	MACRO ClearAttributes_A
		ld de,ZX_ATTRIB
		ld bc,$300
		call DMAFill
	ENDM
;===========================================================================
;
;===========================================================================
	MACRO SetBorder:out (254),a:ENDM
;===========================================================================
; turn l2 off
;===========================================================================
	MACRO Layer2Off
		ld bc, LAYER2_ACCESS_PORT:out (c),0
	ENDM
;===========================================================================
; remove contention
;===========================================================================
	MACRO DisableContention
		ld a,PERIPHERAL_3_REGISTER
		ld bc,NEXTREG_REGISTER_SELECT_PORT
		out (c),a
		inc b
		in a,(c)
		and %10111111:or %01000000
		out (c),a
	ENDM
;===========================================================================
; Disable the MF button
;===========================================================================
	MACRO DisableMultiface
		ld bc,NEXTREG_REGISTER_SELECT_PORT
		ld a,PERIPHERAL_2_REGISTER
		out (c),a
		inc b
		in a,(c)
		res 3,a
		out (c),a
	ENDM
;===========================================================================
;
;===========================================================================
