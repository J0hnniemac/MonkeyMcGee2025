	device zxspectrum48

	org $5c50
start
	di
	ld sp, StackSpace

	jp Initialise

		INCLUDE "Macros.asm"
		INCLUDE "Defines.asm"
		INCLUDE "InterruptHandler.asm"
		INCLUDE "DMA.asm"
		;INCLUDE "AfxPlayer.asm"
        INCLUDE "ayfxplay.a80"
;        INCLUDE "ayfxplay2.asm"
;SFX     INCBIN "test.afb"
SFX		INCBIN "MMGSFX.afb"
;PT3Player	INCLUDE "VT1-mfx.asm"
;PT3Init     = PT3Player+3 	; hl = tune
;PT3Play     = PT3Player+5
;PT3Mute     = PT3Player+8
;PT3Set      = PT3Player+10 	
		INCLUDE "audioManager.asm"
		INCLUDE "Keyboard.asm"
		INCLUDE "FileFunctions.asm"
		INCLUDE "BMPLoads.asm"
        INCLUDE "spritemanager.asm"
 	
	display "before org 7878 = 30840<",/D,$
;---------------
	org $7878
IntMini	jp Interrupt							; interrupt will jump here, the vector table must have matched values ($78)
              		align 256					; table must be aligned to a 256 byte boundry
IM2Table		ds 257						; 257 bytes for our table
StackSpaceEnd		ds 127						; safe place for stack
StackSpace		db 0
	display $
;-------------------------------
		INCLUDE "variables.asm"	      
                INCLUDE "drawutils.asm"    
                INCLUDE "layer2Routines.asm"
                INCLUDE "Crumble.asm"    
                INCLUDE "cannonsroutines.asm"
                INCLUDE "laserroutines.asm"
                INCLUDE "baddieRoutines.asm"
                INCLUDE "keyroutines.asm"
                INCLUDE "menus.asm"
                INCLUDE "graphics.asm"
                INCLUDE "conveyor.asm"
                INCLUDE "banana.asm"
                INCLUDE "shipparts.asm"



;-------------------------------
Initialise
   
	Set14mhz
	
	call initSFX	
    call initTrack1
    ;call initTrack1DAW
    
    ;call initTrack2DAW
    

   ; ld a, B_TITLE_0
   ; call loadBMPFromBank

    ;call loadTitleScreen
    
    
    ;call loadMainMenu
	;call loadTitleScreen

    
	call loadSpritesMMG

	;call loadTiles
	;call wait
	;call loadMainMenu
    
	
    call InitialiseInterrupts
    ;BREAK
    
    call seedSprites


newGAME db 0




                ;ld a, B_MENU_0
                ;call loadBMPFromBank


_titleLoop
                call mainmenu

                call  PlayGame

               ld hl, newGAME
               ld a, 0
               ld (newGAME),a ;

                jr _titleLoop



                ;BREAK 
                



	jr _titleLoop





exitProgram


        ret

PlayGame


        
        

        ;initilise game at screen 1
        
       
        call resetToStart
                
        call InitRoom
    

        call setMMRoomStartPosition

        
        
        call setBorderBlack

///

       ; LD a, 24
       ; ld (currCVTile),a
    
   ;     ld a,SPR_CONV1
   ;     ld de, $4040
   ;     call showsprite

    ;    ld a,SPR_CONV2
    ;    ld de, $5040
    ;    call showsprite

       ; ld a,SPR_CONV3
       ; ld de, $6040
       ; call showsprite

        ;ld a,SPR_CONV4
        ;ld de, $7040


        ;call showsprite

        


        
               
_gameGoop
       ; ld      a,GREEN             ; blue colour bar
       ; out     ($fe),a
        ld a,(newGAME)

        cp 1
        ret z ; go back to game start if zero

        ;Set14mhz
        ;ld a,%00000010
        ;NEXTREG_A TURBO_CONTROL_REGISTER
        ;nextreg TURBO_CONTROL_REGISTER,a

        ld a,(useJoystick)

        cp 1
        jp z, .joystick

        
                ld      a,$0;2
                ;out     ($fe),a
                call ReadKeyboard


