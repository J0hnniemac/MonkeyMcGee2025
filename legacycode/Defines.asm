SPRITE_INFO_PORT = $5b

; ----- Colour palette (ULA)
BLACK 			equ 0
BLUE 			equ 1
RED 			equ 2
MAGENTA 		equ 3
GREEN 			equ 4
CYAN 			equ 5
YELLOW	 		equ 6
WHITE	 		equ 7
P_BLACK			equ 0
P_BLUE			equ 1<<3
P_RED			equ 2<<3
P_MAGENTA		equ 3<<3
P_GREEN			equ 4<<3
P_CYAN			equ 5<<3
P_YELLOW		equ 6<<3
P_WHITE			equ 7<<3
; ----- Attribs
A_FLASH			equ 128
A_BRIGHT 		equ 64
;----------------------------------------------
BIT_UP			equ 4	; 16
BIT_DOWN		equ 5	; 32
BIT_LEFT		equ 6	; 64
BIT_RIGHT		equ 7	; 128

DIR_NONE		equ %00000000
DIR_UP			equ %00010000
DIR_DOWN		equ %00100000
DIR_LEFT		equ %01000000
DIR_RIGHT		equ %10000000

DIR_UP_I		equ %11101111
DIR_DOWN_I		equ %11011111
DIR_LEFT_I		equ %10111111
DIR_RIGHT_I		equ %01111111

