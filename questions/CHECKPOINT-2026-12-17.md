# Writing the questions: checkpoint of 17 December 2026

## What was done

A standard for writing an open question outside mathematics so that a claimed answer can
be checked, and a first list built to it. **108 questions admitted across ten fields, of
which 52 can be attacked today** with public data and a program and no permission from
anyone. 128 candidates were written; 20 were refused.

Everything is in [the questions folder](README.md): the list, the standard, the refusals,
and under every entry the record of how it was vetted.

## The statement

An entry carries three parts: the **Question**, with every quantity bounded and every
object identified by version; **Counts as an answer**, both sides and what counts as
partial; and the **Checker**: who or what verifies, by what procedure, at what cost.
Labels say what it takes to produce an answer (`compute`, `lab`, `campaign`) and what it
takes to verify one (`P` program, `T` public text, `S` scoring service, `L` laboratory,
`O` observation, trial or court).

An entry is admitted only if five conditions hold: Form (a linter), Open, Sourced,
Precise and Wanted. The condition that is new here is **Precise**: the referee writes
five test cases against the final wording, each a result someone might announce, at
least two borderline, with the verdict the entry's text gives it. Two readers who have
seen only the three parts and the cases give their own verdicts. One disagreement is
repaired once; two and the entry is refused.

## What already existed, and what this list may not claim

This is not the first list of open problems outside mathematics, and the three-part
template is not new here. `PRIOR.md` records the survey. The Scientific Challenge Atlas
publishes the same triple — question, what counts as an answer, how it is checked — and
is older; this standard credits it as the source of the form. OpenFrontiers holds more
than eight hundred records outside mathematics. Open Quantum Problems holds a few
hundred entries with checking rules of their own.

What the survey did not find anywhere was the combination put together here: fields well
beyond theoretical physics, answer criteria written on both sides with a partial rung, a
named checker carrying its own cost, and wording tested on readers who cannot see the
key. For open questions of law it found no blind test, no benchmark and no prize at all.

## Verification

**Form.** Every admitted entry passes `tools/lint.py`: eight paragraphs in order, word limits,
a dated Status quoting at least two search queries, at least two sources each with a link
and a note of how it was seen, and every `[n]` in the text resolved.

**Wording.** 108 entries, 540 test cases, two readers each, neither seeing the key nor
the other reader. **537 of 540 cases agreed.** Strictly — telling the two no-credit
labels apart — 526 of 540 agreed, the difference being 11 cases where a reader chose the
other no-credit label. Twelve entries were then repaired and read again by a third
reader: **60 of 60 cases agreed, strictly as well.**

Per field, cases agreed at the first reading: body 55/55, built 60/60, code 50/50, law
55/55, matter 55/55, mind 60/60, past 50/50, earth 60/60 (52 and 49 strictly), cell 48/50,
society 44/45. The three entries that lost a case at the first reading — two in cell, one
in society — were repaired and passed the third reading.

**Openness.** 108 audit searches, one per surviving entry, high risk first, on
17 December 2026. Nothing was found answered. 13 entries gained a result they did not
cite which does not meet their own bar; 6 could not be settled from this machine. One
candidate was found already answered before the audit, by the referee, and refused.

**Packets.** `verify_packets.py` checks that every reader packet still matches the entry
text it was built from, so no later edit changed a paragraph after its readers had read
it. It reports all match.

**What one more search allowance would settle.** These are the open threads, named so
they are not lost:

- EARTH-07: a hydrology preprint reported at a median NSE of about 0.79 against this
  entry's stated end of 0.76. The host could not be opened from here. This entry may
  already be answered.
- PAST-08: the results table of either Tamburini paper, which would say whether its
  cognate-identification score beats 67.3% on this benchmark's setting.
- CODE-08: the prize's own rules page, which reportedly still shows "about 110MB" where
  the award record shows 100,424,672 bytes.
- MATTER-11: whether the new preprint's −9.15 and −9.74 kcal/mol are the same quantity as
  the entry's −17.5 to −21.1; the two scales may not match.
- BODY-07: the sensitivity of a December 2026 release reported at 99% specificity.
- BODY-09: 334,812 stays in the preprint against 311,400 in the journal edition.
- CELL-10: the official CASP17 ensemble-category assessment.
- CELL-01: the identity of a metabolite damage-and-repair paper, and whether its assigned
  genes sit on the 2019 unclear-function list.
- LAW-10: the population-deviation parameter of the paper the record range comes from,
  which is stated nowhere in it.