.gamekeys
                
                ld a,(isJumping)
                xor 1

                jr z, .noKeysAllowed

                ld a,(MMGrounded)
                cp 1
                jr nz, .noKeysAllowed



                ld hl,isMoving
                ld (hl), 0
.LEFTKEY
                ld      a,(Keys+VK_Z)           
                and     $ff
                call      nz, leftPressed
                


.RIGHTKEY
                ld      a,(Keys+VK_X)           
                and     $ff
                call      nz, rightPressed
            
            
                ;ld      a,(Keys+VK_O)           
                ;and     $ff
                ;call      nz, upPressed
.DOWNKEY            
                ld      a,(Keys+VK_K)           
                and     $ff
                call      nz, downPressed



.JUMPKEY
                ld      a,(Keys+VK_P)           
                and     $ff
                call      nz, jumpPressed

                ld a,0
                ld (Keys+VK_X),a

.noKeysAllowed
                


                ld a,0
                ld (Keys+VK_X),a
.UPKEY
                ld      a,(Keys+VK_O)           
                and     $ff
                call      nz, upPressed


                ld      a,(Keys+VK_M)           
                and     $ff
                call      nz, toggleMusic

                ld      a,(Keys+VK_S)           
                and     $ff
                call      nz, toggleSFX

                ld a,DEBUG
                cp 1 
                jr nz, .skipNextRoom
                ld      a,(Keys+VK_ENTER)           
                and     $ff
                
                call nz, nextRoom
.skipNextRoom


                jp .processGame
.joystick
                xor a
                scf
                ccf
                ld bc,$001f
                in a, (c)
                
                push af


                ld a,(isJumping)
                xor 1

                jr z, .noJoyAllowed

                ld a,(MMGrounded)
                cp 1
                jr nz, .noJoyAllowed



                ld hl,isMoving
                ld (hl), 0





                pop af
                push af


                rra
                call c, rightPressed

                pop af
                push af

                ;Left = 2 

                rra 
                rra 
                call c, leftPressed


                pop af
                push af

                ;Down = 4


                rra 
                rra
                rra

                call c, downPressed

                pop af
                push af


               rra ;1
               rra ;2
               rra ;4
               rra ;8
               rra ;16
                call c, jumpPressed

                ;Fire/B= 16
.noJoyAllowed
                pop af
 


                ;Up = 8
               rra ;1
               rra ;2
               rra ;4
               rra ;8
                call c, upPressed


                call ReadKeyboard
                ld      a,(Keys+VK_M)           
                and     $ff
                call      nz, toggleMusic

                ld      a,(Keys+VK_S)           
                and     $ff
                call      nz, toggleSFX


.processGame
                call UpdateAnimation
                call updateMMSpritePosition
                call checkforRoomChange
                ld a, (isJumping)
                cp 1
                jr z, .isJumpingIsSet

                ld hl,AnimationState
                ld (hl),IDLEState

                

                ;call ProcessMovement 


.isJumpingIsSet
                call jumpCycle

                call updateWorldCoordinates ; reset screen to world space
                call updateConvyorSpritesLeft 
                call updateConvyorSpritesRight
                ;working through processes when converting to nex file
                call processBaddies
                call checkBaddiesCollisions

                call processCannons
                call processCannonPools
                call processRoomLasers
                call checkLaserCollisions


                call checkCannonBallCollisions
                call checkIfOnABanana
                call checkIfOnKey
                call checkIfOnPart

                call applygravity
                call applygravity
                call applygravity
                call applygravity

                call playBananaCollect
                call playKeyCollect
                call rotateKey
                call keyDisappear
                call animateBanana
                call processBananasDisappearing
                call animateShipPart

                ld a,(MMKilled)
                cp 1
                call z, restartGameLoop
                ;out     ($fe),
       

		call waitX


        jp _gameGoop




        ret



