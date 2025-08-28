;monkeymcgee 2025
    device ZXSPECTRUMNEXT
	;Music
    MMU $C000 $E000, 14*2, $C000 : INCBIN ./tracks/Track1.bin
    MMU $C000 $E000, 15*2, $C000 : INCBIN ./tracks/Track2.bin
	;Sprite Data
	MMU $C000 $E000, 16*2, $C000 : INCBIN ./Graphics/Sprites16x16_0.spr
	MMU $C000 $E000, 17*2, $C000 : INCBIN ./Graphics/Sprites16x16_1.spr
	MMU $C000 $E000, 18*2, $C000 : INCBIN ./Graphics/Sprites16x16_2.spr
	MMU $C000 $E000, 19*2, $C000 : INCBIN ./Graphics/Sprites16x16_3.spr
	;Tilemap Data
	MMU $C000 $E000, 20*2, $C000 : INCBIN ./Graphics/map3_8bit_0.nxt
	MMU $C000 $E000, 21*2, $C000 : INCBIN ./Graphics/map3_8bit_1.nxt
	MMU $C000 $E000, 22*2, $C000 : INCBIN ./Graphics/map3_8bit_2.nxt
	;MMU $C000 $E000, 23*2, $C000 : INCBIN ./Graphics/map3_8bit_3.nxt

	;RoomData
	MMU $C000 $E000, 23*2, $C000 : INCBIN ./legacycode/tilesnew_0.spr
	MMU $C000 $E000, 24*2, $C000 : INCBIN ./legacycode/tilesnew_1.spr
	MMU $C000 $E000, 25*2, $C000 : INCBIN ./legacycode/tilesnew_2.spr
	MMU $C000 $E000, 27*2, $C000 : INCBIN ./legacycode/rmsb.bin ; maps to 8k banks 54 and 55


	;INCLUDE "./libs/SpecDrum.asm"
	;INCLUDE "./libs/Turbosound.asm"

	; Enable this to show raster bars during interrupt
	;#define _SHOW_RASTER_BARS


	org	$8000
start	di
	ld sp,StackSpace
	jp Initialise
;===========================================================================
;
;===========================================================================
Version			db "V0.01"		; 4 max
ENUM_MAIN_STATUS	db 0
STATUS_NONE		= 0
STATUS_GAME		= 1
STATUS_TITLE		= 2

TempWord 		dw 0
TempWord2		dw 0
TempByte		db 0
TempByte2		db 0
TempByte3		db 0
TempByte4		db 0
CurrentHz		db 0
;===========================================================================
;
;===========================================================================
GetcurrentHz
	ld bc,NEXTREG_REGISTER_SELECT_PORT:ld a,PERIPHERAL_1_REGISTER
	out (c),a:inc b:in a,(c):and %00000100:ld (CurrentHz),a:ret
;===========================================================================
;
;===========================================================================
	INCLUDE "./libs/Defines.asm"
	INCLUDE "./libs/DMA.asm"
	INCLUDE "./libs/Copper.asm"
;	INCLUDE "./libs/dzx0_turbo.asm"
	DISPLAY ">---------------------- MAIN CODE --------------------<"
	DISPLAY "-------------- Must not excede $8181            = ", $
;===========================================================================
;
;===========================================================================
	org $8181
IntMini jp Interrupt

StackSpaceEnd		ds 127
StackSpace		db 0

	align 256
IM2Table      		ds 257,$81
;===========================================================================
;INCLUDES
;===========================================================================
	INCLUDE "./legacycode/Macros.asm"
	INCLUDE "./libs/BankManager2.asm"
	;INCLUDE "./libs/AudioManager.asm" ; need a good bit of work from me
;	INCLUDE "./libs/SpriteFunctions.asm"
	;INCLUDE "./libs/FileFunctions.asm"
	INCLUDE "./libs/InterruptHandler.asm"
;	INCLUDE "./libs/Input.asm"
;	INCLUDE "./libs/Score.asm"
	;INCLUDE "./libs/SpriteManager.asm"
;	INCLUDE "./libs/Math.asm"
	INCLUDE "./libs/ScreenFunctions.asm"
	INCLUDE "./legacycode/Layer2Routines.asm"
	INCLUDE "./legacycode/drawutils.asm"
	INCLUDE "./libs/keyboard.asm"
	
    ;INCLUDE "Tiles.asm"
	;INCLUDE "PaletteManager.asm"
;	INCLUDE "testGraphics.asm"
	
	INCLUDE "variables.asm"
CharsetULA	incbin "Graphics/Font.udg"

Initialise
	call InitialiseInterrupts
	Set28mhz
	DisableContention
;	EnableSpecDrum
;	TurbosoundOn
;	call SetSpriteLockPort

	nextreg SPRITE_LAYER_CONTROL_REGISTER, GRAPHIC_PRIORITIES_USL + GRAPHIC_SPRITES_VISIBLE 	; order ULA/SPRITES/LAYER2
	ClearULA				; clear ula
    ld a,$e3:call Cls256

	ld a,WHITE + A_BRIGHT + P_BLACK:ClearAttributes_A
	ld a,BLACK:SetBorder			; set border to black

	;xor a:call SetTileMap
	;call SetInitialPalette

;	call AllSpritesOff			; turn all sprites off

	call GetcurrentHz
;	call ShowSprite16x16

	call Layer2Enable
    

mainloop
    ld hl, key_scan     ; Address of the key scan routine
    ld b, 7             ; Number of colors to cycle through
	
next_color:
    ld a, (hl)          ; Load border color from table
    SetBorder        ; Set border color
    inc hl              ; Move to next color in the table
    djnz next_color     ; Loop through all 7 colors

    call key_pressed    ; Check if a key has been pressed
    jr z, mainloop         ; If no key pressed, repeat
	break
	call InitRoom
	jp mainloop

    ret                 ; Return from program

; Check if any key is pressed
key_pressed:
    ld bc, 0xFEFE       ; Prepare for reading keyboard
    in a, (c)           ; Read keyboard port
    cpl                 ; Complement the result
    and 0x1F            ; Mask out relevant bits
    ret                 ; Return, zero flag is set if no key is pressed

; Data: Border color values (classic ZX Spectrum colors)
key_scan:
    db 0, 1, 2, 3, 4, 5, 6

	SAVENEX OPEN "./Game/MonkeyMcGee2025.nex",start,StackSpace,5;
    SAVENEX CFG 4, 1, 0, 1      ; green border, file handle in BC, reset NextRegs, 2MB required
    SAVENEX BAR 1, $E0, 255, 25  ; do load bar, red colour, start/load delays 50/25 frames
    SAVENEX SCREEN BMP "./assets/3guys.bmp"
    ;SAVENEX BANK 5,2,0
    SAVENEX AUTO
    SAVENEX CLOSE
