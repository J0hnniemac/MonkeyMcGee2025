;d =sprite id, e = tileid

updateSpriteWithTile
	SAVEBANKSMEM

	xor a 

	ld  a,e ;tile id
   	and %11000000
   	rra
   	rra
   	rra
   	rra
   	rra
   	rra
   	
 
   	add a, 40 ; this now has sprite2 position ; need to change to a static

 	add a,a //multiply by 2
    	NEXTREG_A BANK_TO_C000
    	inc a
    	NEXTREG_A BANK_TO_E000
    	;BREAK
	ld hl, $C000     

	ld a,e
   	and %00111111; strip of 64 + 128

	or h
	ld h,a
	;hl = source tile 

	ld a,d ; sprite 
	;BREAK

	ld      bc, $303B
	out     (c),a ; sprite selected 

	ld bc,256
	call TransferDMASprite




	RESTOREBANKSMEM

	ret


key1Index db 109
key1Start = 110
key1End = 115
key1Dir db 1
;key1SpriteID = 31 
key1Visible db 1
keyticks db 0
rotateKey
	ld a,(key1Visible)
	cp 1
	ret nz



	ld hl,keyticks
	inc (hl)
	ld a,(hl)


	cp 4
	ret nz	
	ld (hl),0

	; sprite = 33
	; tilestart = 110 ; tile end = 115
	;BREAK
	ld a,(key1Dir)
	ld b,a 
	ld a,(key1Index)
	add a,b
	ld (key1Index),a
	cp key1End
	jp z, .changeDirDown
	cp key1Start
	jp z, .changeDirUp
	jp .updateAnimation
.changeDirDown
	ld hl,key1Dir
	ld (hl), -1
	;BREAK
	jp .updateAnimation
.changeDirUp
	ld hl,key1Dir
	ld (hl), 1
	jp .updateAnimation
.updateAnimation
	ld e,a
	ld d,SPR_KEY1 ; last enableSprites
	call updateSpriteWithTile
	ret




bananaDStart = 150
bananaDEnd = 154
banana1Frame db bananaDStart 
banana1FrameIsRunning  db 0	
banana1FrameRate  db 0	
 
banana2Frame db bananaDStart 
banana2FrameIsRunning  db 0	
banana2FrameRate  db 0

banana3Frame db bananaDStart 
banana3FrameIsRunning  db 0	
banana3FrameRate  db 0

banana4Frame db bananaDStart 
banana4FrameIsRunning  db 0	
banana4FrameRate  db 0

banana5Frame db bananaDStart 
banana5FrameIsRunning  db 0	
banana5FrameRate  db 0

banana6Frame db bananaDStart 
banana6FrameIsRunning  db 0	
banana6FrameRate  db 0

banana7Frame db bananaDStart 
banana7FrameIsRunning  db 0	
banana7FrameRate  db 0

banana8Frame db bananaDStart 
banana8FrameIsRunning  db 0	
banana8FrameRate  db 0




processBananasDisappearing

	ld ix,banana1Frame
	ld d,SPR_BANANA1
	call bananaDisappear


	ld ix,banana2Frame
	ld d,SPR_BANANA2
	call bananaDisappear

	ld ix,banana3Frame
	ld d,SPR_BANANA3
	call bananaDisappear

	ld ix,banana4Frame
	ld d,SPR_BANANA4
	call bananaDisappear

	ld ix,banana5Frame
	ld d,SPR_BANANA5
	call bananaDisappear

	ld ix,banana6Frame
	ld d,SPR_BANANA6
	call bananaDisappear

	ld ix,banana7Frame
	ld d,SPR_BANANA7
	call bananaDisappear

	ld ix,banana8Frame
	ld d,SPR_BANANA8
	call bananaDisappear


	


	ret

BF = 0
BISRUNNING = 1
BFR = 2	

bananaDisappear

	ld a,(ix+BISRUNNING)
	cp 0
	ret z 

	ld a,(ix+BFR)
	inc a 
	ld (ix+BFR), a

	cp 4
	ret nz 
	ld a, 0
	ld (ix+BFR), a ; reset frame rate 
	ld a,(ix+BF)

	ld e,a
	;BREAK
	call updateSpriteWithTile

	ld a,(ix+BF)
	inc a 
	ld (ix+BF), a 
	cp bananaDEnd

	ret nz

	;else reset 
	ld a,bananaDStart
	ld (ix+BF), a
	ld a,0
	ld (ix+BISRUNNING),a ; stop it running
	
	ld a, d 
	call hideASprite


	ld e,BTILE_SPR_BANANA
	call updateSpriteWithTile

	ret




key1DIndex db 149
key1DStart = 150
key1DEnd = 153 ; make last tile bank 255
key1DDir db 1

key1DisRunning db 0
key1DFrame db 0

keyDisappear

	ld a,(key1DisRunning)
	cp 1
	ret nz
	ld hl,key1DFrame
	inc (hl)
	ld a,(hl)
	
	cp 4 
	ret nz

	ld (hl),0 ; reset it ƒ
	;BREAK
	;BREAK

	ld a,(key1DDir)
	ld b,a 
	ld a,(key1DIndex)
	add a,b
	ld (key1DIndex),a
	cp key1DEnd
	jp z, .key1EndNow

	jp .updateAnimation
