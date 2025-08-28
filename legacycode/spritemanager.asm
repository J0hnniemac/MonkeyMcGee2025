;spritemanager



populateSprites
	
	;prepare sprite port 
	ld a,32 ; first sprite port
	ld      bc, $303B
	out     (c),a

	;bring sprite into memory
	ld a,SpriteBank
	NEXTREG_A BANK_TO_E000



	ld a,(currentRoom)
	dec a
	ld d,a
	ld e,8
	MUL_DE ; 

	ld hl, spriteMaps
	add hl,de
	;pointing to sprite list for this room
	ld a,8
.nextRoomSprite
	push af

	ld a,(hl) ; sprite ID ; hl = id for sprite 
	push hl
	ld e, 0
	ld d, a
	;de should be poiting to the sprite data offset
	;first sprite is slot 32
	ld hl,$E000 
	add hl,de

	push hl ; hl = sprite address 




	;--------------------------------
	; hl = source
	; bc = length
	pop hl
	ld bc,$0400 ; 1K
	call TransferDMASprite


	pop hl ; back at 
	inc hl

	pop af
	;BREAK 
	dec a
	;cp 0 
	; check if done all 8 

	jp nz, .nextRoomSprite

	ret






