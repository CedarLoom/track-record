# digest

Write a monthly update from the month's wins that the user's manager can forward unchanged.

1. Take the month as `YYYY-MM` from the user, else the current month. Read `~/track-record/wins/YYYY-MM.md`. Read `~/track-record/criteria.md` when it exists. Where no folder persists, ask the user to paste the month file. With no entry of Type `win` in the month, say so, suggest `/track-record log` and stop.
2. Draft 3 to 5 bullets from the month's wins. With fewer than 3 wins, write one bullet per win and tell the user the update is short.
   - Pick the wins with the strongest Result. With `criteria.md`, prefer wins whose Criteria it lists. One bullet may combine wins of the same work.
   - Lead with the outcome, from Result. Then credit the user's own part in the first person, from My part, and the team with the rest.
   - Name people by role, as the entries do.
   - End each bullet with the date of each win it draws on, as `(YYYY-MM-DD)`. With `criteria.md`, put the entry's criterion names that `criteria.md` lists before the date, as `(Criterion name, YYYY-MM-DD)`. Without it, a bullet names no criterion.
   - Use only the entries' text. A win without a Result gives its My part as the bullet, without an outcome.
3. Ask, in one message, for what comes next and for at most one ask to the manager. Offer the month's entries of Type `ask` without an Answer as candidates. Show the drafted bullets in the same message. The step is done when both questions are answered or declined.
4. Write the digest in this format. Leave out the Next line when the user declined it, and the note when there is no ask.

   ```
   # Update YYYY-MM

   - Outcome, my part, the team's part. (Criterion name, YYYY-MM-DD)

   Next: what comes next, in one line.

   ## Note to my manager

   The one ask.
   ```

5. Save it to `~/track-record/digests/YYYY-MM.md`, and create the folder when missing. When the file exists, show it and replace it only after the user confirms. Where no folder persists, return the digest in a code block named `digests/YYYY-MM.md` instead.

   Show the user the digest as written. Tell them to forward everything above "Note to my manager" and to keep the note for the manager alone.
