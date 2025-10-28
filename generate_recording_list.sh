#!/bin/bash

# Script to generate a list of all screen recording files on the Desktop
# Output: recording_list.txt

DESKTOP_PATH="$HOME/Desktop"
OUTPUT_FILE="recording_list.txt"

echo "Scanning Desktop for screen recording files..."

# Find all screen recording files (.mov) on Desktop
find "$DESKTOP_PATH" -maxdepth 1 -type f -iname "Screen Recording*.mov" > "$OUTPUT_FILE"

# Count the files found
FILE_COUNT=$(wc -l < "$OUTPUT_FILE")

echo "Found $FILE_COUNT screen recording files"
echo "List saved to: $OUTPUT_FILE"
