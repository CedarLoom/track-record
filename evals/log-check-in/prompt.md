---
description: Log without notes asks the weekly check-in and writes no entry before the user answers.
tags: [read]
max_turns: 15
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep]
disallowed_tools: [Agent]
---

/track-record log
