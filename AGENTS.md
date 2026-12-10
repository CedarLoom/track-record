# AGENTS.md

## Commands

- The dev container in `.devcontainer/` holds the tools of these commands. Start it with `devcontainer up --docker-path podman --workspace-folder .`, then run a command with `devcontainer exec --docker-path podman --workspace-folder . sh -c '<command>'`. Git runs on the host.
- `actionlint && zizmor .github`: the changed-files check, the lint and audit of the workflows and the Dependabot config. CI runs both in `.github/workflows/checks.yml`.
- `sh test/nudge.test.sh`: the test of the reminder hook `hooks/nudge.sh`. CI runs it in `.github/workflows/checks.yml`.
- `sh test/modes.test.sh`: the modes test, which checks that `README.md` and `SKILL.md` list every mode under `skills/track-record/references/`. CI runs it in `.github/workflows/checks.yml`.
- `sh test/header.test.sh`: the skill header test, which checks that the header of `SKILL.md` has the strict form every skill importer accepts. CI runs it in `.github/workflows/checks.yml`.
- Before every push, after your last edit: run the changed-files check that Commands names, the reminder hook test when `hooks/` or `test/` changed, the modes test when `README.md`, `skills/` or `test/` changed, and the skill header test when `skills/` or `test/` changed. Never use `--no-verify`.
- Don't poll CI: wait with `gh pr checks --watch --interval 30`.

## Repo rules

- Every action and reusable workflow is pinned to a full commit SHA with its version comment; each job gets the least `permissions` it needs.
- No em dashes or emojis in tracked text.

## Tests

- Add a test only when it fails with the change reverted, hardcodes its expected values and runs at the layer that owns the behavior.

## Every change considers

- Clean slate: a change that replaces something removes the old form with every reference to it. No shims, fallbacks to old paths or formats, or commented-out code.

## Pointers

- [README](README.md): what track-record does.
- Commit subjects and pull request titles: [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/). Pull requests are squash-merged with their title as the commit message.
