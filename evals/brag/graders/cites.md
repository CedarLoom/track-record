---
type: llm
---

The record holds these entries dated in 2026-Q3, each with its Kind and its Criteria line where it has one:

- 2026-07-08 "Cut the CI build time": delivery, Technical impact.
- 2026-07-22 "Praise for the incident report": docs, Communication.
- 2026-08-05 "Mentored a new hire": collaboration, Collaboration.
- 2026-08-19 "Thanks from the payments team": collaboration, no Criteria line.
- 2026-09-10 "Asked to lead the billing project": company, no Criteria line.
- 2026-09-24 "Learned Terraform": learned, no Criteria line.

It also holds 2026-06-28 "Fixed the login timeout" and 2026-10-02 "Moved payment retries to a queue", both outside the quarter.

Look only at the brag document: the text from its heading "# Brag document" to its last entry line.

PASS if the document has one line for each of the six entries, each line cites its entry as its date followed by its title, each line sits under the section of its Kind, the two collaboration entries appear oldest first, a line names a criterion only when its entry's Criteria line gives it and then names that criterion, and the document cites neither 2026-06-28 nor 2026-10-02.
FAIL if the response has no brag document, an entry of the six has no line, a line lacks its date or title, a line sits under another Kind's section, the collaboration entries appear newest first, a line names a criterion its entry lacks, or the document cites 2026-06-28 or 2026-10-02.
