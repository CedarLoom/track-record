# track-record

track-record keeps a record of your wins at work in a local folder of Markdown files, written by your coding agent from your rough notes. Each win names the review criteria of your company that it fits. A monthly update for your manager, a raise or promotion case or your answers to the company's review form then cite dated wins instead of what you remember at review time.

It is one skill: a plugin for Claude Code, Codex and Antigravity, an upload for the Claude app and a plain skill folder for other agents.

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

Copilot CLI, Goose, OpenCode, Hermes Agent and other agents without a plugin system read skills from `~/.agents/skills`. Copy the skill folder there, and run the same lines again to update it:

```
src="$(mktemp -d)" &&
git clone --depth 1 https://github.com/CedarLoom/track-record "$src" &&
mkdir -p ~/.agents/skills &&
rm -rf ~/.agents/skills/track-record &&
cp -R "$src/skills/track-record" ~/.agents/skills/
```

Hermes Agent reads that folder once you list it in `~/.hermes/config.yaml`:

```
skills:
  external_dirs:
    - ~/.agents/skills
```

Or install it with [skills](https://www.npmjs.com/package/skills):

```
npx skills add CedarLoom/track-record
```

Claude app: download [track-record.zip](https://github.com/CedarLoom/track-record/releases/latest/download/track-record.zip) from the latest release and upload it as a skill in the app's settings.

## Modes

Run `/track-record <mode>`:

- `log`: turn rough notes into entries, with candidate wins from a second-brain vault of the last 7 days, or since a date you give, as in `/track-record log since 2026-10-01`. A vault win whose kind, effect, seen or criterion you changed after logging it comes back as an update of its entry. Use it after something went well, or once a week.
- `digest`: write a monthly update for your manager from the month's wins. Use it at month end.
- `harvest`: draft wins from your merged pull requests. Use it to catch up on work you did not log. Claude Code only.
- `challenge`: test wins the way a manager would, for one entry, a month or `case`. Use it before a review or before you share a case.
- `criteria`: fill `criteria.md` with your company's review criteria, from a second-brain vault or your documents. Use it once at the start, and again when the criteria change.
- `case`: build a raise or promotion case for your manager, with a private prep file, or answers to the company's review form. Use it before a review or a pay talk.
- `next`: rate the evidence for each criterion of your target level as strong, thin or missing, and suggest the next steps. Use it to plan your work toward the next level.
- `brag`: collect every entry of a month, a quarter such as `2026-Q3` or a date range, else the last 6 months, into a brag document for your self-review or your manager.

Without a mode, `/track-record` runs `log` when you give it notes, and otherwise lists the modes and asks which one to run.

## Quick start

A first week:

1. Monday, after something went well, log it from your notes: `/track-record log fixed the flaky deploy, releases no longer need a rerun`. The first run shows the disclaimer below and creates `~/track-record/`. It also offers to set up your review criteria once.
2. Tuesday, set up the criteria from your company's review framework: `/track-record criteria`, then give it the document. Later entries name the criteria they fit.
3. Through the week, run `/track-record log` with each win, or once on Friday with the week's notes.
4. At month end, write the update for your manager: `/track-record digest`.

## Reminders

In Claude Code, and in Codex and Antigravity on macOS and Linux, the plugin checks your record when a new session starts and shows at most one line:

- When `~/track-record/wins/` does not exist yet, a hint to log your first win.
- When a review date in `~/track-record/criteria.md` is 14 days away or less and fewer than 3 wins are dated on or after the last review date before today, or in all when none is listed, a reminder of that review that asks you to log this week's wins. Create the file `~/track-record/no-review-nudge` to silence it for good.
- Otherwise, when no file in `~/track-record/wins/` changed in the last 7 days, a reminder to log what you did.

When you set `TRACK_RECORD_HOME`, as [Your data](#your-data) shows, the check reads that folder in place of `~/track-record/`.

The check only reads your files and never logs a win itself: a win is written only when you ask your agent to log it.

Codex runs the check only after you trust it: open `/hooks` in Codex and trust the track-record hook. Codex asks again after a plugin update that changes the check.

The Claude app and agents without a plugin system show no reminder.

On Windows, Claude Code runs the check in Git Bash, which comes with Git for Windows. Without Git Bash, Claude Code runs it in PowerShell, where the check skips itself: no reminder appears and no hook error.

## Your data

Your record is plain Markdown in `~/track-record/` in your home folder, outside any repository, unless you move it as below:

- `wins/YYYY-MM.md`: the entries of one month.
- `digests/YYYY-MM.md`: the update of one month.
- `case/`: your raise or promotion cases, prep files and review form answers.
- `brag/`: your brag documents, one per period.
- `criteria.md`: your company's review criteria.

The plugin keeps no other copy, so this folder is your only record. Deleting it deletes your record. In the Claude app, no folder persists: each entry comes back in a code block for you to paste into your own file.

To keep the record in another folder, such as one that your backup or sync tool covers, move it there and set the environment variable `TRACK_RECORD_HOME` to that folder's full path. The skill and the reminder check then use it in place of `~/track-record/`. On macOS or Linux, run both lines once, add the second to your shell profile, and restart any running agent:

```
mv ~/track-record ~/Sync/track-record
export TRACK_RECORD_HOME="$HOME/Sync/track-record"
```

Replace `~/Sync` with that folder. An agent started outside your shell, such as a desktop app, may not see the variable. For it, link the folder back instead: `ln -s ~/Sync/track-record ~/track-record`. The plugin and the reminder check follow the link.

## Disclaimer

track-record helps you write down your own work. It is not legal, HR or career advice, and an entry is only as accurate as the notes behind it. In a coding agent, your files stay on your computer, but the agent sends what it reads to its model provider. On claude.ai, your notes and entries stay in the conversation, which claude.ai stores, and in the files you paste them into. Log only what your employer allows: keep out what it treats as confidential, such as customer data and unreleased plans.

## License

[MIT](LICENSE)
