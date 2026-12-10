# Evals

One `claude plugin eval` case per mode of `/track-record`. Each mode's case runs one mode on a fixture record and checks the skill's honesty rules that the mode's output can break: no invented result, number or praise, and no person named. The log and digest cases give a person's name and expect their role in its place. The log case also logs a win on the date of a win in the record and expects a new entry beside it. A second log case, `log-check-in`, runs `log` without notes and expects the weekly check-in questions and no entry.

## Run

From the repository root:

```
claude plugin eval . --scaffold --ablation none --judge-model sonnet --no-publish
```

- `--scaffold` runs each case's `seed.sh`, which copies the case's `track-record/` folder to `~/track-record/` in the run's temporary home. Without it, the record is empty, and each case that reads it fails.
- `--ablation none` skips the extra run without the plugin: the cases test the modes, not the model alone.
- `--judge-model sonnet` grades the rubrics with Sonnet: the default judge, Haiku, fails correct drafts too often.
- `--no-publish` keeps the HTML report on your machine.
- `--case <case>` runs the cases whose name matches, such as `log` or `'log*'` for both log cases.

The first run asks you to trust the plugin; `--trust-plugin` answers it in a run without a terminal. Each case runs 3 times, and every run and LLM grader spends model usage on your account. Results go to `evals/results/`, which git ignores.

## Cases

Each mode under Modes in `skills/track-record/SKILL.md` has a folder `evals/<mode>/`, and the check-in has `evals/log-check-in/`:

- `prompt.md`: the user's message, with the run limits in its frontmatter.
- `case.yaml` and `seed.sh`: copy the fixture into place before the run.
- `track-record/`: the fixture record, with month files and, for the modes that read it here, a `criteria.md`.
- `graders/`: `mode.md` checks that Claude read `references/<mode>.md` with the Read tool; the other graders check Claude's last message with a regular expression or a rubric for the judge.

The runs grant no tool that writes files, so no mode saves one: the graders read the drafts Claude shows. The harvest case has no shell to run `gh`, so it checks that harvest stops without inventing pull requests.

A new mode gets its own case folder.
