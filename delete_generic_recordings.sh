#!/bin/bash

# Script to delete generic macOS screen recording files
# Assumes recording_list.txt has been reviewed and approved by HITL
# Deletes files that start with "Screen Recording" and end with .mov

INPUT_FILE="recording_list.txt"
DELETED_COUNT=0
SKIPPED_COUNT=0

# Check if input file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: $INPUT_FILE not found!"
    echo "Please run generate_recording_list.sh first."
    exit 1
fi

echo "Reading screen recording list from: $INPUT_FILE"
echo "-------------------------------------------"

# Read each line from the input file
while IFS= read -r filepath; do
    # Skip empty lines
    [ -z "$filepath" ] && continue

    # Check if file still exists
    if [ ! -f "$filepath" ]; then
        echo "SKIP: File no longer exists: $filepath"
        ((SKIPPED_COUNT++))
        continue
    fi

    # Extract just the filename
    filename=$(basename "$filepath")

    # Simple check: starts with "Screen Recording" and ends with .mov
    if [[ "$filename" =~ ^Screen\ Recording.*\.mov$ ]]; then
        echo "DELETING: $filename"
        rm "$filepath"
        ((DELETED_COUNT++))
    else
        echo "SKIP: $filename"
        ((SKIPPED_COUNT++))
    fi
done < "$INPUT_FILE"

echo "-------------------------------------------"
echo "Deletion complete!"
echo "Files deleted: $DELETED_COUNT"
echo "Files skipped: $SKIPPED_COUNT"
