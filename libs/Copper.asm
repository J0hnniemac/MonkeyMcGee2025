COPPER_HORIZONTAL_OFFSET 	= 0
;===========================================================================
; hl = copper list
; bc = length
;===========================================================================
StartCopper
	nextreg COPPER_CONTROL_HI_BYTE_REGISTER, 0	; stop
	nextreg COPPER_CONTROL_LO_BYTE_REGISTER, 0

	push bc:ld bc, NEXTREG_REGISTER_SELECT_PORT:ld a, COPPER_DATA_8BIT_WRITE:out (c),a:pop bc	; select copper data port
	call TransferDMAPort

	nextreg COPPER_CONTROL_HI_BYTE_REGISTER, %11000000 ; start
	nextreg COPPER_CONTROL_LO_BYTE_REGISTER, %00000000
	ret
;===========================================================================
;
;===========================================================================
StopCopper
	nextreg COPPER_CONTROL_HI_BYTE_REGISTER, 0	; stop
	nextreg COPPER_CONTROL_LO_BYTE_REGISTER, 0
	ret
;===========================================================================
;
;===========================================================================
