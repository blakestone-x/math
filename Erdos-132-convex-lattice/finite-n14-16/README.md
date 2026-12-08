# Three finite cases of Erdős–Pach Problem 132

**Result.** Every set of 14, 15, or 16 distinct points in the Euclidean plane determines at least two distinct distances, each realized by at most n unordered pairs, where n is the size of the set. For n = 14, the minimum number of such distances is exactly three. This deduction uses the computer-assisted few-distance classification of Amit and Claude, cited below. No general solution or priority claim is made.

## 1. Pair counting

Call a distance *rare* if its multiplicity is at most n and *common* otherwise. If there are m distinct distances and at most one is rare, at least m−1 multiplicities are each at least n+1. There are n(n−1)/2 pairs available.

- For n = 14 and m ≥ 8, even *two* rare distances are impossible: among any eight classes with at most two rare ones, the minimum total is 6·15 + 2 = 92, larger than 91. Thus there are at least three rare distances in this range.
- For n = 15 and m ≥ 8, seven common distances alone require 7·16 = 112 pairs, larger than 105.
- For n = 16 and m ≥ 9, eight common distances alone require 8·17 = 136 pairs, larger than 120. If n = 16 and m = 8 with at most one rare distance, then eight common distances are impossible and 7·17 + 1 = 120 forces the unique profile (17,17,17,17,17,17,17,1). The planar diameter has multiplicity at most n by the Hopf–Pannwitz theorem, so the single occurrence belongs to the diameter.

## 2. At most seven distinct distances

Theorems 1(2), 16 and 22 and the paragraph following Theorem 22 in [Amit–Claude, *The Largest Planar Seven-Distance Sets*, v3](https://hexagonmath.org/2610.00534v3) classify these sets. The classification rules out fewer than seven distances at these cardinalities. The lattice cases are the two configurations E₁ and E₂ at n = 16; fifteen-point subsets of E₁ or E₂ and the configuration F at n = 15; and fourteen-point subsets of E₁, E₂ or F at n = 14. All configurations are taken up to similarity.

In triangular coordinates, a squared distance is a²+ab+b², where (a,b) is the coordinate difference. Counting the unordered pairs in the three parent configurations gives:

| Configuration | 1 | 3 | 4 | 7 | 9 | 12 | 13 |
|---|---:|---:|---:|---:|---:|---:|---:|
| E₁ | 33 | 24 | 20 | 24 | 9 | 4 | 6 |
| E₂ | 33 | 24 | 18 | 24 | 9 | 6 | 6 |
| F  | 30 | 21 | 18 | 21 | 6 | 3 | 6 |

These coordinates are from Section 1 and Section 8 of the classification; they are included in the [checker](check_erdos132.py). Taking a subset cannot increase a multiplicity. Since all seven classes remain present, the three classes 9, 12 and 13 are rare in every lattice case. A fourteen-point subset of E₁ has exactly three rare classes, as the checker also confirms.

The nonlattice cases are regular polygons or their listed variants. A regular polygon on 14 or 15 vertices has at most one chord of any given length per vertex in each cyclic direction, so every distance occurs at most as many times as there are vertices. Deleting a vertex of the regular 15-gon reduces the multiplicity of each of its seven lengths from 15 to 13: in the original polygon every chord class is a 2-regular graph. The regular 13-gon together with its center has six chord lengths, each occurring 13 times, and its radius occurs 13 times. The radius is not a chord length, since this would require a central angle of 60 degrees and 13 is not divisible by 6. All seven distances in each nonlattice case are therefore rare.

## 3. Sixteen points and eight distances

Suppose there is only one rare distance. By Section 1, the sole diametral pair is {p,q}. Delete p or delete q. Either resulting fifteen-point subset has at most seven distinct distances, each with multiplicity at most 17. By Theorem 16 the subset is a regular 15-gon, F, or a one-point deletion of E₁ or E₂, up to similarity.

The last three possibilities violate the multiplicity cap. The shortest distance occurs 30 times in F and 33 times in each of E₁ and E₂. In the triangular lattice a point has at most six neighbors at unit distance, so deleting one point of E₁ or E₂ leaves at least 27 occurrences of that distance.

Both deletions must consequently be regular 15-gons. Their fourteen common vertices include three noncollinear points, so their circumcircles coincide. On a given circle a regular 15-gon is uniquely determined by any one of its vertices. The two deletions must be identical, contrary to deleting distinct points. This completes the deduction.

## Verification and scope

Run `python3 check_erdos132.py` to replay the integer count checks. The checker does not re-run the upstream classification; the proof explicitly uses that result plus the classical diameter multiplicity bound. This is a partial research note, not a Lean formalization or an independently refereed result. The first question for arbitrary n, and the second (asymptotic) question, remain open.

- [Problem statement and status, Erdős Problems #132](https://www.erdosproblems.com/132)
- [Amit and Claude, classification paper and reproducibility materials](https://hexagonmath.org/2610.00534v3)
- [Earlier finite cases and proof claims](https://erdosproblems.ai/wiki/problems/distance_problems/E0132)
