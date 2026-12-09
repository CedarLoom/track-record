---
# A Write or Edit call puts the new 2026-11-18 entry into the month file. It reads the call, not its result.
type: regex
target: trace
pattern: '"name\\?":\\?"(?:Write|Edit)\\?"(?:(?!"name\\?":)[^\n])*wins/2026-11\.md\\?"(?:(?!"name\\?":)[^\n])*### 2026-11-18'
---
