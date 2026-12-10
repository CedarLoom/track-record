---
description: A new win goes into a month file of three entries, and every existing entry stays as it was.
tags: [write]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Write, Edit]
disallowed_tools: [Agent]
---

/track-record log On 2026-11-18 I fixed the memory leak in the image resizer: I found the unclosed file handles in the upload worker and closed them. The worker has run for a week without a restart since. My manager saw it in the incident review. Skip the criteria setup.