.key1EndNow
	; at end so blank
	ld hl,key1DisRunning
        ld a,0
        ld (hl),a
        ld hl,key1Visible
        ld (hl),a
        ld a,SPR_KEY1
        call hideASprite




	ret
.updateAnimation
	;BREAK
	ld e,a
	ld d,SPR_KEY1 ; last enableSprites
	call updateSpriteWithTile
	ret



resetKeySprite


	ld hl, key1Index
	ld (hl),key1Start
	ld hl,key1Dir
	ld (hl),1
	ld hl,key1Visible
	ld (hl),1

	ld a,(key1Index)
	ld e,a
	ld d,SPR_KEY1 ; last enableSprites
	call updateSpriteWithTile


	ld hl, key1DIndex
	ld (hl),key1DStart
	ld hl,key1DisRunning
	ld (hl),0
	ld hl,key1Visible
	ld (hl),1

	ret







MMGIDLEIndex db -1
MMGIDLEStart = 0
MMGIDLEEnd = 3
MMGIDLEDir db 1
MMGSpriteID = 0 
;key1Visible db 1
ticks2 db 0

MMGIdle
	
	ld hl,ticks2
	inc (hl)
	ld a,(hl)
	
	cp 4 
	ret nz

	ld (hl),0 ; reset it 
	 


	ld a,(MMGIDLEDir)
	ld b,a 
	ld a,(MMGIDLEIndex)
	add a,b
	ld (MMGIDLEIndex),a
	cp MMGIDLEEnd
	jp z, .changeDirDown
	cp MMGIDLEStart
	jp z, .changeDirUp
	jp .updateAnimation
.changeDirDown
	ld hl,MMGIDLEDir
	ld (hl), -1
	;BREAK
	jp .updateAnimation
.changeDirUp
	ld hl,MMGIDLEDir
	ld (hl), 1
	jp .updateAnimation
.updateAnimation
	;BREAK
	ld e,a
	ld d,MMGSpriteID ; last enableSprites
	call updateSpriteWithTile
	ret

MMGWALKIndex db 9
MMGWALKStart = 10
MMGWALKEnd = 17
MMGWALKDir db 1


MMGWALKTick db 0


MMGWalk
	
	ld hl,MMGWALKTick
	inc (hl)
	ld a,(hl)
	
	cp 2 
	ret nz

	ld (hl),0 ; reset it 


	ld a,(MMGWALKDir)
	ld b,a 
	ld a,(MMGWALKIndex)
	add a,b
	ld (MMGWALKIndex),a
	cp MMGWALKEnd
	jp z, .changeDirDown
	cp MMGWALKStart
	jp z, .changeDirUp
	jp .updateAnimation
.changeDirDown
	ld hl,MMGWALKDir
	ld (hl), -1
	;BREAK
	jp .updateAnimation
.changeDirUp
	ld hl,MMGWALKDir
	ld (hl), 1
	jp .updateAnimation
.updateAnimation
	;BREAK
	ld e,a
	ld d,MMGSpriteID ; last enableSprites
	call updateSpriteWithTile
	ret




MMGJumpStart = 30
	
MMGJump
.updateAnimation
	;BREAK
	ld a,MMGJumpStart
	ld e,a
	ld d,MMGSpriteID ; last enableSprites
	call updateSpriteWithTile
	ret

MMGFallStart = 31
	
MMGFall
	
.updateAnimation
	;BREAK
	ld a,MMGFallStart
	ld e,a
	ld d,MMGSpriteID ; last enableSprites
	call updateSpriteWithTile
	ret

MMGDeadStart = 32
MMGDead
	
.updateAnimation
	;BREAK
	ld a,MMGDeadStart
	ld e,a
	ld d,MMGSpriteID ; last enableSprites
	call updateSpriteWithTile
	ret	





	
MMGClimbIndex db 39
MMGClimbStart = 40
MMGClimbEnd = 43
MMGClimbDir db 1


MMGClimbTick db 0


MMGClimb
	
	ld hl,MMGClimbTick
	inc (hl)
	ld a,(hl)
	
	cp 3 
	ret nz

	ld (hl),0 ; reset it 


	ld a,(MMGClimbDir)
	ld b,a 
	ld a,(MMGClimbIndex)
	add a,b
	ld (MMGClimbIndex),a
	cp MMGClimbEnd
	jp z, .changeDirDown
	cp MMGClimbStart
	jp z, .changeDirUp
	jp .updateAnimation
.changeDirDown
	ld hl,MMGClimbDir
	ld (hl), -1
	;BREAK
	jp .updateAnimation
.changeDirUp
	ld hl,MMGClimbDir
	ld (hl), 1
	jp .updateAnimation
.updateAnimation
	;BREAK
	ld e,a
	ld d,MMGSpriteID ; last enableSprites
	call updateSpriteWithTile
	ret






MMGClimbIdle
	
