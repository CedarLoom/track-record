# harvest

Draft wins from the user's own merged pull requests. The user gives each result.

1. Run only in Claude Code with `gh` signed in (`gh auth status`). Elsewhere, or without a signed-in `gh`, tell the user harvest needs it and stop.
2. Take the period from the argument: a month `YYYY-MM` or a date range `YYYY-MM-DD..YYYY-MM-DD`. Without one, use the current month. A month runs from its first to its last day, both included. Search with this command, `<start>` and `<end>` as `YYYY-MM-DD`. Besides `gh auth status`, it is the only `gh` command this mode runs:

   ```
   gh search prs --author @me --merged --merged-at <start>..<end> --limit 100 --json url,title,closedAt,repository
   ```

   When it returns 100, tell the user the list may be incomplete and suggest a shorter period.
3. Read the existing month files of the period in `~/track-record/wins/`. Drop each pull request whose link is already the Source of an entry. With none left, say so and stop.
4. List the rest, one line each: merge date (the local date of `closedAt`), repository, title and link. In the same message, ask which ones to record and, for each, the effect it had. Neither the title nor the description is a result: a pull request without an answer from the user gets no Result.
5. Run step 1 and steps 3 to 6 of `references/log.md` with the chosen pull requests and the user's answers as the notes.
   - Date: the merge date.
   - Type: win. Kind: the closest one, usually `delivery`.
   - Result: only the user's answer from step 4. Step 4 of `log` does not ask for a result again.
   - Source: the pull request link.
   - Duplicate check of step 5 of `log`: an entry whose Source is another link records another event. Compare by date and Type only with entries whose Source is `notes`.
