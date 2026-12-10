#!/bin/sh
# Antigravity SessionStart hook: shows the reminder of nudge.sh inline to the user as user_markdown and sends
# the model nothing. Antigravity expects a JSON object on stdout, so no reminder prints {}.
msg=$(sh "$(dirname "$0")/nudge.sh" | sed -n 's/^{"systemMessage": \(.*\)}$/\1/p')
if [ -n "$msg" ]; then
  printf '{"injectSteps": [{"systemMessage": {"systemMessage": "", "metadata": {"user_markdown": %s}}}]}\n' "$msg"
else
  echo '{}'
fi
