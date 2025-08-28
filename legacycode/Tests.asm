;Tests

TestMainLoop

 ;	ld      a,BLUE             ; blue colour bar
 ;       out     ($fe),a
;	halt
;	ld      a,CYAN             ; blue colour bar
 ;       out     ($fe),a
  ;      halt
 

    	call ReadKeyboard

	    ;check for keys pressed
	ld      a,(Keys+VK_1)           
	and     $ff
	jp nz ,.play1

	ld      a,(Keys+VK_2)           
	and     $ff
	jp nz ,.play2

	ld      a,(Keys+VK_3)           
	and     $ff
	jp nz ,.play3

	ld      a,(Keys+VK_4)           
	and     $ff
	jp nz ,.play4

	ld      a,(Keys+VK_5)           
	and     $ff
	jp nz ,.play5

	ld      a,(Keys+VK_6)           
	and     $ff
	jp nz ,.play6

	ld      a,(Keys+VK_7)           
	and     $ff
	jp nz ,.play7

	ld      a,(Keys+VK_M)           
	and     $ff
	jp nz ,.musicToggle

	ld      a,(Keys+VK_S)           
	and     $ff
	jp nz ,.sfxToggle

	jp .playnone

.play1
	ld a, SFX_PLAYER_JUMP
	call playSFX
 
	ld      a,1             ; blue colour bar
	out     ($fe),a
	jp .playnone
.play2
    
	ld a, SFX_BANANA_PICK
	call playSFX
	ld      a,2            ; blue colour bar
	out     ($fe),a

    	jp .playnone
.play3
	ld a, SFX_SHIPPA_PICK
	call playSFX

	ld      a,3             ; blue colour bar
	out     ($fe),a
	jp .playnone
.play4
 	ld a, SFX_CONVEY_RUMB
	call playSFX
	ld      a,4             ; blue colour bar
	out     ($fe),a
	jp .playnone
.play5
 	ld a, SFX_CANNON_RUMB
	call playSFX   
	ld      a,5             ; blue colour bar
	out     ($fe),a
	jp .playnone
.play6
 	ld a, SFX_CANNON_FIRE
	call playSFX    
	ld      a,6             ; blue colour bar
	out     ($fe),a
	jp .playnone
.play7
 	ld a, SFX_LASERS_CRAC
	call playSFX    
	ld      a,7             ; blue colour bar
	out     ($fe),a
	jp .playnone

.musicToggle
	
    ld a,(MusicOn)
    dec a
    jp nz,.setMusicOn
    ld (MusicOn),a  
    call stopMusic
    jp .playnone
.setMusicOn
	ld a,1
	ld (MusicOn),a    
    jp .playnone

.sfxToggle
	
    ld a,(SFXOn)
    dec a
    jp nz,.setSFXOn
    ld (SFXOn),a  
    jp .playnone
.setSFXOn
	ld a,1
	ld (SFXOn),a 


.playnone












        jp TestMainLoop