;	-- port 0x123B = 4667
;	-- bit 7 and 6 = new vram page selection ("00", "01" or "10") 0, 64, 128
;	-- bit 5 and 4 = layers order	"00" - new vram over vram (100% magenta is transparent)
;	--								"01" - vram over new vram (black with bright is transparent) ; out 9275,20:out 9531,colour
;	-- bit 3 = not used
;	-- bit 2 = 	"0" page selected is write only, ZX ROM visible at 0000-3FFF
;	--			"1" page selected is read and write, ZX ROM is disabled
;	-- bit 1 = 	"0" new vram not visible
;	-- bit 0 = 	"0" new vram read and write disabled
LAYER2_ACCESS_PORT			equ $123B
TBBLUE_REGISTER_SELECT			equ $243B
TBBLUE_REGISTER_ACCESS			equ $253B
SPRITE_STATUS_SLOT_SELECT		equ $303B	; what should this be called?
MEMORY_PAGING_CONTROL			equ $7FFD
SOUND_CHIP_REGISTER_WRITE		equ $BFFD
NEXT_MEMORY_BANK_SELECT			equ $DFFD
NXT_ULA_PLUS				equ $FF3B	;?
TURBO_SOUND_CONTROL			equ $FFFD
Z80_DMA_PORT_DATAGEAR			equ $6b
Z80_DMA_PORT_MB02			equ $0b
;----------------------------------------------
; DMA (Register 6)
DMA_RESET				equ $c3
DMA_RESET_PORT_A_TIMING			equ $c7
DMA_RESET_PORT_B_TIMING			equ $cb
DMA_LOAD				equ $cf
DMA_CONTINUE				equ $d3
DMA_DISABLE_INTERUPTS			equ $af
DMA_ENABLE_INTERUPTS			equ $ab
DMA_RESET_DISABLE_INTERUPTS		equ $a3
DMA_ENABLE_AFTER_RETI			equ $b7
DMA_READ_STATUS_BYTE			equ $bf
DMA_REINIT_STATUS_BYTE			equ $8b
DMA_START_READ_SEQUENCE			equ $a7
DMA_FORCE_READY				equ $b3
DMA_DISABLE				equ $83
DMA_ENABLE				equ $87
DMA_WRITE_REGISTER_COMMAND		equ $bb
;----------------------------------------------
; Registers
MACHINE_ID_REGISTER			equ $00
NEXT_VERSION_REGISTER			equ $01
NEXT_RESET_REGISTER			equ $02
MACHINE_TYPE_REGISTER			equ $03
ROM_MAPPING_REGISTER			equ $04		;In config mode, allows RAM to be mapped to ROM area.
PERIPHERAL_1_REGISTER			equ $05		;Sets joystick mode, video frequency, Scanlines and Scandoubler.
PERIPHERAL_2_REGISTER			equ $06		;Enables Acceleration, Lightpen, DivMMC, Multiface, Mouse and AY audio.
TURBO_CONTROL_REGISTER			equ $07
PERIPHERAL_3_REGISTER			equ $08		;Enables Stereo, Internal Speaker, SpecDrum, Timex Video Modes, Turbo Sound Next and NTSC/PAL selection.
CORE_VERSION_REGISTER			equ $0E
ANTI_BRICK_REGISTER			equ $10
LAYER2_RAM_PAGE_REGISTER		equ $12		;Sets the bank number where Layer 2 video memory begins.
LAYER2_RAM_PAGE_SHADOW_REGISTER		equ $13		;Sets the bank number where the Layer 2 shadow screen begins.
GLOBAL_TRANSPARENCY_REGISTER		equ $14		;Sets the color treated as transparent when drawing layer 2.
SPRITE_CONTROL_REGISTER			equ $15		;Enables/disables Sprites and Lores Layer, and chooses priority of sprites and Layer 2.
LAYER2_XOFFSET_REGISTER 		equ $16
LAYER2_YOFFSET_REGISTER			equ $17
CLIP_WINDOW_REGISTER			equ $18
CLIP_SPRITE_REGISTER			equ $19
CLIP_LORES_REGISTER			equ $1a
CLIP_WINDOW_CONTROL_REGISTER		equ $1C		;set to 7 to reset all clipping
RASTER_LINE_MSB_REGISTER		equ $1E
RASTER_LINE_LSB_REGISTER		equ $1F
RASTER_INTERUPT_CONTROL_REGISTER	equ $22		;Controls the timing of raster interrupts and the ULA frame interrupt.
RASTER_INTERUPT_VALUE_REGISTER		equ $23
HIGH_ADRESS_KEYMAP_REGISTER		equ $28
LOW_ADRESS_KEYMAP_REGISTER		equ $29
HIGH_DATA_TO_KEYMAP_REGISTER		equ $2A
LOW_DATA_TO_KEYMAP_REGISTER		equ $2B
SOUNDDRIVE_MIRROR_REGISTER		equ $2D		;this port cand be used to send data to the SoundDrive using the Copper co-processor
LORES_XOFFSET_REGISTER			equ $32
LORES_YOFFSET_REGISTER			equ $33
SPRITE_SELECT_REGISTER			equ $34
PALETTE_INDEX_REGISTER			equ $40		;Chooses a ULANext palette number to configure.
PALETTE_VALUE_REGISTER			equ $41		;Used to upload 8-bit colors to the ULANext palette.
PALETTE_FORMAT_REGISTER			equ $42
PALETTE_CONTROL_REGISTER		equ $43		;Enables or disables ULANext interpretation of attribute values and toggles active palette.
PALETTE_VALUE_BIT9_REGISTER		equ $44		;Holds the additional blue color bit for RGB333 color selection.
MMU_REGISTER_0				equ $50		;Set a Spectrum RAM page at position 0x0000 to 0x1fff
MMU_REGISTER_1				equ $51		;Set a Spectrum RAM page at position 0x2000 to 0x3fff
MMU_REGISTER_2				equ $52		;Set a Spectrum RAM page at position 0x4000 to 0x5fff
MMU_REGISTER_3				equ $53		;Set a Spectrum RAM page at position 0x6000 to 0x7fff
MMU_REGISTER_4				equ $54		;Set a Spectrum RAM page at position 0x8000 to 0x9fff
MMU_REGISTER_5				equ $55		;Set a Spectrum RAM page at position 0xa000 to 0xbfff
MMU_REGISTER_6				equ $56		;Set a Spectrum RAM page at position 0xC000 to 0xDFFF
MMU_REGISTER_7				equ $57		;Set a Spectrum RAM page at position 0xE000 to 0xFFFF
;----------------------------------------------
COPPER_DATA				equ $60
COPPER_CONTROL_LO_BYTE_REGISTER		equ $61
COPPER_CONTROL_HI_BYTE_REGISTER		equ $62
COPPER_WAIT				= %10000000
;----------------------------------------------
DEBUG_LED_CONTROL_REGISTER		equ $FF 	;Turns debug LEDs on and off on TBBlue implementations that have them.
;----------------------------------------------
ZX_SCREEN				= $4000
ZX_ATTRIB				= $5800
LORES_MEM_1				= $4000
LORES_MEM_2				= $6000





AY_MUSIC1            	= 1                  ; Which AY chip is used by each part of the music (1-3)
AY_MUSIC2            	= 2
AY_SFX			= 3


BANK_TO_8000 EQU $54	; next reg
BANK_TO_A000 EQU $55	; next reg

BANK_TO_C000 EQU $56	; next reg
BANK_TO_E000 EQU $57	; next reg



TILELOOKUPTABLEHIGHBIT = $C0
TILELOOKUPTABLE = $C000
ROOMSIZE = 16*11
;ROOMBANANAS = $C0B0
ROOMKEYS = $C0D8
	


; memory locations

MapData		=	$c000
CharData:	=	$8000
TILELOOKUP 	= $E000
ROOMDATA 	= $E000
STARTROOM 	= 3;3 ---laser rooms 9,13,7,11,19
LASTROOM 	= 21






