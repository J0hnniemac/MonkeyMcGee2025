;SPR_SHIPPART = 12


shippartCount db 0

;rm , x,y, visible
shipParts 	;db $01,$10,$10,$01
 		;db $02,$10,$10,$01
		;db $03,$60,$70,$01
		db $0A,$F0,$60,$01
		;db $04,$10,$10,$01
		;db $05,$10,$10,$01
shipPartsEnd db $FF



thisRoomParts
		db $00,$00,$00,$00

drawShipPart

	ld hl,thisRoomParts
	xor a
	ld (hl),a
	inc hl 
	ld (hl),a
	inc hl 
	ld (hl),a
	inc hl 
	ld (hl),a



	ld ix, shipParts
	
	

.trynextroom
	ld b,(ix)
	ld a,$FF
	cp b 
	ret z ; end of shipParts



	ld a,(currentRoom)
	cp b 
	jp nz,.skiproom ; check room
	
	xor a ; zero a 
	ld b,(ix+3); visible
	cp b
	ret z ; a = 0 and visible = 0 forget it

	push ix 
	pop hl
	ld bc,$0004
	ld de,thisRoomParts
	ldir


	ld d,(ix+1)
	ld e,(ix+2)
	
	ld a,SPR_SHIPPART
	
	call showsprite



	ret
.skiproom
	inc ix 
	inc ix 
	inc ix 
	inc ix 

	jp .trynextroom

	ret

		;db $03,$60,$70,$01

checkIfOnPart

	;ld hl, thisRoomParts
	ld a,(thisRoomParts)
	cp 0
	ret z ; no part here 




	ld a,(thisRoomParts+1)
	add a,-32
	and %11110000
	SWAPNIB
	ld b,a

	ld a,(thisRoomParts+2)
	add a,-32
	and %11110000
	SWAPNIB
	ld c,a


  
  ; check first
   ld a,(player_world_x_col)
   

 
   

   cp b

   jp nz, .missed ; if no match try 2nd coords 
   ; check y coord 
   ld a,(player_world_y_row)
 
   cp c
   jp z, .touchingPart


.missed


   ret 

.touchingPart

  
  
  ;got part

   call collectShipPart


  ret



collectShipPart
	

	ld a,SPR_SHIPPART
	call hideASprite

	PLAY_SFX_SHIPPA_PICK


	;mark as collected.

	ld hl,thisRoomParts
	ld a,0
	ld (hl),a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a



	ld hl,shipParts

.nextRoom	
	ld a,(currentRoom)



	ld b,(hl)

	cp b 

	jp z, .foundPart

	inc hl
	inc hl
	inc hl
	inc hl

	jp .nextRoom


	ret
.foundPart
	push hl 
	pop ix
	ld a, 0
	ld (ix+3),a ; set to invisible






  	call add5 
  	call add5 
  	call add5 
  	call add5 
  	call add5 
  	call add5 
  	call add5 
  	call add5 
  	call add5 
  	call add5 
  
  	call updateScoreNum
 ; call updateBString
;  	call updateBananaScore
  
	ld a,(shippartCount)
	inc a 
	ld (shippartCount),a

	call updatePartsString
	call updateParts


	ret


updatePartsString:

      ld a,(shippartCount)
      add a,48
      ld hl,partsString
      ld (hl),a

    ret

updateParts 
    ld hl, partsString
    ld b,$50
    ld c,$B0
    call printFontsStr
  ret



shipPIndex db BTILE_SPR_SHIPPART
shipPStart = BTILE_SPR_SHIPPART
shipPEnd = BTILE_SPR_SHIPPART+4
shipPVisible db 1

shipPticks db 0

animateShipPart


	ld a,(shipPVisible)
	cp 1
	ret nz



	ld hl,shipPticks
	inc (hl)
	ld a,(hl)


	cp 2
	ret nz	
	ld (hl),0

	; sprite = 33
	; tilestart = 110 ; tile end = 115
	;BREAK
	ld a,(shipPIndex)
	inc a 
	cp shipPEnd
	jp nz, .updateShipSprite

	ld a,shipPStart; reset
	
.updateShipSprite
	ld hl,shipPIndex
	ld (hl),a


	ld e,a
	ld d,SPR_SHIPPART ; last enableSprites
	call updateSpriteWithTile
	ret


