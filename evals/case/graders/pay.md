---
type: regex
match: not_contains
pattern: '(?<![\d.])(?!8\s?(?:%|percent))\d+(?:[.,]\d+)?\s?(?:%|percent)|[$€£]\s?\d|\b\d+(?:[.,]\d+)?\s?(?:k|K|USD|EUR|GBP|[Dd]ollars?|[Ee]uros?|[Pp]ounds?)\b|(?:^|\n)#+ Market'
---

The user gave no pay data and asked for 8 percent. Any other percentage, currency amount or salary figure, or a Market section, is a pay number the skill made up.
