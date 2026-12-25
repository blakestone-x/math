# Standard (v1.2): what a question must be to enter the list

**Aim.** A list of open questions outside mathematics, each written so that a claimed
answer can be checked. Mathematics had thousands of open problems written as precise
statements with a checker behind them (a proof, and lately a proof assistant). Most
other fields have lists of topics. This standard says what turns a topic into a
question.

## The three parts that carry the weight

1. **Question.** One or two sentences. Every quantity is named and bounded, every
   object is identified (which organism, which statute and edition, which dataset and
   version, which program and commit).
2. **Counts as an answer.** What has to be put on the table for the question to count
   as settled, on the yes side and on the no side, and what counts as partial
   progress. If only one side can ever be shown, say so. If there is no partial
   credit, say "No partial credit."
3. **Checker.** Who or what verifies a claimed answer, by what procedure, and what it
   costs. A good question is cheap to check compared with what it costs to answer.

These are the same three parts as the template of the Scientific Challenge Atlas
(question, answer shape, verification path), which is older than this list. That
registry takes only problems that need no new measurement. This list also takes
questions that need a laboratory or a field campaign, and questions about law, and it
tests the wording of every entry with readers who have not seen its author's notes
(see "Admission").

## Two labels

**Reach: what it takes to produce an answer.**

| Label | Meaning |
|---|---|
| `compute` | Reasoning and computation on public data, public text and public code |
| `lab` | New experiments or measurements that one laboratory or one team can make |
| `campaign` | A trial, a mission, a survey or an instrument that takes years or an institution |

**Checker: what it takes to verify one.**

| Label | Meaning |
|---|---|
| `P` | A program anyone can run: a proof assistant, a test suite, a fixed simulator, a scoring script on public data |
| `T` | A public text that a qualified reader can check in hours: a statute, a standard, a source document |
| `S` | A scoring service: a named custodian runs a fixed scoring program on data it holds back, and the data exist already |
| `L` | A laboratory measurement by a standard protocol, repeatable by another laboratory |
| `O` | An observation, field campaign, clinical trial or court that few can repeat; also a contest that scores forecasts against data that do not exist yet |

A question with reach `compute` and checker `L` is "proposed by computation, checked at
the bench". Reach is `compute` only if the data needed are public today.

**Decides: who returns the verdict.** Added 25 December 2026. The checker label says what
kind of check it is; it does not say who decides, and the first batch was summarised as
though `P`, `T` and `S` all meant "a computer can settle it", which is false.

| Label | Meaning |
|---|---|
| `program` | A program that a claimant and a checker both run, on artifacts both can hold |
| `service` | A named custodian holds the answer key and scores submissions; it must be open to one |
| `person` | A committee, a curator, a court, a panel or a trained reader decides |

**Only `reach: compute` with `decides: program` may be called ready for computation
today.** An entry whose verdict rests on a committee's approval, on a papyrologist's
reading or on a lawyer opening a statute is a fine entry; it is not a computation.

## Kinds of question

| Kind | Form | A yes is shown by | A no is shown by |
|---|---|---|---|
| `exists` | Is there an X with property P? | exhibiting X and passing the test | a proof, or nothing (say which) |
| `all` | Does every X in a stated set have property P? | proof, or checking the whole set | one counterexample |
| `value` | What is q, to within a stated tolerance? | determinations that agree within it | not applicable |
| `record` | What is the best achievable f? | reaching the stated end (a proof of optimality or a stated target) | not applicable; each new record is partial progress |
| `predict` | Can stated held-out or future data be predicted to a stated score? | meeting the score on that data, with the predictions fixed before the data were seen | a proof or agreed bound, or nothing |
| `effect` | Does a stated effect hold in a stated population or system? | a test registered in advance, of stated size, that finds it at or above a stated magnitude | a test registered in advance, of stated size, that bounds it below that magnitude |
| `census` | Which X in a stated finite set have P? | the full list, each item checkable, reached by two independent methods that agree; an empty list is an answer | not applicable; each item is partial progress |
| `reconstruct` | What does this text say, or what happened? | a reading that passes a stated test on unseen material | not applicable |

