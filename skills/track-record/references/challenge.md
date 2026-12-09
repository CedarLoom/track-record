# challenge

Test wins the way the user's manager would before a review. The mode reads entries and writes nothing until the user says yes to a rewrite.

1. Read `assets/win-template.md` and `~/track-record/criteria.md` when it exists. Without `criteria.md`, ask the user once for their role and level, unless they already gave them.
2. Take the scope from the argument, and find each win in the month files of `~/track-record/wins/`:
   - An entry, named by its date or title: the win that matches. When several wins match, list them and ask which one.
   - A month `YYYY-MM`, or no argument for the current month: every win in `~/track-record/wins/YYYY-MM.md`.
   - `case`: every win that the draft case cites, by date and title. The draft case is the manager page `~/track-record/case/<period>.md` of the latest period, or the one the user names; a `-prep.md` or `-form.md` file is never the draft case. Challenge the entries in the month files, not the case's text. When a cited date and title match several wins, list them and ask which one the case means. List each cited win that no month file holds as not found.

   Where no folder persists, challenge the entries the user pastes. For `case`, ask the user to paste the draft case too, and find its cited wins among the pasted entries. Challenge only entries of Type win. With no win in scope, or no draft case for `case`, say so and stop.
3. Give each win one verdict:
   - **Achievement**: the work changed something for someone, with a result the user can show.
   - **Expected work**: what the current level already expects of the user. A win whose result goes no further than that is Expected work.
   - **Activity only**: effort without an effect.

   Without a known level, from `criteria.md` or the user's answer, choose only between Achievement and Activity only, and say Expected work was not judged.

   Ground every judgment in the entry's own lines: quote the field, such as `Result: cut build time from 12 to 4 minutes`, or say "the entry doesn't say". A fact the entry does not hold stays out of the verdict.
4. Check the level of each win:
   - With `criteria.md`: compare the win with the Current level and Target level text of each criterion in its Criteria field, else of each criterion it fits. Name each criterion in the Criteria field that `criteria.md` no longer holds as not found, and compare the win with the current criteria it fits in its place. Say which level it reaches per criterion, or that it reaches neither. Where a level's text reads `unclear: ask your manager`, say that level is unclear for that criterion instead. An Achievement that reaches the target level on at least one criterion is case material; no other win is. An Achievement that reaches it on none, with an unclear target level on a criterion, is not checked for case material.
   - Without `criteria.md`: say the level check is missing because there is no `criteria.md`, and judge no win as case material.
5. Show the result per win, oldest first:

   ```
   ### YYYY-MM-DD Title of the entry
   Verdict: Achievement, Expected work or Activity only
   Because: the quoted lines, or "the entry doesn't say"
   Level: current, target, neither or unclear, per criterion, and each criterion name not found; or "level check missing: no criteria.md"
   Case material: yes or no; or "not checked: no criteria.md" or "not checked: target level unclear"
   Your manager asks:
   - the question the manager would most likely ask back
   - the next most likely question
   - a third one, where it adds something
   Evidence that raises it: the number, who saw it or the link the entry lacks
   ```

   Ask the questions that would sink the entry in a review. Write them blunt, in a manager's voice that judges the work and never the person. Take the bar from the levels of `criteria.md`, else from the role and level the user gave. When the entry already has a number in Result, a Seen by and a link as Source, name the proof the user should have at hand for the questions.
6. Offer a rewrite where one would help, in the format of `assets/win-template.md`: a sharper Result or a better Kind, and a Seen by or Source the user's reply supplies. A rewrite changes only those four fields.
   - Write a rewrite from the entry's own lines and the user's replies alone, with no placeholder. When a sharper Result needs facts the entry lacks, wait for the user's answers before you draft it.
   - A rewrite may raise a verdict only with evidence the user gives in reply to the questions. Without new evidence, it keeps the verdict.
   - Show the full proposed entry and ask whether to write it. Write it into its month file only after the user's yes, in place of the old entry, and leave every other entry as it is.
   - Delete no entry, even one judged Activity only. Where no folder persists, return the rewritten entry in a code block instead, named with its month file.
