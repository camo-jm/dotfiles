#!/usr/bin/env bash

shopt -s nullglob

for file in ./*; do
  [[ -f "$file" ]] || continue

  name="${file##*/}"
  [[ "$name" == *_PSP.mp4 ]] && continue

  base="${name%.*}"
  output="${base}_PSP.mp4"

  echo "Convirtiendo: $name -> $output"

  ffmpeg -n -i "$file" \
    -map 0:v:0 -map '0:a:0?' \
    -vf "scale=480:272:force_original_aspect_ratio=decrease,pad=480:272:(ow-iw)/2:(oh-ih)/2,setsar=1" \
    -c:v libx264 -profile:v baseline -level 3.0 -pix_fmt yuv420p -b:v 500k \
    -c:a aac -b:a 64k -ac 2 \
    "$output"
done
