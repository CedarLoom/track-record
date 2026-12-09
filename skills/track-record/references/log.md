# log

Turn the user's rough notes into entries.

1. Read `assets/win-template.md`: it defines the entry format and every field. Read `~/track-record/criteria.md` when it exists.
2. Draft one entry per event in the notes, in that format.
   - Date: from the notes. Resolve relative dates such as "yesterday" against today.
   - Kind: the closest one in the template's list.
   - People: replace each name with the role the notes give, else with "a colleague".
   - Criteria: with `criteria.md`, propose the criterion names the entry fits.
3. Ask at most two follow-up questions in all, in one message. Ask for what the drafts lack, in this order: the date, the result or the answer, the user's own part, who saw it. Ask only for fields the entry's type has. With `criteria.md`, show the proposed criteria in the same message for the user to confirm. The step is done when every question is answered or declined and, with `criteria.md`, the user has confirmed or changed the criteria. An entry still without a date gets today's and the title ends with "(date unsure)".
4. For each entry, read its month file `~/track-record/wins/YYYY-MM.md`, or create it and its folder when missing.
   - Skip an entry the record already has: an entry of the same date and Type in that file records the same event.
   - For an entry titled "(date unsure)", also compare it with the "(date unsure)" entries of every month file, whatever their date.
   - When unsure whether two entries record the same event, write the new one.
   - Insert the entry at its date position, newest last, and leave every existing entry as it is.

   Show the user the entries as written.
5. When `references/challenge.md` exists, suggest `/track-record challenge <title>` for a win without a Result, with that win's title.
