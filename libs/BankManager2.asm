;===========================================================================
; Useable 1,3,4,6,7, 13+
;===========================================================================
BANK_ESXDOS		= -1
BANK_TEMPORARY		= 1		; not loaded, used as a temporary store when loading sprites to bram	$C000
BANK_TILEMAP		= 5		; tile area $4000 for tilemap	
BANK_L2_1		= 9
BANK_L2_2		= 10
BANK_L2_3		= 11		; $0000 - L2 256*192
BANK_L2_4		= 12
BANK_L2_5		= 13		; $0000 - L2 320*256

;===========================================================================
; LOADED BANKS				Mem		File			Remaining
BANK_AUDIO_01		= 14		; $C000		BANK01
BANK_AUDIO_02		= 15		; $C000		BANK02
BANK_MUSIC1		= 16		; $4000		Bank03			1464

BANK_GRAPHICS		= 23		; $c000

; max 47 in 1meg, 96 in 2 meg
;===========================================================================
;
;===========================================================================
CurrentBankC000		db -1		; defaults
CurrentBank8000		db 2
CurrentBank4000		db 5
CurrentBank0000		db 0
;===========================================================================
	MACRO SetBankC000
		ld (CurrentBankC000),a
		add a,a:nextreg MMU_REGISTER_6,a
		inc a:nextreg MMU_REGISTER_7,a
	ENDM
	MACRO SetBank8000
		ld (CurrentBank8000),a
		add a,a:nextreg MMU_REGISTER_4,a
		inc a:nextreg MMU_REGISTER_5,a
	ENDM
	MACRO SetBank4000
		ld (CurrentBank4000),a
		add a,a:nextreg MMU_REGISTER_2,a
		inc a:nextreg MMU_REGISTER_3,a
	ENDM
	MACRO SetBank0000
		ld (CurrentBank0000),a
		add a,a:nextreg MMU_REGISTER_0,a
		inc a:nextreg MMU_REGISTER_1,a
	ENDM
	MACRO SetBankESX
		ld a,BANK_ESXDOS:ld (CurrentBank0000),a
		nextreg MMU_REGISTER_0,BANK_ESXDOS
		nextreg MMU_REGISTER_1,BANK_ESXDOS
	ENDM
	
	MACRO Reset4000:ld a,BANK_TILEMAP:SetBank4000:ENDM
	MACRO Reset8000:ld a,2:SetBank8000:ENDM
;===========================================================================
SetBankC000Call		SetBankC000:ret
SetBank8000Call		SetBank8000:ret
SetBank4000Call		SetBank4000:ret
SetBank0000Call		SetBank0000:ret
Reset8000Call		Reset8000:ret
Reset4000Call		Reset4000:ret
