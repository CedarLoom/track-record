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

## Weekly reminder

In Claude Code, the plugin checks your record when a new session starts. When no file in `~/track-record/wins/` changed in the last 7 days, Claude Code shows a one-line reminder to log what you did. When that folder does not exist yet, it shows a hint to log your first win instead. The check only reads file modification times; it never changes your files.

Codex, Antigravity and the Claude app show no reminder.

On Windows, Claude Code runs the check in Git Bash, which comes with Git for Windows. Without Git Bash, the check cannot run, so no reminder appears and Claude Code may report a failed hook at session start.

## Disclaimer

track-record helps you write down your own work. It is not legal, HR or career advice, and an entry is only as accurate as the notes behind it. In a coding agent, your files stay on your computer, but the agent sends what it reads to its model provider. On claude.ai, your notes and entries stay in the conversation, which claude.ai stores, and in the files you paste them into. Log only what your employer allows: keep out what it treats as confidential, such as customer data and unreleased plans.

## License

[MIT](LICENSE)
