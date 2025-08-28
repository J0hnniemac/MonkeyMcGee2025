;variables
;currentRoom db STARTROOM
;
MusicOn 	db 1
SFXOnNEW 		db 1	





MMSpritePosition db 0,0,0 ; x 2 bytes >240 need h h set, y

MMDirection db MMLEFT ; 0 left 
isMoving db 0;
isJumping db 0
;theJumpArc db   6,4,3,3,2,2,1,1,0,0,1,1,2,2,3,3,4,6
theJumpArc db   6,6,4,3,3,2,2,1,1,0,0,1,1,2,2,3,3,4,6,6
;                theJumpArc db   4,4,3,3,2,2,1,1,0,0,1,1,2,2,3,3,4,4
arcIndex db 0   
isFalling db 0
MMState db IDLEState
MMAnimationRunning db 0 ; 0= false        
;savename       db      "game/test.raw",0
;currentRoom db STARTROOM
RedefinedKeys db VK_Z,VK_X,VK_O,VK_K,VK_P
previousRoom db 0
previousTime db 0 
ticks db 255
pretim db 0
bananaCount db 8
keyCount db 0
MMKilled db 0
MMDead db 0
MMGrounded db 0
MMOnRope db 0
saveMMGamePosition db 0,0
conveyerUpdateTime ds 0 

currentRoom db STARTROOM
currRoomBaddies db 0,0 ; hold address of this rooms baddies org 
MMGamePosition db 0, 0 ; x,y  
onTile db 0 
mmindex ds 0  

bindex ds 18  
oldAniState db 0
playingBananaAni db 0 
;x,y,tile,currtile
bananaAni db 0,0,0,250 
banInterCounter db BANANAANICOUNTER

playingKeyAni db 0 
backGroundTileForKey db 0
;x,y,tile,currtile
KeyAni db 0,0,0,250 
KeyInterCounter db KEYANICOUNTER

locksMap
;roomid,keyid,tiles y,x to blank

	db $02,$01,$05,$04
	db $02,$01,$06,$04
	db $02,$02,$0A,$0C
	db $02,$02,$0A,$0D
	db $0B,$02,$0A,$0D
	db $0B,$02,$0A,$0D
	db $FF

; keyList ds 20 ; reserve 20 space
;key 0, key 1
;keyList db $EE,$EE,$EE,$EE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF
	display "keyList END =",/D,$
keyList db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
;keyList db $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00

bananaScore 	db "000"  
		db $FF


lives 		db 5


livesString 	db "000" 
		db $FF

partsString 	db "0" 
		db $FF


score  	db "000000"
	db $FF



partscount  db 0

badinterkist db 0

collisionOFF db 1

CRUMBLETIME       = $12   
CrumbleTimers     	db $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
			db $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
			db $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
			db $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
			db $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
			db $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
			db $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
			db $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
			db $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
			db $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
			db $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
;x,y,visibile,SpriteID
;1
ROOMBANANAS 
    db $FF,$00,$00,$00
    db $FF,$00,$00,$00
    db $FF,$00,$00,$00
    db $FF,$00,$00,$00
    db $FF,$00,$00,$00
    db $FF,$00,$00,$00
    db $FF,$00,$00,$00
    db $FF,$00,$00,$00
    db $FF,$00,$00,$00
    db $FF,$00,$00,$00

; left tile, right tile
	display "before standing on:",/D,$
standingOn 		db 0,0              
tileIndex 		db 0

killTiles 		db 15,16,69,70,85,86,$FF
floors 			db 7,8,9,14,23,24,25,30,31,39,40,41,46,47,62,64,71,72,77,78,79,94,95
			db 96,98,99,106,107,109,112,117,125,126,127,128,130,131,137,138,157
			db 189,141,146,162,165,166,180,181,182,183
			db $FF


;wallTiles db 62,63,46,47,30,31,79,78,138,116,119,126,127,151,135,132,192,208,$FF
wallTiles 	db 62,63,46,47,30,31,73,89,76,79,78,92,138,99,115,116,119,126,127,151,135,132
	  	db 146,147,162,131,130,97,138,148,138
		db $FF

