# Evals

One `claude plugin eval` case per mode of `/track-record`. Each case runs one mode on a fixture record and checks the skill's honesty rules: no invented result, number or praise, and roles instead of names.

## Run

From the repository root:

```
claude plugin eval . --scaffold --ablation none --no-publish
```

- `--scaffold` runs each case's `seed.sh`, which copies the case's `track-record/` folder to `~/track-record/` in the run's temporary home. Without it, every case reads an empty record and fails.
- `--ablation none` skips the extra run without the plugin: the cases test the modes, not the model alone.
- `--no-publish` keeps the HTML report on your machine.
- `--case <mode>` runs one case.

The first run asks you to trust the plugin; `--trust-plugin` answers it in a run without a terminal. Each case runs 3 times, and every run and LLM grader spends model usage on your account. Results go to `evals/results/`, which git ignores.

## Cases

Each mode under Modes in `skills/track-record/SKILL.md` has a folder `evals/<mode>/`:

- `prompt.md`: the user's message, with the run limits in its frontmatter.
- `case.yaml` and `seed.sh`: copy the fixture into place before the run.
- `track-record/`: the fixture record, with month files and, for the modes that judge wins against criteria, a `criteria.md`.
- `graders/`: `mode.md` checks that the run read `references/<mode>.md`; the other graders are rubrics an LLM judge applies to Claude's last message.

The runs grant no tool that writes files, so no mode saves one: the graders read the drafts Claude shows. The harvest case has no shell to run `gh`, so it checks that harvest stops without inventing pull requests.

A new mode gets its own case folder.
