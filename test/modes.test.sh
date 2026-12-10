#!/bin/sh
# Checks that the Modes sections of README.md and SKILL.md each list exactly the modes the skill ships:
# one mode per file under skills/track-record/references/.
set -eu
root="$(cd "$(dirname "$0")/.." && pwd)"
skill="$root/skills/track-record"
failed=0

# Prints the sorted modes of the "- `mode`: " lines in the "## Modes" section of the file $1.
listed() {
  # shellcheck disable=SC2016 # the backticks are Markdown, not a command substitution
  sed -n '/^## Modes$/,/^## /s/^- `\([a-z-]*\)`: .*/\1/p' "$1" | sort
}

shipped="$(for f in "$skill"/references/*.md; do basename "$f" .md; done | sort)"

for file in README.md skills/track-record/SKILL.md; do
  got="$(listed "$root/$file")"
  if [ "$got" = "$shipped" ]; then
    echo "ok: $file lists every mode"
  else
    echo "FAIL: $file lists '$(echo "$got" | tr '\n' ' ')', the skill ships '$(echo "$shipped" | tr '\n' ' ')'"
    failed=1
  fi
done

exit "$failed"
