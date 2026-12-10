#!/bin/sh
# Tests hooks/nudge.sh against fixture homes: the missing wins folder, both sides of the 7-day boundary,
# a linked wins folder, an empty one, and the review reminder: both sides of the 14-day and 3-win
# thresholds, wins dated before and on the last review, Windows line endings, month files without a
# final newline, and its silence file. TRACK_RECORD_HOME moves the data folder, and the reminders name it
# encoded for JSON, its silence file quoted for the shell. Antigravity's wrapper prints each reminder as a
# user_markdown step and prints {} when no reminder is due.
set -eu
export TZ=UTC
unset TRACK_RECORD_HOME
hooks="$(cd "$(dirname "$0")/.." && pwd)/hooks"
nudge="$hooks/nudge.sh"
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

# Runs the hook $4, else nudge.sh, with HOME at $1 and compares its output with $2.
check() {
  out="$(HOME="$1" sh "${4:-$nudge}")"
  if [ "$out" = "$2" ]; then
    echo "ok: $3"
  else
    echo "FAIL: $3: got '$out', expected '$2'"
    failed=1
  fi
}

# Writes a home at $1 whose criteria.md has a review $2 days ahead and one 30 days ago, with a stale
# month file of a win the day before the past review, one on it and $3 entries of type $4 after it.
# The two wins up to the past review count as one.
review_home() {
  mkdir -p "$1/track-record/wins"
  printf '# Review criteria\n\n## Review dates\n\n- %s: mid-year review\n- %s: year-end review\n\n## Criteria\n' \
    "$(day -30)" "$(day "$2")" > "$1/track-record/criteria.md"
  month="$1/track-record/wins/2026-01.md"
  printf '### %s Before the review day\nType: win\nKind: delivery\nSource: notes\n' "$(day -31)" > "$month"
  printf '\n### %s On the review day\nType: win\nKind: delivery\nSource: notes\n' "$(day -30)" >> "$month"
  i=0
  while [ "$i" -lt "$3" ]; do
    printf '\n### %s Entry %s\nType: %s\nKind: delivery\nSource: notes\n' "$(day -2)" "$i" "$4" >> "$month"
    i=$((i + 1))
  done
  touch -t "$(stamp $((week + 5)))" "$month"
}

hint='{"systemMessage": "track-record: no record yet. Ask your agent to log a win from your notes into ~/track-record/wins/."}'
reminder='{"systemMessage": "track-record: nothing logged in 7 days. Ask your agent to log what you did this week into ~/track-record/wins/."}'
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

review="{\"systemMessage\": \"track-record: review on $(day 14) and fewer than 3 wins logged since the last one. Ask your agent to log this week's wins into ~/track-record/wins/. Silence this for good: touch ~/track-record/no-review-nudge\"}"

review_home "$tmp/thin" 14 1 win
check "$tmp/thin" "$review" "a review in 14 days with 2 wins since the last review prints only the review reminder"

review_home "$tmp/praise" 14 3 praise
check "$tmp/praise" "$review" "praise entries after the last review count as no wins"

review_home "$tmp/full" 14 2 win
check "$tmp/full" "$reminder" "a review in 14 days with 3 wins since the last review prints the weekly reminder"

review_home "$tmp/crlf" 14 1 win
for f in "$tmp/crlf/track-record/criteria.md" "$tmp/crlf/track-record/wins/2026-01.md"; do
  awk '{ printf "%s\r\n", $0 }' "$f" > "$f.crlf" && mv "$f.crlf" "$f"
done
check "$tmp/crlf" "$review" "criteria.md and a month file with Windows line endings print the review reminder"

# Two month files without a final newline, each with recent wins first and an old one last: 3 recent
# wins in all, whichever file comes first.
review_home "$tmp/joined" 14 0 win
rm "$tmp/joined/track-record/wins/2026-01.md"
printf '### %s Recent\nType: win\n\n### %s Old\nType: win' "$(day -2)" "$(day -60)" > "$tmp/joined/track-record/wins/2026-01.md"
printf '### %s Recent\nType: win\n\n### %s Recent\nType: win\n\n### %s Old\nType: win' "$(day -2)" "$(day -2)" "$(day -60)" > "$tmp/joined/track-record/wins/2026-02.md"
check "$tmp/joined" "" "3 wins across month files without a final newline print nothing"

