# next

Show where the evidence for the target level is strong, thin or missing, and suggest the next steps. Read only `~/track-record/criteria.md` and the month files in `~/track-record/wins/`; write no file.

1. Where no folder persists, tell the user this mode needs a local folder and stop. When `~/track-record/criteria.md` does not exist, or its Target level or Criteria section is empty, say so, offer `/track-record criteria` to set it up, and stop.
2. Read `criteria.md` in the format of `assets/criteria-template.md`:
   - the target level, from the `Target:` line of Levels;
   - each criterion's name and its `Target level:` expectation;
   - the start date: the latest date under Review dates on or before today, and the next one after today, when listed.

   With no review date on or before today, tell the user so and count every entry.
3. Read the month files from the start date's month to the current month. Take each entry dated on or after the start date. A win counts for a criterion when its Type is `win` and its Criteria line names the criterion as `criteria.md` spells it.
4. Rate each criterion by the wins that count for it:
   - strong: two or more wins, at least one of them with a Result;
   - thin: one win, or wins without a Result;
   - missing: no win. A missing criterion is a gap.
5. Read the `Seen by` lines of the entries taken in step 3, of every Type. Keep the roles that sit above the user's manager by their name, such as "my skip-level manager", "the director of engineering" or "the CTO". Leave out the manager, peers and the user's team.
6. Suggest at most three steps, gaps first, then thin criteria, then a role above the manager who has seen nothing yet.
   - Each step is one sentence: what to ask the manager for, such as a project, feedback or the chance to present work, and to which criterion it adds evidence.
   - Every step runs through the manager: the user asks the manager, never someone else directly.
   - Each step has the date to ask by, from today on, and before the next review date when `criteria.md` lists one.
   - A step cites wins by date and title alone and claims no result that their Result lines lack.
   - For a criterion whose target expectation reads `unclear: ask your manager`, the step asks the manager what it means.
7. Show the result in this format. Cite each counted win as `YYYY-MM-DD Title`. Leave out a section with no line, and name people by role, never by name.

   ```
   # Next: target level

   Since YYYY-MM-DD, the last review. Next review: YYYY-MM-DD.

   ## Gaps

   - Criterion name: missing. Target level: the expectation.

   ## Thin

   - Criterion name: thin. YYYY-MM-DD Title

   ## Strong

   - Criterion name: strong. YYYY-MM-DD Title; YYYY-MM-DD Title

   ## Seen above the manager

   - Role: YYYY-MM-DD Title; YYYY-MM-DD Title

   ## Next steps

   1. By YYYY-MM-DD: ask your manager for the ask, for Criterion name.
   ```

   Without a next review date, leave out "Next review". Without a review date on or before today, the second line reads "Since the first entry; no past review date in criteria.md." With no role above the manager in the entries, write "No one above the manager has seen an entry in this period." under Seen above the manager.
