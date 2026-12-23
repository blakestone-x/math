# Search log, prior work and checks

23 December 2026 · [Parity bound](README.md) · [Proof](proof.md) · [Opposite odd classes](four.md)

## Search decisions

**PARTIAL** [layers.py](search/layers.py) enumerates opposite pairs and fixed points under $i\mapsto-i$ and $i\mapsto-1-i$. For each half-order $2\le n\le15$, it checks every pair of nonempty sets respecting those reflections. The sets need not contain zero. Of 129,300 pairs, 104,344 give full mixed and even coverage. All satisfy the quotient inequalities in both orientations, tested at every divisor $r\ge2$. There are 82 direct factorizations among them. See [output](search/layers.txt).

At $16\le n\le40$ we restrict to $ab=n$ and $(a+b)^2\le5n$, which retains the direct candidates with nominal ratio at least $2/5$. Out of 9,740,432 pairs at the screened sizes, four pass at $n=21$ and eighty at $n=40$. The test rejects any candidate with a nonzero common difference, since that gives two mixed pairs for one sum. Every passing pair has at least one side confined to a proper coset. A longer exploratory enumeration through 65 was stopped. Only the completed ranges are used here.

**FAILED** [sweep.cpp](search/sweep.cpp) tests the design in [four.md](four.md). It assigns one arbitrary representative of each class modulo $t$ in $\mathbb Z_{tw}$. On assigning $A_i$, it updates both ordered differences with earlier representatives and both the positive and reflected unordered sums. Each nonzero difference row has $t$ slots. Each reflected-sum row has $t-1$ slots because $s$ and $-1-s$ together have two midpoints. A branch is impossible as soon as the number of repetitions in any row exceeds its slot count minus $w$. Every surviving leaf is checked against all required targets.

The [tight sweep](search/tight.txt) found a projection at $t=3$ and none at $4\le t\le13$. The separate [slack search](search/slack.txt) visited 78,541,423 nodes at $t=12,w=10$ with no hit. Only the general obstruction for $w\ge t-1$ and $t\ge4$ is proved in Lean. The large-fiber theorem in the [previous release](../2026-12-23-repeated-columns/README.md) permits repeated indices in its own pattern.

The [directed result of Jia and Shen](https://arxiv.org/abs/2612.35261) supplies another warning. A set with efficient sums can have very few differences. In the four-class pattern the differences must cover all but one column. Simply using both signs of such a directed basis would leave that requirement unmet.

## Sources and check for prior results

* [Bevan, Erskine and Lewis](https://arxiv.org/abs/1506.04962), Section 1, define the circulant order problem. [Lewis](https://arxiv.org/abs/1506.02844) studies upper bounds within restricted classes. [Jia and Shen](https://arxiv.org/abs/2612.32407) discuss the parity method for directed bases.
* [A. D. Sands, *On Keller’s conjecture for certain cyclic groups*, 1979](https://doi.org/10.1017/S0013091500027747) is the source for the factorization method. See also the use of the two-prime decomposition in [*Exact Tiling Probabilities for Prime-Power and Two-Prime-Power Cardinalities*, Section 3.2](https://arxiv.org/abs/2612.28014). The [dilation proof](lean/Sands.lean) and [two-prime step](lean/TwoFactors.lean) are included for verification. We do not claim those classical ingredients.
* Among 2026 AI-assisted results, [Solved Conjectures 683](https://github.com/vincentkoc/solved-conjectures/pull/683) also uses Sands and quotient variance for reflected direct parity layers. It gives a different inequality involving Euler’s totient and the number of prime divisors. Related contributions include [678](https://github.com/vincentkoc/solved-conjectures/pull/678), [692](https://github.com/vincentkoc/solved-conjectures/pull/692), [698](https://github.com/vincentkoc/solved-conjectures/pull/698), [769](https://github.com/vincentkoc/solved-conjectures/pull/769) and [825](https://github.com/vincentkoc/solved-conjectures/pull/825). [Truth Mines 892](https://github.com/tomato414941/truth-mines/pull/892) gives the fixed-diameter limit through signed templates.
* Follow-up searches on arXiv, DataCite and GitHub included combinations of “two primes”, “Sands”, “direct”, “mixed”, “parity”, “Green33”, “circulant”, “4/9”, “weak Sidon”, “difference set”, “two-basis”, “modulo four” and “perfect restricted”. We did not find an exact match for the displayed stability inequality or the $w\le t-2$ theorem in the items examined. Some index queries timed out. Alternate formulations and unindexed work remain possible. **Priority is unconfirmed.**

**Next question.** Can a cyclic construction distribute both parity classes across several cosets while retaining near-perfect mixed coverage? Within the four-class design, one could test repeated indices while explicitly budgeting the size of each diagonal sumset. An ordinary projection alone is insufficient for a lift.

## Verification

**LEAN-VERIFIED** The [build](verification.txt) uses Lean 4.36.0 with Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. It builds 25 modules including nine here. [Replay.lean](Replay.lean) checks 374 declarations and twelve named theorems against the imported environment, rejecting duplicate names and local axioms. Only `propext`, `Classical.choice` and `Quot.sound` appear in the dependency reports. The compiler and [replay](kernel.txt) use the same Lean kernel.

```sh
./verify.sh
./kernel.sh
cd search
python3 layers.py | cmp - layers.txt
work=$(mktemp -d)
g++ -std=c++17 -O3 -Wall -Wextra -pedantic sweep.cpp -o "$work/sweep"
for t in $(seq 3 13)
do
    "$work/sweep" "$t" "$((t-1))"
done | cmp - tight.txt
"$work/sweep" 12 10 | cmp - slack.txt
```