restartGameLoop ;mm has been killed
    ld hl,MMKilled
    ld (hl),0
    ;call endJumpingRoutines
    
    ;call saveRoomBananas
    ;call saveRoomKeys
    ;nop 
    PLAY_SFX_MMDIE
    call KillMMRoutine




    call InitRoom

 ;   call setMMRoomReStartPosition  
 ;   call initRoomBaddies      
 ;   call initRoomCannons
 ;   call initRoomLasers
    ;call initBaddies

    ld hl,lives
    dec (hl)
    call updateLivesString
    call updateLives


    call updatePartsString
    call updateParts


    ld a,(lives)
    cp 0
    call z, gameOver 




	ret



gameOver 

    call clearAllSprites
    //show GO 
    
   ; ld a, B_GAMEOVER_0
   ; call loadBMPFromBank
    call loadGOScreen
    

    call wait
    call wait

    ;ld a, B_TITLE_0
    ;call loadBMPFromBank
    ;call loadMainMenu
    call loadTitleScreen



    call resetToStart
    ld hl, newGAME
    ld a,1
    ld (hl), a




    ret




leftPressed
        ld hl,AnimationState
        ld (hl),WALKState
        ld hl, MMDirection
        ld (hl), MMLEFT
        ld hl,isMoving
        ld (hl), 1

        call amITouchingWallToLeft
        cp 1
        jp z,.noleft
;nop
    nop
        

        ld hl,MMGamePosition
        dec (hl)

        call amITouchingWallToLeft
        cp 1
        jp z,.noleft

 ld hl,MMGamePosition


        dec (hl)
        call getNextFrame
        
        ;call hideMM
        ;        call showMM
        
.noleft
        ret



rightPressed
 ;       ld hl,AnimationState
 ;       ld (hl),WALKState
        ld hl,AnimationState
        ld (hl),WALKState
        ld hl, MMDirection
        ld (hl), MMRIGHT
        ld hl,isMoving
        ld (hl), 1


        call amITouchingWallToRight
        cp 1
        jp z,.noRight

        

        ld hl,MMGamePosition
        inc (hl)
        call amITouchingWallToRight
        cp 1
        jp z,.noRight
        ld hl,MMGamePosition
        inc (hl)
        call getNextFrame
 
        ;call hideMM
        ;        call showMM
.noRight

	ret 

upPressed

        call amIOnARopeTile

        cp 0
        ret z


        ld a, (isJumping)
        cp 1
        jr z, .stopjump

 ;   

        
.climbup
        ld hl,AnimationState
        ld (hl),CLIMState
        ;ld hl, MMDirection
        ;ld (hl), MMRIGHT
        ld hl,MMGamePosition+1

        dec (hl)
        dec (hl)

        jr .cleanup
.stopjump
        call endJumpingRoutines
        

.cleanup
        call getNextFrame
 
        ;call hideMM
        ;        call showMM

	ret 


downPressed
 ;       ld hl,AnimationState
 ;       ld (hl),WALKState



        call amIOnASolidTile
        cp 1
        ret z

        ;call amIOnAFloorTile
        ;cp 1
        ;ret z



        ld hl,AnimationState
        ld (hl),CLIMState
;        ld hl, MMDirection
;        ld (hl), MMRIGHT
        ld hl,MMGamePosition+1

        inc (hl)
        inc (hl)
        call getNextFrame
 
        ;call hideMM
        ;        call showMM

	ret 

jumpPressed
    

        ;ld a, (isJumping)
        ;cp 1
        ;jr z, .isJumpingIsSet
        PLAY_SFX_PLAYER_JUMP

        

        ld hl, isJumping
        ld (hl),1



        ld hl,AnimationState
        ld (hl),JUMPState

        call getNextFrame

.isJumpingIsSet
 
       

	ret 



wait   
        push de
        push hl
        ld hl,20

hlagain        
        ld de,65535

decagain
        dec de
        ld a,e
        or d
        jp nz, decagain

        dec hl

        ld a,l
        or h
        jp nz, hlagain

        pop hl
        pop de
        ret       


wait2   
        push af
        push de

        ld de,7000

decagain2
        dec de
        ld a,e
        or d
        jp nz, decagain2

        pop de
        pop af
        ret


wait3   
        push af
        push de

        ld de,3000

decagain3
        dec de
        ld a,e
        or d
        jp nz, decagain3

        pop de
        pop af
        ret

