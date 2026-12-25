# Questions

**AI-assisted research draft for independent review.** Started 17 December 2026.

108 open questions outside mathematics, each written so that a claimed answer can be
checked: a precise question, what counts as an answer on both sides, and a named checker
with the cost of running it.

On 25 December the list was attacked: every entry called ready for computation was handed
to someone who tried to obtain the artifacts its checker names and run it. **38 of the
108 are decided by a program** — not the 52 first claimed, because on 11 a person decides
and on 3 a scoring service does. **Nineteen checkers ran.** Two cannot be run by anyone.
One question turned out to have been answered already, sixteen times over, in the
repository the entry cites as its own source.

Two questions were then attacked for real, and **both bars were cleared**: a fall of
**$74,138.10** in household net income from a $1,000 pay rise, and **0.2369** against a
0.2431 record in cognate-reflex prediction. See [CHECKERS.md](CHECKERS.md), the second
checkpoint, and [attack/](attack/).

| | |
|---|---|
| [LIST.md](LIST.md) | every admitted question, the ones ready for computation today first |
| [fields/](fields/) | by field, with the vetting record under each entry |
| [STANDARD.md](STANDARD.md) | what an entry must be to get in |
| [REJECTED.md](REJECTED.md) | what was refused, and why |
| [OBJECTIONS.md](OBJECTIONS.md) | where the readers found the wording still underdetermined |
| [ANSWERED.md](ANSWERED.md) | questions the audit found already answered |
| [PRIOR.md](PRIOR.md) | the lists and checkers that already existed |
| [CHECKERS.md](CHECKERS.md) | can each checker actually be run? all 52, tried |
| [attack/law01/](attack/law01/) | a record: $74,138.10 lost from a $1,000 pay rise |
| [attack/past09/](attack/past09/) | a record: 0.2369, and a benchmark that leaks its answers |
| [CHECKPOINT-2026-12-17.md](CHECKPOINT-2026-12-17.md) | what was done, verified, and not verified |
| [CHECKPOINT-2026-12-25.md](CHECKPOINT-2026-12-25.md) | attacking the list: what broke, and the sixth condition |

## The idea

Mathematics has thousands of open problems written as precise statements with a checker
behind them. That gives a clear target to anyone, person or machine, who wants to work
on one. Most other fields have lists of topics instead: "understand the mechanism of",
"close the gap in", "elucidate the role of". You cannot tell whether you have finished.

This folder writes open questions outside mathematics to the mathematical standard. Not
the subject matter: the form.

## What an entry carries

Three parts do the work. The **Question**, with every quantity bounded and every object
identified by version. **Counts as an answer**, which says what settles it on each side
and what earns partial credit. The **Checker**: who or what verifies a claim, by what
procedure, at what cost. Labels say what it takes to produce an answer (`compute`, `lab`,
`campaign`) and what it takes to check one (`P` a program, `T` a public text, `S` a
scoring service, `L` a laboratory, `O` an observation, trial or court).

That three-part form is not new here. The Scientific Challenge Atlas publishes the same
triple and is older; [PRIOR.md](PRIOR.md) records who else has done what, and this list
does not claim to be the first of its kind.

## How it was run

- **Ten writers**, one per field, drafted candidates from what each field's own
  literature asks, and said how a claimed answer would be checked.
- **A referee** who did not write the entry tried to show it was already answered,
  unsourced, ambiguous or uncheckable; checked every source it could open; revised the
  wording; and judged the risk that an answer already exists.
- **A search audit** then ran one rationed web query per surviving entry, high risk
  first, looking for the answer the referee feared.
- **The wording was tested.** The referee wrote five test cases per entry — results
  someone might announce, at least two of them borderline — with the verdict the entry's
  own text gives. Two readers who saw only the three parts and the cases gave their own
  verdicts, with no access to the key. Disagreement means the wording is not precise
  enough yet, not that a reader was wrong.
- **A librarian** surveyed what already existed, so the list can say what is new in it
  and what is not.

Every entry's page carries the record: the referee's verdict, the audit query and what it
found, how many sources were confirmed, and how the readers scored.

## What this is not

It is not vetted by specialists. The readers are AI agents of the same kind as the
writers, so their agreement shows the wording decides a case the same way twice, not that
two people would agree. Openness rests on one web query per entry on one date, and most
pages could not be opened from the machine that did the work; where a fact rests on a
search summary the entry says "reported". The limitations are listed in full in the
checkpoint.

## Fields in this first batch

Molecules and cells; medicine and human biology; brains, minds and behaviour; the human
past and its texts; law and public rules; economics and society; Earth, climate and
living systems; materials, chemistry and energy; machines, structures and systems;
software, computing systems and machine learning.

Physics is left out of this batch: other lists already cover it.

## Log

- 17 Dec 2026: standard v1, linter and briefs published; round one started.
- 17 Dec 2026: round-one drafts in for all ten fields (128 candidates), with each
  writer's notes; the survey of existing lists is in [PRIOR.md](PRIOR.md). The run's
  allowance of web searches ran out during round one, so standard v1.1 moved the search
  for an existing answer into a separate audit stage, one query per entry.
- 17 Dec 2026: search audit run for all ten fields; standard v1.2 changed how the
  precision test is scored, after the first reading, for the reason given in its Changes
  section.
- 17 Dec 2026: first batch admitted: 108 of 128 candidates, 20 refused. See the
  checkpoint, and [OBJECTIONS.md](OBJECTIONS.md) for what the readers still disliked.
