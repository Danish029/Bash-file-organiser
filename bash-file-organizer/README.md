# Bash File Organizer & Cleaner

## Overview
A Linux/macOS terminal utility that automatically organizes files,
removes junk, and cleans empty directories.

## Requirements
- Bash 4.0+
- Linux or macOS

## Usage
  chmod +x file_organizer.sh
  ./file_organizer.sh

## Project Structure
  bash-file-organizer/
  ├── file_organizer.sh   # Main script (all modules)
  ├── test_organizer.sh   # Unit test suite
  ├── README.md           # Project documentation
  └── file_organizer.log  # Auto-generated runtime log

## Supported File Categories
  Images    : jpg, jpeg, png, gif, bmp, svg, webp
  Videos    : mp4, mkv, avi, mov, wmv, flv
  Music     : mp3, wav, flac, aac, ogg
  Documents : pdf, docx, xlsx, pptx, txt, csv
  Archives  : zip, tar, gz, rar, 7z, bz2
  Scripts   : sh, py, js, html, css, c, cpp
  Others    : all unrecognized extensions

## Features
  - Automatic file sorting by extension
  - Junk/temp file cleanup (.tmp, .bak, .swp, .DS_Store, etc.)
  - Empty directory removal
  - Interactive color-coded menu
  - Persistent log file
  - Configurable target directory