jumptoRoomA
    cp 0
    ret z

    push af
    ld hl, previousRoom
    ld a, (currentRoom)
    ld (hl), a
    pop af

;    push af
    ld hl, currentRoom

    ld (hl), a
    call InitRoom
    ret


checkLeftWall:

	ld a,(MMGamePosition)
    
    add a,6
    and %00001111
    ;and %11110000


    cp 0
    jp nz,.doneWallsX 



	ld a,(MMGamePosition+1)
    ld e,a
    add a, 15
    ld c,a
    ld a,(MMGamePosition)
    sub  2
    ld b,a
    ld c,e



.checkLeftwallagain    
    call checkIfOnATile
    ;a hold the tile we are ob based on bc   
    ld hl, wallTiles

.nextLWall
    ld b,a ; save a
    ld a,(hl)
    cp $FF ; check all floot tile; 
    jr z,.doneWalls ; check next position
    ld a,b ; restore a
    ld d, (hl)
    cp d
    ;ret z ; if coliding with floor then return and do not move ; set a to 1 true and return
    jp z, .touchingLeftWall
    inc hl
    jr .nextLWall


    ld a,0 ; not touching

    ret
.doneWalls
    ;check de

 ld hl,MMGamePosition

    ld a,(hl) ; x
    add a, 12
    ld b,a ; b = x check
    inc hl
    ld a,(hl) ; y
    add a,2 ; y+10
    ld c,a ; bc = left xy 


.nextLWallX
    ld b,a ; save a
    ld a,(hl)
    cp $FF ; check all floot tile; 
    jr z,.doneWallsX ; check next position
    ld a,b ; restore a
    ld d, (hl)
    cp d
    ;ret z ; if coliding with floor then return and do not move ; set a to 1 true and return
    jp z, .touchingLeftWall
    inc hl
    jr .nextLWallX

.doneWallsX
    ld a,0 ; not touching

    ret






.touchingLeftWall
    ld a,1
    ret



	ret



checkRightWall:

    ld a,(MMGamePosition)
    
    add a,12
    and %00001111
    ;and %11110000


    cp 0
    ;jp nz,.doneRWallsX 



	ld a,(MMGamePosition+1)
    ld e,a
    add a, 15
    ld c,a
    ld a,(MMGamePosition)
    add  12
    ld b,a
    ld c,e



.checkRightwallagain    
    call checkIfOnATile
    ;a hold the tile we are ob based on bc   
    ld hl, wallTiles

.nextRWall
    ld b,a ; save a
    ld a,(hl)
    cp $FF ; check all floot tile; 
    jr z,.doneRWalls ; check next position
    ld a,b ; restore a
    ld d, (hl)
    cp d
    ;ret z ; if coliding with floor then return and do not move ; set a to 1 true and return
    jp z, .touchingRightWall
    inc hl
    jr .nextRWall


    ld a,0 ; not touching

    ret
.doneRWalls
    ;check de

 	ld hl,MMGamePosition

    ld a,(hl) ; x
    add a, 12
    ld b,a ; b = x check
    inc hl
    ld a,(hl) ; y
    add a,2 ; y+10
    ld c,a ; bc = left xy 


.nextRWallX
    ld b,a ; save a
    ld a,(hl)
    cp $FF ; check all floot tile; 
    jr z,.doneRWallsX ; check next position
    ld a,b ; restore a
    ld d, (hl)
    cp d
    ;ret z ; if coliding with floor then return and do not move ; set a to 1 true and return
    jp z, .touchingRightWall
    inc hl
    jr .nextRWallX

.doneRWallsX
    ld a,0 ; not touching

    ret






.touchingRightWall
    ld a,1
    ret



	




	









amIOnAFloorTile:


	ld a,(MMGamePosition+1)
    add a, 16

    and %00001111
    cp 0
    jp nz,.doneFloorsX 

   ld hl,MMGamePosition



    ld a,(hl) ; x
    add a, 2
    ld b,a ; b = x check
    add a, 12
    ld d,a  ; d = other x
    inc hl
    ld a,(hl) ; y
    add a,16 ; y+10
    ld c,a ; bc = left xy 
    ld e,a ; de = right xy 

    ld a,c ; ypos
    
