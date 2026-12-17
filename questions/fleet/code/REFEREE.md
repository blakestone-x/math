# Referee report: software, computing systems and machine learning

Round two, 2026-12-17. Twelve candidates, ten survive.

The referee who revised these entries was cut off by a usage limit after writing
`revised.md`, so the verdict table below, the reasons for the two rejections and the
test cases in `cases.jsonl` were written afterwards by other hands, from the candidate
and revised texts and from the sources that could be opened again. The rejections'
evidence here is therefore a fresh reading of the candidates against the standard, not
a record of what the first referee found; its own evidence was lost.

Nobody searched the web in this round. Sources were checked by opening the files again
through the two allowed routes (raw files of public GitHub repositories, arXiv PDFs).

## Verdicts

| id | verdict | reason | answer risk | sources checked / confirmed |
|---|---|---|---|---|
| CODE-01 | revise | | low | 5 / 5 |
| CODE-02 | revise | | low | 5 / 5 |
| CODE-03 | revise | | low | 5 / 5 |
| CODE-04 | revise | | low | 7 / 5 |
| CODE-05 | revise | | high | 4 / 4 |
| CODE-06 | revise | | medium | 4 / 4 |
| CODE-07 | reject | answered | | 3 / 1 |
| CODE-08 | revise | | high | 5 / 1 |
| CODE-09 | reject | uncheckable | | 2 / 1 |
| CODE-10 | revise | | low | 4 / 4 |
| CODE-11 | revise | | low | 3 / 2 |
| CODE-12 | revise | | medium | 5 / 3 |

Ten revised, none admitted unchanged, two rejected. Every survivor carries at least
one change that alters which announced results count, so none could stand as `admit`.

## The two rejections

**CODE-07, the AES S-box with fewer than 32 AND gates: `answered`.** The public circuit
files of the NIST circuit-complexity repository, which the project page of the entry's
source [1] points to, include five S-box circuits with 28 AND gates, listed as external
contributions communicated on 2026-09-24. One of them,
`aes-sbox-a28-ad5-g128-gd20-xx100-27`, has a gate list of 28 AND, 73 XOR and 27 XNOR
gates and nothing else; evaluating that list on all 256 inputs reproduces the FIPS 197
S-box table with no mismatch. The question asked whether a circuit over {AND, XOR,
XNOR, NOT} with at most 31 AND gates exists, so it is settled yes, and the entry's
"Known" (113 gates, 32 of them AND, as the best known) is out of date.

**CODE-09, the exact count of attack-proof MNIST test images: `uncheckable`.** The
certified half of the answer rests on "a sound and complete verifier whose run can be
repeated" and on rerunning "the published verifier configuration", but the entry names
no verifier and its own "Known" says no certified count for this model exists. The
network in the challenge repository's `model.py` is two 5x5 convolutions of 32 and 64
channels, each with max-pooling, and a 1024-unit fully connected layer, at a
perturbation bound of 0.3 per pixel; complete verification does not reach a network of
that size and bound, so one of the two sides of the split has no checker. Two further
faults point the same way: the challenge's white-box leaderboard tops out at 88.00%
(30 August 2021), not the 88.04% the entry makes its partial threshold, and the
challenge stopped accepting submissions on 2022-05-03.

## Changes of substance in the survivors

**CODE-01.** The question is pinned to the repository's own copy of the library. The
two committee approvals are named as the test, and the unbounded-proof condition is
split out as a separate reading step. A complete proof outside the repository is now
partial whatever the tool, where before only an unapproved tool was named; tests count
for nothing. The repository's copy of `node.rs` and the VeriFast check script were
added as a source: neither covers this module.

**CODE-02.** "Every valid length" is read from the source as every length up to
`small_sort_threshold()`, which is 16 or 32 by element type; contracts may assume a
strict weak ordering; the committee chooses the element types. An unmerged complete
proof is partial and tests count for nothing. `smallsort.rs` was added as a source.

**CODE-03.** The challenge's "at least 75%" is counted out as 44 of the 58 listed
functions, from the challenge's own two tables (12 public unsafe functions, 58 others,
so 75% is 43.5). The data-race requirement became a stated condition that the proof
method cover executions with several threads, and proofs of a hand-written model are
ruled out along with tests.

