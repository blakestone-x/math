# Complete conjugacy-class subgroup multiple tilings of simple PSU₃(q)

For every prime power q≥3, this theorem classifies all positive multiple tilings of PSU₃(q) by a conjugacy class and a subgroup. It answers the unitary rank-one family of Fang–Yang's Problem 1.2, not the general classification of all finite simple groups.

Apart from the whole-group factor:

- The Borel stabilizer of an isotropic point is a tiling factor exactly for classes with one isotropic fixed point. Writing d=gcd(3,q+1), the allowed types are one transvection class (multiplicity q−1), d regular unipotent classes (multiplicity q(q²−1)/d), and (q+1)/d−1 mixed classes (multiplicity q²(q−1)).
- At q=3, either order-seven class tiles with a maximal PSL₂(7), of order 168, multiplicity 24.
- At q=5, either order-seven class tiles with every maximal A₇ in its three conjugacy classes, order 2520, multiplicity 360.
- Every proper factor is maximal; there are no further cases.

The generic proof uses explicit Hermitian coordinates, the established maximal-subgroup classification, and a principal-series character. Both exceptional finite cases use exact finite-field matrix and full class–coset counts, with subgroup-type coverage deduced from established maximal-subgroup lists and, at q=5, the known outer automorphism permutation on the three A₇ classes.

## Files
- paper.tex / paper.pdf: complete theorem, proof, finite certificates, references, and scope.
- q3.py, q5.py: exact Python 3 verification of the two finite cases; no external dependencies.
- q3-output.txt, q5-output.txt: actual replay outputs.
- VERIFICATION.md: evidence and reproducibility.

Source: T. Fang and Y. Yang, [Tiling factorizations of the symmetric group by a conjugacy class and a subgroup](https://arxiv.org/abs/2612.34750v1), Problem 1.2, Lemma 2.1, Corollary 2.2. The existing character criterion, classical subgroup lists, and related work are explicitly credited. This result is source-relative and does not claim absolute priority or external referee acceptance.

