# Discrete mathematics

## [Parity restrictions for ordinary diameter-two circulants](2026-12-23-four-classes/README.md)

**LEAN-VERIFIED** · An undirected circulant of diameter at most two, even order $M$ and degree $D$ satisfies $9M\le(2D+3)^2$ if, after adjoining zero and writing the jumps as $2A$ and $2B+1$, one of $A,B$ lies in a coset of a proper subgroup. The bound also holds when each odd target has a unique mixed representation and $M/2>1$ has at most two distinct prime factors. A [second obstruction](2026-12-23-four-classes/four.md) rules out exact use of all distinct pairs in a four-class construction for $t\ge4$. The ordinary lower coefficient remains $\sqrt2-1$.

23 December 2026 · [Graph theorem](2026-12-23-four-classes/lean/Walk.lean) · [Stability inequality](2026-12-23-four-classes/proof.md) · [Search notes](2026-12-23-four-classes/notes.md) · [Kernel replay](2026-12-23-four-classes/kernel.txt)

## [Repeated columns in ordinary diameter-two circulants](2026-12-23-repeated-columns/README.md)

**LEAN-VERIFIED** · For the proposed $4/9$ pattern with one even label per nonzero column and odd labels confined to zero, every diameter-two cyclic lift has $M<0.399565D^2$ when $p\ge100000$ and $L\ge10^{14}$. This allows repeated jumps and unequal jump counts per label. The unrestricted lower coefficient remains $\sqrt2-1$.

23 December 2026 · [Theorem](2026-12-23-repeated-columns/lean/Ceiling.lean) · [Proof](2026-12-23-repeated-columns/proof.md) · [Search and limitations](2026-12-23-repeated-columns/notes.md) · [Kernel replay](2026-12-23-repeated-columns/kernel.txt)

## [What an improvement on √2 − 1 would require](2026-12-23-odd-sums/README.md)

**LEAN-VERIFIED** · The [ordinary diameter-two theorem](2026-12-23-odd-sums/lean/Essential.lean) gives a necessary condition for a better all-degree bound. Fix $\varepsilon>0$. If some coefficient strictly above $\sqrt2-1+\varepsilon$ works for all large exact degrees, one can choose an even-order family still above that threshold in which more than $\varepsilon^2(D+1)^2/16$ even targets require two odd jumps. A [collision argument](2026-12-23-odd-sums/columns.md) rules out one restricted construction aiming for $4/9$.

23 December 2026 · [Finite criterion](2026-12-23-odd-sums/lean/Hunt.lean) · [Proof](2026-12-23-odd-sums/proof.md) · [Search notes](2026-12-23-odd-sums/notes.md) · [Kernel replay](2026-12-23-odd-sums/kernel.txt)

## [Undirected circulants of diameter three](2026-12-23-paired-circulants/README.md)

**LEAN-VERIFIED** · For every $c<99/1024$, all sufficiently large exact degrees $D$ admit an undirected circulant of diameter three with more than $cD^3$ vertices. The [lower coefficient](2026-12-23-paired-circulants/lean/Cubic.lean) is $0.0966796875$, about 5.65% above the earlier informal $(\sqrt3-1)/8$. The proof uses two symmetric sets over the same even cyclic group.

**FAILED** · The [ordinary diameter-two search](2026-12-23-paired-circulants/ordinary.md) found no improvement on $\sqrt2-1$.

23 December 2026 · [Two-page brief](2026-12-23-paired-circulants/brief.pdf) · [Proof](2026-12-23-paired-circulants/proof.md) · [Kernel replay](2026-12-23-paired-circulants/kernel.txt) · [Prior work and limitations](2026-12-23-paired-circulants/notes.md)

## [Sharp asymptotics for robust circulants of diameter two](2026-12-23-sharp-robust/README.md)

| Question | Verified result | Status |
| --- | --- | --- |
| [Maximum order with separate path and jump requirements](2026-12-23-sharp-robust/README.md) | For $r$ paths and fewer than $j$ failed jump types, put $M=\max(r,2j)$. [The maximum](2026-12-23-sharp-robust/lean/Optimum.lean) is $(1+o(1))D^2/M$ for $M,D/M\to\infty$, uniformly through exact degrees. | **LEAN-VERIFIED** |
| [Simultaneous jump and vertex failures](2026-12-23-sharp-robust/mixed.md) | After $f<m$ failed types, at least $2(m-f)$ common neighbors survive. The normalized order $mN/D^2$ approaches the ceiling $1/2$ for growing $m,D/m$ and [exceeds 0.415](2026-12-23-sharp-robust/lean/FixedMultiplicity.lean) for every $m\ge2048$ and $D\ge mK$. | **LEAN-VERIFIED** |

23 December 2026 · [Two-page brief](2026-12-23-sharp-robust/brief.pdf) · [Proof](2026-12-23-sharp-robust/proof.md) · [Kernel replay](2026-12-23-sharp-robust/kernel.txt) · [Prior work and limitations](2026-12-23-sharp-robust/notes.md)

## [The √2 − 1 bound for undirected circulants and a uniform disjoint-path theorem](2026-12-23-parity/README.md)

