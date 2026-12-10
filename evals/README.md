# Evals

One `claude plugin eval` case per mode of `/track-record`, plus three more cases of the log mode. Each mode's case runs one mode on a fixture record and checks the skill's honesty rules that the mode's output can break: no invented result, number or praise, and no person named. The log and digest cases give a person's name and expect their role in its place. The log case also logs a win on the date of a win in the record and expects a new entry beside it. The `log-check-in` case runs `log` without notes and expects the weekly check-in questions and no entry. The `log-vault` case reads a second-brain vault since a start date older than 7 days: it expects the wins from that date on as candidates, an edited line as an update that waits for the user's yes, and no candidate for a line the record already holds.

The log-keeps case writes files: it logs a win into a month file of three entries and checks that every existing entry stays as it was.

## Run

From the repository root, the cases tagged `read`:

```
claude plugin eval . --tag read --scaffold --ablation none --judge-model sonnet --no-publish
```

The cases tagged `write`, now log-keeps alone, need the Write and Edit tools. `--allow-tools` grants them to every case of a run, so these cases run on their own:

```
claude plugin eval . --tag write --allow-tools Write Edit --scaffold --ablation none --judge-model sonnet --no-publish
```

- `--scaffold` runs each case's `seed.sh`, which copies the case's `track-record/` folder to `~/track-record/` in the run's temporary home. Without it, the record is empty, and each case that reads it fails.
- `--ablation none` skips the extra run without the plugin: the cases test the modes, not the model alone.
- `--judge-model sonnet` grades the rubrics with Sonnet: the default judge, Haiku, fails correct drafts too often.
- `--no-publish` keeps the HTML report on your machine.
- `--case <case>` runs the cases whose name matches, such as `log` or `'log*'` for the log cases. Run log-keeps with the write command.

The first run asks you to trust the plugin; `--trust-plugin` answers it in a run without a terminal. Each case runs 3 times, and every run and LLM grader spends model usage on your account. Results go to `evals/results/`, which git ignores.

## CI

The workflow `.github/workflows/evals.yml` runs both commands with `--trust-plugin` on manual dispatch and on each update of the release pull request of release-please, not on other pull requests. release-please updates its pull request after each merge to main that adds a changelog entry (`feat`, `fix`, `perf`, `revert` or a breaking change), so each of those merges starts a run. Other merges start none: when one changed `skills/` after the last update, dispatch the workflow on main before you merge the release pull request.

- Runs: one per case (`--runs 1`).
- Threshold: 1. The job fails when any grader of a case fails.
- Cost ceiling: 2 USD for the read and the write cases together, as Claude Code estimates it at list price. The write cases get what the read cases left. Claude Code checks the ceiling before each case starts, so a run can pass it by the one case in flight. The job summary shows the cost of each command and their total; a command that is cancelled or times out writes no result, and its spend is missing there.
- Models: `claude-sonnet-5-5` runs the cases and grades the rubrics.
- Results: the JSON result of each command, kept as the run's artifact `eval-results`.
- API key: the repository secret `ANTHROPIC_API_KEY`. The job skips pull requests from forks.

## Cases

Each mode under Modes in `skills/track-record/SKILL.md` has a folder `evals/<mode>/`, and the other log cases have `evals/log-check-in/`, `evals/log-keeps/` and `evals/log-vault/`:

- `prompt.md`: the user's message, with the run limits and the case's tag in its frontmatter.
- `case.yaml` and `seed.sh`: copy the fixture into place before the run.
- `track-record/`: the fixture record, with month files and, for the modes that read it here, a `criteria.md`. The log-vault case also has a `vault/`, which its `seed.sh` names in the second-brain config.
- `graders/`: `mode.md` checks that Claude read `references/<mode>.md` with the Read tool; the other graders check Claude's last message with a regular expression or a rubric for the judge.

The run of the `read` cases grants no tool that writes files, so no mode saves one: the graders read the drafts Claude shows. The harvest case has no shell to run `gh`, so it checks that harvest stops without inventing pull requests.

A file grader reads only the run's workspace, and the record lies in the run's home. So the graders of the log-keeps case read the Write and Edit calls: `logged.md` checks that one of them puts the new entry into the month file, `write-keeps.md` that each Write of the month file holds every seeded entry unchanged, and `edit-keeps.md` that each Edit of it only inserts the new entry between two entries, at the start or at the end. `logged.md` reads the call, not its result.

A new mode gets its own case folder.
