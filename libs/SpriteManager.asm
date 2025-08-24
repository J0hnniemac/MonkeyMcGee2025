MAX_SPRITE			= 64
;===========================================================================
;
;===========================================================================
SpriteType			= 0
SpriteX_LO			= 1				; sub pixel position, so, for x, add to HI and place carry in DE?
SpriteX_HI 			= 2				; pixel value hi
SpriteX_MSB			= 3				; pixel value MSB
SpriteY_LO 			= 4
SpriteY_HI			= 5
SpriteZ				= 6
SpriteBaseImage 		= 7
SpriteSpeedX_LO			= 8
SpriteSpeedX_HI			= 9
SpriteSpeedY_LO			= 10
SpriteSpeedY_HI			= 11
SpriteHitsToKill		= 12
SpriteDirection			= 13
;===========================================================================
SpriteDataLength 		= 14
;===========================================================================
;
;===========================================================================
SPRITE_INACTIVE			= 0
;===========================================================================
;
;===========================================================================
SpriteData 			ds MAX_SPRITE * SpriteDataLength	; general sprite data - aliens and bullets will have supporting data in blocks
;===========================================================================
;
;===========================================================================
InitSpriteManager
;===========================================================================
;
;===========================================================================
ClearSpriteData
	ld de, SpriteData
	ld bc, (MAX_SPRITE * SpriteDataLength) - 1
	xor a
	jp DMAFill
;===========================================================================
;
;===========================================================================
UpdateSprites
	ld b,0
	ld ix,SpriteData
updateSpritesLoop
	ld a, (ix+SpriteType):or a:jp z,nextSprite

	jp nextSprite	; player and reserved are skipped
;=========================================================================== 	Collision checks
checkAgainstPlayer
	ld hl,(PlayerXCoord_HI)
	ld d,(ix+SpriteX_MSB):ld e,(ix+SpriteX_HI)
	xor a:sbc hl,de:add hl, 16
	ld a,h:or a:jp nz,nextSprite
	ld a,l:cp 31:jr nc,nextSprite
	ld a,(PlayerYCoord_HI):add a,16:sub (ix+SpriteY_HI):cp 31:jr c,PlayerHit
	jp nextSprite
;===========================================================================
;
;===========================================================================
nextSprite
	ld de, SpriteDataLength
	add ix,de
	inc b:ld a,b
	cp MAX_SPRITE:jp nz,updateSpritesLoop
	ret
;===========================================================================
;
;===========================================================================
PlayerHit	; player has hit something

	ld a,(ix+SpriteType)

	jp nextSprite
;===========================================================================
;
;===========================================================================
RemoveSprite
	ld (ix+SpriteType),0
	ld a,b
	TurnSpriteOff
	ret
;===========================================================================
;
;===========================================================================
GetSpareSpriteHL
	ld hl,SpriteData
	ld b, MAX_SPRITE
	xor a
.getSpareLoop
	cp (hl):ret z
	add hl, SpriteDataLength
	djnz .getSpareLoop
	inc a:ret
;===========================================================================
;
;===========================================================================
SpriteDraw
	ld a,(ix+SpriteX_HI):nextreg SPRITE_X_VALUE_REGISTER,a				; 19+17
	ld a,(ix+SpriteX_MSB); (or with flips etc)					; 19
	nextreg SPRITE_X_MSB_AND_FLIP_REGISTER,a					; 17
	ld a,(ix+SpriteY_HI):nextreg SPRITE_Y_VALUE_REGISTER,a				; 19+17
	ld a,(ix+SpriteBaseImage):or $80:nextreg SPRITE_PATTERN_ENABLE_REGISTER_INC,a	; 19+4+17	= 146
	ret
;===========================================================================
;
;===========================================================================
ActorRemove
	pop bc
	ld (ix+SpriteType),0
	ld a,b:TurnSpriteOff
	jp nextSprite
;===========================================================================
;
;===========================================================================
