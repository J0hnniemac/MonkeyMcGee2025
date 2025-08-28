../../../tools/Gfx2Next/bin/Gfx2Next -bank-16k -sprites Sprites16x16.png
for f in Sprites16x16_?.spr; do
    mv "$f" "../Graphics/${f}"
done

magick map3.bmp \
  -alpha off \
  -colorspace sRGB \
  -type Palette \
  -colors 256 \
  +dither \
  +profile "*" \
  -compress None \
  BMP3:map3_8bit.bmp
  ../../../tools/Gfx2Next/bin/Gfx2Next -tile-size=16x16 -bank-16k map3_8bit.bmp
  for f in map3_8bit_?.nxt; do
    mv "$f" "../Graphics/${f}"
done