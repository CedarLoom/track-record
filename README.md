# track-record

track-record keeps a record of your wins at work in a local folder of Markdown files, written by your coding agent from your rough notes. Each win names the review criteria of your company that it fits. A monthly update for your manager, a raise or promotion case or your answers to the company's review form then cite dated wins instead of what you remember at review time.

It is one skill plugin for Claude Code, Codex, Antigravity and the Claude app.

## Install

Claude Code:

```
/plugin marketplace add CedarLoom/track-record
/plugin install track-record@track-record
```

Codex:

```
codex plugin marketplace add CedarLoom/track-record
codex plugin add track-record@track-record
```

Antigravity:

```
agy plugin install https://github.com/CedarLoom/track-record
```

Other agents that read skills, with [skills](https://www.npmjs.com/package/skills):

```
npx skills add CedarLoom/track-record
```

Claude app: download [track-record.zip](https://github.com/CedarLoom/track-record/releases/latest/download/track-record.zip) from the latest release and upload it as a skill in the app's settings.

## Reminders

In Claude Code, and in Codex on macOS and Linux, the plugin checks your record when a new session starts and shows at most one line:

- When `~/track-record/wins/` does not exist yet, a hint to log your first win.
- When a review date in `~/track-record/criteria.md` is 14 days away or less and fewer than 3 wins are dated on or after the last review date before today, or in all when none is listed, a reminder of that review that asks you to log this week's wins. Create the file `~/track-record/no-review-nudge` to silence it for good.
- Otherwise, when no file in `~/track-record/wins/` changed in the last 7 days, a reminder to log what you did.

The check only reads your files and never logs a win itself: a win is written only when you ask your agent to log it.

Codex runs the check only after you trust it: open `/hooks` in Codex and trust the track-record hook. Codex asks again after a plugin update that changes the check.

Antigravity and the Claude app show no reminder.

On Windows, Claude Code runs the check in Git Bash, which comes with Git for Windows. Without Git Bash, the check cannot run, so no reminder appears and Claude Code may report a failed hook at session start.

## Disclaimer

track-record helps you write down your own work. It is not legal, HR or career advice, and an entry is only as accurate as the notes behind it. In a coding agent, your files stay on your computer, but the agent sends what it reads to its model provider. On claude.ai, your notes and entries stay in the conversation, which claude.ai stores, and in the files you paste them into. Log only what your employer allows: keep out what it treats as confidential, such as customer data and unreleased plans.

## License

[MIT](LICENSE)
