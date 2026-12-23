# Decisions, verification and failed attempts

23 December 2026. This follow-up used the [earlier screen](../2026-12-23/README.md) to target two general predictions where a strict construction would change the conclusion. We prioritized diameter two over another numerical improvement at diameter three. We also continued the small-coset argument. The earlier status check for Sun missed a counterexample report. That screen cannot be counted as twelve confirmed open questions.

## Circulants

* **FAILED** Searching for uniformly doubled multiplicities in signed sums of distinct labels immediately leaves zero uncovered. A lift using just a progression and its negative gives too few differences there. Looking only at nonzero targets exposed the useful order-97 template. The order-130 graph of Erskine and Lewis improved the coefficient further once the two self-opposite labels could each be charged just once.
* **LEAN-VERIFIED** The [exact construction](circulants/construction.md) repairs zero by a primitive-root graph and two axes. An initial bound on the axes was too costly if applied as ordinary full fibers. The repair uses only two short difference bases per position. Two consecutive vanishing ordinary coefficients allow an exact carry correction. A fixed prime interval ratio suffices to refute $3/8$ along a sequence. No density assumption on usable degrees is in this proof.
* **INFORMAL PROOF** A separate [asymptotic construction](circulants/proof.md) shrinks the digit boxes, tolerates holes and repairs them at the end. Its density is $65/162$ in the limit. [Review](circulants/audit.md) clarified that one should use the exact closed intervals in the proof.
* **FAILED** Imposing symmetry directly on the directed parity lift can waste half the available slopes. More fundamentally, imposing symmetry on a construction that requires sparse differences and nearly full sums would make those two sets equal.
* **INFORMAL PROOF** The [second lift](circulants/parity.md) pairs nonzero quotient classes and reuses slopes between these pairs. This leads to $\sqrt2-1$ through all degrees. [Review](circulants/parity-audit.md) checked both orders of limits and the parity padding. See the [prior-work search](circulants/prior.md), repeated for the stronger bound. Large uncertainty in priority remains because several relevant AI-assisted papers and public submissions appeared within days of this work.

## Cosets

* **INFORMAL PROOF** For the small positive case, we tried to realize violating patterns first. The [seven-coset log](cosets/seven_notes.md) records failures of the fractional tests and an incorrect inclusion caught by an independent reviewer. The revised proof uses singleton masks to show invariance. A second enumeration recovered exactly the same nine final support vectors and 87 configurations. This reasoning about arbitrary groups still needs expert review.
* **Correction.** The expanded search found [Ke Xiang’s December 4 deposit](https://doi.org/10.5281/zenodo.24818450). Its abstract reports $|G|=12960$, $k=2161$ and all pairwise gcds equal to 2160. We had access to metadata and the abstract, without a replay of Ke’s code. Those parameters suggested seeking a smaller $6m$-element group with $m-1$ cosets of size six, one each of sizes two and three, and a hole.
* **FAILED** Searching unrestricted exact covers was costly. A linear span filter modulo 2, 3 and 5 rejected many hole patterns. No proof of minimality follows. [Small-group log](cosets/small_notes.md).
* **LEAN-VERIFIED** We switched to products of pairs and triples. The triple coordinate in $A_4\times C_3$ can be organized into three rows, with one xor constraint and one sum modulo three. A $3\times3$ array supplied a first partition. [k36.py](cosets/k36.py) finds a split into two parts that can each absorb the same three exceptional points when paired with different first-coordinate blocks. This produces the [73-coset construction](cosets/paper.md). The manuscript and first Lean tables used different valid pairs in the final rectangle. We aligned them before the final build. A [fresh reviewer](cosets/check-audit.md) compared every coset.
* **Priority.** The [search log](cosets/small_notes.md) records the repeat search for orders 73 and 432. Additional searches of GitHub, arXiv and DataCite for disjoint cosets with “metabelian” and “exponent” yielded no matching smaller example. OpenAlex search was rate limited. The theorem is reproducible independently of priority.

## Replay

Both projects use Lean 4.36.0 and Mathlib commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Install Elan and Git. Run from the directory containing this file. Each script can fetch Mathlib or take an absolute path to a clean checkout of the pinned commit. Both replays here used the same pinned checkout and fresh output directories.

```sh
cosets/lean/verify.sh
circulants/lean/verify.sh "$PWD/cosets/lean/.replay/mathlib4"
```

Inspect the logs for [cosets](cosets/lean-verification.txt) and [graphs](circulants/lean-verification.txt). The final declarations depend only on subsets of the standard axioms `propext`, `Classical.choice` and `Quot.sound`. Finite decisions use kernel reduction. The Lean builds read the supplied Lean files directly. No Python output is trusted by Lean.

Optional reproductions use Python 3.10 or later with assertions enabled. Only the second seven-coset enumeration requires NumPy. The [brief](brief.pdf) can be regenerated with [ReportLab and the listed fonts](brief.py).

```sh
set -eo pipefail
(cd cosets && python3 check.py | cmp - check.out)
(cd cosets && python3 k36.py)
(cd cosets/lean && python3 generate.py | cmp - Groups.lean && python3 setup.py | cmp - Blocks.lean)
(cd cosets && python3 seven_check.py | cmp - seven_output.txt)
(cd cosets && python3 independent.py | cmp - independent.txt)
(cd circulants && (python3 finite_special.py && python3 check.py) | cmp - tests.txt)
```

The [finite tests](circulants/tests.txt) check the seed, coefficient arithmetic, the exceptional difference set and small pieces of the parity lift. They cannot certify an asymptotic assertion. All adversarial reviews here were internal AI-assisted checks. No external review or submission is implied.
