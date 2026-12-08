# Entry format

An entry is one dated record of type win, praise or ask. Its date is when it happened, not when it was logged.

## Win

```
### YYYY-MM-DD Short title of what happened
Type: win
Kind: delivery
Result: the effect, with a number where one exists
My part: what the user did themselves
Seen by: roles, never names
Criteria: names from criteria.md
Source: a link, or "notes"
```

## Praise

```
### YYYY-MM-DD Short title of what happened
Type: praise
Kind: collaboration
Said: a quote or paraphrase
Seen by: roles, never names
Criteria: names from criteria.md
Source: a link, or "notes"
```

## Ask

```
### YYYY-MM-DD Short title of what happened
Type: ask
Kind: company
Asked: what the user asked for
Answer: the answer they got
Seen by: roles, never names
Criteria: names from criteria.md
Source: a link, or "notes"
```

## Fields

- `Type` is `win` for work the user did, `praise` for recognition they got, `ask` for something they asked for at work.
- `Kind` is one of:
  - `delivery`: work shipped or finished.
  - `collaboration`: help, reviews, pairing or mentoring for others.
  - `docs`: writing others use.
  - `company`: work beyond the team, such as hiring, events or process.
  - `learned`: a skill or lesson gained.
- `My part` holds what the user did themselves; the effect of the work of the team goes to `Result`.
- `Seen by` names roles, such as "my manager" or "the payments team lead".
- `Criteria` lists names from the Criteria section of `criteria.md`, comma-separated and spelled as there. It is left out when there is no `criteria.md`.
- `Source` is a link to the work, or `notes` when the user's notes are the only source.
- A field with no answer is left out. Title, Type, Kind and Source are always present.
- The fields map one to one onto the second-brain win line: `kind` to Kind, `effect` to Result, `seen` to Seen by, `criterion` to Criteria.