;MemoryPages 28-47 (19pages) 




;MEMORYPAGES
TileBankStart	= 30

T1Bank		= 30 
T2Bank		= 31 
T3Bank		= 32 
T4Bank		= 33 
T5Bank		= 34 
T6Bank		= 35 
T7Bank		= 36 
T8Bank		= 37 






BANKTEMP1	= 45
BANKTEMP2	= 46


L2A		= 47
L2B		= 48
L2C		= 49
L2D		= 50
L2E		= 51
L2F		= 52


MMLEFT = 0
MMRIGHT = 8 
BADDIEFLIPLEFT = 0
BADDIEFLIPRIGHT = 8

DIRU = 0
DIRD = 1
DIRL = 2
DIRR = 3



IDLEState = 1
WALKState = 2
JUMPState = 3
CLIMState = 4
CLIMIDLEState = 6
FALLState = 5
DEADState = 7
BANANAANICOUNTER = 3
KEYANICOUNTER = 3









TRACK1 = $C000
TRACK2 = $C000+$122F+$1



B_TRACK1 = 14 //16KBank
B_TITLE_0 = 15	
B_TITLE_1 = 16	
B_TITLE_2 = 17
B_MENU_0 = 18	
B_MENU_1 = 19	
B_MENU_2 = 20
B_HUD = 21
B_SPRITES_BASE = 22
B_Tiles_1 = 23
B_Tiles_1 = 24
B_Tiles_1 = 25
B_Tiles_1 = 26
B_ROOMS= 27
B_TILE_SPR = 28
B_BANANAS = 29
B_BADDIES = 30
B_FONT = 31
B_LASER = 32
B_GAMEOVER_0 = 33	
B_GAMEOVER_1 = 34	
B_GAMEOVER_2 = 35
B_REDEFINE_0 = 36
B_REDEFINE_2 = 37
B_REDEFINE_3 = 38
B_TRACK2 = 39 //16KBank

;8kBank references

MUSICTRACK1A	= 28
MUSICTRACK1B	= 29

BASESprite = 44
SpriteBank = 45

TileBankStart	= 46

T1Bank		= 46 
T2Bank		= 47 
T3Bank		= 48 
T4Bank		= 49 
T5Bank		= 50 
T6Bank		= 51 
T7Bank		= 52 
T8Bank		= 53 
Room1Bank		= 54 ; 8kbank 
Room2Bank		= 55
RoomExitsBank	= 55
TileSpritesBank	= 56
BananaBank	= 58
BaddieBank	= 60
FONT1Bank	= 62
FONT2Bank	= 63
LaserBank	= 64

STARTLIVES  = 5
DEBUG = 0 ; 0 = off, 1 = on 

NULL = 120



SPR_MMG = 0
SPR_KEY1 = 1
SPR_BANANA1 = 2
SPR_BANANA2 = 3
SPR_BANANA3 = 4
SPR_BANANA4 = 5
SPR_BANANA5 = 6
SPR_BANANA6 = 7
SPR_BANANA7 = 8
SPR_BANANA8 = 9
SPR_BANANA9 = 10
SPR_BANANA10 = 11

SPR_SHIPPART = 12
SPR_BADDIE1 = 13
SPR_BADDIE2 = 14
SPR_BADDIE3 = 15
SPR_BADDIE4 = 16
SPR_BADDIE5 = 17
SPR_BADDIE6 = 18
SPR_BADDIE7 = 19
SPR_BADDIE8 = 20
SPR_CBALL1 = 21
SPR_CBALL2 = 22
SPR_CBALL3 = 23
SPR_CBALL4 = 24
SPR_CBALL5 = 26
SPR_CBALL6 = 27
SPR_CONV1 = 28
SPR_CONV2 = 29
SPR_CONV3 = 30
SPR_CONV4 = 31
SPR_CONV5 = 32
SPR_CONV6 = 33
SPR_CONV7 = 34
SPR_CONV8 = 35
SPR_CONV9 = 36
SPR_CONV10 = 37
SPR_CONV11 = 38
SPR_CONV12 = 39
SPR_CONV13 = 40
SPR_CONV14 = 41
SPR_CONV15 = 42
SPR_CONV16 = 43
SPR_CONV17 = 44
SPR_CONV18 = 45
	




BTILE_SPR_BANANA = 80
BTILE_SPR_SHIPPART = 120
BTILE_SPR_BADDIE = 50
BTILE_SPR_CBALL = 160
BTILE_SPR_CBALLE = 161
BTILE_SPR_CONV = 21
BTILE_SPR_FLASH = 170
