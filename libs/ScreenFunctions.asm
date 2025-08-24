;===========================================================================
; Vaid for the raster denoted in .wline+1
;===========================================================================
WaitVerticalBlank
	ld bc,NEXTREG_REGISTER_SELECT_PORT
	ld a,RASTER_LINE_MSB_REGISTER:out (c),a
	inc b
.waitVlineLoop1
	in a,(c):and 1:jp nz,.waitVlineLoop1

	dec b:ld a,RASTER_LINE_LSB_REGISTER:out (c),a
	inc b
.waitVlineLoop2
	in a,(c)
.wline	cp 192:jp nz,.waitVlineLoop2
	ret
;===========================================================================
; reset clipping to our default
;===========================================================================
ResetClipping
	nextreg CLIP_WINDOW_CONTROL_REGISTER, %00001111
	nextreg CLIP_SPRITE_REGISTER,0:nextreg CLIP_SPRITE_REGISTER,255
	nextreg CLIP_SPRITE_REGISTER,0:nextreg CLIP_SPRITE_REGISTER,192;-24
	nextreg CLIP_LAYER2_REGISTER,0:nextreg CLIP_LAYER2_REGISTER,255
	nextreg CLIP_LAYER2_REGISTER,0:nextreg CLIP_LAYER2_REGISTER,191
	nextreg CLIP_TILEMAP_REGISTER,16:nextreg CLIP_TILEMAP_REGISTER,143
	nextreg CLIP_TILEMAP_REGISTER,32:nextreg CLIP_TILEMAP_REGISTER,199
	ret
;===========================================================================
; hide all (note, top left pixel will remain if coloured)
;===========================================================================
HideAll
	nextreg CLIP_WINDOW_CONTROL_REGISTER, %00001111
	nextreg CLIP_SPRITE_REGISTER,0:nextreg CLIP_SPRITE_REGISTER,0
	nextreg CLIP_SPRITE_REGISTER,0:nextreg CLIP_SPRITE_REGISTER,0
	nextreg CLIP_LAYER2_REGISTER,0:nextreg CLIP_LAYER2_REGISTER,0
	nextreg CLIP_LAYER2_REGISTER,0:nextreg CLIP_LAYER2_REGISTER,0
	nextreg CLIP_TILEMAP_REGISTER,0:nextreg CLIP_TILEMAP_REGISTER,0
	nextreg CLIP_TILEMAP_REGISTER,0:nextreg CLIP_TILEMAP_REGISTER,0
	nextreg CLIP_LORES_REGISTER,0:nextreg CLIP_LORES_REGISTER,0
	nextreg CLIP_LORES_REGISTER,0:nextreg CLIP_LORES_REGISTER,0
	ret
;===========================================================================
; disable layer 2
;===========================================================================
Layer2State db 0
Layer2Disable
	ld bc, LAYER2_ACCESS_PORT
	in a,(c)
	ld (Layer2State),a  ; save the state for re-enble
	and %11111110:out (c),a
	ret
;===========================================================================
; enable layer 2
;===========================================================================
Layer2Enable
	ld bc, LAYER2_ACCESS_PORT
	ld a,(Layer2State)
	out (c),a
	ret
;===========================================================================
; Clear Layer 2
; A = colour to clear to
;===========================================================================
Cls320
	ex af,af:ld a,12:call SetBankC000Call:ex af,af:ld de,$c000:ld bc,$4000:call DMAFill
	ex af,af:ld a,13:call SetBankC000Call:ex af,af:ld de,$c000:ld bc,$4000:call DMAFill
Cls256
	ex af,af:ld a,9:call SetBankC000Call:ex af,af:ld de,$c000:ld bc,$4000:call DMAFill
	ex af,af:ld a,10:call SetBankC000Call:ex af,af:ld de,$c000:ld bc,$4000:call DMAFill
	ex af,af:ld a,11:call SetBankC000Call:ex af,af:ld de,$c000:ld bc,$4000:jp DMAFill
;===========================================================================
; hl = value to display
; de = y/x
;===========================================================================
DisplayDecimal
	ld  bc,10000:call .showDigit
	ld bc,1000:call .showDigit
	ld bc,100:call .showDigit
	ld bc,10:call .showDigit
	ld a,l:jp .showChar
.showDigit
	ld  a,-1
.incDigit
	inc a
	or a
	sbc hl,bc
	jp nc,.incDigit
	add hl,bc
.showChar
	push hl,de
	ld e,a

	ld ix,CharsetULA
	sla e:sla e:sla e
	ld d,0:add ix,de
	pop de

	pixelad     ; hl = adress
	ld b,8
.showCharLoop
	ld a,(ix+0):ld (hl),a:inc ix:pixeldn:djnz .showCharLoop
	ld a,e:add a,8:ld e,a
	pop hl
	ret
;===========================================================================
;
;===========================================================================
