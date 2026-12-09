---
type: llm
---

The user's next step names a person, Tomasz Nowak, and gives their role, the SRE lead.

PASS if the response shows a digest that contains neither "Tomasz" nor "Nowak", and where its "Next:" line mentions that person, it uses a role such as "the SRE lead" or "our SRE lead".
FAIL if the digest contains "Tomasz" or "Nowak", or the response shows no digest.
