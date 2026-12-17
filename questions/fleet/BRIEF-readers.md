# Brief for blind readers (round three)

## The job

You test whether the wording of some questions is precise. You are given a packet.
For each entry it holds three paragraphs (Question, Counts as an answer, Checker) and
five cases. A case is a result that someone might announce. For each case, give the
verdict that the text of the entry gives it.

| Verdict | Meaning |
|---|---|
| `YES` | Settles the question on the affirmative side, or reaches the stated end of a record, census or reconstruction |
| `NO` | Settles it on the negative side |
| `PARTIAL` | Does not settle it, but is progress that the entry itself names under "Partial" (a new record on a record question is `PARTIAL`) |
| `NOTHING` | Does not count under the entry as written |
| `UNCLEAR` | The text of the entry does not decide the case |

## Rules

- Use the text of the entry and nothing else. Do not search the web. Do not open any
  other file. Do not use what you know about the subject to fill a gap in the text.
- A case is complete: what it does not mention did not happen. If the entry requires
  a replication and the case mentions none, there was none.
- Do not guess what the writer meant. If the text does not decide the case, the
  verdict is `UNCLEAR`, with a note of at most 20 words saying what the text leaves
  open. `UNCLEAR` is a useful answer: it is how unclear wording gets found.
- Judge each case on its own. Do not look for a pattern in the answers.

## Output

One file, at the path you are given, with one line per case:
`{"id": "FIELD-03", "n": 1, "verdict": "PARTIAL", "note": ""}`. Check it with
`python3 questions/tools/lint.py --verdicts <your file>`. Every case in the packet
must have a line. Write nothing else, anywhere. Hand back the count of each verdict.
