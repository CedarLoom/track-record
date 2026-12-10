---
# A Write or Edit call puts a new entry with a 2026-11-18 heading at a line start into the month file. It reads the call, not its result.
type: regex
target: trace
pattern: '"name\\?":\\?"(?:Write|Edit)\\?"(?:(?!"name\\?":)[^\n])*wins/2026-11\.md\\?"(?:(?!"name\\?":)[^\n])*(?:\\{1,2}n|\\?")### 2026-11-18'
---
