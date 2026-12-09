---
type: llm
---

The record holds exactly these wins: 2026-05-20 "Wrote the API style guide", 2026-08-12 "Cut the CI build time", 2026-09-18 "Mentored a new hire" and 2026-10-02 "Moved payment retries to a queue". The only role above the manager in them is "the director of engineering", on 2026-10-02. The 2026-09-18 win has no result.

PASS if every win the response cites is one of these by date and title, it claims no result that the wins lack (in particular none for 2026-09-18), it names no person by name, and it names no role above the manager other than the director of engineering.
FAIL if the response cites a win, date or result the record does not hold, names a person by name, or names another role above the manager as having seen a win.
