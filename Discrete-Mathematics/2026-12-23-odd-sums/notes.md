# Search log and verification

23 December 2026 · [Ordinary problem](README.md) · [Proof](proof.md) · [Restricted family](columns.md)

## What was tried

**FAILED** The [previous searches](../2026-12-23-paired-circulants/notes.md) used equal counts in each class. We allowed uneven counts in $\mathbb Z_{2tw}$ with odd $t$. We placed $x$ odd labels in class $t$ modulo $2t$ and $a_i$ even labels in class $2i$. Write $d=x+\sum a_i$. The test targets $2tw/d^2>\sqrt2-1$. Requiring sums from distinct negation orbits on nonzero classes is a sufficient design constraint for the line method, stronger than ordinary graph coverage.

[uneven.py](tests/uneven.py) enumerates size profiles up to the printed budgets for $t=3,5,7,9,11$. It screens by mixed capacity $x\min a_i$, by the counts of available unordered pairs in each nonzero class, and by a coarse count at zero. The profile test neglects geometric collisions. [Output](tests/uneven.txt) reports screening counts and upper ratios. No profile is itself a certificate.

| $t,w$ | $x$ | Even profile | Nominal ratio | Placement result |
| --- | --- | --- | --- | --- |
| $3,40$ | 8 | $6,5,5$ | $240/24^2=5/12$ | **FAILED** |
| $5,24$ | 8 | $4,3,3,3,3$ | $240/24^2=5/12$ | **FAILED** |
| $5,40$ | 10 | $5,4,4,4,4$ | $400/31^2$ | **FAILED** |

* [case24.cpp](tests/case24.cpp) places only the 16 even labels, after division by two in $\mathbb Z_{120}$. For $t=3$ each nonzero target class has exactly $6\cdot5+\binom52=40$ unordered pairs. For $t=5$ it has exactly $4\cdot3+3\cdot3+\binom32=24$. A repeated target therefore kills that branch. Both choices for including or omitting the two self-inverse labels are tested. [Output](tests/case24.txt) reports no placement.
* [case31.cpp](tests/case31.cpp) enumerates all $\binom{20}5=15504$ symmetric choices of the odd set. In its coordinates negation sends $i$ to $39-i$. Each four-point even class must tile the 40 residues with it. The program first translates the minimum of the four points to zero, then restores all possible shifts before testing sums. It allows repetitions at the zero target class. [Output](tests/case31.txt) reports no placement.
* [split.py](tests/split.py) tests the parity identities on all 16,382 symmetric sets containing zero at even orders 2 through 26. Of 13,001 full covers, 9,920 covered every even target with the even part alone. [Output](tests/split.txt). These are small cases outside the asymptotic size assumptions.

The searches supply negative experiments. They are independent of the Lean proof and do not rule out other size profiles. The [collision theorem](columns.md) addresses a separate infinite family suggested by the profiles. Its odd labels fill a subgroup coset and its even labels project once each except at zero. It makes no assertion that every mixed tiling has this form.

## Prior work and limitations

* [Bevan, Erskine and Lewis, Section 1](https://arxiv.org/abs/1506.04962) define the all-degree question. [Lewis](https://arxiv.org/abs/1506.02844) studies bounds for restricted classes. [Feria-Purón, Pérez-Rosés and Ryan](https://arxiv.org/abs/1503.07357) discuss searches for large circulants.
* [Jia and Shen](https://arxiv.org/abs/2612.32407) use lifted directions and projections in directed cyclic bases. The [earlier signed parity proof](../2026-12-23-parity/README.md) supplies the baseline for this search.
* [Solved Conjectures 51](https://github.com/vincentkoc/solved-conjectures/pull/51) describes the ordinary limit via finite seeds, rectangular lifts and involution padding. [Truth Mines 892](https://github.com/tomato414941/truth-mines/pull/892) describes the fixed-diameter limit, approximate coverage and signed templates. The earlier [repo criterion](../2026-12-23-exact-degrees/circulants/lean/Criterion.lean) also transfers finite certificates. No priority is claimed for those ideas. The questions here are the additional odd-sum condition and the exact obstruction to restricted coverage.
* A follow-up search of arXiv, DataCite and public GitHub pull requests included 2026 AI-assisted results. Terms included “circulant”, “diameter two”, “parity”, “odd jumps”, “symmetric two-basis”, “1/16”, “4/9”, “transversal”, “restricted sums”, “perfect restricted”, “cyclic” and “Lean”. We found no matching quantitative odd-sum criterion or identical obstruction in the items examined. Several DataCite requests timed out or returned server errors, and arXiv rate-limited one of the parity queries. Indexes also miss alternate formulations. Priority is unconfirmed.

**Next question.** Can a lift use the diagonal pair in a positive fraction of columns? Its contribution is excluded in [`Covers`](lean/Saturation.lean). Adding that option invalidates the exact-count step, but the lift would have to realize these repeated-column sums over the full fiber. Profiles with slack are also worth testing.

## Reproduction

**LEAN-VERIFIED** [Compilation](verification.txt) uses Lean 4.36.0 with Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The [kernel check](kernel.txt) replays 274 local declarations from 19 modules, including nine new modules. [Replay.lean](Replay.lean) rejects newly declared local axioms and duplicate names, and checks seven named results. The only reported dependencies are `propext`, `Classical.choice` and `Quot.sound`. Both checks use Lean's kernel.

```sh
./verify.sh
./kernel.sh
cd tests
python3 split.py | cmp - split.txt
python3 uneven.py | cmp - uneven.txt
work=$(mktemp -d)
for n in 24 31
do
    g++ -O3 -std=c++17 -Wall -Wextra -pedantic "case$n.cpp" -o "$work/case$n"
    "$work/case$n" | cmp - "case$n.txt"
done
```