.checkagain    
    call checkIfOnATile
    ;a hold the tile we are ob based on bc   
    ld hl, floorTiles

.nextfloor
    ld b,a ; save a
    ld a,(hl)
    cp $FF ; check all floot tile; 
    jr z,.doneFloors ; check next position
    ld a,b ; restore a
    ld d, (hl)
    cp d
    ;ret z ; if coliding with floor then return and do not move ; set a to 1 true and return
    jp z, .standingonfloor
    inc hl
    jr .nextfloor


.doneFloors

   ld hl,MMGamePosition

    ld a,(hl) ; x
    add a, 8
    ld b,a ; b = x check
    inc hl
    ld a,(hl) ; y
    add a,16 ; y+10
    ld c,a ; bc = left xy 


    

    ; get tile we are on.
.checkagainX    
    call checkIfOnATile
   
    ld hl, floorTiles

.nextfloorX
    ld b,a ; save a
    ld a,(hl)
    cp $FF
    jr z,.doneFloorsX
    ld a,b ; restore a
    ld d, (hl)
    cp d
    ;ret z
    jp z, .standingonfloor
    inc hl
    jr .nextfloorX


.doneFloorsX
    ld a,0
    ret
 

.standingonfloor 
	ld a,1



    ret






amIOnAKillTile:
;;;;todo fix kill place

    ld a,(isJumping)
    cp 1
    jp z, .adjustForJump 
	

    ld a,(MMGamePosition+1)
    add a, 8
    jr .skipAdjust

.adjustForJump
    ld a,(MMGamePosition+1)
    sub  4
.skipAdjust
    and %00001111
    cp 0
    jp nz,.doneFloorsX 

   ld hl,MMGamePosition



    ld a,(hl) ; x
    add a, 2
    ld b,a ; b = x check
    add a, 12
    ld d,a  ; d = other x
    inc hl
    ld a,(hl) ; y
    add a,16 ; y+10
    ld c,a ; bc = left xy 
    ld e,a ; de = right xy 
   ; push de ; save DE for checking late

    ld a,c ; ypos

.checkagain    
    call checkIfOnATile
    ;a hold the tile we are ob based on bc   
    ld hl, killTiles

.nextfloor
    ld b,a ; save a
    ld a,(hl)
    cp $FF ; check all floot tile; 
    jr z,.doneFloors ; check next position
    ld a,b ; restore a
    ld d, (hl)
    cp d
    ;ret z ; if coliding with floor then return and do not move ; set a to 1 true and return
    jp z, .standingonfloor
    inc hl
    jr .nextfloor


.doneFloors

   ld hl,MMGamePosition

    ld a,(hl) ; x
    add a, 8
    ld b,a ; b = x check
    inc hl
    ld a,(hl) ; y
    add a,16 ; y+10
    ld c,a ; bc = left xy 


    

    ; get tile we are on.
.checkagainX    
    call checkIfOnATile
   
    ld hl, killTiles

.nextfloorX
    ld b,a ; save a
    ld a,(hl)
    cp $FF
    jr z,.doneFloorsX
    ld a,b ; restore a
    ld d, (hl)
    cp d
    ;ret z
    jp z, .standingonfloor
    inc hl
    jr .nextfloorX


.doneFloorsX
    ld a,0
    ret
 

.standingonfloor




	ld a,1



    ret








applygravity:

    ld a, (isJumping)
    cp 1
    ret z 


    ;ld a,(MMGamePosition+1)
    ;add a, 16

    ;and %00001111
    ;cp 0
    ;jp nz,.dogravity 
    call whatAmIStandingON

    ld hl,MMGrounded
    ld (hl), 1



    call amIOmCrumble
    cp 1
    call z, doCrumble



    ;call amIOnAFloorTile
    ;cp 1
    ;ret z 

    call amIOnALock
    call amIOnAConvey

    call amIOnASolidTile
    cp 1
    ret z 

    call amIOnAFloorTile
    cp 1
    ret z 




    ld hl,MMOnRope
    ld (hl),1

    call amIOnARopeTile
    cp 1
    ret z 







    call amIOnAKillTile
       cp 1
       jp z,.killMM
       jp .dogravity

    ld hl,MMGrounded
    ld (hl), 1

