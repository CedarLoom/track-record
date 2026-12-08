# digest

Write a monthly update from the month's wins that the user's manager can forward unchanged.

1. Take the month as `YYYY-MM` from the user, else the current month. Read `~/track-record/wins/YYYY-MM.md`. Read `~/track-record/criteria.md` when it exists. Where no folder persists, ask the user to paste the month file. When the month file is missing or has no entry of Type `win`, say so, suggest `/track-record log` and stop.
2. Draft 3 to 5 bullets from the month's wins. With fewer than 3 wins, write one bullet per win and tell the user the update is short.
   - Pick the wins with the strongest Result. With `criteria.md`, prefer wins whose Criteria it lists. One bullet may combine wins of the same work, but not below 3 bullets while the month has 3 or more wins.
   - Lead with the outcome, from Result. Then credit the user's own part in the first person, from My part. Name the team only where the entry does.
   - Use only the entries' text. A win without My part gets no first-person credit. A win without a Result gives its My part as the bullet, without an outcome. A win without either gives its title.
   - End each bullet with the date of each win it draws on, as `(YYYY-MM-DD)`. For a win titled "(date unsure)", write `(YYYY-MM-DD, date unsure)`. With `criteria.md`, put the entry's criterion names that `criteria.md` lists before the date, as `(Criterion name, YYYY-MM-DD)`. Without it, a bullet names no criterion.
3. Ask, in one message, what comes next and for at most one ask to the manager. Offer the month's entries of Type `ask` without an Answer as candidates. Show the drafted bullets in the same message. The step is done when the user has named what comes next and answered or declined the ask.
4. Write the digest in this format. Leave out the note when there is no ask. In every line, name people by role, never by name: replace a name with the role the user gives, else with "a colleague".

   ```
   # Update YYYY-MM

   - Outcome, my part. (Criterion name, YYYY-MM-DD)

   Next: what comes next, in one line.

   ## Note to my manager

   The one ask.
   ```

5. Save it to `~/track-record/digests/YYYY-MM.md`, and create the folder when missing. When the file exists, show the existing file and replace it only after the user confirms. Where no folder persists, return the digest in a code block named `digests/YYYY-MM.md` instead.

   Show the user the digest as written. With a note, tell them their manager can forward everything above "Note to my manager" unchanged, and that the note is for the manager alone. Without one, tell them their manager can forward the whole digest unchanged.
