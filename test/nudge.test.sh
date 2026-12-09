#!/bin/sh
# Tests hooks/nudge.sh against fixture homes: the missing wins folder, both sides of the 7-day boundary,
# a linked wins folder and an empty one.
set -eu
export TZ=UTC
nudge="$(cd "$(dirname "$0")/.." && pwd)/hooks/nudge.sh"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
failed=0

# Prints a touch -t stamp for the given number of minutes before now (GNU date, then BSD date).
stamp() {
  t=$(($(date +%s) - $1 * 60))
  date -d "@$t" +%Y%m%d%H%M.%S 2>/dev/null || date -r "$t" +%Y%m%d%H%M.%S
}

# Runs the hook with HOME at $1 and compares its output with $2.
check() {
  out="$(HOME="$1" sh "$nudge")"
  if [ "$out" = "$2" ]; then
    echo "ok: $3"
  else
    echo "FAIL: $3: got '$out', expected '$2'"
    failed=1
  fi
}

hint='{"systemMessage": "track-record: no record yet. Ask Claude to log a win from your notes to start one."}'
reminder='{"systemMessage": "track-record: nothing logged in 7 days. Ask Claude to log what you did this week."}'
week=$((7 * 24 * 60))

mkdir -p "$tmp/missing"
check "$tmp/missing" "$hint" "missing wins folder prints the first-run hint"

mkdir -p "$tmp/fresh/track-record/wins"
touch -t "$(stamp $((week - 5)))" "$tmp/fresh/track-record/wins/2026-11.md"
check "$tmp/fresh" "" "a file changed 5 minutes inside 7 days prints nothing"

mkdir -p "$tmp/stale/track-record/wins"
touch -t "$(stamp $((week + 5)))" "$tmp/stale/track-record/wins/2026-11.md"
check "$tmp/stale" "$reminder" "a file changed 5 minutes past 7 days prints the reminder"

mkdir -p "$tmp/linked/track-record" "$tmp/synced"
touch -t "$(stamp 5)" "$tmp/synced/2026-12.md"
ln -s "$tmp/synced" "$tmp/linked/track-record/wins"
check "$tmp/linked" "" "a wins folder linked to a folder with a fresh file prints nothing"

mkdir -p "$tmp/empty/track-record/wins"
check "$tmp/empty" "$reminder" "an empty wins folder prints the reminder"

exit "$failed"
