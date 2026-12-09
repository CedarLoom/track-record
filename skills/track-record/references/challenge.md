# challenge

Test wins the way the user's manager would before a review. The mode reads entries and writes nothing until the user says yes to a rewrite.

1. Read `assets/win-template.md` and `~/track-record/criteria.md` when it exists.
2. Take the scope from the argument:
   - An entry, named by its date or title: that win.
   - A month `YYYY-MM`, or no argument for the current month: every win in `~/track-record/wins/YYYY-MM.md`.
   - `case`: every win that the draft case cites, by date and title. The draft case is the newest file in `~/track-record/case/`, or the one the user names.

   Where no folder persists, challenge the entries the user pastes. Challenge only entries of Type win. With no win in scope, or no draft case for `case`, say so and stop.
3. Give each win one verdict:
   - **Achievement**: the work changed something for someone, with a result the user can show.
   - **Expected work**: what the current level already expects of the user.
   - **Activity only**: effort without an effect.

   Ground every judgment in the entry's own lines: quote the field, such as `Result: cut build time from 12 to 4 minutes`, or say "the entry doesn't say". A fact the entry does not hold stays out of the verdict.
4. Check the level of each win:
   - With `criteria.md`: compare the win with the Current level and Target level text of each criterion in its Criteria field, else of each criterion it fits, and say which level it reaches, or that it reaches neither. Only a win that reaches the target level is case material; say for each win whether it is.
   - Without `criteria.md`: give the verdict and say the level check is missing because there is no `criteria.md`. Judge Expected work by what a manager expects of anyone in the user's role, and name no win case material.
5. Show the result per win, oldest first:

   ```
   ### YYYY-MM-DD Title of the entry
   Verdict: Achievement, Expected work or Activity only
   Because: the quoted lines, or "the entry doesn't say"
   Level: current, target or neither, per criterion; or "level check missing: no criteria.md"
   Case material: yes or no
   Your manager asks:
   - the question the manager would most likely ask back
   Evidence that raises it: the number, who saw it or the link the entry lacks
   ```

   Give two or three questions per win, the ones that would sink the entry in a review. Write them blunt, in a manager's voice that judges the work and never the person. Take the bar from the levels of `criteria.md`, else from the plain expectations of the user's role. When the entry already has all three, name the proof the user should have at hand for the questions.
6. Offer a rewrite where one would help: a sharper Result or a better Kind, in the format of `assets/win-template.md`. A rewrite changes only those two fields.
   - A rewrite may raise a verdict only with evidence the user gives in reply to the questions. Without new evidence, it keeps the verdict.
   - Show the full proposed entry and ask whether to write it. Write it into its month file only after the user's yes, in place of the old entry, and leave every other entry as it is.
   - Delete no entry, even one judged Activity only. Where no folder persists, return the rewritten entry in a code block instead, named with its month file.
