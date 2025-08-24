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
SetTileMapBankCall	ld a,5:SetBank4000:ret	
;===========================================================================
; a = sprite to extract to
; b = number of sprites to extract		; use de and avoid EXX?
; c = bank to extract from			($c000)
; hl = location of compressed sprites
; hl = returned with byte after the sprite data (handy for palette)
;===========================================================================
ExtractSprites
	exx:SelectSpriteImage_A:exx
	ld a,c:call SetBankC000Call
	ld a,BANK_TEMPORARY:call SetBank4000Call
 	ld de,$4000
 	push bc:call dzx0:pop bc:push hl
 	ld hl,$4000:ld c,0:call TransferDMASprite
 	pop hl:jp SetTileMapBankCall
;===========================================================================
;	hl = location of tiles, a = bank containing tiles (c000)
;===========================================================================
ExtractTiles
	call SetBankC000Call:ld a,BANK_TILEMAP:call SetBank4000Call
	;ld de,TileBase:jp dzx0	
;===========================================================================
;	a = bank ($4000) (source)
;	set $c000 bank
;	hl = source
;===========================================================================
ExtractMusic
	call SetBank4000Call
	;ld de,MusicAY1
	jp dzx0
;===========================================================================
; hl = location of list
; uses $4000 and $c000
;===========================================================================
ExtractLayer2_320_zx0
	push hl:pop bc:add bc,10

	ld a,BANK_L2_1:call SetBank4000Call
	ld a,(hl):inc hl:ld d,(hl):ld e,a:inc hl:push hl
	ld a,(bc):inc bc:push bc:call SetBankC000Call:ex de,hl
	ld de,$4000:call dzx0

	pop bc:pop hl
	ld a,BANK_L2_2:call SetBank4000Call
	ld a,(hl):inc hl:ld d,(hl):ld e,a:inc hl:push hl:
	ld a,(bc):inc bc:push bc:call SetBankC000Call:ex de,hl
	ld de,$4000:call dzx0

	pop bc:pop hl
	ld a,BANK_L2_3:call SetBank4000Call
	ld a,(hl):inc hl:ld d,(hl):ld e,a:inc hl:push hl:
	ld a,(bc):inc bc:push bc:call SetBankC000Call:ex de,hl
	ld de,$4000:call dzx0

	pop bc:pop hl
	ld a,BANK_L2_4:call SetBank4000Call
	ld a,(hl):inc hl:ld d,(hl):ld e,a:inc hl:push hl:
	ld a,(bc):inc bc:push bc:call SetBankC000Call:ex de,hl
	ld de,$4000:call dzx0

	pop bc:pop hl
	ld a,BANK_L2_5:call SetBank4000Call
	ld a,(hl):inc hl:ld d,(hl):ld e,a:inc hl
	ld a,(bc):call SetBankC000Call:ex de,hl
	ld de,$4000:call dzx0

	ld a,BANK_TILEMAP:jp SetBank4000Call
;===========================================================================
;
;===========================================================================	