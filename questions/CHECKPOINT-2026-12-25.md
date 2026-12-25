# Checkpoint, 25 December 2026 — attacking the list

The first checkpoint ended by naming its own best next question:

> **Does the list work?** Take an entry labelled `reach: compute` with checker `P` or `S`
> and attack it end to end — produce a result, run the entry's own checker, and see
> whether the verdict falls out without argument. That is the only test of the claim this
> standard actually makes. If the checker turns out to need a judgement call, the entry
> was not admissible and the standard needs a sixth condition.

That was done on 25 December, eight days after publication. It needed a sixth condition.

## The statement

All 52 entries the list called ready for computation today were handed to parties other
than the people who wrote them, with one instruction: obtain every artifact the Checker
paragraph names, at the version it names, and run the first step of the check that
produces a number or a verdict. Not to answer the question. Just to start the checker.

**Nineteen ran.** Twenty-eight were stopped by something about the machine they were run
on — a refused host, a licence wall, thirty gigabytes of memory — which is not a defect in
an entry, and which most of those entries state in their own text. **Two cannot be run by
anyone.** Three could not be settled either way.

Separately, reading all 52 Checker paragraphs for the deciding step showed the list's own
headline was wrong. On 11 of the 52 a person decides — a review committee, a papyrologist
panel, a curator, a reader with legal training. On 3 a scoring service holds the answer
key, and one of those three has closed. **38, not 52, are decided by a program.**

And one of the 52 was already answered, sixteen times over, in the repository the entry
cites as its own source.

## What ran, and what that is worth

Nineteen checkers started and gave a sane first result. Several did more than start: they
reproduced the entry's own numbers exactly, which is the strongest evidence in this
document that the form is sound.

- **CELL-03** — the pinned filter produced 3,117,292,120 symbols, the count the question
  states, to the byte. Only the compression is out of reach, needing about 30 GB of
  memory, which the entry itself says.
- **PAST-09** — the task's own scorer, at the pinned version, reproduced the published
  table for the surprise partition at 10 per cent line for line, including the 0.2431 the
  entry's partial bar sits one step below.
- **PAST-08** — 919 Linear B words and 455 with one or more Greek partners, both exactly
  as the entry quotes, from one 25 KB public file with no model and no GPU.
- **CODE-06** — the 14 formulas no solver answered were re-derived exactly from the
  competition's own result files, each carrying the MD5 the entry says fixes it.
- **BUILT-02** — the pinned circuit file's SHA-256 matched the entry exactly; the tool
  built from source in about fifteen minutes; mapping gave 1464 six-input tables and the
  equivalence check returned "Networks are equivalent" in 9.26 seconds.
- **MATTER-10** — the 76-orbital, 113-electron model parsed from the pinned integral file
  in exactly the spin sector the entry names.
- **EARTH-07** — the basin list holds exactly the 531 basins the entry states, and the
  median step gave 0.6931 for the published model against the roughly 0.69 it quotes.
- **CODE-03** — the two tables hold exactly 12 and 58 rows, so the entry's "at least 44",
  being 75 per cent of 58, is arithmetically right.
- **LAW-08** — the benchmark ran read-only in about three minutes with no key and
  reproduced the leaderboard.
- **LAW-10** — the whole checker ran in about a second: 3,471 block groups, 105 districts,
  all within 4.5 per cent of the ideal population, all contiguous.

## The two that nobody can run

**LAW-01** pins `policyengine-us==2.235.2`. That version is in the project's own changelog,
dated 17 December 2026. It was never published to the index the checker names: PyPI holds
2.235.0 and 2.235.1 and 2.235.4 from that same day and nothing between. The entry's first
command fails for everyone, permanently. The rest of the entry is sound — on the nearest
released version the whole procedure runs in seconds a household, using only the three
inputs the entry allows — so the defect is one line.

**CODE-12** depends on a competition that had closed. The entry's own pinned documentation
says submissions closed on 2 November 2026, six weeks before the list was published, and
only the organisers can score the hidden set. The entry was admitted as open and counted
among the 52. Nothing in the five conditions asked whether the checker's service was still
open; the audit stage asked only whether the question had been answered.

## The one that was already answered

**BUILT-01** asks for the smallest total gate count in a circuit for the AES S-box over
two-input AND, XOR and XNOR gates. It records 113 as the smallest known and offers partial
credit for "any circuit of at most 112 gates, one fewer than the smallest known".

