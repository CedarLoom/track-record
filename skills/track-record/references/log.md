# log

Turn the user's rough notes into entries.

1. Read `assets/win-template.md`: it defines the entry format. Read `~/track-record/criteria.md` when it exists.
2. Draft one entry per event in the notes, in that format.
   - Date: when it happened, from the notes. Resolve relative dates such as "yesterday" against today. With no date in the notes, use today and say so in the reply.
   - Type: win for work the user did, praise for recognition they got, ask for something they asked for and the answer.
   - Names of people: replace each with their role. Ask for the role when the notes do not give it.
   - Criteria: with `criteria.md`, propose the criterion names the entry fits. Without it, leave the line out.
3. Ask at most two follow-up questions in all, in one message, for what the drafts lack, in this order: the result, the user's own part, who saw it. Show the proposed criteria in the same message for the user to confirm. The step is done when every question is answered or declined and the user has confirmed or changed the criteria.
4. Write each entry to `~/track-record/wins/YYYY-MM.md`, the month it happened, creating the file when needed. Keep each file in date order, newest last. Show the user the entries as written.
5. For a win without a Result, suggest `/track-record challenge`.
