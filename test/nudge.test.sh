#!/bin/sh
# Tests hooks/nudge.sh against fixture homes: the missing wins folder, both sides of the 7-day boundary,
# a linked wins folder, an empty one, and the review reminder: both sides of the 14-day and 3-win
# thresholds, wins dated before the last review, and its silence file.
set -eu
export TZ=UTC
nudge="$(cd "$(dirname "$0")/.." && pwd)/hooks/nudge.sh"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
failed=0

# Prints the date $2 (a date format) for the given number of minutes $1 before now (GNU date, then BSD date).
at() {
  t=$(($(date +%s) - $1 * 60))
  date -d "@$t" "$2" 2>/dev/null || date -r "$t" "$2"
}

# Prints a touch -t stamp for the given number of minutes before now.
stamp() {
  at "$1" +%Y%m%d%H%M.%S
}

# Prints the date the given number of days from today, negative for the past.
day() {
  at $((0 - $1 * 24 * 60)) +%Y-%m-%d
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

# Writes a home at $1 whose criteria.md has a review $2 days ahead and one 30 days ago, with a stale
# month file of one win dated on the past review and $3 entries of type $4 dated after it.
review_home() {
  mkdir -p "$1/track-record/wins"
  printf '# Review criteria\n\n## Review dates\n\n- %s: mid-year review\n- %s: year-end review\n\n## Criteria\n' \
    "$(day -30)" "$(day "$2")" > "$1/track-record/criteria.md"
  month="$1/track-record/wins/2026-01.md"
  printf '### %s On the review day\nType: win\nKind: delivery\nSource: notes\n' "$(day -30)" > "$month"
  i=0
  while [ "$i" -lt "$3" ]; do
    printf '\n### %s Entry %s\nType: %s\nKind: delivery\nSource: notes\n' "$(day -2)" "$i" "$4" >> "$month"
    i=$((i + 1))
  done
  touch -t "$(stamp $((week + 5)))" "$month"
}

hint='{"systemMessage": "track-record: no record yet. Ask Claude to log a win from your notes into ~/track-record/wins/."}'
reminder='{"systemMessage": "track-record: nothing logged in 7 days. Ask Claude to log what you did this week into ~/track-record/wins/."}'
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

review="{\"systemMessage\": \"track-record: review on $(day 14) and fewer than 3 wins logged since the last one. Ask Claude to log this week's wins into ~/track-record/wins/. Silence this for good: touch ~/track-record/no-review-nudge\"}"

review_home "$tmp/thin" 14 2 win
check "$tmp/thin" "$review" "a review in 14 days with 2 wins after the last review prints only the review reminder"

review_home "$tmp/praise" 14 3 praise
check "$tmp/praise" "$review" "praise entries after the last review count as no wins"

review_home "$tmp/full" 14 3 win
check "$tmp/full" "$reminder" "a review in 14 days with 3 wins after the last review prints the weekly reminder"

review_home "$tmp/far" 15 0 win
check "$tmp/far" "$reminder" "a review in 15 days prints the weekly reminder"

review_home "$tmp/silenced" 14 0 win
touch "$tmp/silenced/track-record/no-review-nudge"
check "$tmp/silenced" "$reminder" "the silence file turns the review reminder off"

exit "$failed"
