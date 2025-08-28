	IFNDEF _DEFINES_AVAILABLE

	DEFINE _DEFINES_AVAILABLE

	INCLUDE "CompilerDefines.asm"
;===========================================================================
; Colour palette (ULA)
;===========================================================================
BLACK 					equ 0
BLUE 					equ 1
RED 					equ 2
MAGENTA 				equ 3
GREEN 					equ 4
CYAN 					equ 5
YELLOW	 				equ 6
WHITE	 				equ 7
P_BLACK					equ 0
P_BLUE					equ 1<<3
P_RED					equ 2<<3
P_MAGENTA				equ 3<<3
P_GREEN					equ 4<<3
P_CYAN					equ 5<<3
P_YELLOW				equ 6<<3
P_WHITE					equ 7<<3
;===========================================================================
; Attribs
;===========================================================================
A_FLASH					equ 128
A_BRIGHT 				equ 64
;===========================================================================
; Ascii values
;===========================================================================
ASCII_CTRL_C				= $03
ASCII_LF				= $0a
ASCII_FF				= $0c
ASCII_CR				= $0d
ASCII_ESCAPE				= $1b
ASCII_SPACE				= $20
ASCII_FULL_STOP				= $2e
ASCII_0					= $30
ASCII_9					= $39
;===========================================================================
;
;===========================================================================
; flip and mirrors (asumes sprite is facing left by default)
FACE_LEFT 				= %00000000		; 0
FACE_RIGHT 				= %00001000		; 8
FACE_UP					= %00001010		; 10
FACE_DOWN 				= %00001110		; 12
;===========================================================================
; Ports
;===========================================================================
LAYER2_ACCESS_PORT			equ $123B
NEXTREG_REGISTER_SELECT_PORT		equ $243B
NEXTREG_REGISTER_ACCESS_PORT		equ $253B
SPRITE_SLOT_SELECT_PORT			equ $303B
MEMORY_PAGING_CONTROL_PORT		equ $7FFD
AY_REGISTER_WRITE_PORT			equ $BFFD
MEMORY_BANK_SELECT_PORT			equ $DFFD
AY_SOUND_CONTROL_PORT			equ $FFFD
UART_WRITE_TX				equ $133B	; Write is byte to send, when read is status 0x01 = RX_AVAIL or 0x02 - TX_READY
UART_READ_RX				equ $143B	; Read is byte received, when written sets the BAUD rate. (now two bytes of prescaler TBU >.28)
UART_SELECT				equ $153B
Z80_DMA_DATAGEAR_PORT			equ $6b
SPRITE_INFO_PORT			equ $57
SPRITE_IMAGE_PORT 			equ $5b
;===========================================================================
; DMA
;===========================================================================
DMA_RESET				equ $c3
DMA_RESET_PORT_A_TIMING			equ $c7
DMA_RESET_PORT_B_TIMING			equ $cb
DMA_LOAD				equ $cf			; %11001111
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
DMA_BURST				equ %11001101
DMA_CONTINUOUS				equ %10101101
;===========================================================================
; Registers
;===========================================================================
MACHINE_ID_REGISTER			equ $00
NEXT_VERSION_REGISTER			equ $01		; 7-4 = major, 3-0 = minor, CORE_VERSION_REGISTER = sub minor
NEXT_RESET_REGISTER			equ $02
MACHINE_TYPE_REGISTER			equ $03
ROM_MAPPING_REGISTER			equ $04		;In config mode, allows RAM to be mapped to ROM area.
PERIPHERAL_1_REGISTER			equ $05		;Sets joystick mode, video frequency, Scanlines and Scandoubler.
PERIPHERAL_2_REGISTER			equ $06		;Enables Acceleration, Lightpen, DivMMC, Multiface, Mouse and AY audio.
TURBO_CONTROL_REGISTER			equ $07
PERIPHERAL_3_REGISTER			equ $08		;Enables Stereo, Internal Speaker, SpecDrum, Timex Video Modes, Turbo Sound Next and NTSC/PAL selection.
PERIPHERAL_4_REGISTER			equ $09		;1-0 = scanlines level 00=off. 01=75%,10=50%,11=25%
PERIPHERAL_5_REGISTER			equ $0a		;mouse and multiface
JOY_IO_MODE				equ $0b		;
CORE_VERSION_REGISTER			equ $0e
ANTI_BRICK_REGISTER			equ $10
VIDEO_TIMING_REGISTER			equ $11
LAYER2_RAM_PAGE_REGISTER		equ $12		;Sets the bank number where Layer 2 video memory begins.
LAYER2_RAM_PAGE_SHADOW_REGISTER		equ $13		;Sets the bank number where the Layer 2 shadow screen begins.
GLOBAL_TRANSPARENCY_REGISTER		equ $14		;Sets the color treated as transparent when drawing layer 2.
SPRITE_LAYER_CONTROL_REGISTER		equ $15		;Enables/disables Sprites and Lores Layer, and chooses priority of sprites and Layer 2.
LAYER2_XOFFSET_REGISTER 		equ $16
LAYER2_YOFFSET_REGISTER			equ $17
CLIP_LAYER2_REGISTER			equ $18
CLIP_SPRITE_REGISTER			equ $19
CLIP_LORES_REGISTER			equ $1a
CLIP_TILEMAP_REGISTER			equ $1b		;multiplied by 2 to cover 320 width
CLIP_WINDOW_CONTROL_REGISTER		equ $1c		;set to 7 to reset all clipping
RASTER_LINE_MSB_REGISTER		equ $1e
RASTER_LINE_LSB_REGISTER		equ $1f
RASTER_INTERUPT_CONTROL_REGISTER	equ $22		;Controls the timing of raster interrupts and the ULA frame interrupt.
RASTER_INTERUPT_VALUE_REGISTER		equ $23
ULA_XOFFSET_REGISTER			equ $26
ULA_YOFFSET_REGISTER			equ $27
HIGH_ADDRESS_KEYMAP_REGISTER		equ $28
LOW_ADDRESS_KEYMAP_REGISTER		equ $29
HIGH_DATA_TO_KEYMAP_REGISTER		equ $2a
LOW_DATA_TO_KEYMAP_REGISTER		equ $2b
DAC_B_MIRROR_LEFT			equ $2c		;bits 7-0 = 8-bit sample written to left side DAC B
DAC_AD_MIRROR_MONO			equ $2d		;bits 7-0 = 8-bit sample written to DACs A and D
DAC_C_MIRROR_RIGHT			equ $2e		;bits 7-0 = 8-bit sample written to right side DAC C
TILEMAP_XOFFSET_MSB_REGISTER		equ $2f
TILEMAP_XOFFSET_LSB_REGISTER		equ $30
TILEMAP_YOFFSET_REGISTER		equ $31
LORES_XOFFSET_REGISTER			equ $32		;ULA can only scroll in multiples of 8 pixels so the lowest 3 bits have no effect at this time.
LORES_YOFFSET_REGISTER			equ $33
SPRITE_SELECT_REGISTER			equ $34
SPRITE_X_VALUE_REGISTER			equ $35
SPRITE_Y_VALUE_REGISTER			equ $36
SPRITE_X_MSB_AND_FLIP_REGISTER		equ $37
SPRITE_PATTERN_ENABLE_REGISTER		equ $38
SPRITE_ATTRIBUTES_REGISTER		equ $39
PALETTE_INDEX_REGISTER			equ $40		;Chooses a ULANext palette number to configure.
PALETTE_VALUE_REGISTER			equ $41		;Used to upload 8-bit colors to the ULANext palette.
PALETTE_FORMAT_REGISTER			equ $42
PALETTE_CONTROL_REGISTER		equ $43		;Enables or disables ULANext interpretation of attribute values and toggles active palette.
PALETTE_VALUE_BIT9_REGISTER		equ $44		;Holds the additional blue color bit for RGB333 color selection.
ULA_ENABLE_REGISTER			equ $49		;bit 7 = enable ULA
TRANSPARENCY_FALLBACK_REGISTER		equ $4a
TRANSPARENCY_INDEX_SPRITES_REGISTER	equ $4b
TRANSPARENCY_INDEX_TILEMAP_REGISTER	equ $4c
MMU_REGISTER_0				equ $50		;Set a Spectrum RAM page at position 0x0000 to 0x1fff	; default 128
MMU_REGISTER_1				equ $51		;Set a Spectrum RAM page at position 0x2000 to 0x3fff
MMU_REGISTER_2				equ $52		;Set a Spectrum RAM page at position 0x4000 to 0x5fff	; default 5
MMU_REGISTER_3				equ $53		;Set a Spectrum RAM page at position 0x6000 to 0x7fff
MMU_REGISTER_4				equ $54		;Set a Spectrum RAM page at position 0x8000 to 0x9fff	; default 2
MMU_REGISTER_5				equ $55		;Set a Spectrum RAM page at position 0xa000 to 0xbfff
MMU_REGISTER_6				equ $56		;Set a Spectrum RAM page at position 0xC000 to 0xDFFF	; defauly 0
MMU_REGISTER_7				equ $57		;Set a Spectrum RAM page at position 0xE000 to 0xFFFF
BANK_TO_E000 				EQU $57	; next reg
VERTICAL_LINE_COUNT_OFFSET		equ $64		;Offset added to the vertical line counter affects copper, line interrupt and active line count.	
ULA_CONTROL_REGISTER			equ $68
DISPLAY_CONTROL_1			equ $69		;bit 7 = Enable layer 2, bit 6 = Enable ULA shadow display, bits 5:0 = Port 0xFF bits 5:0
LORES_CONTROL				equ $6a		;bit 5 = LoRes is Radastan mode, bit 4 = LoRes Radastan timex display file xor, bits 3-0 palette offset
TILEMAP_CONTROL_REGISTER		equ $6b
TILEMAP_DEFAULT_ATTRIBUTE_REGISTER	equ $6c
TILEMAP_BASE_ADDRESS_REGISTER		equ $6e		;bits 5-0 = Address of tilemap in bank 5 ($40-$7f, $c0-$ff)
TILEMAP_TILES_BASE_ADDRESS_REGISTER	equ $6f		;bits 5-0 = Address of tiles in bank 5 ($40-$7f, $c0-$ff)
LAYER2_CONTROL_REGISTER			equ $70
LAYER2_XOFFSET_MSB_REGISTER 		equ $71	
SPRITE_X_VALUE_REGISTER_INC		equ $75
SPRITE_Y_VALUE_REGISTER_INC		equ $76
SPRITE_X_MSB_AND_FLIP_REGISTER_INC	equ $77
SPRITE_PATTERN_ENABLE_REGISTER_INC	equ $78
SPRITE_ATTRIBUTES_REGISTER_INC		equ $79
USER_REGISTER_0				equ $7f

