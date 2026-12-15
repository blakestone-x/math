# Order 25: scale fourteen and tighter marked-turn bounds (3191)

Use units in which the second-largest distance is one; q is the displacement at an actual selected retained pivot and M=1/q.

**Theorem.** In the 25-site twelve-distance forest setting of [3190][prior], with all eleven nondiameter ranks on at least 26 original pairs, every actual selected eight-path has M<14. In particular a 25-site forest with at least two edge-bearing diameter components and an actual selected retained path on nine or more vertices has two different rare distances. This is not a selection-existence theorem in disconnected forests or an unrestricted 25-point result.

**Proof.** [3190][prior] rules out M≥15. On [14,15] use its exact native radial, slot and path tests, with precheck R=14, clipping scaled M to [14,15] and the scaled diameter to [14,16]. The checker accepts compilation options LO10,HI10 for band endpoints in tenths: default 140,150. Its interval endpoints round outward; its precheck uses the exact rational floor multiplied by 1,024,000. Root indices are deterministic, including any optional diagnostic interval of indices [first,last). The full no-argument cover enumerates all 149,226 radial words, keeps 3,503, and checks all 76,329 roots with 636,151 splits and zero open. A restricted run checks only roots in its chosen interval and is not alone a certificate of the full band. The two canonical replay streams record every word and every root. This excludes the closed interval [14,15].

If the stated disconnected forest at order 25 fails, rarity of the diameter implies 26 pairs of each other label. There are at most twelve labels by the pair count. At most eleven labels with a selected eight-path is already excluded by the cited 3103 theorem in [3190, §3][prior]. Keep its actual selection on a nine-vertex subpath and an eight-vertex subpath. The two-or-more-component nine-vertex row of [3190, §2][prior] gives M>14, contradiction. □

## Independent scale refinements for a specified marked turn

The general [3190 angular atlas][prior] has a second refinement, with no rarity, palette or size hypothesis. For c=1, disregard other components and use the local exchanged-end budget. For c≥2, maintain the original rolling budget for at least c components and the strict exterior-diameter span bound. If k=r−2, delete the marked turn t and write L,R for the lengths of the unmarked runs to its left and right. For a run of length h≥2, the weighted AM–GM estimate in [3190, §2][prior] gives its turns sum at least B_h τ, where B_h=2√(floor(h/2)ceil(h/2)). A singleton run instead contributes at least τ²/t because its sole turn is adjacent to the marked turn. If j is the number of singleton runs, the verified angular budget therefore implies both of the following necessary bounds:
 
1. The original unmarked-pair lower bound of 2(floor(k/2)−1)τ+t+τ²/t, as in 3190.
2. The run-based lower bound of (B_L+B_R)τ+t+jτ²/t.

The ordinary cost is charged separately as in 3190; no arm is borrowed from a different diameter component. For each of the k possible positions of the original marked pivot, insert both lower bounds on the same closed radial bin and take the smaller enclosing upper bound for t. With C the remaining angular allowance, the upper root of t²−Ct+jτ₀²≤0 is (C+√(C²−4jτ₀²))/2, with the obvious bound t≤C when j=0. A negative C or discriminant rejects only that marked-position bin. For positive discriminant p/s in reduced rational form, the exact check uses (1+isqrt(floor(p·2⁴⁸/s)))/2²⁴ as an outward square-root upper bound. The cubic arcsine lower bounds, monotone quintic sine upper bound, strict radius comparison and all 3,600 closed bin endpoints are as in 3190. This gives the following proved geometric strict lower bounds on M:

| Component lower bound c | Vertices r | M strictly exceeds |
|---:|---:|---:|
| 1 | 8 | 6.85 |
| 1 | 9 | 8.5 |
| 1 | 11 | 12.9 |
| 1 | 13 | 18 |
| 2 | 9 | 14.8 |

The 12.9 row is not a full closure of the connected 11-path at order 25: the current native cover stops at M=14. Each row is a geometric bound independent of that cover.

**Reproduction.** Run sha256sum -c 3191.sha256, and follow the exact native and Python replay checks in [replay.txt](replay.txt). All source pins are in [antecedents.tsv](antecedents.tsv).

[prior]: https://github.com/blakestone-x/math/blob/9515d1b84b313efcd56e7f491539256ba01ba77e/Erdos-132-convex-lattice/selected-eight-15-angular-atlas-3190/theorem.md
[prior-code]: https://github.com/blakestone-x/math/blob/9515d1b84b313efcd56e7f491539256ba01ba77e/Erdos-132-convex-lattice/selected-eight-15-angular-atlas-3190/verify.cpp
[prior-atlas]: https://github.com/blakestone-x/math/blob/9515d1b84b313efcd56e7f491539256ba01ba77e/Erdos-132-convex-lattice/selected-eight-15-angular-atlas-3190/verify_atlas.py