ropeTiles db 5,6,21,22,23,32,34,37,38,50,53,54,55,56,48,32,23,$FF

conveyerTiles db 180,181,182,183
;CannonDown db 144,128
;CannonLeft db 160,161
;CannonUP  db 129,145
;CannonRight db 177,176
;floorTiles db 9,10,11,12,13,25,26,27,28,29,41,42,43,44,45,7,8,9,14,23,24,25,30,31,39,40,41,46,47,62,64,71,72,77,78,79,94,95,96,98,99,106,107,109,112,117,125,126,127,128,130,131,137,138,157,189,141,146,162,165,166,180,181,182,183,$FF

floorTiles 		db   7,8,14,23,24,39,40,55,56,71,72,117,9,10,11,12,13,25,26,27,28,29,41,42,43,44,45
			db	$FF

;;solidTiles db 126,127,255
solidTiles 		db 30,31,46,47,57,58,59,60,61,62,63,64,73,74,75,76,77,78,79,80,88,89,90,91

			db 92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111
			db 112,113,114,115,116,118,119,120,121,122,123,124,125,126,127,128,129,130
			db 131,132,135,136,137,138,139,140,141,142,143,144,145,146,147,148,151,152
			db 153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170
			db 171,172,173,174,175,176,180,181,182,183,184,185,186,187,188,189,190,191
			db 192,208
			db $FF




	display "THISROOM START=",/D,$
	display "THISROOM START=",$

THISROOM
RoomBaddies1 		db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF
RoomBaddies2		db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF
RoomBaddies3		db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF
RoomBaddies4		db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF
RoomBaddies5		db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF
RoomBaddies6		db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF
RoomBaddies7		db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF
RoomBaddies8		db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF
BLANKLINE1		db $7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F

;   0   1    2   3   4  5   6   7   8   9
;   0   1    2   3   4  5   6   7   8   9   10  11  12  13  14  15
	display "THISROOM Cannons =",/D,$
RoomCannons1    db $FF,$00,$04,$E4,$E4,$01,$09,$00,$00,$90,$80,$90,$80,$90,$80,$90,$80
RoomCannons2 	db $FF,$00,$06,$C4,$C4,$01,$09,$00,$00,$90,$80,$90,$80,$90,$80,$90,$80
RoomCannons3 	db $FF,$00,$08,$F4,$F4,$01,$09,$00,$00,$90,$80,$90,$80,$90,$80,$90,$80
RoomCannons4 	db $FF,$00,$0A,$A4,$A4,$01,$09,$00,$00,$90,$80,$90,$80,$90,$80,$90,$80
RoomCannons5 	db $FF,$00,$0C,$A4,$A4,$01,$09,$00,$00,$90,$80,$90,$80,$90,$80,$90,$80
RoomCannons6 	db $FF,$00,$0C,$A4,$A4,$01,$09,$00,$00,$90,$80,$90,$80,$90,$80,$90,$80

	display "THISROOM Lasers =",/D,$

;working examples
;RoomLasers1	db $FF,$FF,$09,$00,DIRD,$08,$70,$70,$40,$40,$0A,$0A
;RoomLasers2	db $00,$FF,$0B,$01,DIRD,$07,$70,$70,$40,$40,$0A,$0A
;RoomLasers3	db $FF,$FF,$0D,$03,DIRD,$08,$70,$70,$40,$40,$0A,$0A
;RoomLasers4	db $00,$FF,$09,$09,DIRR,$04,$70,$70,$70,$40,$0A,$0A
;RoomLasers5	db $FF,$00,$00,$00,DIRD,$00,$00,$00,$00,$00,$00,$00
;RoomLasers6	db $FF,$00,$00,$00,DIRD,$00,$00,$00,$00,$00,$00,$00


;x/y tile coordinate ( 0-15,0-11)
	        ;   0    1  2    3  4    5   6   7   8   9   10  11 12 *6 = 72 Bytes per room