Source [4] of that entry is NIST's own circuit repository. Under NIST's own heading "AES
S-box based on {AND,XOR,XNOR}" that repository contains **sixteen circuits of at most 112
gates** that compute the FIPS 197 forward S-box. The smallest has **103** — 32 AND, 61 XOR,
10 XNOR — in a file whose header is dated 2026-10-28 and reads "AES Sbox Forward,
compatible with NIST-FIPS 197".

This was verified here from the definition rather than taken on trust. The S-box was built
by inverting in GF(2^8) modulo 0x11B and applying the affine map with 0x63; the
straight-line programs were parsed by a reader that refuses any gate that is not a
two-input AND, XOR or XNOR, and evaluated bit-sliced over all 256 inputs. Controls: a
one-gate mutation of the 103-gate circuit fails 255 of 256 inputs; the 113-gate circuit
the entry names verifies at 113; of 155 S-box files in the repository 131 verify against
the forward table, and the 24 that do not are the inverse-S-box family, one of which was
checked and verifies against the inverse table instead. The script is in
[tools/aes_sbox_check.py](tools/aes_sbox_check.py) and the full record in
[attack/BUILT-01-already-answered.md](attack/BUILT-01-already-answered.md).

The entry's checker is not the problem. It is one of the best in the list: it decides in
about a second, it needs no download, and it rejects a circuit with one gate altered.
**Open** is the condition that failed. Its three looks were three searches — the writer
searched, the referee wrote the query most likely to find an answer, the auditor ran it.
Nobody opened the repository the entry cites and looked at the files in it. That is the
cheapest check available, and the standard did not require it.

## The sixth condition

`STANDARD.md` is now v1.3. The new condition:

> **Run.** Someone other than the writer obtains every artifact the Checker names, at the
> version it names, and runs the first step of the check that produces a number or a
> verdict. The vetting line records what was run and what came out. Where an artifact
> cannot be obtained, the record names what stopped it — a host, a credential, a licence,
> a closed service, a machine too small — and the entry's own text must already say so.
> Three things refuse an entry here: a pinned artifact nobody can obtain; a scoring
> service that has closed; and a choice the pipeline forces that the entry does not make
> and that changes the verdict. Where the check names a public artifact, running it
> against that artifact is also the last test of **Open**: the three searches do not cover
> what is sitting in the repository the entry cites.

And a third label, `decides`, saying who returns the verdict: `program`, `service` or
`person`. Only `reach: compute` with `decides: program` may be called ready for
computation today.

## What the five conditions could not catch

Running the checkers found a class of defect that no amount of careful reading finds,
because the blind readers judge test cases and never touch the artifacts. The full list is
in [attack/DEFECTS.md](attack/DEFECTS.md); the shape of it:

- **A pinned artifact that cannot be obtained.** LAW-01's unpublished version. LAW-12's
  dependency on a government-internal network. LAW-03 pins a release that does not contain
  the tool its checker needs. MIND-05's library dropped the submission route the checker
  uses, and the entry names no older version.
- **A target that is never located.** CELL-13 scores against a table for which no source
  gives a URL, DOI or accession. MATTER-11 gives no file, hash or atom count for the
  geometry its energy is computed on. SOCIETY-01 does not pin the nine data series it
  uses. BODY-09's pipeline does not pin the four database versions the question names, so
  two credentialed parties would work on different cohorts.
- **A choice the entry does not make.** PAST-07's model emits a distribution, not a year,
  and the entry never says whether to take the mode or the mean; on one inscription they
  differ by 10 years against a threshold of 13. MIND-13's toolbox fixes the agreement
  formula but not the aggregation, so running it does not reproduce the entry's own bar.
  EARTH-08 says to rerun code that the pinned repository does not contain — every tracked
  file there is data.
- **A citation that rotted.** CODE-12's two dead sources moved in a reorganisation dated
  the day after they were read. The tag that says they were opened was honest; the URL was
  dead eight days later. All 79 code-host citations in the list name a branch, not a
  commit, so all 79 are exposed to this. The standard now says: cite a commit.

## Verification of this checkpoint's own claims

- All 52 entries audited; verdicts and per-entry records in [CHECKERS.md](CHECKERS.md),
  raw in [attack/](attack/). Nineteen `runs`, 28 `blocked here`, 2 `broken`, 3 `unclear`.
- The 103-gate result was re-derived independently of the party that found it, with the
  S-box built from the FIPS 197 definition and three controls, described above.
- Every link in all 108 entries was tested. 288 distinct URLs: 71 resolve, 23 exist but
  the container cannot open the HTML interface, **2 are dead**, and 192 are on hosts this
  container cannot reach and so are **untested, not confirmed**. 133 distinct hosts are
  refused here, so this check covers 96 of 288 links.
