# The rank-five cyclic-flat extremum and near-optimal quintuple packings

For all sufficiently large n, the maximum number of cyclic flats of a rank-five matroid is **2 + A5(n)**, where A5(n) is the largest packing of five-sets with no repeated four-set. Every rank-five maximizer is paving. This addresses the rank-five case of Wang–Wang's explicit fixed-rank question in §15.

The companion design-theoretic result is an explicit bounded-error asymptotic for the largest quintuple packing in every residue class. Write L(n) for the following leave lower bound:

| n modulo 6 | L(n) |
| --- | --- |
| 3, 5 | 0 |
| 2, 4 | binomial(n,3)/4 |
| 1 | 2 binomial(n,2)/3 |
| 0 | n binomial(n,2)/12 + s n/4, s=1 for n=6 mod12 and s=3 for n=0 mod12 |

Then A5(n) = [binomial(n,4) − L(n)]/5 − O(1), with nonnegative bounded error. The construction uses classical dense graph and hypergraph decomposition theorems to build near-optimal simple leaves. In the difficult residue n=0 mod6, we first place tetrahedra on an auxiliary triple system and decompose a **simple** dense remainder (no multihypergraph design theorem is assumed). A sharpened source weighted contraction estimate gives nonpaving deficit at least n/5−61/10; this dominates the worst packing-to-Johnson deficit 3n/20+O(1).

An optional corollary handles every fixed r≥5 at sufficiently large orders for which all nonempty-set Steiner divisibility conditions hold (possibly the total divisibility fails), and one-point deletions of those orders. No all-order conclusion for r≥6 or unrestricted rank is claimed.

## Files

- `paper.tex` — standalone manuscript, theorem statements, proof, citations and scope.
- `verify.py` — exact arithmetic consistency checks, standard library Python 3.

Run `python3 verify.py`; expected output:

```
PASS 3414 exact congruence and bound arithmetic checks
```

The finite check confirms congruences and loading-deficit arithmetic, not the asymptotic existence theorem or numerical order threshold. The full analytical proof has passed internal independent mathematical review; external peer review and definitive novelty assessment remain pending.

## Prior work

- Miao Wang and Suijie Wang, [arXiv:2612.43490v1](https://arxiv.org/abs/2612.43490), 27 December 2026: Section 15 explicit fixed-rank question; Theorem 14.3, equations (14.1), (14.4) and Corollary 14.4 supply the weighted contraction bound and previously covered Steiner orders. Rank-four case already solved in that source.
- Bonin–de Mier, *The lattice of cyclic flats of a matroid*, Ann. Comb. 12 (2008), Problem 6.2, unrestricted-rank extremum.
- Keevash, [arXiv:1401.3665](https://arxiv.org/abs/1401.3665), revised 2024, Theorem 1.4, dense typical hypergraph decompositions.
- Barber–Kühn–Lo–Osthus, [arXiv:1410.5750](https://arxiv.org/abs/1410.5750), [doi:10.1016/j.aim.2015.09.032](https://doi.org/10.1016/j.aim.2015.09.032), arbitrary fixed graph decompositions at high minimum degree.
- Bao–Ji, [arXiv:1401.2022](https://arxiv.org/abs/1401.2022), exact quadruple packing theorem used by Wang–Wang.

Rolling recent and historical searches for exact rank-five cyclic-flat extremum / all-order near-Johnson 4-(n,5,1) packing did not locate an exact match. Novelty remains provisional. No new design-decomposition theorem, exact bounded packing remainder, or numerical threshold is asserted.

**[Exact quintuple-packing formula for every sufficiently large even order](Exact-Quintuple-Packing-All-Even-Orders/README.md)** removes the bounded remainder in all even residue classes. This yields an explicit numerical cyclic-flat extremum there; odd-order exact remainders remain outside this statement.

**Odd orders n ≡ 1 (mod 6):** [Cross-polytope rigidity and five exact progressions](Odd-Mod-Six-One-Cross-Polytope-Rigidity-Five-Exact-Progressions/) gives exact asymptotic packing numbers in five progressions, plus stronger leave obstructions throughout this residue.

**Odd orders n ≡ 3,5 (mod 6):** [Exact exceptional 36-edge correction](Exact-Odd-Steiner-Local-Quintuple-Packing-36-Edge-Correction/) determines the packing number for every sufficiently large order in both residues. Together with the all-even and five hard-odd progressions, this covers five full mod6 classes and five additional mod240 classes.

**Finite reduction of the remaining hard residue:** [Bounded defect-kernel criterion and uniform upper 40](Odd-One-Finite-Defect-Kernel-And-Upper-Forty/) proves the exact eventual packing problem reduces to a fixed finite search in each modulus-240 class, with excess no greater than 40. The remaining minima have not yet been evaluated.

**Low-excess exact classification:** [Regular component tiles and fourteen additional exact progressions](Odd-One-Low-Excess-Tile-Classification-Fourteen-Exact-Progressions/) completely determines feasibility at excesses 5,6,7 by pair-support residue and brings coverage of the hard odd residue to 19 of 40 progressions modulo 240. The 21 remaining minima are not claimed.

**Excess-eight classification:** [Exact excess eight and the n≡13 mod240 progression](Odd-One-Exact-Excess-Eight-Classification-N13-Progression/) completes all 841 defect graph orbit cases. Exactly 20 of 40 hard-odd progressions now have matching lower and upper bounds; others remain intervals.