;;;; to control land sound
    ld a,24
    ld (fallticks),a


.killMM
    
    ld hl,MMKilled
    ld (hl), 1
    
    ld hl,AnimationState
    ld (hl),DEADState
    ret

;am i standing on anything ?

; check if row position is on a 16 boundary or else don't bother checking.
.dogravity
    ld hl,MMGrounded
    ld (hl), 0

    ld hl,MMOnRope
    ld (hl), 0

;pop de 



;is it solid then ret !

;is it a collapsing platform then collapse the platform a bit

;is it a conveyer - do conveyer thingy


;OK I am not standing on anything move MM down.

	ld hl,MMGamePosition+1
	ld a, (hl)
	cp 196    
	;jp z,.debug

    inc (hl)
    ;inc (hl)
    ;inc (hl)
    ;inc (hl)

; show fallsprite (63)
	ld hl, AnimationState
	ld (hl),FALLState

    ld a,(fallticks)
    inc a
    ld (fallticks),a
    cp 25
    jp nz, .skipSFX
    ld a,0
    ld (fallticks),a
    PLAY_SFX_MMDROP
.skipSFX
	call updateMMSpritePosition

.debug


    ret

;floorTiles db 7,8,14,24,30,31,40,46,47,62,64,71,72,78,79,94,95,96,98,99,107,112,125,126,127,128,137,138,157,189,141,165,166,180,181,182,183,$FF
fallticks db 0

debugOnTilex:
    ld a,(MMGamePosition)
    add a,8 ; middile
    ld b,a
    ld a,(MMGamePosition+1)
    add a,8 ; middile
    call checkIfOnATile ; set ontile 

    ret



checkIfOnATile:

;adjust x and y for screen offset
    ld a, b
    sub 6
    ld b, a
    ld a, c
    sub 32 
    ld c, a


;;;--------debug
;        ld hl, $BFFD
;        ld (hl),b 
;        inc hl
;        ld (hl), c    
;;--------debug 
        ld h,c ;y
        ld l,b ;x 

; H -> YYYYYppp p is pixelpos in tile
; L -> XXXXXppp u is notused bit
        
        ld a, l
        and %11110000
        sra a
        sra a
        sra a
        sra a ;x=0000xxxx
        and %00001111
    ld l, a ; save a back to l
        ld a,h ; 4 T A -> YYYYppp
        and %11110000
    or l
    ; a now shoud have position
    ld l,a

        ld a,TILELOOKUPTABLEHIGHBIT  ; 7 T A -> 110000YY
        ld h,a ; 4 T HL -> 1100 00YY YYYX XXXX 
        ld a, (hl) ; 7 T
        ld (onTile), a ; 13 T
;ret ; 10 T
    

        ret




amITouchingWallToLeft:





	ld a,(MMGamePosition)
    ;and %00000111
    cp 0
    jp z, .touchingLeftWall 
    ;cp 0
    ;ret z 
    cp 1
    ret z 
    cp 2

    ret z 
    cp 3
    ret z 
    cp 4
    ret z 
    cp 4
    ret z 
    cp 5
    ret z 
    cp 6
    ret z 

    cp 0
    jp z, .touchingLeftWall 

    ;add a, 6
    sub 6

    and %00001111
    cp 0

    jp nz,.doneWallLeft

    ld hl,MMGamePosition



    ld a,(hl) ; x
    ;add a, 6
    sub 6
    ld b,a ; b = x check
    inc hl
    ld a,(hl) ; y
    add a,15 ; y+10
    ld c,a ; bc = left xy 

    ld a,c ; ypos
    
.checkwallagain    
    call checkIfOnATile
    ;a hold the tile we are ob based on bc   

; check if on a lock
    push af
    cp 208
    call z, checkRightLock
    pop af 
    ;jp z, .onLock ; check bottom lock only 
    ;cp 208
    ;jp z, .onLock


    ld hl, solidTiles ;wallTiles