review_home "$tmp/far" 15 0 win
check "$tmp/far" "$reminder" "a review in 15 days prints the weekly reminder"

review_home "$tmp/silenced" 14 0 win
touch "$tmp/silenced/track-record/no-review-nudge"
check "$tmp/silenced" "$reminder" "the silence file turns the review reminder off"

# Each HOME below would print another line or none, so each output shows the folder the hook read.
export TRACK_RECORD_HOME="$tmp/say \"hi\"\\there"
check "$tmp/fresh" '{"systemMessage": "track-record: no record yet. Ask your agent to log a win from your notes into '"$tmp"'/say \"hi\"\\there/wins/."}' \
  "TRACK_RECORD_HOME without a wins folder prints the first-run hint with that folder escaped"
export TRACK_RECORD_HOME="$tmp/thin/track-record"
check "$tmp/fresh" "{\"systemMessage\": \"track-record: review on $(day 14) and fewer than 3 wins logged since the last one. Ask your agent to log this week's wins into $TRACK_RECORD_HOME/wins/. Silence this for good: touch '$TRACK_RECORD_HOME/no-review-nudge'\"}" \
  "TRACK_RECORD_HOME with a thin record before a review prints the review reminder with that folder"
# A folder named with an apostrophe, a tab and a trailing newline, linked to the thin record.
export TRACK_RECORD_HOME="$tmp/o'brien$(printf '\t')x
"
ln -s "$tmp/thin/track-record" "$TRACK_RECORD_HOME"
check "$tmp/fresh" "{\"systemMessage\": \"track-record: review on $(day 14) and fewer than 3 wins logged since the last one. Ask your agent to log this week's wins into $tmp/o'brien\\u0009x\\u000a/wins/. Silence this for good: touch '$tmp/o'\\\\''brien\\u0009x\\u000a/no-review-nudge'\"}" \
  "TRACK_RECORD_HOME with an apostrophe and control characters prints them encoded for JSON and the shell"
export TRACK_RECORD_HOME="$tmp/fresh/track-record"
check "$tmp/stale" "" "TRACK_RECORD_HOME with a fresh record prints nothing"
export TRACK_RECORD_HOME="$tmp/stale/track-record"
check "$tmp/fresh" '{"systemMessage": "track-record: nothing logged in 7 days. Ask your agent to log what you did this week into '"$TRACK_RECORD_HOME"'/wins/."}' \
  "TRACK_RECORD_HOME with a stale record prints the weekly reminder with that folder"
export TRACK_RECORD_HOME="$tmp/say \"hi\"\\there"
check "$tmp/fresh" '{"injectSteps": [{"systemMessage": {"systemMessage": "", "metadata": {"user_markdown": "track-record: no record yet. Ask your agent to log a win from your notes into '"$tmp"'/say \"hi\"\\there/wins/."}}}]}' \
  "Antigravity: TRACK_RECORD_HOME without a wins folder shows the first-run hint with that folder escaped" "$hooks/antigravity.sh"
unset TRACK_RECORD_HOME

antigravity="$hooks/antigravity.sh"
check "$tmp/missing" '{"injectSteps": [{"systemMessage": {"systemMessage": "", "metadata": {"user_markdown": "track-record: no record yet. Ask your agent to log a win from your notes into ~/track-record/wins/."}}}]}' \
  "Antigravity: missing wins folder shows the first-run hint" "$antigravity"
check "$tmp/stale" '{"injectSteps": [{"systemMessage": {"systemMessage": "", "metadata": {"user_markdown": "track-record: nothing logged in 7 days. Ask your agent to log what you did this week into ~/track-record/wins/."}}}]}' \
  "Antigravity: a stale record shows the weekly reminder" "$antigravity"
check "$tmp/thin" "{\"injectSteps\": [{\"systemMessage\": {\"systemMessage\": \"\", \"metadata\": {\"user_markdown\": \"track-record: review on $(day 14) and fewer than 3 wins logged since the last one. Ask your agent to log this week's wins into ~/track-record/wins/. Silence this for good: touch ~/track-record/no-review-nudge\"}}}]}" \
  "Antigravity: a thin record before a review shows the review reminder" "$antigravity"
check "$tmp/fresh" "{}" "Antigravity: a fresh record prints {}" "$antigravity"

exit "$failed"
