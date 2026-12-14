# Dependencies, scope and replay: 2704

This is a constrained version of the distance-count question, with rare meaning multiplicity at most the total population as in [Erdős–Pach #132](https://www.erdosproblems.com/132). It does not address the unrestricted conjecture. The arguments distinguish self-lists, mixed lists, their union and the global multiplicity filter. In particular the exact finite three-list answer is not an exact answer for the union at arbitrary radii.

## Context and differences

Literature and repository comparison on 2026-12-14. The earlier fixed-shell estimates already imply the leading scale when the populations are free to balance. Result 1799 gives the two-shell lower bound $a+b/2-O(n^{2/3})$ under a linear distance budget (automatic for candidate near-minima). Result 1801 gives $3(a+b)/4+O(1)$ for the free-population minimum at two shells and an aligned-grid inverse result close to that scale. Result 2053 treats growing shell counts and 2041 gives two rare distances on at most two shells at every order $n\ge5$. None of those statements is being claimed anew.

Here prescribing **both** populations leads instead to a joint angular minimization, a bounded-error answer for the global minima uniform in the population ratio, an exact answer without coincidences in the indicated transcendental regime, and a nested-grid transition. In particular the difference from the earlier separate-list bound can be linear. The comparison is not a priority claim. No external peer review or formal proof is claimed.

For comparison, [Pach and de Zeeuw, Theorem 1.2](https://arxiv.org/pdf/1308.0177#page=2) explicitly except concentric circles in the two-curve **between-set** distance problem. For related angular comparisons see [Cinna Davis, Fishburn's regular-polygon threshold, §§3–4](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/). The translated-graph method used in 2698 is discussed there and in its source notes. The single-sumset minimization literature includes [Eliahou, Kervaire and Plagne](https://www.sciencedirect.com/science/article/pii/S0022314X0300060X) and [Eliahou and Kervaire](https://www.sciencedirect.com/science/article/pii/S0021869305001353). The objective here couples two self-difference sets and a mixed difference set, not the minimum of one sumset.

## Proof inputs

* [Kneser's addition theorem, as stated by Matt DeVos, Theorem 1](https://arxiv.org/pdf/1303.3539#page=1): apply it to $X$ and $-Z$. The subgroup is the exact stabilizer of their sum. For the mixed-support holes in (8) this is **not** necessarily the subgroup used in (9).
* [Giorgis Petridis, Theorem 1.2](https://arxiv.org/pdf/1101.3507#page=2): the abelian-group Plünnecke–Ruzsa bound on $|kV-lV|$ with $k=2,l=1$. It is applied in the angle group, before lifting points to the real plane.
* 2698 §1, equation (4): only its explicit incidence inequality on a bounded real cosine locus is used. The angular full-support proof follows 1799 §3 with a common union of two angle sets to display constants.
* 1801 §2: only its 12 common lengths bound for torsion rotations is used. Its input is [Beukers and Smyth, §4.1](https://webhomes.maths.ed.ac.uk/~chris/preprints/beukers_smyth.pdf#page=7). The Laurent curve comparing distinct unordered radius pairs is irreducible of Newton area two by the discriminant check in 1801. At most 44 cyclotomic pairs occur; each common length other than at most two endpoints supplies four, so $4T-6\le44$. This bounds common lengths, not incidences. The other parts of the earlier stability theorems are not needed.

Repository theorem files pinned at one revision:

* [1799](https://github.com/blakestone-x/math/blob/d8876069316b8f871fffc3e97c01d679e8a7828f/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md), SHA-256 `cb09baee82e6624a6e75ba24291e73ca35bc261e269989a2c5fc03a66ea14eef`.
* [1801](https://github.com/blakestone-x/math/blob/d8876069316b8f871fffc3e97c01d679e8a7828f/Erdos-132-convex-lattice/concentric-shell-extremizer-stability-1801/theorem.md), SHA-256 `81d0cafd521bcaa0d95c80cd94e3d28b8699cef8ee46b9dcef211636a622b270`.
* [2041](https://github.com/blakestone-x/math/blob/d8876069316b8f871fffc3e97c01d679e8a7828f/Erdos-132-convex-lattice/two-concentric-circles-all-orders-2041/theorem.md), SHA-256 `3a10702137e8b962cb63a12e9069420bff6c2e3b850680d3bbb129d843c7cc8a`.
* [2053](https://github.com/blakestone-x/math/blob/d8876069316b8f871fffc3e97c01d679e8a7828f/Erdos-132-convex-lattice/popular-angular-differences-growing-circles-2053/theorem.md), SHA-256 `b359b41b27b7d8de9e8bb3200c2c6f7b9c8ca110147027bde78a24ce99d5b7e4`.
* [2698](https://github.com/blakestone-x/math/blob/d8876069316b8f871fffc3e97c01d679e8a7828f/Erdos-132-convex-lattice/concentric-circles-rare-distances-2698/theorem.md), SHA-256 `976d2d9d4c7847a3d279d2c6020aed0966fd5ac290f4b530504800bb3e8f9986`.

## Reproduction

Run `python3 -IB verify.py` from this directory with assertions enabled; compare standard output to `replay.txt`. The Python standard library suffices.

* The arithmetic checks cover $1\le b\le a\le256$, together with rational checks at the explicit cutoff and the two algebraic-ratio coincidences.
* For $a\le64$, every minimizing $h$ in (1) is used in the cyclic construction, representing a half-step exactly by doubling the group order.
* For each cyclic order 1 through 9, every pair of nonempty subsets with $a\ge b$ and $0\in A$ is checked, including overlaps of angular coordinates on different shells. Any pair can be simultaneously translated to such a representative. Negation-orbit counts compute the list sizes exactly.
* Additional tests force holes in the mixed support and include examples with one missing residue and $b=1$. The checks are finite diagnostics, not a substitute for the proof on arbitrary angle sets.