; Nextreg above here are unusable by the copper
EXPANSION_BUS_ENABLE			equ $80
EXPANSION_BUS_CONTROL			equ $81

EXPANSION_BUS_IO_PROPIGATE		equ $8a
ALTERNATE_ROM				equ $8c
SPEC_128_MEMORY_MAPPING			equ $8e
MEMORY_MAPPING_MODE			equ $8f	
PI_PERIPHERAL_ENABLE			equ $a0		; 0 0 RXTX UART I2C1 0 0 SPI0
PI_I2S_AUDIO_CONTROL			equ $a2
PI_I2S_CLOCK_DIVIDER			equ $a3		// Demoted?
ESP_WIFI_GPIO_ENABLE			equ $a8
ESP_WIFI_GPIO				equ $a9

EXTENDED_KEYS_0				equ $b0
EXTENDED_KEYS_1				equ $b1
EXTENDED_MD_PAD_BUTTONS			equ $b2

INTERRUPT_CONTROL			equ $c0
NMI_RETURN_LSB				equ $c2	
NMI_RETURN_MSB				equ $c3	
INT_EN_0				equ $c4
INT_EN_1				equ $c5
INT_EN_2				equ $c6
INT_STATUS_0				equ $c8
INT_STATUS_1				equ $c9
INT_STATUS_2				equ $ca
DMA_INT_EN_0				equ $cc
DMA_INT_EN_1				equ $cd
DMA_INT_EN_2				equ $ce
;===========================================================================
; Copper
;===========================================================================
COPPER_DATA_8BIT_WRITE			equ $60
COPPER_CONTROL_LO_BYTE_REGISTER		equ $61
COPPER_CONTROL_HI_BYTE_REGISTER		equ $62
COPPER_DATA_16BIT_WRITE			equ $63
COPPER_WAIT				= %10000000
;===========================================================================
; Mem spaces
;===========================================================================
ZX_SCREEN				= $4000
ZX_ATTRIB				= $5800
LORES_MEM_1				= $4000
LORES_MEM_2				= $6000
TILEMAP_DEFINITION_MEM			= $4c00
TILEMAP_DATA_MEM			= $6c00
;===========================================================================
; Used with PERIPHERAL_4_REGISTER
;===========================================================================
AY_STEREO_SSS				= %00000000
AY_STEREO_MSS				= %00100000
AY_STEREO_SMS				= %01000000
AY_STEREO_MMS				= %01100000
AY_STEREO_SSM				= %10000000
AY_STEREO_MSM				= %10100000
AY_STEREO_SMM				= %11000000
AY_STEREO_MMM				= %11100000