- Every pinned software version was checked against its index. Nine entries pin one; eight
  exist; LAW-01's does not.
- Every source tag was cross-checked against reachability. 399 source lines: 202 tagged
  `page`, 196 `search`, 1 `memory`. **No source tagged `page` sits on a host this
  container cannot reach** — all 202 are either an arXiv identifier or a URL on the three
  reachable hosts — and the `search` tags sit overwhelmingly on refused hosts, which is
  where a citation seen only in a summary belongs. 202 of 202 on host class, 200 of 202 on
  resolution, both exceptions in CODE-12. Record in [attack/SWEEP.md](attack/SWEEP.md).

## Limitations

- Twenty-eight of 52 could not be run here. Those entries are untested, not vindicated.
- Most of the audit was done by parties other than the writers but inside the same run, on
  the same machine, under a brief written by the same coordinator. That is weaker than an
  outside attempt and should not be called replication.
- The `decides` label was assigned by reading each Checker paragraph once, by one party.
  It has had none of the blind-reader treatment the entries themselves got.
- The entries found defective have not been repaired. They are recorded, not fixed.
- The `decides: program` count of 38 is an upper bound. PAST-09 is counted in it because a
  program computes its score, but its verdict needs a person: see below.

## Two questions attacked, and both bars cleared

Beyond starting the checkers, two entries were attacked for real.

**LAW-01 — a fall of $74,138.10.** A married couple, both aged 64, with three children
aged 17, in Wyoming: the head earns 149,601 dollars, and a 1,000-dollar rise takes
`household_net_income` from 199,245.91 to 125,107.80. The cause is exact in the engine's own
variables: the ACA premium tax credit under §36B ends at 400 per cent of the federal poverty
guideline, and 150,601 crosses the 150,600 threshold, so a credit of 74,841.60 goes to zero.
The entry's record started empty, so its partial rung is cleared. The search covered all 51
jurisdictions, both household shapes and all five child counts, at 1,000-dollar spacing with
one-dollar refinement of the leading cells, and carries a bound showing only one cell could
hold the global maximum. The age dimension is not enumerated, so the end of the record is
not claimed. Verified four times over, the last independently of the other three.
**Under the entry as published it earns nothing**, because the version its checker names
cannot be installed. Record: [attack/law01/](attack/law01/).

**PAST-09 — 0.2369 against a 0.2431 bar.** A per-column logistic regression over aligned
cognate sets, differing from the task's own baseline chiefly in seeing the neighbouring
alignment columns, scored 0.2369 in the pinned scorer's ED (NORM) column for the surprise
partition at 10 per cent, and also beat the 2022 winner on edit distance, B-Cubed F-score
and BLEU. The published table was reproduced to all four decimals for all ten systems
first. Record: [attack/past09/](attack/past09/).

**And the second attack found a fifth defect class.** The task's own test files contain
every answer: the splitter emits one row per cognate set per language, masking a different
language each time and printing all the others, so the row that withholds a form sits
beside a row that prints it. All 92 cognate sets of the dataset checked appear in all eight
rows. A system that reads sibling rows scores a perfect zero. The entry's clause "without
use of the withheld forms" therefore carries the whole question — and the scoring package
cannot check it, because it consumes a finished predictions file and has no notion of what
produced it. **A checker must read the claimant's code.** So an entry labelled `checker: P`,
whose score a program computes, nevertheless needs a person to return the verdict. Two
empirical audits were run against the trap — predictions byte-identical with the solutions
files physically absent, and identical again when each test row was scored alone — which is
the only reason the score above can be offered at all.

## Dead ends

- `pip index` and the package index's own metadata were enough to settle LAW-01 in one
  command; no search was needed. The expensive instinct was wrong.
- My first batch verification of the S-box family reported 16 of 155 circuits verifying,
  which was an artifact of hardcoding the port names `x0..x7`: circuits declaring other
  names failed to evaluate and were counted as mismatches. Reading each file's own
  `Inputs:` and `Outputs:` declaration raised it to 131 of 155. The wrong number was
  caught because the 113-gate reference circuit, which was known to verify, appeared in
  the failing column.

## Best next question

The sixth condition says a checker must be run once before admission. It does not say the
*question* must be attacked. Those are different: BUILT-01's checker ran perfectly and the
question was dead anyway.

So: **take the 38 entries where a program decides, and attack the questions, not the
checkers.** Each result is worth something on its own, and the failures are worth more —
every question that turns out to have been settled already, as BUILT-01 was, is evidence
about how far three searches actually see. A list of open questions whose openness has
never been tested by someone trying to close them is a reading exercise.