**CODE-04.** The configuration is pinned by the build variable `KernelMaxNumNodes`
rather than by the words "symmetric multiprocessing". The yes side now requires an
abstract specification covering every kernel entry point and mutual exclusion of the
kernel lock proved rather than assumed; a leftover `sorry` is ruled nothing. The
kernel's four verified build configurations, all with `KernelMaxNumNodes` set to 1,
and the project roadmap, which funds multikernel verification to the third quarter of
2028, were added as read sources.

**CODE-05.** The count rule became mechanical: public code and public outputs for all
100 projects, the authors' statement that nothing was edited by hand, no dependency
added to `Cargo.toml`, and the lower count standing if a rerun passes fewer. The
`static mut` items in two of the benchmark's interface files are recorded, since Rust
code can touch them only inside `unsafe`.

**CODE-06.** The census was moved from the 53 formulas that no solver solved in the
Main Track to the 14 that no solver answered in any of the four tracks. Recomputed
from the per-formula tables: 347 of 400 answered in the Main Track (168 satisfiable,
179 unsatisfiable), 53 not; of those 53, the Parallel and Cloud tracks answered 39 (11
satisfiable, 28 unsatisfiable, with no proof required); the remaining 14 were answered
by nothing in the No-Limits track either. Each witness must now be confirmed by two
separately written programs, as v1.1 asks of a census, and an empty satisfiable list
is stated to be an answer.

**CODE-08.** The fixed byte threshold was replaced by the committee's own test: an
entry it has reproduced within the limits whose total is below every total it had
confirmed before. The rules are pinned to the edition in force when an entry is
submitted. The 2024 winner's repository was read for the limits (70000/T hours for a
machine of Geekbench score T) and the 65-hour decompression time.

**CODE-10.** The measure is the leaderboard's "best known robust accuracy" column, not
AutoAttack alone: the second-ranked model is listed at 75.28% under AutoAttack and
73.10% after a further attack, so the AutoAttack column alone already shows a figure
above the record. The 90% end is stated as a listed best-known figure of at least 90%,
and the maintainers' acceptance rules (non-zero input gradients, a deterministic
forward pass, no optimisation loop) are named.

**CODE-11.** A new record is a row under a new record number, because the table also
holds two re-timings of record 21 under its old number. The maintainers' discretion
and the waiver of the significance test for pure systems speedups are stated. The
notes of record 92 (18 runs, mean validation loss 3.27731) were added as a source.

**CODE-12.** The checker label became `S`: the custodian scores on a set it holds back.
The question and the scoring are tied to the edition entered, because the scoring
changed on 14 April 2026 (human baseline from the second-best player to the upper
median, per-level cap from 1.0 to 1.15). The partial threshold is now any published
hidden-set score above every earlier one, instead of the 72.56% that only a secondary
report attests.

## Open doubts for the auditor

- CODE-08: only the 2024 winner's repository could be opened. The standing record of
  100,424,672 bytes rests on a search summary, and the same author's `fx3-cmix`
  repository reports a total of 109,607,100 bytes marked unsubmitted.
- CODE-12: the "Known" paragraph says the old human baseline was "the second-best of
  ten testers". Neither the benchmark paper nor the scoring pages give a number of
  testers; the paper says the second-best first-run playthrough, with at least two
  participants per environment.
- CODE-02: the October 2025 survey already records progress with Kani on this
  challenge, so a merged solution could land at any time.
- CODE-06: one of the 14, `two-trees-1023v`, is recorded as satisfiable for two solver
  entries in the 2026 Main Track, so a published assignment may appear soon. Under the
  entry that is partial progress, not an answer.

## The form checker's warning

`lint.py` warns that CODE-10's question uses the word "RobustBench". It may stand. The
name is a proper noun for the leaderboard that defines the measure, and the question
cannot say which figure it means without naming it; the test (the 10,000 CIFAR-10 test
images, L-infinity radius 8/255, the standard AutoAttack ensemble) and the numbers
(73.71%, 90%) are given in full beside it.
