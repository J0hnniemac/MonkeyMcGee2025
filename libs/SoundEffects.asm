;===========================================================================
;
;===========================================================================
	MACRO	PLAY_SFX_EXPLODE_1
		exx
		ld a,BANK_AUDIO_01:SetBankC000
		ld a,AY_SFX1:SelectAYChip
		ld a,SFX_STANDARD_SHOT
		call AFXPLAY
		exx
	ENDM
;===========================================================================
; Fixed to specific channels
;===========================================================================
	MACRO	PLAY_SFX_CRYSTAL_COLLECT
		exx
		ld a,BANK_AUDIO_01:SetBankC000
		ld a,AY_SFX1:SelectAYChip
		ld a,SFX_CRYSTAL_COLLECT
		ld c,1
		call AFXPLAYCHANNEL
		exx
	ENDM
;===========================================================================
;
;===========================================================================
; sfx indexes in SFX data
SFX_STANDARD_SHOT	= 0
SFX_CRYSTAL_COLLECT	= 1
;===========================================================================
;
;===========================================================================