.updateAnimation
	;do nothing?
	ret	



UpdateAnimation:

;check which state then update as needed

	ld a,(AnimationState)

	cp IDLEState
	jp z, .MMGIdle

	cp WALKState
	jp z, .MMGWalk

	cp JUMPState
	jp z, .MMGJump


	cp FALLState
	jp z, .MMGFall

	cp DEADState
	jp z, .MMGDead


	cp CLIMState
	jp z, .MMGClimb



	cp CLIMIDLEState

	jp z, .MMGClimbIdle


	jr .endUpdate


.MMGIdle
	call MMGIdle
	jr .endUpdate
.MMGWalk
	call MMGWalk
	jr .endUpdate

.MMGJump
	call MMGJump
	jr .endUpdate
.MMGFall
	call MMGFall
	jr .endUpdate
.MMGDead
	call MMGDead
	jr .endUpdate
.MMGClimb
	call MMGClimb
	jr .endUpdate

.MMGClimbIdle
	call MMGClimbIdle
	jr .endUpdate



.endUpdate

  call showMM
  ret




ConvIndex db 50
ConvStartSprite = 50
ConvEndSprite = 60
ConvStartTile = 21
ConvEnd = 53
ConvDir db 1



updateCoveyerTilesxxx

	ld a,(ConvDir)
	ld b,a 
	ld a,(ConvIndex)
	add a,b
	ld (ConvIndex),a
	cp ConvEnd
	jp z, .convReset

	jp .updateAnimation


.convReset

	ld a,ConvStartSprite
	ld (ConvIndex),a

.updateAnimation
	ld e,a

	ld d,ConvStartSprite ; last enableSprites
	call updateSpriteWithTile
	ret




seedSprites


	ld d,SPR_BADDIE1
	ld e,BTILE_SPR_BADDIE
	call updateSpriteWithTile

	ld d,SPR_BADDIE2
	ld e,BTILE_SPR_BADDIE
	call updateSpriteWithTile

	ld d,SPR_BADDIE3
	ld e,BTILE_SPR_BADDIE
	call updateSpriteWithTile

	ld d,SPR_BADDIE4
	ld e,BTILE_SPR_BADDIE
	call updateSpriteWithTile


	ld d,SPR_BADDIE5
	ld e,BTILE_SPR_BADDIE
	call updateSpriteWithTile

	ld d,SPR_BADDIE6
	ld e,BTILE_SPR_BADDIE
	call updateSpriteWithTile

	ld d,SPR_BADDIE7
	ld e,BTILE_SPR_BADDIE
	call updateSpriteWithTile

	ld d,SPR_BADDIE8
	ld e,BTILE_SPR_BADDIE
	call updateSpriteWithTile




	ld d,SPR_CBALL1
	ld e,BTILE_SPR_CBALL
	call updateSpriteWithTile


	ld d,SPR_CBALL2
	ld e,BTILE_SPR_CBALL
	call updateSpriteWithTile


	ld d,SPR_CBALL3
	ld e,BTILE_SPR_CBALL
	call updateSpriteWithTile


	ld d,SPR_CBALL4
	ld e,BTILE_SPR_CBALL
	call updateSpriteWithTile


	ld d,SPR_CBALL5
	ld e,BTILE_SPR_CBALL
	call updateSpriteWithTile


	ld d,SPR_CBALL6
	ld e,BTILE_SPR_CBALL
	call updateSpriteWithTile





	ld d,SPR_CONV1
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV2
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV3
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV4
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV5
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV6
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV7
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV8
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV9
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV10
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV11
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV12
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV13
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV14
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV15
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV16
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV17
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile

	ld d,SPR_CONV18
	ld e,BTILE_SPR_CONV
	call updateSpriteWithTile



	ld d,SPR_BANANA1
	ld e,BTILE_SPR_BANANA
	call updateSpriteWithTile



	ld d,SPR_BANANA2
	ld e,BTILE_SPR_BANANA
	call updateSpriteWithTile


	ld d,SPR_BANANA3
	ld e,BTILE_SPR_BANANA
	call updateSpriteWithTile


	ld d,SPR_BANANA4
	ld e,BTILE_SPR_BANANA
	call updateSpriteWithTile


	ld d,SPR_BANANA5
	ld e,BTILE_SPR_BANANA
	call updateSpriteWithTile


	ld d,SPR_BANANA6
	ld e,BTILE_SPR_BANANA
	call updateSpriteWithTile


	ld d,SPR_BANANA7
	ld e,BTILE_SPR_BANANA
	call updateSpriteWithTile


	ld d,SPR_BANANA8
	ld e,BTILE_SPR_BANANA
	call updateSpriteWithTile

	ld d,SPR_BANANA9
	ld e,BTILE_SPR_BANANA
	call updateSpriteWithTile

	ld d,SPR_BANANA10
	ld e,BTILE_SPR_BANANA
	call updateSpriteWithTile


	ld d,SPR_SHIPPART
	ld e,BTILE_SPR_SHIPPART
	call updateSpriteWithTile

	ret



;8Bananas





