;===========================================================================
;
;===========================================================================
TileBase 		= $5b00
TileBaseOff 		= (TileBase - $4000) / 256
MapBase 		= $7b00
MapBaseOff 		= (MapBase - $4000) / 256
PlayfieldBase 		= MapBase + (40*2)
TileMapWidth		= 40
TileMapHeight		= 25
TileMapSize 		= TileMapWidth * TileMapHeight
;===========================================================================
; Turn on Tilemap with defaults, a = value to clear tile map to
;===========================================================================
SetTileMap
	ex af,af

	nextreg TILEMAP_CONTROL_REGISTER,TILEMAP_ENABLE + TILEMAP_NO_ATTRIBUTES + TILEMAP_TILEMAP_OVER_ULA
	nextreg TILEMAP_DEFAULT_ATTRIBUTE_REGISTER,0

	nextreg TILEMAP_BASE_ADDRESS_REGISTER,	MapBaseOff
	nextreg TILEMAP_TILES_BASE_ADDRESS_REGISTER, TileBaseOff

	nextreg TILEMAP_XOFFSET_MSB_REGISTER,0
	nextreg TILEMAP_XOFFSET_LSB_REGISTER,0
	nextreg TILEMAP_YOFFSET_REGISTER,0
	ex af,af
;===========================================================================
; Fill tilemap with A
;===========================================================================
ClearTileMap	ld de,MapBase:ld bc,1280:jp DMAFill
;===========================================================================
; Plot to TileMap. hl = YX tile coord, a = tile (x = 0-31, y = 0-23)
; de destroyed, based on tiles with no properties.
;===========================================================================
PlotTile
	ex af,af									; 04
	ld d,h:ld e,40:mul d,e:ld a,l:add de,a:add de,MapBase				; 47
	ex af,af:ld (de),a								; 11
	ret
/*
;===========================================================================
; Plot tile to layer 2
; in - bc = y/x tile coordinate (0-11, 0-15)
; in - a = number of tile to display
;===========================================================================
PlotTile16
	ld l,a
	ld a,c:swapnib:ld e,a
	ld a,b:swapnib:ld d,a
	and 192:or 3:ld bc,LAYER2_ACCESS_PORT:out (c),a
	ld a,l:rlca:rlca:and 3:add a,TILE_BANK_01:SetBankC000
        ld a,l:or 192:ld h,a:ld l,0
 	ld a,d:and 63:ld d,a
	ld b,17
.plotTilesLoop
	push de
	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	pop de:inc d
	djnz .plotTilesLoop
	ret
;===========================================================================
; Plot tile to layer 2
; in - hl = y/x tile coordinate (0-17, 0-31)
; in - a = number of tile to display
;===========================================================================
PlotTile8
	ld d,64:ld e,a:mul d,e
	ld a,%11000000:or d:ld d,a
	ex de,hl
	ld a,e:and 31:rlca:rlca:rlca:ld e,a
	ld a,d:and 31:rlca:rlca:rlca:ld d,a
	and 192:or 3:ld bc,LAYER2_ACCESS_PORT:out (c),a
 	ld a,d:and 63:ld d,a
	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	ret
PlotTile8Faster
	ld d,64::mul d,e
	ld a,%11000000:or d:ld d,a
	ld a,h:rrca:rrca:and %00000111:add a,BANK_L2_1*2:nextreg MMU_REGISTER_0,a
	ex de,hl
	ld b,3:bsla de,b
	ld a,d:and %00011111:ld d,a
 			ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	add de, 248:	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	ret
;===========================================================================
; Plot tile to layer 2 (320x256)
; in DE  	= y/x		(0-15, 0-19)
; in B		= tile		(0-255)
; page should be 9-14
;===========================================================================
PlotTile16LDWS
	ld a,e:rra:and %00001111:add a,18:nextreg MMU_REGISTER_0,a
	ld a,e:swapnib:ld h,a							; mul x by 16, store in H
	ld a,d:swapnib:ld e,a							; mul y by 16

	ld a,h:and %00010000:ld d,a						; hl = destination of the tile, d = y
	ld a,b:rlca:rlca:and %00000011:add a,BANK_L2_TILES_01:SetBankC000	; set bank for the tile source
	ld a,b:or 192:ld h,a:ld l,0						; set memory for tile read ($c000+)

			ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	add de,-$fff:	ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws:ldws
	ret
;===========================================================================
;
;===========================================================================
*/
