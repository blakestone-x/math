# Diameter-two undirected circulants at every sufficiently large degree

23 December 2026 · [Proof guide](proof.md) · [Lean proof](lean/AllDegrees.lean) · [Criterion](lean/Criterion.lean) · [Build log](../verification.txt)

**LEAN-VERIFIED** Fix any rational $0\le c<65/162$. For every sufficiently large integer degree $D$, there is a simple undirected circulant of diameter exactly two and order $N>cD^2$. Both parities are included. Equivalently the lower limit of $CC(D,2)/D^2$ is at least $65/162\approx0.401235$. The threshold may depend on $c$. We do not assert the strict inequality at the endpoint.

## Source and Lean statement

| Source | Formal statement |
| --- | --- |
| [Bevan, Erskine and Lewis, §1](https://arxiv.org/pdf/1506.04962#page=2) “CC(d, k) is the largest order of an undirected circulant graph with degree d and diameter k.” | [Graph.lean](../../2026-12-23-frontiers/circulants/lean/Graph.lean) defines `ExactTwo` below. |
| [Lewis, p. 15](https://arxiv.org/pdf/1506.02844#page=15) “a conjecture that the asymptotic value of the quadratic coefficient for the order of extremal solutions for large d is in fact 3/8.” | [AllDegrees.lean](lean/AllDegrees.lean) proves `theorem all_degrees (a b : ℕ) (hb : 0 < b) (h : 162*a < 65*b) : ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, a*D^2 < b*N ∧ ExactTwo N D`. |

```lean
def ExactTwo (n d : ℕ) : Prop :=
  ∃ T : Finset (ZMod n), 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧ T.card = d ∧
    (∀ x : ZMod n, ∃ a ∈ insert 0 T, ∃ b ∈ insert 0 T, a+b=x) ∧
    ∃ x : ZMod n, x ∉ insert 0 T
```

The strict inequality implies positive order. Join vertices whose difference lies in $T$. Excluding zero rules out loops, symmetry gives undirected edges and the cardinality fixes the exact degree. Translation reduces distance to distance from zero. Two sums allowing zero reach every vertex within two steps, and the final witness needs both steps. Conversely the neighbors of zero of any such graph have these properties. Thus $CC(D,2)\ge N$. Take $c=2/5>3/8$ to contradict the prediction. This consequence and the lower-limit interpretation use elementary real analysis outside Lean. Lewis’s upper bounds for restricted constructions stand.

## When does a finite example imply an asymptotic gain?

**LEAN-VERIFIED** [Criterion.lean](lean/Criterion.lean) proves

```lean
theorem finite_criterion (a b : ℕ) (hb : 0 < b) :
    (Certificate a b ↔ Uniform a b) ∧ (Uniform a b ↔ OftenOdd a b)
```

1. **Certificate.** For some even $n>0$ and integers $d\ge0,r>0$, a symmetric subset $S$ of $\mathbb Z/n$ has at most $d$ elements. Its two-term sums cover the complement of a set $E$, with $|E|+3d+1\le r^2$ and $a(d+4r)^2<bn$.
2. **Uniform.** Some fixed rational $u/v>a/b$ satisfies $CC(D,2)>(u/v)D^2$ for all sufficiently large $D$.
3. **OftenOdd.** Some fixed rational $u/v>a/b$ satisfies that inequality at arbitrarily large odd $D$.

The margin above $a/b$ must stay positive. The equivalent conditions may use different margins. One witness suffices to prove a strict gain. There is no bound here on the size of the required witness.

**Why it matters.** Counting unordered sums gives an upper coefficient of $1/2$. For the earlier $13/36$ lower bound see [Vetrík](https://doi.org/10.1007/s00373-013-1361-5) and [Bevan et al.](https://arxiv.org/abs/1506.04962). See also [Feria-Purón, Pérez-Rosés and Ryan](https://arxiv.org/abs/1503.07357) and [Pott and Zhou](https://arxiv.org/abs/1506.05780). The exact optimum remains open in the work examined. Earlier public work on convergence is credited in [the search notes](../decisions.md).

**Expert check first.** Compare the quantifiers with the source. Then check [Repair.lean](lean/Repair.lean) and [Fill.lean](lean/Fill.lean). The lift needs to keep the half-turn free until the final parity choice. The earlier [argument for $65/162$](../../2026-12-23-frontiers/circulants/proof.md) and [stronger $\sqrt2-1$ argument](../../2026-12-23-frontiers/circulants/parity.md) retain their **INFORMAL PROOF** labels.
