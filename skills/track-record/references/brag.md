# brag

Collect every entry of a period into one brag document, grouped by Kind, for the user's self-review or to share with the manager.

- Every line cites its entry as `YYYY-MM-DD Title` and says no more than the entry's own lines.
- A praise keeps its Said line word for word. Quote marks stay as the entry has them: a paraphrase gets none added.

1. Take the period from the argument:
   - a month, `YYYY-MM`;
   - a quarter, `YYYY-Qn`: Q1 is January to March, Q2 April to June, Q3 July to September, Q4 October to December;
   - a date range, `YYYY-MM-DD..YYYY-MM-DD`, both days included.

   Without one, take the last 6 months: from the first day of the month five months before the current one to the last day of the current month, as a date range. When the argument matches none of these forms, names a month, quarter or day that does not exist, or gives a range that ends before it starts, say so and ask for the period.
2. Read `assets/win-template.md` and `~/track-record/criteria.md` when it exists. Read the month files in `~/track-record/wins/` that the period covers, and take every entry of every Type dated in the period. Where no folder persists, ask the user to paste those month files. With no entry taken, say so, suggest `/track-record log` and stop.
3. Draft one section per Kind that has an entry, in the order of the Kind list of `assets/win-template.md`. Head each section with its Kind, capitalized, as in `## Delivery`. An entry with another Kind goes to a last section, Other. Each section lists its entries oldest first, one line each:
   - win: `YYYY-MM-DD Title: the Result. My part: the My part.`
   - praise: `YYYY-MM-DD Title: the Said line.`
   - ask: `YYYY-MM-DD Title: Asked: the Asked. Answer: the Answer.`

   Leave out a part the entry lacks, with its label and separator: a win without Result reads `YYYY-MM-DD Title. My part: the My part.`, a win without either reads `YYYY-MM-DD Title.`, and an ask without Answer ends after the Asked. With `criteria.md`, end the line with the entry's criterion names that `criteria.md` lists, as `(Criterion name, Criterion name)`. Without it, a line names no criterion. Name people by role, never by name: replace a name with the role the entry gives, else with "a colleague".
4. Show the draft in this format, with the period as given or as the date range of the default:

   ```
   # Brag document: period

   Entries from YYYY-MM-DD to YYYY-MM-DD.

   ## Delivery

   - YYYY-MM-DD Title: the Result. My part: the My part. (Criterion name)

   ## Collaboration

   - YYYY-MM-DD Title: the Said line.
   ```

5. Save after the user's yes to `~/track-record/brag/<period>.md`, and create the folder when missing. When the file exists, show it and replace it only after the user confirms. Where no folder persists, return the document in a code block named `brag/<period>.md` instead. Leave the entries in `wins/` as they are.