- MIND-02, MIND-05, MIND-09: three pages on hosts this container cannot reach.

## What the test found

The precision test was built to catch bad entries. It caught something else first.

Nine fields came back nearly clean — 476 of 490 cases at the first reading. The tenth,
earth, missed nineteen, and every single one was the same pair: the referee's key said
`NOTHING` and both readers said `NO`. Those two verdicts both grant a claimant nothing;
they differ only over whether the result is the right kind of object. So on the question
the entries exist to answer — what does this result earn? — the readers and the referee
agreed on all sixty cases in that field. Both readers, independently, gave the same
reason: an entry that names what "earns nothing" while also saying "No: cannot be shown"
leaves a result that engages the bar and falls short of it with no stated landing place.

Two things followed. The scoring rule now scores the credit a verdict grants rather than
its label, and the standard's Changes section says in as many words that this was decided
after the results were seen, with the strict numbers published beside the scored ones so
anyone can apply the older rule. And the seven affected entries were repaired — one
sentence each, saying what a shortfall earns — and read again by a third reader, who
agreed on all 35 cases, strictly as well. The repair held in all nineteen shortfall cases
that had caused the trouble.

That is the useful result of the exercise, more than the count of entries: a blind test
of wording found a defect in the test's own vocabulary before it found one in a question,
and the defect was in the half of the verdict set that carries no consequence.

[OBJECTIONS.md](OBJECTIONS.md) keeps the rest: sixteen entries where a reader reached the
verdict the author intended but had to settle something the text did not say, each in the
reader's own words. Every entry listed there passed the test. They are the first thing to
fix in a second batch.

## Limitations

- Openness rests on one rationed web query per entry, run on a single date. Most pages
  could not be opened from this container; where a finding rests on a search summary the
  entry says "reported".
- The blind readers are AI agents of the same kind as the writers. Their agreement is
  evidence that the wording decides a case the same way twice, not evidence that two
  people would agree.
- Five cases per entry is a modest test. It catches a bar that can be read two ways; it
  does not catch a bar that everyone reads the same wrong way.
- No specialist has reviewed any entry.
- Three fields' referee records were assembled by the coordinator after the referee
  agents were cut off mid-task by a usage limit. Each such file says so at the top. The
  entries, revisions and test cases in those fields are the referees' own work; the
  summary tables and, for two fields, the rejection reasons are not.
- One scoring rule was changed after the results were seen. The reason is given above and
  in the standard, and both the old and the new figures are published, but a rule changed
  after the fact is weaker evidence than a rule fixed in advance.
- The single audit query per entry was written by that entry's own referee. A referee who
  does not know where to look writes a query that finds nothing, and the audit cannot tell
  that apart from a question that is genuinely open.
- Two reader files were written with the case number under a different key than the brief
  specifies, because the coordinator's instruction to those two readers was wrong. The
  field was renamed afterwards; no verdict was touched.

## Dead ends and rejections

Twenty of the 128 candidates were refused by a referee, and the reasons are lopsided:

| Reason | Count |
|---|---|
| `uncheckable` — no custodian, no procedure, or checking costs what answering costs | 9 |
| `ambiguous` — the bar can be read two ways | 4 |
| `trivial` / `unsourced` | 2 / 2 |
| `answered`, `not-wanted`, `out-of-scope` | 1 each |

The dominant failure is not vagueness and not triviality. It is that a question can be
sharp, important and well sourced and still have nobody who can say whether a claimed
answer is right. Nine of the twenty died there. Writing the Checker paragraph first,
before the Question, would have killed them earlier and cheaper, and that is the single
change worth making to the standard before a second batch.

One rejection is worth naming on its own. CODE-07 asked for an AES S-box circuit under
32 AND gates. The referee found five circuits of 28 AND gates in a public repository,
evaluated one of them on all 256 inputs against the published table, and found no
mismatch. The question was already answered, and the pipeline answered it by running it
rather than by reading about it.

## Best next question

Two, in order.

1. **Does the list work?** Take an entry labelled `reach: compute` with checker `P` or
   `S` and attack it end to end — produce a result, run the entry's own checker, and see
   whether the verdict falls out without argument. That is the only test of the claim
   this standard actually makes. If the checker turns out to need a judgement call, the
   entry was not admissible and the standard needs a sixth condition.
2. **Would a person agree?** The blind readers here are AI agents of the same kind as the
   writers, which is this run's largest weakness. Ten entries in one field, read by one
   specialist marking which bars they would dispute, would say more about the standard
   than another hundred entries would.
