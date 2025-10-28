#!/bin/bash

# Script to generate a list of all screenshot files on the Desktop
# Output: screenshot_list.txt

DESKTOP_PATH="$HOME/Desktop"
OUTPUT_FILE="screenshot_list.txt"

echo "Scanning Desktop for screenshot files..."

# Find all screenshot files (jpg, png, mov) on Desktop
find "$DESKTOP_PATH" -maxdepth 1 -type f \( -iname "Screenshot*.jpg" -o -iname "Screenshot*.png" -o -iname "Screenshot*.mov" \) > "$OUTPUT_FILE"

# Count the files found
FILE_COUNT=$(wc -l < "$OUTPUT_FILE")

echo "Found $FILE_COUNT screenshot files"
echo "List saved to: $OUTPUT_FILE"