.nextWall
    ld b,a ; save a
    ld a,(hl)
    cp $FF ; check all floot tile; 
    jr z,.doneWallLeft ; check next position
    ld a,b ; restore a
    ld d, (hl)
    cp d
    ;ret z ; if coliding with floor then return and do not move ; set a to 1 true and return
    jp z, .touchingLeftWall
    inc hl
    jr .nextWall


.doneWallLeft
    ld a,0
    ret
 

.touchingLeftWall 
    ld a,1

    ret 




amITouchingWallToRight:


	ld a,(MMGamePosition)

  cp 255
    ret z 
    cp 254
    ret z 
    cp 253

    ret z 
    cp 252
    ret z 
    cp 251
    ret z 
    cp 250
    ret z 
    cp 249
    ret z 
    cp 248
    ret z 



    add a, 20
    ;sub 6

    and %00001111
    cp 0

    jp nz,.doneWallRight

    ld hl,MMGamePosition



    ld a,(hl) ; x
    add a, 20
    ;sub 6
    ld b,a ; b = x check
    inc hl
    ld a,(hl) ; y
    add a,15 ; y+10
    ld c,a ; bc = left xy 

    ld a,c ; ypos
    
.checkwallagain    
    call checkIfOnATile
    ;a hold the tile we are ob based on bc   

; check if on a lock
    push af
    cp 208
    call z, checkLeftLock
    pop af 

    ld hl, solidTiles ;wallTiles

.nextWallR
    ld b,a ; save a
    ld a,(hl)
    cp $FF ; check all floot tile; 
    jr z,.doneWallRight ; check next position
    ld a,b ; restore a
    ld d, (hl)
    cp d
    ;ret z ; if coliding with floor then return and do not move ; set a to 1 true and return
    jp z, .touchingRightWall
    inc hl
    jr .nextWallR


.doneWallRight
    ld a,0
    ret
 

.touchingRightWall 
    ld a,1

    ret






































clearMM:
    
    ld hl ,  mmindex
    ld (hl),0

    ld a,(mmindex)
.clearnextMM
  ;  ld bc,0

    call hideBaddie2
    
    ld a,(mmindex)
    inc a
    ld hl ,  mmindex
    ld (hl),a
    cp 19

    jp nz , .clearnextMM

    ld a,63
    call hideBaddie2
    



	ret

    

waitX  ld hl,pretim        ; previous time setting
       ;ld a,(23672)        ; current timer setting.
       ld a,(ticks)        ; current timer setting.

       sub (hl)            ; difference between the two.
       cp 2                ; have two frames elapsed yet?
       jr nc,waitXX         ; yes, no more delay.
       jp waitX
waitXX  ;ld a,(23672)        ; current timer.
        ld a,(ticks) 
       ld (hl),a           ; store this setting.
       ret




updateWorldCoordinates
    ld a,(MMGamePosition)
    sub 7
    ld (player_world_x),a


    ld a,(MMGamePosition+1)
    sub 32
    ld (player_world_y),a


;   convert to row and columns
    


    ld a,(player_world_x)
    add 8 ; centre of player
    SWAPNIB
    and %00001111
    ld (player_world_x_col), a


    ld a,(player_world_y)
    add 8 ; centre of player
    SWAPNIB
    and %00001111
    ld (player_world_y_row), a

    


    ret


getBGTile
    push hl

    xor a 
    ld a,b 
    rla 
    rla 
    rla 
    rla 
    add c 
     
    ld hl,TILELOOKUPTABLE
    ADD_HL_A
    ld a, (hl) 
    pop hl 
  ret



    ret


killMM
    ld a,1
    ld (MMKilled), a



    ret


InitRoom
    
    call endJumpingRoutines
    ;ld a,0
    ;NEXTREG_A BANK_TO_C000
    ;PLAY_SFX_BLANK 
    call initSFX
    ;call initSFX
;    ld a, Room1Bank
;    NEXTREG_A BANK_TO_E000

        ld      a,BLACK             ; blue colour bar
        out     ($fe),a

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

