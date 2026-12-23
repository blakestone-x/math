# The square-root bound for undirected circulants of diameter two

23 December 2026 · [Two-page brief](brief.pdf) · [Proof guide](proof.md) · [Disjoint paths and failures](robust.md) · [Search notes](notes.md) · [Lean transcript](verification.txt) · [Kernel replay](kernel.txt)

**LEAN-VERIFIED** For every real $c<\sqrt{2}-1$, all sufficiently large integer degrees $D$ admit an undirected circulant of diameter exactly two and order $N>cD^2$. Equivalently,

$$\liminf_{D\to\infty}\frac{CC(D,2)}{D^2}\ \ge\ \sqrt{2}-1\approx0.4142135624.$$

The exact quantifier statement below is what Lean proves. The bound includes odd and even degrees. The threshold can depend on $c$. The theorem neither gives a practical threshold nor asserts the strict inequality at the endpoint.

**LEAN-VERIFIED** The same leading coefficient is possible with **two different common neighbors for every vertex pair**. More generally the [graph theorem](lean/GraphTheorem.lean) gives $2m$ common neighbors and resilience to deletion of $m-1$ inverse pairs of generators, with order above $cD^2/m$. A single threshold factor works for every positive $m$. See [the second problem page](robust.md).

## Source and exact match

| Published formulation | Lean 4 with Mathlib |
| --- | --- |
| [Bevan, Erskine and Lewis, `1](https://arxiv.org/pdf/1506.04962#page=2) “CC(d, k) is the largest order of an undirected circulant graph with degree d and diameter k.” | [GraphTheorem.lean](lean/GraphTheorem.lean) uses `SimpleGraph.circulantGraph`, `G.IsRegularOfDegree D` and `G.ediam = 2`. Take `m = 1` in `Robust.circulants`. |
| [Lewis, p. 15](https://arxiv.org/pdf/1506.02844#page=15) “a conjecture that the asymptotic value of the quadratic coefficient for the order of extremal solutions for large d is in fact 3/8.” | [RootTwo.lean](lean/RootTwo.lean) proves `theorem sqrt_two_sub_one (c : ℝ) (hc : c < Real.sqrt 2 - 1) : ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, c * (D : ℝ)^2 < (N : ℝ) ∧ ExactTwo N D`. |

[The definition](../2026-12-23-frontiers/circulants/lean/Graph.lean) in the shorter statement is

```lean
def ExactTwo (n d : ℕ) : Prop :=
  ∃ T : Finset (ZMod n), 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧ T.card = d ∧
    (∀ x : ZMod n, ∃ a ∈ insert 0 T, ∃ b ∈ insert 0 T, a+b=x) ∧
    ∃ x : ZMod n, x ∉ insert 0 T
```

The neighbors of zero form $T$. Excluding zero prevents loops, symmetry gives undirected edges, and the cardinality specifies the degree exactly. By translation every distance is a distance from zero. Allowing zero in the two-term sum means a walk of at most two steps, while the last witness needs both. The longer graph theorem also requires positive order explicitly. Taking $c=2/5$ already contradicts a limit of $3/8$. The upper bounds Lewis proved for particular constructions are unaffected.

## Why this matters

The counting upper coefficient is $1/2$. This proof reaches about 82.84% of that ceiling, improving the [previous Lean bound](../2026-12-23-exact-degrees/circulants/README.md) of $65/162$. [Jia and Shen](https://arxiv.org/abs/2612.32407) obtained the square-root constant for directed graphs. Here every jump requires its reverse. The proof assigns the same slope to opposite jumps while retaining coverage of a second projection. Background includes [Vetrík](https://doi.org/10.1007/s00373-013-1361-5), [Feria-Purón, Pérez-Rosés and Ryan](https://arxiv.org/abs/1503.07357) and [Pott and Zhou](https://arxiv.org/abs/1506.05780). The last concerns the wider class of abelian groups.

**Expert check first.** Read [Projection.lean](lean/Projection.lean) together with [Oriented.lean](lean/Oriented.lean). Check which sign determines the label and why the second slope can be chosen modulo $p$. Then compare the [exceptional-set bound](lean/LiftCost.lean) with [the exact transfer hypotheses](../2026-12-23-exact-degrees/circulants/lean/AllDegrees.lean).

**FAILED** The search for a larger ordinary coefficient produced no improvement. [ComparisonStrong.lean](lean/ComparisonStrong.lean) proves the ceiling for the parity recurrence alone. The optimum remains open in the work examined. The [earlier parity argument](../2026-12-23-frontiers/circulants/parity.md) retains its **INFORMAL PROOF** label. The present proof uses a different finite construction. Priority is unconfirmed.

## Replay

Run `./verify.sh` in this directory in a checkout of the repository with Elan and Git. The script fetches Mathlib at the pinned Lean 4.36.0 release if necessary. To reuse a checkout, give its absolute path as the first argument. The [transcript](verification.txt) covers 42 files, including 24 modules from three earlier releases and 18 here. The dependency reports list only `propext`, `Classical.choice` and `Quot.sound`. [Checks, negative experiments and limitations](notes.md) include commands for the independent small cases.


After building, run `./kernel.sh` for a second check. [Replay.lean](Replay.lean) reads the 42 compiled modules, imports their external dependencies, rejects local axioms and name collisions, and passes 547 declarations together to Lean's kernel replay. It verifies that the three main theorems are present in the resulting environment. This uses the same Lean kernel. The [kernel log](kernel.txt) is separate from the compiler transcript.
