;===========================================================================
;
;===========================================================================
InitialiseInterrupts
       di                   ; disable interrupts
       ld a,IM2Table / 256:ld i,a
       im 2
       ret
;===========================================================================
OriginalBank4000	db 0
OriginalBank8000	db 0
OriginalBankC000	db 0
;===========================================================================
;
;===========================================================================
Interrupt
	di
	push af:push hl:push bc:push de:push ix:push iy  ; store everything, overzealous i admit :)
	exx
	ex af, af
	push af:push hl:push bc:push de

	IFDEF _SHOW_RASTER_BARS
	      ld a,YELLOW:SetBorder
	ENDIF

	;----------------------------------
	;ld a,(CurrentBank8000):ld (OriginalBank8000),a
	ld a,(CurrentBankC000):ld (OriginalBankC000),a
	;ld a,(CurrentBank4000):ld (OriginalBank4000),a
	;Reset8000
	;Reset4000
	;call UpdateAudio ;jmcommented out

	;ld a,(OriginalBank4000):call SetBank4000Call
	;ld a,(OriginalBank8000):call SetBank8000Call
	ld a,(OriginalBankC000):call SetBankC000Call

	IFDEF _SHOW_RASTER_BARS
	      ld a,BLACK:SetBorder
	ENDIF

	;----------------------------------

	pop de:pop bc:pop hl:pop af
	ex af, af
	exx
	pop iy:pop ix:pop de:pop bc:pop hl:pop af
	ei
	reti
;===========================================================================
;
;===========================================================================