;    call blankLocks

    ;pop hl





    call drawRoom



    call updateRoomLocks
    
    
    ;call clearbaddies
    call clearAllSprites
    ;call clearRoomSprites

    ;call drawRoomBananas
    
    call initRoomBananas
    call setupBananaCoords
    call drawBananas



    call drawRoomkeys

    call drawShipPart

    call resetCrumbleTimer

;; initilise tables
    call setMMRoomReStartPosition  
    ;call populateSprites
    ;call showAllSprites
    
    
    call initRoomBaddies      
    
    call initRoomCannons
    call initRoomLasers
    

;call wait
    
    call loadHUD
    
    call updateScoreNum
    call updateBananaScore
    call updateKeyCount
    call updatePartCount
    call updateLivesString
    call updateLives

    call updatePartsString
    call updateParts


    call resetKeySprite
    call resetConv
    call drawConveyors


  ret











;org $9FFF
unicyc1 equ 18
unicyc2 equ 30
unicyc3 equ 42
unicyc4 equ 50
saucer1 equ 22
saucer2 equ 34
saucer3 equ 46
saucer4 equ 22
bunnyr1 equ 26
bunnyr2 equ 38

banana1 equ 54
banana2 equ 55
banana3 equ 56
banana4 equ 57
banana5 equ 58


    ;org $9F00
    

    
    ;org $A000

    

;x,y , x,y,horz,speed,speedcount
;x=12
;y=1
;x=12
;y=10
;speed = 5
;count = 5 
;laser
;org $A040  db 176,16,176,160,5,5 
;banana x,y, visible
;org $A050  db 144,144,1
;key x,y,visible
;org $A060  db 96,96,1 

resetToStart
    ld hl,lives
    ld (hl), STARTLIVES

    ld hl, currentRoom
    ld (hl), STARTROOM
    

    ;Reset Banana Counter
    ld hl,bananaScore
    ld a,"0"
    ld (hl),a
    inc hl
    ld (hl),a
    //resets banana pickups
    call resetBananaData



    ;Reset Keys
    
    call resetKeyList
    call resetKeys
    call resetLocks
    ld hl,keyCount
    ld a,0
    ld (hl), a

    ;Reset SCORE

    ;call InitRoom
    ;call setMMRoomStartPosition
    ld hl,score
    ld a,"0"
    ld (hl),a
    inc hl
    ld (hl),a
    inc hl
    ld (hl),a
    inc hl
    ld (hl),a
    inc hl
    ld (hl),a
    inc hl
    ld (hl),a
    




    ret










	
;-------------------------------


;        org $C000
;TRACK1	INCBIN "Track1.pt3"

	display "STACK",$


;-------------------------------
	DISPLAY ">------------- Code Range           = ",/H,start,"-",$
	DISPLAY ">------------- Code Length (Bytes)  = ",/D,$-start
	DISPLAY ">------------- Code Space Remaining = ",/D,$c000-$

;---- Output snap file
	savesna "MonkeyMcGee.sna",start













;old keys code
;                ld      a,(Keys+VK_ENTER)           
;                and     $ff
;                jr      z,_notpressed
;                call nextRoom
;_notpressed



 ;               ld a,(Keys+VK_C)
 ;               and     $ff
 ;               
 ;               call nz,toggleCollision
 ;              ; call toggleCollision;;

 ;               ld      a,(Keys+VK_M)           
 ;               and     $ff
 ;               jp nz ,.musicToggle;

 ;               ld      a,(Keys+VK_S)           
 ;               and     $ff
 ;               jp nz ,.sfxToggle

 ;               jp .gamekeys

;.musicToggle
    
;    ld a,(MusicOn)
;    dec a
;    jp nz,.setMusicOn
;    ld (MusicOn),a  
;    call stopMusic
;    jp .gamekeys
;.setMusicOn
;    ld a,1
;    ld (MusicOn),a    
;    halt
;    jp .gamekeys
;.sfxToggle
;    ld a,(SFXOn)
;    dec a
;    jp nz,.setSFXOn
;    ld (SFXOn),a  
;    jp .gamekeys
;.setSFXOn
;    ld a,1
;    ld (SFXOn),a 
;    halt






