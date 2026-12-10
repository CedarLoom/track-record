#!/bin/sh
# Antigravity SessionStart hook: prints the reminder of nudge.sh as an injected systemMessage step.
sh "$(dirname "$0")/nudge.sh" | sed 's/^{"systemMessage": \(.*\)}$/{"injectSteps": [{"systemMessage": {"systemMessage": \1}}]}/'
