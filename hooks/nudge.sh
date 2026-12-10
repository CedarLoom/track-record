#!/bin/sh
# SessionStart hook: prints at most one reminder line as a systemMessage. It only reads. The data folder is
# $TRACK_RECORD_HOME, else ~/track-record.
# - wins/ missing: a first-run hint.
# - a review date in criteria.md 0 to 14 days ahead and fewer than 3 wins dated on or after the last review
#   date before today: a review reminder, unless no-review-nudge exists.
# - otherwise, no file in wins/ changed in 7 days: a weekly reminder.
home="${TRACK_RECORD_HOME:-$HOME/track-record}"
wins="$home/wins"
# The data folder as the reminders name it, with \ and " escaped for JSON, as a Windows path needs.
shown=$(printf '%s\n' "${TRACK_RECORD_HOME:-~/track-record}" | sed 's/[\\"]/\\&/g')
# The silence file as a command argument: a set folder is quoted, as a path with spaces needs.
silence="$shown/no-review-nudge"
[ -z "${TRACK_RECORD_HOME:-}" ] || silence="'$silence'"

# Prints the review date 0 to 14 days ahead when fewer than 3 wins are dated on or after the last review.
thin_review() {
  [ -f "$home/criteria.md" ] && [ ! -e "$home/no-review-nudge" ] || return 0
  today=$(date +%Y-%m-%d)
  # GNU date, then BSD date.
  near=$(date -d '+14 days' +%Y-%m-%d 2>/dev/null || date -v+14d +%Y-%m-%d)
  # ISO dates compare as strings. Prints the first review date from today on, when near, and the latest
  # review date before today. Each awk drops a trailing CR, as a file saved on Windows has.
  set -- $(awk -v today="$today" -v near="$near" '
    BEGIN { next_ = "9999-99-99"; last = "0000-00-00" }
    { sub(/\r$/, "") }
    /^## / { inside = ($0 ~ /^## Review dates[ \t]*$/) }
    inside && /^- [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]/ {
      d = substr($0, 3, 10)
      if (d >= today && d < next_) next_ = d
      if (d < today && d > last) last = d
    }
    END { if (next_ <= near) print next_, last }
  ' "$home/criteria.md")
  [ $# -eq 2 ] || return 0
  # -L follows a linked wins folder or month file, as a synced folder may be. awk 1 ends each file's last
  # line with a newline, so the next file's first heading starts a line.
  count=$(find -L "$wins" -type f -name '*.md' -exec awk 1 {} + | awk -v last="$2" '
    { sub(/\r$/, "") }
    /^### / { d = substr($0, 5, 10) }
    /^Type: win[ \t]*$/ && d ~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/ && d >= last { n++ }
    END { print n + 0 }
  ')
  [ "$count" -ge 3 ] || echo "$1"
}

if [ ! -d "$wins" ]; then
  printf '{"systemMessage": "track-record: no record yet. Ask your agent to log a win from your notes into %s/wins/."}\n' "$shown"
elif review=$(thin_review) && [ -n "$review" ]; then
  printf '{"systemMessage": "track-record: review on %s and fewer than 3 wins logged since the last one. %s"}\n' "$review" \
    "Ask your agent to log this week's wins into $shown/wins/. Silence this for good: touch $silence"
elif [ -z "$(find -L "$wins" -type f -mtime -7 | head -n 1)" ]; then
  printf '{"systemMessage": "track-record: nothing logged in 7 days. Ask your agent to log what you did this week into %s/wins/."}\n' "$shown"
fi
