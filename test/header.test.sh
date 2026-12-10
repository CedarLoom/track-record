#!/bin/sh
# Checks that the header of SKILL.md has the strict form that every skill importer accepts: the top-level keys
# name, description and metadata only, and one description line in double quotes without < or >.
set -eu
root="$(cd "$(dirname "$0")/.." && pwd)"
file="$root/skills/track-record/SKILL.md"
failed=0

# Prints the lines between the opening and the closing --- of the header.
header() {
  sed -n '1{/^---$/!q;d;};/^---$/q;p' "$file"
}

keys="$(header | sed -n 's/^\([^ #][^:]*\):.*/\1/p' | sort | tr '\n' ' ')"
case "$keys" in
  "description name " | "description metadata name ")
    echo "ok: the header has the top-level keys name, description and metadata only" ;;
  *)
    echo "FAIL: the header has the top-level keys '$keys', allowed are name, description and metadata"
    failed=1 ;;
esac

if header | grep -Eq '^description: "[^"<>]+"$'; then
  echo "ok: the description is one quoted line without < or >"
else
  echo "FAIL: the description is not one line in double quotes without < or >: $(header | grep '^description:' || true)"
  failed=1
fi

exit "$failed"
