# Verification record

Status: independent internal dual PASS for the full uniform residual theorem and resulting ordinary dihedral classification. No Lean formalization, no external review or absolute priority claim.

## Uniform certificate

For k=K+24n, K=51 or57, each of four high-bit arrays is split into 36 intervals with a literal base word and a two-bit repeated insertion. The affine branch verifier proves each modular quotient and each repair equality or inequality throughout n≥1 and 0≤i<n. The cyclic-group-ring verifier proves the rotation and reflection input lists and the two output lists, using exact endpoint coefficient cancellation and orbit totals.

Author checker:
- K51: 900 streams, four multiset identities with 450 terms and 450 endpoint keys each; 17,627 range-test calls, 6,748 equality decisions.
- K57: 972 streams, four identities with 486 terms and 486 keys each; 16,316 range-test calls, 6,316 equality decisions.
- All eight identities: zero nonzero coefficients, zero orbit discrepancies.
- Six lower k=3,9,27,33,51,57: 2160 inputs, 6480 values, direct group permutations.
- Fixed literal word replay k≥51 through 2000 (no BFS), 163 cases, 1,995,156 inputs, 5,985,468 output values. Includes two finite lower cases.

## Independent internal audits

Fresh referee: BigInt affine cone and cross-determinant endpoint keys, independent DSU finite-witness construction; eight symbolic identities PASS. Independently performed 17,667/16,354 cone checks and 6,754/6,322 equality decisions for K51/K57, respectively. Six lower cases 2160 inputs plus 123 larger cases 1,473,012 inputs / 4,425,516 outputs.

Independent stitching reviewer: eight symbolic identities PASS, 21,269/20,240 range checks and 6,756/6,324 equality decisions; replayed author literal-word range of 163 parameters. Counts reflect differing validation implementations and not disjoint mathematical coverage.

Both reconstructed the parity-resolved rotation and reflection product lists, exact repair and stream indexing, affine-range lemmas, group-ring orbit criterion, and lower finite cases. Both verified the odd cyclic normal lift and powers-of-three congruence argument. No mathematical claim based on finite extrapolation.

## Prior art and scope

Evans 2016, JCMCC 98, 391–403, [direct scanned primary source](https://combinatorialpress.com/article/jcmcc/Volume%20098/vol-098-paper%2026.pdf), pp. 395–400: Lemma 1 supplies normal odd cyclic subgroup lift when the order is coprime to six; Theorem 10 excludes D8/Q8; Theorem 11 includes D4u, D12u, D16u, D24u for gcd(u,6)=1. These known families leave higher 3-valuation odd-index residuals. Prior Kelvin coprime-three commit e6bb68cf7169ed2a56f42d058d0c604c969e50f4 and divisible24 commit 4e1dd10c8e8988c919893a52ba2cb1da4a2bf264 supply other orders. Necessary Hall–Paige covers cyclic Sylow two-subgroup negatives.

Current 90-day and older exact searches returned Bastide et al. arXiv2510.18529v4 Dec13 (cyclic), ACG 2025 (2-groups), and JCMCC 128 (2026) Strong complete mappings – existence and applications (abelian; primary full HTML contains no dihedral discussion). No exact higher-three or full ordinary-dihedral classification match was located. Canonical current check at 09:00 included leading commit 43e6e517375ef450c70cfdd37b46311253d5af76, previous dicyclic/nilpotent work but no duplicate full ordinary dihedral result. Inaccessible Evans 2018 book precludes absolute priority or historical-first statements.

The exact conclusion is all ordinary finite dihedral groups of order at least four. Earlier full dicyclic classification is credited, and no general generalized-dihedral or all-group claim is made.

Root compiled twice and visually inspected all seven pages; SHA-256 `a2402abace4e3ee8e45f827f5d117ea382d10781860352cde2a0b8d93c54fc9d`. Root actually ran both original JavaScript checkers, both terminal PASS with the exact same counts. Independent second receipt separately preserved.
