;layer2Routines.asm

PlotTile16:


  	push af
      	SWAPNIB
      	and %00001111
      	rra 
      	add a, TileBankStart ; should now be the bank ?
      	;ld a,33
      ;ld a, $34
      	NEXTREG_A  BANK_TO_E000 ;,a
      ;NREG BANK_TO_E000    
        pop af
      	and %00011111 ; thie is now the tile number 0-31
  	push af ; store a
  
  	pop af
;----------------
; Plot tile to layer 2
; in - bc = y/x tile coordinate (0-11, 0-15)
; in - a = number of tile to display
;----------------
  ;;and 31
; ld a,1
  ;ld a,2
  	ex af,af'
  	ld a,b
  	SWAPNIB
  	ld d,a
  	ld a,c
  	SWAPNIB
  	ld e,a
  	ld a,d
  	and 192
  	or 3
  	ld bc,LAYER2_ACCESS_PORT
  	out (c),a ; select bank
  	ex af, af'
  	or 224 ; tiles start from $E000
  	ld h,a
  	ld l,0  ; put tile number * 256 into hl.

  	ld a,d
  	and 63
  	ld d,a

  	ld a,16
  	ld b,0
.plotTilesLoop
    ;ld b,0
  	;ld bc, 16  ; t 7
  	push de
  	;ldir
  	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
    ;call TransferDMA

  	pop de  ; blat from hl to de, bc times
  	inc d
  	dec a
  	jr nz,.plotTilesLoop
  	ret





PlotTile16Static


  	push af
  
      	SWAPNIB
      	and %00001111
      	rra 
    	add a, TileBankStart ; should now be the bank ?
   	NEXTREG_A BANK_TO_E000  
  
  	pop af
	and %00011111 ; thie is now the tile number 0-31


  ;a= tile number
;----------------
; Plot tile to layer 2
; in - bc = y/x tile coordinate (0-11, 0-15)
; in - a = number of tile to display
;----------------
 	ex af,af'
  	ld a,b
  	SWAPNIB
  	ld d,a
  	ld a,c
  	SWAPNIB
  	ld e,a
  	ld a,d
  	and 192
  	or 3
  	ld bc,LAYER2_ACCESS_PORT
  	out (c),a ; select bank
  	ex af, af'
  	or 224 ; tiles start from $E000
  	ld h,a
  	ld l,0  ; put tile number * 256 into hl.

  	ld a,d
  	and 63
  	ld d,a

  	ld a,16
  	ld b,0
  	;ex af,af'
  	;ld a, $E3
  	;ex af,af'

@plotTilesLoop
  	;ld c, 16  ; t 7
  	push de
	;ex af,af'
  	push af
  	ld a, $E3
  	LDIX:LDIX:LDIX:LDIX:LDIX:LDIX:LDIX:LDIX:LDIX:LDIX:LDIX:LDIX:LDIX:LDIX:LDIX:LDIX:
  	;ldirx
  	pop af
  	;db $ED,$B4 ; LDIRX

  	;ex af,af'
  	pop de  ; blat from hl to de, bc times
  	inc d
  	dec a
  	;BREAK
  	jr nz,@plotTilesLoop


  	ret










PlotTile16Min:


    push af
        SWAPNIB
        and %00001111
        rra 
        add a, TileBankStart ; should now be the bank ?
        ;ld a,33
      ;ld a, $34
        NEXTREG_A  BANK_TO_E000 ;,a
      ;NREG BANK_TO_E000    
        pop af
        and %00011111 ; thie is now the tile number 0-31
    push af ; store a
  
    pop af
;----------------
; Plot tile to layer 2
; in - bc = y/x tile coordinate (0-11, 0-15)
; in - a = number of tile to display
;----------------
  ;;and 31
; ld a,1
  ;ld a,2
    ex af,af'
    ld a,b
    SWAPNIB
    ld d,a
    ld a,c
    SWAPNIB
    ld e,a
    ld a,d
    and 192
    or 3
    ld bc,LAYER2_ACCESS_PORT
    out (c),a ; select bank
    ex af, af'
    or 224 ; tiles start from $E000
    ld h,a
    ld l,0  ; put tile number * 256 into hl.

    ld a,d
    and 63
    ld d,a

    ld a,16
    ld b,0
.plotTilesLoop
    ;ld c, 16  ; t 7
    push de
    ;ldir
    inc hl ;1
    inc hl ;2
    inc hl ;3
    inc hl ;4
    inc hl ;5
    inc hl ;6

    inc de ;1
    inc de ;2
    inc de ;3
    inc de ;4
    inc de ;5
    inc de ;6


    ;ldi ;1
    ;ldi ;2
    ;ldi ;3
    ;ldi ;4
 ;   ldi ;5
    ;ldi ;6
    ldi ;7
    ldi ;8
    ldi ;9
    ldi ;10
    ;ldi ;11
    ;ldi ;12
    ;inc hl ;10
    inc hl ;11
    inc hl ;12


    inc hl ;13
    inc hl ;14
    inc hl ;15
    inc hl ;16


    ;inc de ;10
    inc de ;11
    inc de ;12

    inc de ;13
    inc de ;14
    inc de ;15
    inc de ;16




    ;ldi ;13
    ;ldi ;14
    ;ldi ;15
    ;ldi ;16


    pop de  ; blat from hl to de, bc times
    inc d
    dec a
    jr nz,.plotTilesLoop
    ret








