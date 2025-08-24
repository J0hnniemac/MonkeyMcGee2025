M_GETSETDRV  equ $89
F_OPEN       equ $9a
F_CLOSE      equ $9b
F_READ       equ $9d
F_WRITE      equ $9e
F_SEEK       equ $9f
F_GET_DIR    equ $a8
F_SET_DIR    equ $a9
FA_READ      equ $01
FA_APPEND    equ $06
FA_OVERWRITE equ $0E

;--------------------
fileError
	ld a,YELLOW:SetBorder
	jp fileError
;--------------------
loadFile
	push hl
	push bc
	call fopen
	jp c, fileError
	pop bc
	pop ix
	ld a,(handle)
	or a
	ret z
	call fread
	jp fclose
;-------------
setdrv
	xor a
	rst $08
	db M_GETSETDRV
	ld (drive),a
	ret
;-------------
fopen
	ld b,FA_READ
	db $21
fcreate
	ld b,FA_OVERWRITE
	db 62
drive	db 0
	push ix
	pop hl
	rst $08
	db F_OPEN
	ld (handle),a
	jp c, fileError
	ret
;--------------
fread
	push ix
	pop hl
	db 62
handle	db 1
	rst $08
	db F_READ
	ret
;-------------
fclose
	ld a,(handle)
	rst $08
	db F_CLOSE
	ret


; *******************************************************************************************************
;	Function	Read bytes from the open file
;	In:		a   = file handle
;			L   = Seek mode (0=start, 1=rel, 2=-rel)
;			BCDE = bytes to seek
;	ret:		BCDE = file pos from start
; *******************************************************************************************************
fseek:
	push	ix
	push	hl
	rst	$08
	db	F_SEEK
	pop	hl
	pop	ix
	ret

		
