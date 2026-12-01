#!/bin/bash

INPUT_DIR="${1:-.}"
OUTPUT_DIR="${INPUT_DIR}/resized"

mkdir -p "$OUTPUT_DIR"

find "$INPUT_DIR" -maxdepth 1 -type f \
    \( -iname "*.jpg" -o -iname "*.jpeg" -o \
       -iname "*.png" -o -iname "*.webp" \) \
    ! -path "$OUTPUT_DIR/*" -print0 |
while IFS= read -r -d '' file; do

    filename=$(basename "$file")
    extension="${filename##*.}"
    name="${filename%.*}"

    echo "Processing: $filename"

    magick "$file" \
        -auto-orient \
        -resize '1024x768' \
        -background white \
        -gravity center \
        -extent 1024x768 \
        "$OUTPUT_DIR/${name}.jpg"

done

echo "All images resized successfully!"
echo "Output directory: $OUTPUT_DIR"