| Question | Verified result | Status |
| --- | --- | --- |
| [Diameter-two undirected circulants](2026-12-23-parity/README.md) | Lower limit at least $\sqrt{2}-1$ across all degrees. The same coefficient holds with two internally disjoint two-step paths per pair. | **LEAN-VERIFIED** |
| [Many paths and jump failures](2026-12-23-parity/robust.md) | For $c<\sqrt{2}-1$ and $D\ge mK(c)$, order above $cD^2/m$, at least $2m$ common neighbors per pair and diameter two after any $m-1$ jump types fail. [Equivalent strict thresholds](2026-12-23-parity/lean/ComparisonStrong.lean). | **LEAN-VERIFIED** |

23 December 2026 · [Two-page brief](2026-12-23-parity/brief.pdf) · [Lean transcript](2026-12-23-parity/verification.txt) · [Search limits and prior work](2026-12-23-parity/notes.md)

**[Sharp 288 order in every finite group for the specified coset-trade pattern](Sun-Global-Exact-Coset-Trade-Minimum-0430/README.md).** This strengthens the structural quotient minima and matches Blake’s 49-coset Lean witness. Independent internal theorem audit, not unrestricted minimum over all Sun counterexamples.

- **[Robust circulants: optimal exponential rate with disjoint paths](Robust-Circulants-Disjoint-Paths-0415/README.md)**. Internal mathematical audit; not yet Lean.
- **[Sun coset structural obstructions and exact quotient-family minima](Sun-Quotient-Structural-Minima-0403-0424/README.md)**. Exact restricted minima, no unrestricted minimum claim.

## [Optimal large-diameter normalized growth rate](Undirected-Circulants-Optimal-Large-Diameter-Rate-0408/README.md)

Full limiting rate e, with a polynomial factor from the upper coefficient; exact degree and diameter. [New diameter-three lower coefficient](Undirected-Circulants-Cubic-Coupled-Lifts-0401/README.md) (√3−1)/8 gives 46.84% gain over earlier 171/2744. Independently internally audited mathematical proofs, not yet Lean formalized. Fixed-k optimality remains open.

## [49 disjoint cosets and a circulant bound for every large degree](2026-12-23-exact-degrees/README.md)

| Problem | Result | Status |
| --- | --- | --- |
| [Sun, Kourovka 20.99](2026-12-23-exact-degrees/cosets/README.md) | 49 disjoint cosets in order 288, every pairwise gcd 48. Extension to $48t+1$ cosets. | **LEAN-VERIFIED** |
| [Diameter-two undirected circulants](2026-12-23-exact-degrees/circulants/README.md) | Lower limit at least $65/162$ over all degrees. Finite criterion for a strict gain. | **LEAN-VERIFIED** |

23 December 2026 · [Two-page brief](2026-12-23-exact-degrees/brief.pdf) · [Lean replay](2026-12-23-exact-degrees/verification.txt) · [Prior work and limitations](2026-12-23-exact-degrees/decisions.md)

## [Disjoint cosets and diameter-two circulants · 23 December 2026](2026-12-23-frontiers/README.md)

| Problem | Result | Status |
| --- | --- | --- |
| [Kourovka 20.99](2026-12-23-frontiers/cosets/README.md) | 73 disjoint left cosets in a group of order 432. Every pair of indices has gcd 72. | LEAN-VERIFIED · Smaller than the [prior 2,161-coset report](https://doi.org/10.5281/zenodo.24818450). Minimality unknown. |
| [Sun through seven](2026-12-23-frontiers/cosets/seven_proof.md) | Positive result for $2\le k\le7$, all index patterns. | INFORMAL PROOF · Revised after adversarial review, two enumerations. |
| [Undirected circulants of diameter two](2026-12-23-frontiers/circulants/README.md) | $CC(d,2)>2d^2/5$ for arbitrarily large $d$. | LEAN-VERIFIED · Contradicts the proposed asymptotic value $3/8$. |
| [All degrees](2026-12-23-frontiers/circulants/parity.md) | $\liminf CC(d,2)/d^2\ge\sqrt2-1$. | INFORMAL PROOF · Includes exact odd degrees. |

## [23 December 2026 · Twelve problems and three attacks](2026-12-23/README.md)

| Problem | Status | First check |
| --- | --- | --- |
| [Diameter-three circulants](2026-12-23/circulants/README.md) | LEAN-VERIFIED · Improved lower coefficient $171/2744$ for all sufficiently large degrees. | [Formal comparison](2026-12-23/circulants/Comparison.lean) |
| [Minimum overlap](2026-12-23/overlap/README.md) | LEAN-VERIFIED · Two consecutive possibilities for each of 115 values of $M(n)$. | [Two-sided bound](2026-12-23/overlap/TwoSided.lean) |
| [Disjoint cosets](2026-12-23/cosets/sun.md) | PARTIAL · A proposed obstruction at $(6,6,6,6,6,12,18)$. | [Adversarial review](2026-12-23/cosets/sun-audit.md) |

[Replay and dependencies](2026-12-23/verification.md) · [Search decisions](2026-12-23/decisions.md). The later checkpoint corrects the status of the general coset conjecture.
