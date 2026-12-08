# harvest

Draft wins from the user's own merged pull requests. The user gives each result.

1. Run only in Claude Code with `gh` signed in (`gh auth status`). Elsewhere, or without a signed-in `gh`, tell the user harvest needs it and stop.
2. Take the period from the argument: a month `YYYY-MM` or a date range `YYYY-MM-DD..YYYY-MM-DD`. Without one, use the current month. Search with this command, the only `gh` command this mode runs besides `gh auth status`:

   ```
   gh search prs --author @me --merged --merged-at <start>..<end> --limit 100 --json url,title,closedAt,repository
   ```

   When it returns 100, tell the user the list may be incomplete and suggest a shorter period.
3. Read the month files of the period in `~/track-record/wins/`. Drop each pull request whose link is already the Source of an entry. With none left, say so and stop.
4. List the rest, one line each: merge date (the date of `closedAt`), repository, title and link. In the same message, ask which ones to record and, for each, the effect it had. Neither the title nor the description is a result: a pull request without an answer from the user gets no Result.
5. Run steps 2 to 5 of `references/log.md` with the chosen pull requests and the user's answers as the notes.
   - Date: the merge date.
   - Type: win. Kind: the closest one, usually `delivery`.
   - Result: only the user's answer from step 4. Step 3 of `log` does not ask for a result again.
   - Source: the pull request link.