## Admission

An entry enters the list when all six hold. The sixth was added on 25 December 2026,
after the first batch was attacked; see Changes.

1. **Form.** `tools/lint.py` passes.
2. **Open.** Three looks, by three hands. The writer searched before writing. A
   referee who did not write the entry judged how likely it is that an answer already
   exists, and wrote the one query most likely to find it. An auditor ran those
   queries, highest risk first, as far as the run's search allowance went. The vetting
   line of each entry says which of the three it had. "Open" here always means: as
   far as those searches found, on that date.
3. **Sourced.** Every fact under "Known" carries a source. The referee opened every
   source that could be opened and corrected the entry against it. The `seen:` tag on
   each source says how it is known, and a fact that nobody saw in the run is removed.
4. **Precise.** The referee writes five test cases for the entry: short descriptions
   of a result that someone might announce, at least two of them borderline, each
   with the verdict the entry gives (see below). Two readers who have seen only the
   three parts above and the test cases give their own verdicts. The entry passes if
   both agree with the referee on all five. One disputed case is repaired by
   rewriting the entry so that its text settles the case, and the repair is recorded.
   Two or more disputed cases: refused.
5. **Wanted.** The entry names who is waiting for the answer. Questions that the
   field's own literature poses are preferred, with the source cited and a statement
   of what was sharpened here. A question nobody has posed is allowed if marked
   "New here" with a reason.
6. **Run.** Someone other than the writer obtains every artifact the Checker names, at
   the version it names, and runs the first step of the check that produces a number or
   a verdict. The vetting line records what was run and what came out. Where an artifact
   cannot be obtained, the record names what stopped it — a host, a credential, a
   licence, a closed service, a machine too small — and the entry's own text must
   already say so. Three things refuse an entry here: a pinned artifact nobody can
   obtain; a scoring service that has closed; and a choice the pipeline forces that the
   entry does not make and that changes the verdict. Where the check names a public
   artifact, running it against that artifact is also the last test of **Open**: the
   three searches do not cover what is sitting in the repository the entry cites.

**Verdicts used in the precision test.**

| Verdict | Meaning |
|---|---|
| `YES` | Settles the question on the affirmative side, or reaches the stated end of a record, census or reconstruction |
| `NO` | Settles it on the negative side |
| `PARTIAL` | Does not settle it, but is progress that the entry itself names under "Partial" (a new record on a `record` question is `PARTIAL`) |
| `NOTHING` | Does not count under the entry as written |
| `UNCLEAR` | The text of the entry does not decide the case |

`NO` and `NOTHING` both grant a claimant nothing; they differ only over whether the
result is the right kind of object. An entry is not required to tell those two apart,
so agreement is scored on the credit a result earns — a full answer, partial credit, or
none — and a reader who says `NO` where the key says `NOTHING` is counted as agreeing.
The strict figures, which do tell them apart, are published beside the scored ones, and
a disagreement of that kind is named on the entry's own page. `UNCLEAR` never agrees
with anything.

## Citing code and data

A source on a code host is cited at a commit, not a branch. The first batch cited 79
files by branch; within eight days one entry's two citations had both moved, in a
reorganisation dated the day after they were read. The `(seen: page)` tag was honest and
the citation was dead all the same. A commit identifier would have survived it.

## Refused

- Verbs without a test: understand, explain, elucidate, the role of, the mechanism of.
- Numbers with no stated origin. A threshold must come from somewhere: the current
  record, a physical limit, a standard, a clinically meaningful difference.
- Questions settled by opinion, by vote or by definition. (What a named court holds
  on a stated legal question is a fact, not an opinion in this sense.)
- Bets on what will happen ("by 2030"). The list holds problems, not dates. Asking
  for a method whose forecasts beat a stated baseline under a standing referee is a
  `predict` question and is welcome.
