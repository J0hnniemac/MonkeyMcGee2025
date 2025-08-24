;===========================================================================
;
;===========================================================================
AllSpritesOff
	nextreg SPRITE_SELECT_REGISTER,0
	ld b,128
.l	nextreg SPRITE_PATTERN_ENABLE_REGISTER_INC,0
	djnz .l
	ret
;===========================================================================
;
;	a = start sprite, b = number
;
;===========================================================================
TurnSpritesOff
	nextreg SPRITE_SELECT_REGISTER,a
.l	nextreg SPRITE_PATTERN_ENABLE_REGISTER_INC,0:djnz .l:ret	
;===========================================================================
; de = sprite x, l = sprite y, a = image (0-127), b = flip/palette
; destroys c/a
;===========================================================================
SetSprite_4Bit2x2Inc
	call SetSprite_4Bit:inc a
	add de,16
	call SetSprite_4Bit:inc a
	add de,-16:add hl,16
	call SetSprite_4Bit:inc a
	add de,16
; falls into SetSprite_4Bit
;===========================================================================
; de = sprite x, l = sprite y, a = image (0-127), b = flip/palette
; destroys c/a
;===========================================================================
SetSprite_4Bit
	push af
	rrca:ld c,a:or %11000000:nextreg SPRITE_PATTERN_ENABLE_REGISTER,a
	ld a,c:rrca:or %10000000:and %11000000:nextreg SPRITE_ATTRIBUTES_REGISTER,a
	ld a,e:nextreg SPRITE_X_VALUE_REGISTER,a
	ld a,l:nextreg SPRITE_Y_VALUE_REGISTER,a
	ld a,b:or d:nextreg SPRITE_X_MSB_AND_FLIP_REGISTER_INC,a
	pop af
	ret
;===========================================================================	
SetSprite_4BitExpandedMedium
	rrca:ld c,a:or %11000000:nextreg SPRITE_PATTERN_ENABLE_REGISTER,a
	ld a,c:rrca:or %10011110:and %11010100:nextreg SPRITE_ATTRIBUTES_REGISTER,a
	ld a,e:nextreg SPRITE_X_VALUE_REGISTER,a
	ld a,l:nextreg SPRITE_Y_VALUE_REGISTER,a
	ld a,b:or d:nextreg SPRITE_X_MSB_AND_FLIP_REGISTER_INC,a
	ret	
;===========================================================================	
SetSprite_4BitExpanded
	rrca:ld c,a:or %11000000:nextreg SPRITE_PATTERN_ENABLE_REGISTER,a
	ld a,c:rrca:or %10011110:and %11011110:nextreg SPRITE_ATTRIBUTES_REGISTER,a
	ld a,e:nextreg SPRITE_X_VALUE_REGISTER,a
	ld a,l:nextreg SPRITE_Y_VALUE_REGISTER,a
	ld a,b:or d:nextreg SPRITE_X_MSB_AND_FLIP_REGISTER_INC,a
	ret	
;===========================================================================
; de = sprite x, l = sprite y, a = image, b = flip/palette
; destroys a
;===========================================================================
SetSprite_8Bit
	or 128:nextreg SPRITE_PATTERN_ENABLE_REGISTER,a
	ld a,e:nextreg SPRITE_X_VALUE_REGISTER,a
	ld a,l:nextreg SPRITE_Y_VALUE_REGISTER,a
	ld a,b:or d:nextreg SPRITE_X_MSB_AND_FLIP_REGISTER_INC,a
	ret	
;===========================================================================	
SetSprite8BitExpandedMedium
	ld a,e:nextreg SPRITE_X_VALUE_REGISTER,a
	ld a,l:nextreg SPRITE_Y_VALUE_REGISTER,a
	ld a,b:or d:nextreg SPRITE_X_MSB_AND_FLIP_REGISTER,a
	ld a,c:or 128+64:nextreg SPRITE_PATTERN_ENABLE_REGISTER,a
	nextreg SPRITE_ATTRIBUTES_REGISTER_INC,%00010100
	ret	
;===========================================================================	
SetSprite8BitExpanded
	ld a,e:nextreg SPRITE_X_VALUE_REGISTER,a
	ld a,l:nextreg SPRITE_Y_VALUE_REGISTER,a
	ld a,b:or d:nextreg SPRITE_X_MSB_AND_FLIP_REGISTER,a
	ld a,c:or 128+64:nextreg SPRITE_PATTERN_ENABLE_REGISTER,a
	nextreg SPRITE_ATTRIBUTES_REGISTER_INC,%00011110
	ret		
;===========================================================================
;
;===========================================================================
SetSpriteLockPort
	ld bc,NEXTREG_REGISTER_SELECT_PORT
	ld a,PERIPHERAL_4_REGISTER
	out (c),a:inc b
	in a,(c):and %11101111:or SPRITE_LOCK_PORT
	out (c),a
	ret
;===========================================================================
;
;
;
;===========================================================================