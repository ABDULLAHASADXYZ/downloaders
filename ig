#!/bin/bash

# Get URL from clipboard
CYBER=$(xclip -selection clipboard -o 2>/dev/null | sed 's|\?.*||')

if [ -z "$CYBER" ]; then
  echo "Clipboard empty or no URL found"
  exit 1
fi

FD="$HOME/Downloads/igdown_creator"
mkdir -p "$FD"

yt-dlp --force-overwrites \
  --output "$FD/%(title).80s.%(ext)s" \
  "$CYBER"