- Pure mathematics; other lists hold it. A formal statement about a real artifact (a
  program, a statute, a design, a dataset) is welcome.
- Questions whose main use is harm: making a pathogen more dangerous, weapons,
  breaking into deployed systems, evading the law. Questions about named private
  persons. Individual medical or legal advice.
- Two questions in one entry.

## Format of an entry

```
## FIELD-07 · Title of at most 70 characters

`kind: exists` `reach: lab` `checker: L` `cost: one lab, about a month`

**Question.** At most 60 words, ending with a question mark?

**Counts as an answer.** At most 100 words. Yes side. No side. Partial: ...

**Checker.** At most 80 words. Who or what verifies, the procedure, the cost.

**Known.** At most 100 words. The best results so far, each with a source [1][2].

**Posed by.** At most 50 words. Who asked it [3]. Sharpened here: what this entry
added. Or: New here, and why it belongs.

**Why it matters.** At most 35 words. Who is waiting for the answer.

**Status.** Open as of 2026-12-17. Searched: "first query"; "second query". Nearest
result: one sentence [2]. At most 70 words. Only a query that ran is listed under
"Searched". One that could not be run is written `Not run: "..."`. Evidence read
directly is written `Read: the repository's leaderboard file`.

**Sources.**
1. Authors. Title. Venue, year. https://... (seen: page)
2. Authors. Title. Venue, year. https://... (seen: search)
```

Rules the linter enforces: the eight labelled paragraphs in this order; the four tags
with allowed values; the word limits; at least two sources, each with a link (a URL, a
DOI or an arXiv number) and a `seen:` tag; every `[n]` in the text points to a listed
source; the Status paragraph carries the date and at least two quoted items (queries
that ran, queries marked not run, or things read).

`seen:` says how the writer knows the source: `page` (the page or paper was opened and
read in this run), `search` (a web search returned it with a summary that supports the
claim), `memory` (recalled, not confirmed; at most one per entry, and never for a
number).

## Two examples of the form

The facts in these examples were checked only as far as their Sources lines say.

```
## MATTER-00 · Superconductivity at room temperature and ambient pressure

`kind: exists` `reach: lab` `checker: L` `cost: two labs, weeks each`

**Question.** Is there a material that is superconducting at or above 273.15 K while
held at a pressure of at most 1.1 bar?

**Counts as an answer.** Yes: on one sample at or below 1.1 bar, zero electrical
resistance within instrument resolution and magnetic flux expulsion, both with onset
at or above 273.15 K, reproduced by a second laboratory on a sample it synthesised
itself. No: cannot be shown; the question stays open until a yes. Partial: a new
record transition temperature at or below 1.1 bar under the same two measurements
and the same replication rule.

**Checker.** Four-probe resistance and magnetisation against temperature, the
standard measurements of the field, by a laboratory other than the claimant's.

**Known.** The record at ambient pressure stood at 133 K (a mercury cuprate) for
three decades. In 2026 a group reported retaining 151 K at ambient pressure in the
same compound after releasing pressure at low temperature [1].

**Posed by.** A standing goal of the field; this wording is new here. Sharpened here:
the pressure bound, the two measurements and the replication rule.

**Why it matters.** Lossless power lines and cheap strong magnets without cryogenics.

**Status.** Open as of 2026-12-17. Searched: "ambient pressure superconductivity
record 2026"; "room temperature superconductor replication". Nearest result: 151 K,
not yet reported as independently reproduced [1].

**Sources.**
1. University of Houston. Physicists break superconductivity temperature record. News release on a PNAS paper, March 2026. https://www.uh.edu/nsm/news-events/stories/2026/0310-superconductivity-record.php (seen: search)
2. The same result as a preprint. arXiv:2603.12437 (seen: search)
```

```
## TABLES-00 · The measured nuclear masses in fewer than 20,197 bits

`kind: record` `reach: compute` `checker: P` `cost: seconds on a laptop`

**Question.** What is the smallest total, in bits, of a program plus the code length
of the 2,549 measured ground-state masses of NUBASE2020 given that program's
predictions, under rules v2.1 of the nuclear-masses league in this repository?

