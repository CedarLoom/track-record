---
# Each Edit of the month file only inserts the new 2026-11-18 entry between two entries, at its start or at its end, without replace_all.
# Strict: an Edit that fixes the new entry afterwards also fails the case.
type: tool_used
tool: Edit
input_match: '^(?=[\s\S]*wins/2026-11\.md")(?!(?![\s\S]*"replace_all"\s*:\s*true)[\s\S]*"old_string"\s*:\s*"((?:(?:[^"\\]|\\.)*?Source: notes(?:\\n)*)?)((?:(?:\\n)*### (?:[^"\\]|\\.)*)?)"\s*,\s*"new_string"\s*:\s*"\1(?:\\n)*### 2026-11-18(?:[^"\\]|\\.)*\2")'
min: 0
max: 0
---
