;audioManager


PT3Init: EQU 0x0000C003
PT3Play: EQU 0x0000C005
PT3Mute: EQU 0x0000C008
PT3Set: EQU 0x0000C00A
Track1: EQU 0x0000C893
Track2: EQU 0x0000C893


TRACK1BANK = 46
TRACK2BANK = 47

DAWTRACK1BANK = 44
DAWTRACK2BANK = 45
initSFX

	ld a, AY_SFX
	SetAY
	ld hl,SFX
	call AFXINIT 
	ret




initTrack1
	SAVEBANKSMEM
	ld a,TRACK1BANK
    	ld (currentTrackBank),a
	add a,a
	NEXTREG_A BANK_TO_C000
	inc a
	NEXTREG_A BANK_TO_E000

	ld a,AY_MUSIC1
	SetAY
	ld hl,Track1
	call PT3Init



	RESTOREBANKSMEM

	ret
initTrack2
	SAVEBANKSMEM
	ld a,TRACK2BANK
    	ld (currentTrackBank),a
	add a,a
	NEXTREG_A BANK_TO_C000
	inc a
	NEXTREG_A BANK_TO_E000

	ld a,AY_MUSIC1
	SetAY
	ld hl,Track2 ; same positions as track 1
	call PT3Init



	RESTOREBANKSMEM

	ret






playTrack






	ld a, (MusicOn)
	cp 1
	ret NZ

	SAVEMUSICBANKS
	ld a,(currentTrackBank)
	add a,a
	NEXTREG_A BANK_TO_C000
	inc a
	NEXTREG_A BANK_TO_E000
	ld a,AY_MUSIC1
	SetAY
	call PT3Play
	RESTOREMUSICBANKS
	ret 


playTrackx

	ld a, (MusicOn)
	cp 1
	ret NZ

	SAVEMUSICBANKS
	ld a,(currentTrackBank)
	add a,a
	NEXTREG_A BANK_TO_C000
	inc a
	NEXTREG_A BANK_TO_E000
	ld a,AY_MUSIC1
	SetAY
	call PT3Play
	RESTOREMUSICBANKS
	ret 


toggleMusic
	ld a,(MusicOn)
	cp 1
	jp z, .stopMusic
.switchMusicOn
	ld a,1 
	ld hl, MusicOn
	ld (hl),a
	jr .endToggleMusic
.stopMusic
	call stopMusic
.endToggleMusic

	ret

toggleSFX
	ld a,(SFXOnNEW)
	cp 1
	jp z, .stopSFX
.switchSFXOn
	ld a,1 
	ld hl, SFXOnNEW
	ld (hl),a
	call initSFX
	
	jr .endToggleSFX
.stopSFX
	call stopSFX
.endToggleSFX

	ret




stopMusic
	di
	ld a,0 
	ld hl, MusicOn
	ld (hl),a
	SAVEMUSICBANKS
	ld a,TRACK1BANK
	add a,a
	NEXTREG_A BANK_TO_C000
	inc a
	NEXTREG_A BANK_TO_E000
	ld a,AY_MUSIC1
	SetAY
	call PT3Mute
	RESTOREMUSICBANKS
	ei

	ret


stopSFX
	

	di
	ld a,0 
	ld hl, SFXOnNEW
	ld (hl),a
	call initSFX
	ei



	ret













	ret

; do exx before calling
;ld b, SFX to play
;exx
;ld b,SFX
;call playSFXnew
;exx

playSFXnew
	nop ; replace this with ret if switched off
	ld a,AY_SFX
	SetAY
	ld a,b ; set SFX
	call AFXPLAY

	ret

; do exx after call