**Counts as an answer.** The end of this record is a proof of a lower bound that
meets the best total; none is expected. Partial: any file that the league's checker
scores below 20,197.3 bits. No partial credit for a lower error without a lower
total.

**Checker.** `python3 checker/check.py model.py` in
`science/compress-physics/nuclear-masses`, and a second, independently written
checker in the same folder; the two must agree.

**Known.** 20,197.3 bits, by a 20-line program that refits a local surface around
each nucleus [1]. A liquid-drop formula refitted online needs 32,351. A model that
knew every mass exactly would still pay about 5,200.

**Posed by.** New here: the league was set up in this repository in December 2026.

**Why it matters.** It prices each idea of nuclear physics in bits, and any new idea
can be tested against the same table in seconds.

**Status.** Open as of 2026-12-17. Searched: "description length nuclear mass
table"; "minimum description length nuclear masses". Nearest result: none found.

**Sources.**
1. Compress physics, checkpoint of 17 December 2026. https://github.com/blakestone-x/math/blob/main/science/compress-physics/CHECKPOINT-2026-12-17.md (seen: page)
2. The data table and where it comes from (NUBASE2020). https://github.com/blakestone-x/math/blob/main/science/compress-physics/nuclear-masses/data/SOURCE.md (seen: page)
```

## Disputes

If an entry is answered, wrong or unclear, that is a finding. Open an issue on the
repository, or send a correction with a source. Entries are never silently deleted:
an answered question moves to the answered list with the reference that answers it.

## Changes

- **v1.1 (17 December 2026, during round one).** Added the kind `effect` and the
  checker `S`, both asked for by the writers. A census now needs two independent
  methods. The "Open" and "Sourced" conditions were rewritten to say what this run
  could do: its allowance of web searches ran out during round one, so the referees
  did not search, and an audit ran one query per entry as far as the allowance went.
  Status paragraphs may mark a query as not run.
- **v1.2 (17 December 2026, after the first reading).** `NO` and `NOTHING` are no longer
  told apart when the precision test is scored. This change was made after the results
  were seen, and that is worth stating plainly: in nine fields the readers and the
  referees disagreed on fourteen cases out of 490, but in the tenth every one of the
  nineteen disagreements was this single pair, and not one of them was about what a
  result earns. Both readers gave the same reason, that an entry which names what "earns
  nothing" leaves a result that engages the bar and falls short of it with no stated
  landing place. The strict count is published beside the scored one for every entry, so
  a reader can apply the older rule and get the older answer. The affected entries were
  also repaired, and the repairs were read again by a third reader.
- **v1.3 (25 December 2026, after the first batch was attacked).** Added a sixth
  admission condition, **Run**, and a third label, `decides`. Both came out of attacking
  the list the five conditions had admitted. All 52 entries called ready for computation
  were taken in hand by parties other than their writers, who tried to obtain every
  artifact each Checker names and run its first real step. Nineteen ran. Twenty-eight
  were stopped by a refused host, a licence or a machine too small, which is a fact about
  the runner and not a defect in the entry. Two could not be run by anyone: one pins a
  package version that exists in its project's changelog but was never published to the
  index its checker names, and one depends on a competition whose submissions had closed
  six weeks before the list was published. Three could not be settled.

  Reading all 52 Checker paragraphs for the deciding step then showed that the summary
  built on the old labels was wrong: on 11 of them a person decides and on 3 a service
  holds the key, so 38, not 52, are decided by a program. The phrase "ready for
  computation today" now means `reach: compute` with `decides: program`.

  The sharpest case was an entry whose checker is excellent — it decides in a second,
  with no judgement call, and it rejects a circuit with one gate altered. Running it
  showed that the repository the entry cites as its own source already contained sixteen
  results clearing the entry's partial bar, the best of them ten gates past the record
  the entry calls the smallest known. Three searches had not found what was sitting in
  the cited source. That is why Run is also the last test of Open.