SPRITE_LOCK_PORT		 	= %00010000
;===========================================================================
; Used with LAYER2_CONTROL_REGISTER
;===========================================================================
LAYER_2_256x192x8			= %00000000
LAYER_2_320x256x8			= %00010000
LAYER_2_640x256x4			= %00100000
LAYER_2_PALETTE_4BIT_00			= 0
LAYER_2_PALETTE_4BIT_01			= 1
LAYER_2_PALETTE_4BIT_02			= 2
LAYER_2_PALETTE_4BIT_03			= 3
LAYER_2_PALETTE_4BIT_04			= 4
LAYER_2_PALETTE_4BIT_05			= 5
LAYER_2_PALETTE_4BIT_06			= 6
LAYER_2_PALETTE_4BIT_07			= 7
LAYER_2_PALETTE_4BIT_08			= 8
LAYER_2_PALETTE_4BIT_09			= 9
LAYER_2_PALETTE_4BIT_10			= 10
LAYER_2_PALETTE_4BIT_11			= 11
LAYER_2_PALETTE_4BIT_12			= 12
LAYER_2_PALETTE_4BIT_13			= 13
LAYER_2_PALETTE_4BIT_14			= 14
LAYER_2_PALETTE_4BIT_15			= 15
;===========================================================================
; Used with SPRITE_LAYER_CONTROL_REGISTER
;===========================================================================
GRAPHIC_PRIORITIES_SLU			= %00000000
GRAPHIC_PRIORITIES_LSU			= %00000100
GRAPHIC_PRIORITIES_SUL			= %00001000
GRAPHIC_PRIORITIES_LUS			= %00001100
GRAPHIC_PRIORITIES_USL			= %00010000
GRAPHIC_PRIORITIES_ULS			= %00010100
GRPAHIC_PRIORITIES_SUL_CLAMP		= %00011000
GRPAHIC_PRIORITIES_SUL_CLAMP_NEG_5	= %00011100
GRAPHIC_OVER_BORDER			= %00000010
GRAPHIC_SPRITE_CLIP_IN_OVER_BORDER	= %00100000
GRAPHIC_LORES_MODE			= %10000000
GRAPHIC_SPRITES_VISIBLE			= %00000001
;===========================================================================
; Used with PALETTE_CONTROL_REGISTER
;===========================================================================
PALETTE_DISABLE_AUTO_INC		= %10000000
PALETTE_SELECT_ULA_FIRST		= %00000000
PALETTE_SELECT_ULA_SECOND		= %01000000
PALETTE_SELECT_LAYER2_FIRST		= %00010000	; for reading and writing
PALETTE_SELECT_LAYER2_SECOND		= %01010000	; for reading and writing
PALETTE_SELECT_SPRITES_FIRST		= %00100000	; for reading and writing
PALETTE_SELECT_SPRITES_SECOND		= %01100000	; for reading and writing
PALETTE_SELECT_TILEMAP_FIRST		= %00110000	; for reading and writing
PALETTE_SELECT_TILEMAP_SECOND		= %01110000	; for reading and writing
PALETTE_SET_SPRITES_FIRST_PALETTE	= %00000000
PALETTE_SET_SPRITES_SECOND_PALETTE	= %00001000
PALETTE_SET_LAYER2_FIRST_PALETTE	= %00000000
PALETTE_SET_LAYER2_SECOND_PALETTE	= %00000100
PALETTE_SET_ULA_FIRST_PALETTE		= %00000000
PALETTE_SET_ULA_SECOND_PALETTE		= %00000010
ENABLE_ULA_NEXT_MODE			= %00000001
;===========================================================================
; used with TILEMAP_CONTROL_REGISTER
;===========================================================================
TILEMAP_ENABLE 				= 1<<7
TILEMAP_HIRES				= 1<<6
TILEMAP_NO_ATTRIBUTES			= 1<<5
TILEMAP_PALETTE_SELECT			= 1<<4
TILEMAP_TEXT_MODE			= 1<<3
TILEMAP_ENABLE_512_TILES		= 1<<1	
TILEMAP_TILEMAP_OVER_ULA		= 1<<0
;===========================================================================
; Tilemap attribute bits
;===========================================================================
; bits 7-4 = palette offset
TILEMAP_ATTRIBUTE_X_MIRROR		= 1<<3
TILEMAP_ATTRIBUTE_Y_MIRROR		= 1<<2
TILEMAP_ATTRIBUTE_FLIP			= 1<<1
TILEMAP_ULA_OVER_TILEMAP		= 1<<0
;===========================================================================
;
;===========================================================================
PALETTE_4BIT_00				= 0<<4
PALETTE_4BIT_01				= 1<<4
PALETTE_4BIT_02				= 2<<4
PALETTE_4BIT_03				= 3<<4
PALETTE_4BIT_04				= 4<<4
PALETTE_4BIT_05				= 5<<4
PALETTE_4BIT_06				= 6<<4
PALETTE_4BIT_07				= 7<<4
PALETTE_4BIT_08				= 8<<4
PALETTE_4BIT_09				= 9<<4
PALETTE_4BIT_10				= 10<<4
PALETTE_4BIT_11				= 11<<4
PALETTE_4BIT_12				= 12<<4
PALETTE_4BIT_13				= 13<<4
PALETTE_4BIT_14				= 14<<4
PALETTE_4BIT_15				= 15<<4	
;===========================================================================
;
;===========================================================================	
	ENDIF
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





BANKTEMP1	= 45
BANKTEMP2	= 46

; memory locations

MapData		=	$c000
CharData:	=	$8000
TILELOOKUP 	= $E000
ROOMDATA 	= $E000
STARTROOM 	= 3;3 ---laser rooms 9,13,7,11,19
LASTROOM 	= 21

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

TILELOOKUPTABLEHIGHBIT = $C0
TILELOOKUPTABLE = $C000
ROOMSIZE = 16*11