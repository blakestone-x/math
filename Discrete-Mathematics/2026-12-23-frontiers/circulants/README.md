# Undirected circulants of diameter two

23 December 2026 · [Lean proof](lean/Main.lean) · [Construction](construction.md) · [Prior art](prior.md) · [Checks](lean-verification.txt)

**LEAN-VERIFIED** For arbitrarily large degrees $d$ there is an undirected circulant of diameter exactly two with **more than $2d^2/5$ vertices**. This disproves the tentative $3/8$ asymptotic prediction in Lewis. His upper bounds for particular constructions stand.

**INFORMAL PROOF** Two separate arguments give lower bounds on the liminf over **all** degrees. [One uses a finite graph of order 130](proof.md) to give $65/162$. [The stronger one](parity.md) gives $\sqrt 2-1\approx0.414214$. This means that for every $\epsilon>0$, every sufficiently large $d$ admits order at least $(\sqrt2-1-\epsilon)d^2$. Each argument passed a fresh internal adversarial review ([first](audit.md), [second](parity-audit.md)). Neither liminf statement has a Lean proof here.

## Source and formal statement

| Source | Checked statement or definition |
| --- | --- |
| [Bevan, Erskine and Lewis, §1](https://arxiv.org/pdf/1506.04962#page=2) “CC(d, k) is the largest order of an undirected circulant graph with degree d and diameter k.” | [Graph.lean](lean/Graph.lean) `ExactTwo n d` describes one such graph at $k=2$, with the exact definition below. |
| [Lewis, p. 15](https://arxiv.org/pdf/1506.02844#page=15) “a conjecture that the asymptotic value of the quadratic coefficient for the order of extremal solutions for large d is in fact 3/8.” | [Main.lean](lean/Main.lean) `theorem above_two_fifths (D : ℕ) : ∃ n d : ℕ, D ≤ d ∧ 2*d^2 < 5*n ∧ ExactTwo n d` |

```lean
def ExactTwo (n d : ℕ) : Prop :=
  ∃ T : Finset (ZMod n), 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧ T.card = d ∧
    (∀ x : ZMod n, ∃ a ∈ insert 0 T, ∃ b ∈ insert 0 T, a+b=x) ∧
    ∃ x : ZMod n, x ∉ insert 0 T
```

**Match to the question.** The inequality forces $n>0$. Join two vertices when their difference lies in $T$. The first three conditions give a loopless undirected circulant of degree exactly $d$. Translation reduces paths to paths from zero. Padded sums give all walks of length at most two, and the last witness requires two steps. Conversely, the neighbors of zero in such a graph satisfy these conditions. Thus $CC(d,2)\ge n$. A limit of $3/8$ would eventually put all ratios below $2/5$, contradicting the theorem for an arbitrary threshold $D$. The fixed gap is essential. Lean proves the quantified construction, and this last limit implication is written out here.

## Why it matters

This is the degree–diameter problem with the additional requirement of a single cyclic group of translations. Counting unordered pairs gives coefficient at most $1/2$. The published $13/36$ lower benchmark of [Vetrík](https://doi.org/10.1007/s00373-013-1361-5) is discussed in [Bevan et al., §2](https://arxiv.org/abs/1506.04962). See also [Feria-Purón, Pérez-Rosés and Ryan](https://arxiv.org/abs/1503.07357) and [Pott and Zhou](https://arxiv.org/abs/1506.05780). A directed generating set need not be closed under negation, and a finite abelian group need not be cyclic. Both requirements are enforced here. The optimal coefficient is open in the work examined. Priority is provisional.

**Expert check first.** Compare the quantifiers above with the liminf claims. Then check [the two consecutive zero coefficients](lean/MixedPair.lean) that allow the mixed sum to absorb a carry. For the strongest claim, check [sections 3–5 of the parity proof](parity.md) where each pair of nonzero projection classes must contribute its full count of slopes.

**Replay** with Elan, Git and network access. From this directory run `lean/verify.sh`. It checks out pinned Mathlib with its toolchain, fetches the cache and builds into a fresh output directory. Alternatively supply an absolute path to a clean checkout of the pinned Mathlib commit. The [log](lean-verification.txt) records the standard axioms `propext`, `Classical.choice` and `Quot.sound`. No new axioms, proof holes or native decision axioms are used.
