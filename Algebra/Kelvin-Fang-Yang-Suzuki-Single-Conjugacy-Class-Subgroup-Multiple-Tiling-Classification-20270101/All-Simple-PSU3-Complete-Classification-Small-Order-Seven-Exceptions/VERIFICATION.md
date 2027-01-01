# Verification

## Mathematical scope

The proof handles every simple PSU₃(q), q≥3, in all characteristics. The general argument works for q≥7 and q=4. The small q=3 case uses an exhaustive matrix enumeration and maximal-subgroup list, including all 14 classes and both order-seven classes. The q=5 case combines the general Borel and nonisotropic-point exclusions with the known A₆.2₃ and A₇ maximal-subgroup lists and exact all-class coset tests. All proper subgroups of potentially tiling maximal factors are covered by the mathematical arguments; this is not just a maximal-factor classification. The finite programs certify coset intersections, not the established classification of maximal subgroups.

The mathematical argument was independently checked by multiple nonauthor reviewers; all scopes passed. Exact external source checks included the maximal-subgroup lists, the source character criterion, and the outer-automorphism transitivity of the three A₇ subgroup classes. The exact finite checks were replayed independently in separate runs, including both scripts by root and nonauthor reviewers; substantive output matched literally.

## Reproduce

From this directory, with Python 3:

```sh
sha256sum q3.py q5.py
python3 q3.py > q3-replay.txt
python3 q5.py > q5-replay.txt
diff -u q3-output.txt q3-replay.txt
diff -u q5-output.txt q5-replay.txt
```

Exact source SHA-256:

- q3.py: c16ecae4fc347918ce5c3f860e787aa851da6db41fbcd98dddd427fe89d4bae7
- q5.py: dcb21f6e80fd4dcf1a0e63da4f1b08e5522a8483d7347cbee06ad68f7fb2b0a9

The q=3 script has 45 substantive output lines and checks 6048 group elements, 14 conjugacy classes, 28 isotropic points, the 216-, 24-, and 96-order candidate subgroup cases, all 36 cosets of the selected order-168 subgroup where needed, and all cosets of its Sylow-seven subgroup and normalizer for both order-seven classes. The latter two subgroup types fail. Both order-seven classes succeed for the order-168 maximal subgroup, every coset containing exactly 24 elements of the class.

The q=5 script has 36 substantive output lines and checks 126000 projective group elements, 14 complete conjugacy classes, all 50 cosets of the selected maximal A₇, and both order-seven classes over all 750 cosets of each of the two order-168 subgroup representatives. The latter two cases have nonconstant intersections, ranging from 15 to 32 rather than constant 24. The two distinct A₇-conjugacy classes of the order-168 subgroups are verified by computing 15 conjugates apiece. Both order-seven classes succeed for A₇, every coset containing exactly 360 elements of the class.

All finite-field arithmetic is exact, over fields with quadratic generator i satisfying i²=2, using literal subgroup generator matrices. Neither script randomly samples group elements for its certificate. No floating-point or unverified solver assertion is used.

## Dependencies and novelty qualification

- Fang–Yang arXiv:2612.34750v1 Lemma 2.1 / Corollary 2.2 and Problem 1.2.
- Lu–Zhang–Zou arXiv:2403.00240v1 Lemma 3.1 and Table 1; classical maximal subgroup classification of Bray–Holt–Roney-Dougal. The point and triangle geometry is also in Montanucci–Zini.
- CTblLib 1.3.10 maximal subgroup data for U3(3), U3(5), A6.2_3 and A7.
- Brouwer–Ivanov, DOI 10.1007/s10711-022-00738-y, Section 2 (P2).
- The related Suzuki and small Ree results are separately credited at immutable repository versions in the paper.

The recent and older literature searches identified established tools and subgroup data but no identical complete PSU₃(q) tiling theorem. Absence of a located duplicate is not a guarantee of absolute priority. This classification is for the unitary family only and does not claim to solve Fang–Yang's problem for all simple groups. It is a mathematical proof supported by exact finite computation, not a fully formalized machine-checked proof or externally referee-accepted paper.

