#!/bin/sh
# SessionStart hook: prints one reminder line as a systemMessage when no file in ~/track-record/wins/
# changed in 7 days, and a first-run hint when that folder is missing. It only reads.
wins="$HOME/track-record/wins"

if [ ! -d "$wins" ]; then
  printf '%s\n' '{"systemMessage": "track-record: no record yet. Ask Claude to log a win from your notes to start one."}'
# -L follows a linked wins folder or month file, as a synced folder may be.
elif [ -z "$(find -L "$wins" -type f -mtime -7 | head -n 1)" ]; then
  printf '%s\n' '{"systemMessage": "track-record: nothing logged in 7 days. Ask Claude to log what you did this week."}'
fi