PlotTile16StaticMin


    push af
  
        SWAPNIB
        and %00001111
        rra 
      add a, TileBankStart ; should now be the bank ?
    NEXTREG_A BANK_TO_E000  
  
    pop af
  and %00011111 ; thie is now the tile number 0-31


  ;a= tile number
;----------------
; Plot tile to layer 2
; in - bc = y/x tile coordinate (0-11, 0-15)
; in - a = number of tile to display
;----------------
  ex af,af'
    ld a,b
    SWAPNIB
    ld d,a
    ld a,c
    SWAPNIB
    ld e,a
    ld a,d
    and 192
    or 3
    ld bc,LAYER2_ACCESS_PORT
    out (c),a ; select bank
    ex af, af'
    or 224 ; tiles start from $E000
    ld h,a
    ld l,0  ; put tile number * 256 into hl.

    ld a,d
    and 63
    ld d,a

    ld a,16
    ld b,0
    ;ex af,af'
    ;ld a, $E3
    ;ex af,af'

.plotTilesLoop
    ;ld c, 16  ; t 7
    push de
  ;ex af,af'
    push af
    ld a, $E3
    ;LDIX;1
    ;LDIX;2
    ;LDIX;3
    ;LDIX;4
    inc hl ;1
    inc hl ;2
    inc hl ;3
    inc hl ;4
    inc hl ;5
    inc hl ;6

    inc de ;1
    inc de ;2
    inc de ;3
    inc de ;4
    inc de ;5
    inc de ;6

    ;LDIX;5
;    LDIX;6
    LDIX;7
    LDIX;8
    LDIX;9
    LDIX;10
;    LDIX;11
;    LDIX;12
    ;LDIX;13
    ;LDIX;14
    ;LDIX;15
    ;LDIX;16
    ;ldirx
;    inc hl ;10
    inc hl ;11
    inc hl ;12
    
    inc hl ;13
    inc hl ;14
    inc hl ;15
    inc hl ;16

 ;   inc de ;10
    inc de ;11
    inc de ;12

    inc de ;13
    inc de ;14
    inc de ;15
    inc de ;16


    pop af
    ;db $ED,$B4 ; LDIRX

    ;ex af,af'
    pop de  ; blat from hl to de, bc times
    inc d
    dec a
    ;BREAK
    jr nz,.plotTilesLoop


    ret

;Layer2State db 3
;------------------
;Layer2Disable                   ; disable writing to Layer 2
;    ld bc, LAYER2_ACCESS_PORT
;    in a,(c):ld (3),a
;    ld a,2:out (c),a
;    ret
;------------------
;Layer2Enable                    ; re enable write to layer 2
;    ld bc, LAYER2_ACCESS_PORT
;    ld a,(Layer2State):out (c),a
;    ret


InitRoom
    BREAK
;    call endJumpingRoutines

    ld a,(currentRoom)
    ld hl,0
    ld de,0
    cp 0
    jp z, .firstRoom
    ld de, 176
    ld d,a
    MUL_DE
 
.firstRoom
    ld hl, ROOMDATA
    add hl,de 
    ; HL room tile data is at CURRENTROOM so let draw the ROOM
    ;BREAK
    ld a, Room1Bank
    NEXTREG_A BANK_TO_E000
    ld de,TILELOOKUPTABLE
    ld bc, ROOMSIZE
    ;LDIR
    call TransferDMA

    ;for some reason i am moving the data to C000


    
    call drawRoom



;    call updateRoomLocks
    
    
    ;call clearbaddies
;    call clearAllSprites
    ;call clearRoomSprites

    ;call drawRoomBananas
    
;    call initRoomBananas
;    call setupBananaCoords
;    call drawBananas



;    call drawRoomkeys

;    call drawShipPart

;    call resetCrumbleTimer

;; initilise tables
;    call setMMRoomReStartPosition  
    ;call populateSprites
    ;call showAllSprites
    
    
;    call initRoomBaddies      
    
;    call initRoomCannons
;    call initRoomLasers
    

;call wait
    
;    call loadHUD
    
;    call updateScoreNum
;    call updateBananaScore
;    call updateKeyCount
;    call updatePartCount
;    call updateLivesString
;    call updateLives

;    call updatePartsString
;    call updateParts


;    call resetKeySprite
;    call resetConv
;    call drawConveyors


  ret

    
;need to be sure roombank is in memory before drawing room
;need to have room number

drawRoom
  ld de,$100B ; x 0 16, y 0, 10
  ld bc,$0000

  ld hl,$C000

  dec hl
  push hl
_nextTile
  pop hl
  inc hl
  ld a, Room1Bank
  NEXTREG_A BANK_TO_E000
  xor a
  ld a,(hl)
  push hl
  push de
  push bc
  call PlotTile16

  pop bc
  pop de
  dec d
  jp z , _endX
  inc c 
  jr _nextTile
_endX
  ld c,$00
  ld d,$10
  dec e
  jp z ,_endDrawRoom  
  inc b
  jp _nextTile 
_endDrawRoom
  pop hl


  ret


