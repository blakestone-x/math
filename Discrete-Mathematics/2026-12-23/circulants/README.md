# Larger undirected circulants of diameter three

**Follow-up (independent internal mathematical audit):** [new coupled symmetric lift](../../Undirected-Circulants-Cubic-Coupled-Lifts-0401/README.md) increases the asymptotic lower coefficient to (√3−1)/8. [Full large-diameter normalized limit theorem](../../Undirected-Circulants-Optimal-Large-Diameter-Rate-0408/README.md). The Lean-verified 171/2744 lower bound below remains as stated.

**LEAN-VERIFIED** · 23 December 2026 · [Both parities](Mixed.lean) · [Coefficient and strict comparison](Comparison.lean) · [Proof guide](proof.md) · [Search record](notes.md) · [First construction audit](fixed-audit.md)

For every $\varepsilon>0$, every sufficiently large integer degree $d$ admits an undirected circulant of exact diameter three with at least $(171/2744-\varepsilon)d^3$ vertices. The coefficient rises from the [December benchmark](https://github.com/cslib-community/cslib-frontier/pull/15698) $255/4096$ to $171/2744$, a gain of $87/1404928$ (about 0.0995% relative). The optimum remains open. The explicit estimate is $2744\,CC(d,3)\ge171(d-1.2\cdot10^{24})^3$ for $d\ge3\cdot10^{24}$. Lean proves $255d^3<4096\,CC(d,3)$ for $d\ge4.8\cdot10^{27}$ via an actual graph. This is an asymptotic gain. The estimate is too costly for small degrees.

| Source | Lean statement from [Comparison.lean](Comparison.lean) |
| --- | --- |
| [Bevan, Erskine and Lewis (BEL), §1](https://arxiv.org/abs/1506.04962v3) — “For a given diameter $k$, we are interested in determining the asymptotics of $CC(d,k)$ and $DCC(d,k)$ as the degree $d$ tends to infinity.” | <code>theorem asymptotic (ε : ℝ) (hε : 0 &lt; ε) :<br>∃ D₀ : ℕ, ∀ D : ℕ, D₀ ≤ D →<br>∃ n : ℕ, Exact n D ∧ ((171 : ℝ) / 2744 - ε) * (D : ℝ)^3 ≤ n</code> |

$CC(d,k)$ maximizes the order of an undirected cyclic Cayley graph of degree $d$ and diameter $k$. This theorem gives a lower bound for $k=3$ in the undirected part of BEL's question. [Madrigal §9(3)](https://airr.science/papers/ARR-2026-2QBTAXJ71M8D2RG4/versions/v1/) specifically proposes signed covers for the undirected problem.

**What the formalization checks.** The vertices are residues modulo $n$. In [Exact.lean](Exact.lean), the $D$ distinct nonzero elements of $T=-T$ are the allowed steps. Thus $x$ has exactly $D$ neighbors $x+t$. Including zero in the sum tests permits shorter paths. Translation converts coverage from zero to coverage from every vertex. The final conjunct exhibits a destination unreachable in two steps.

```lean
def Exact (n D : ℕ) : Prop :=
  ∃ T : Finset (ZMod n), 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧ T.card = D ∧
    (∀ x : ZMod n, ∃ a ∈ insert 0 T, ∃ b ∈ insert 0 T, ∃ c ∈ insert 0 T, a+b+c = x) ∧
    (∃ x : ZMod n, ∀ a ∈ insert 0 T, ∀ b ∈ insert 0 T, a+b ≠ x)
```

**Why it matters.** This measures the maximum size of a translation-invariant network in which every pair of vertices can communicate in at most three hops. Independent treatments include [Vetrík](https://doi.org/10.1007/s00373-013-1361-5), [Feria-Puron, Pérez-Rosés and Ryan](https://arxiv.org/abs/1503.07357), and [Pott and Zhou](https://arxiv.org/abs/1506.05780). The papers study the extremal function or particular diameters.

**LEAN-VERIFIED** · [First construction](Exact.lean) uses an odd radix $q$ and orders $171q^3$ for even degrees and $168q^3$ for odd degrees. [Second construction](Mixed.lean) uses $171q^2(q+1)$ for odd degrees, preserving the larger coefficient. In both cases the group has enough unused steps to reach exactly the required degree. See the [argument](proof.md) for the two different choices of $q$.

**INFORMAL PROOF** · An alternative deduction about the limit uses [Truth Mines #892](https://github.com/tomato414941/truth-mines/pull/892). Its convergence theorem implies that the common limit is at least the even-subsequence lower bound. We checked the external statement and did not rebuild it. The two explicit constructions above are independent of this argument. A [separate general bound](rate.md) concerns growing diameter.

**First expert check.** Run [seeds.py](seeds.py). The seven labels $1,28,29,6,17,83,85$ cover all 171 residues by signed sums on three distinct indices, including zero. Check the sign when converting a centered coefficient to a negative step. Then check the $i-1$ in the [odd-degree carry](mixed.py). It comes from $q^3\equiv-q^2\bmod q^2(q+1)$.
