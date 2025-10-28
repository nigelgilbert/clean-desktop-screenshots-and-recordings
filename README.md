# Desktop Screenshot & Recording Cleanup Utility

A simple two-step utility to safely clean up screenshots and screen recordings from your macOS Desktop.

## Usage

### Cleaning Up Screenshots

1. **Generate the list:**
   ```bash
   ./generate_screenshot_list.sh
   ```
   This scans your Desktop for files matching `Screenshot*.{jpg,png,mov}` and saves them to `screenshot_list.txt`.

2. **Review the list:**
   Open `screenshot_list.txt` and manually remove any lines for files you want to keep.

3. **Delete the files:**
   ```bash
   ./delete_generic_screenshots.sh
   ```
   This deletes only the files listed in `screenshot_list.txt`.

### Cleaning Up Screen Recordings

1. **Generate the list:**
   ```bash
   ./generate_recording_list.sh
   ```
   This scans your Desktop for files matching `Screen Recording*.mov` and saves them to `recording_list.txt`.

2. **Review the list:**
   Open `recording_list.txt` and manually remove any lines for files you want to keep.

3. **Delete the files:**
   ```bash
   ./delete_generic_recordings.sh
   ```
   This deletes only the files listed in `recording_list.txt`.

## Safety Features

- Two-step process requires manual review before deletion
- Only targets generic screenshot/recording filenames
- Shows summary of files deleted and skipped
- Skips files that no longer exist

## Requirements

- macOS
- Bash shell
