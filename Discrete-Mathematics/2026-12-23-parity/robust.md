# Diameter two with many paths and missing jumps

23 December 2026 · [Graph theorem](lean/GraphTheorem.lean) · [Threshold equivalence](lean/ComparisonStrong.lean) · [Verification](verification.txt) · [Ordinary bound](README.md)

**LEAN-VERIFIED** For each real $c<\sqrt2-1$, there is an integer $K$ such that for **every** positive integer $m$ and every $D\ge mK$ one undirected circulant of degree $D$ and order $N>cD^2/m$ has all of the following properties.

* Its diameter is exactly two.
* Every two distinct vertices have at least $2m$ different common neighbors. Each gives a simple path of length two with its own middle vertex. Thus any $2m-1$ other vertices can fail and a two-step path still exists.
* After deletion of any $m-1$ inverse pairs of jumps, its diameter is still exactly two. One deletion removes every edge of that jump type throughout the graph.

These are separate guarantees on the same graph. The theorem does not give a simultaneous budget of both kinds of failures. The factor $K$ is independent of $m$. For $m=1$ this gives the full square-root lower coefficient with two internally disjoint two-step paths. For $m=2$ the corresponding lower coefficient is $(\sqrt2-1)/2$, with four such paths and tolerance of a complete jump-type failure.

## Source and Lean statement

The question is the fixed diameter-two case of the [robust circulants project, `1](../Robust-Circulants-Disjoint-Paths-0415/Robust-Undirected-Circulants-Disjoint-Short-Paths-Exact-Exponential-Rate-Review-0415.tex). Its path requirement is based on [Ishii, Kawamura, Kobayashi and Makino, 2023](https://doi.org/10.1016/j.dam.2022.12.007). The quotations here come from the repository formulation. Its earlier exponential-rate theorem addresses large diameters.

| Source wording | [GraphTheorem.lean](lean/GraphTheorem.lean) |
| --- | --- |
| “internally vertex-disjoint paths of length at most $k$ between any distinct pair of vertices” | `∀ u v, 2*m ≤ (G.commonNeighbors u v).ncard`. This gives length exactly two for distinct endpoints since a simple graph has no loops. |
| “deleting any at most $\lambda-1$ inverse pairs leaves diameter at most $k$” | `∀ F : Finset (ZMod N), F.card < m → (circulantGraph {x | x ∈ T ∧ x ∉ F ∧ -x ∉ F}).ediam = 2`. Use one representative of each failed pair. |

```lean
theorem circulants (c : ℝ) (hc : c < Real.sqrt 2 - 1) :
    ∃ D₀ : ℕ, ∀ m : ℕ, 0 < m → ∀ D ≥ m*D₀,
      ∃ (N : ℕ) (_ : NeZero N) (T : Finset (ZMod N)),
        c*(D : ℝ)^2 < (m : ℝ)*N ∧ 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧ Guarantees N D m T
```

```lean
def Guarantees (N : ℕ) [NeZero N] (D m : ℕ) (T : Finset (ZMod N)) : Prop :=
  let G := circulantGraph (T : Set (ZMod N))
  G.IsRegularOfDegree D ∧ G.ediam = 2 ∧
  (∀ u v, 2*m ≤ (G.commonNeighbors u v).ncard) ∧
  ∀ F : Finset (ZMod N), F.card < m →
    (circulantGraph {x | x ∈ T ∧ x ∉ F ∧ -x ∉ F}).ediam = 2
```

Mathlib uses the extended diameter, which is infinite for a disconnected nonempty graph. Here it equals two even after the stated deletions. The universal common-neighbor condition includes $u=v$. In that case it simply requires at least $2m$ neighbors.

## Why it matters

**LEAN-VERIFIED** [Counting](lean/ComparisonStrong.lean) gives $2mN\le D^2$ under the stronger condition, by counting ordered pairs of jumps. The lower bound therefore reaches about 82.84% of the counting coefficient uniformly in $m$.

**LEAN-VERIFIED** For any nonnegative rational $a/b$ with $b>0$,

```lean
theorem same_threshold (a b : ℕ) (hb : 0 < b) :
    Uniform a b ↔ UniformStrong a b
```

[Uniform](../2026-12-23-exact-degrees/circulants/lean/Criterion.lean) asks for a fixed rational strictly above $a/b$ that is beaten by $N/D^2$ for all large degrees. [UniformStrong](lean/ComparisonStrong.lean) asks for a fixed rational strictly above $a/b$ beaten by $mN/D^2$ under [Strong](lean/Survival.lean) for all $m\ge1$ and $D\ge mK$. The witnesses and thresholds may differ. [interpret](lean/GraphTheorem.lean) realizes the graph properties from Strong. This equivalence does not identify the optimal coefficient for each individual $m>1$.

**Expert check first.** Read the case split in [Outages.lean](lean/Outages.lean). For a target nonzero modulo the base order, each failed pair blocks at most one choice in the first fiber. For a target reducing to zero this argument can fail. Counting all first jumps gives the necessary replacement. [The proof guide](proof.md) details both cases.