RoomLasers1	db $00,$FF,$0C,$00,DIRD,$0A,$70,$70,$40,$40,$0A,$0A
RoomLasers2	db $FF,$FF,$0B,$01,DIRD,$07,$70,$70,$40,$40,$0A,$0A
RoomLasers3	db $FF,$FF,$0D,$03,DIRD,$08,$70,$70,$40,$40,$0A,$0A
RoomLasers4	db $FF,$FF,$09,$09,DIRR,$04,$70,$70,$70,$40,$0A,$0A
RoomLasers5	db $FF,$00,$00,$00,DIRD,$00,$00,$00,$00,$00,$00,$00
RoomLasers6	db $FF,$00,$00,$00,DIRD,$00,$00,$00,$00,$00,$00,$00

	display "THISROOM Locks =",/D,$
RoomLock1 	        db $00,$00,$00,$00,$00,$00
RoomLock2 	        db $00,$00,$00,$00,$00,$00
RoomLock3 	        db $00,$00,$00,$00,$00,$00
RoomLock4 	        db $00,$00,$00,$00,$00,$00
	display "THISROOM Conveyors =",/D,$
RoomConveyer1	db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
RoomConveyer2	db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
RoomConveyer3	db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
RoomConveyer4	db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00

RoomBanana1 	        db $00,$00,$00,$00,$00,$00
RoomBanana2 	        db $00,$00,$00,$00,$00,$00
RoomBanana3 	        db $00,$00,$00,$00,$00,$00
RoomBanana4 	        db $00,$00,$00,$00,$00,$00
RoomBanana5 	        db $00,$00,$00,$00,$00,$00
RoomBanana6 	        db $00,$00,$00,$00,$00,$00
RoomBanana7 	        db $00,$00,$00,$00,$00,$00
RoomBanana8 	        db $00,$00,$00,$00,$00,$00
	display "THISROOM END =",/D,$
	display "THISROOM END =",$
BLANKLINE2		db $7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F

	display "Player World x,y =",$
player_world_x		db 0
player_world_y		db 0
	display "Player World x,y col,row =",$
player_world_x_col	db 0 ; center of player in col 
player_world_y_row	db 0 ; center of player in row

	display "SCREEN SPRITES =",$

;UNICYCLE = 99
;SAUCER = 4
;JETMAN = 8
;HELLI = 12
;FISH = 16
;DUCK = 20
;EXTRA1 = 24
;EXTRA2 = 28


UNICYCLE = 50
SAUCER = 60
JETMAN =100
HELLI = 130
FISH = 70
DUCK = 90
EXTRA1 = 50
EXTRA2 = 60




spriteMaps
	;rm1
	db SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm2
	db SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm3
	db DUCK,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm4
	db SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm5
	db UNICYCLE,UNICYCLE,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm6
	db UNICYCLE,UNICYCLE,SAUCER,SAUCER,SAUCER,FISH,FISH,SAUCER
	;rm7
	db SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm8
	db UNICYCLE,UNICYCLE,UNICYCLE,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm9
	db SAUCER,UNICYCLE,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm10
	db JETMAN,JETMAN,JETMAN,JETMAN,SAUCER,SAUCER,SAUCER,SAUCER
	;rm11
	db JETMAN,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm12
	db SAUCER,SAUCER,DUCK,DUCK,SAUCER,SAUCER,SAUCER,SAUCER
	;rm13
	db SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm14
	db JETMAN,JETMAN,UNICYCLE,UNICYCLE,SAUCER,SAUCER,DUCK,SAUCER
	;rm15
	db SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm16
	db SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm17
	db SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm18
	db SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm19
	db SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm20
	db DUCK,DUCK,DUCK,DUCK,SAUCER,SAUCER,SAUCER,SAUCER
	;rm21
	db DUCK,DUCK,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER,SAUCER
	;rm22




baddiesFrameClock db 0

useJoystick db 0


;memory pageing
mem1 	db 0
mem2 	db 0
mb1 	db 0
mb2 	db 0


;currentTrackBank db TRACK1BANK	

dummyEOF db 0


