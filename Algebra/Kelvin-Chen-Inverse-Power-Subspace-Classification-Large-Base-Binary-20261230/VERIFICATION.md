# Verification

Two independent analytic reconstructions passed the large-base classification, form parameter classification, and complete dimension-two result for all powers of two. Reviewers separately checked the subspace polynomial, leading-term cancellation even for repeated denominators, all residue and spanning arguments, the generalized Moore root bound, trace form and rank conditions, Chevalley–Warning, signed-digit separation, and binary quadratic/Vieta proof including the even-degree collision exception. The source Proposition 4 sum condition and Lemma 7 left-radical condition are explicit in the manuscript.

One independent reviewer also built finite fields and performed exact bounded checks using the included JavaScript program. It uses binary Rabin irreducibility and multiplicative primitive/cycle checks, enumerates normalized subspaces via quotient reduced-row-echelon forms over the embedded base field, and tests both distinct-image cardinality and actual span.

Run:

```sh
node checker.js
```

Recorded result:
- 144,322 binary point/exponent-parameter checks, 84 positives, no disagreements, ambient degrees 2–13 and every coprime exponent parameter.
- 24,366 normalized large-base space/parameter checks, 30 positives, no disagreements, q = 4,8, n = 3,4,5, and 2 ≤ r ≤ min(n,q/2), all coprime parameters.

Binary counts are point/parameter checks and include multiple normalizations per plane, not distinct-plane counts. These finite diagnostics test the subspace theorems, not the form parametrization (which has independent analytic verification). They are not proofs, not unrestricted exhaustive checks, and not external referee or kernel verification.

Primary source verification: Chen arXiv:2612.46533v1 §2, Proposition 4, Lemma 7, Theorem 9, Corollary 10 and subsequent question, Proposition 11, Theorem 23, Lemma 25, Theorem 26; Chase–Lisoněk arXiv:2110.15582v1 §3, Lemma 3.5, Corollary 3.6 and Problem 3.7. Rolling recent and older searches did not identify the same arbitrary-coprime-exponent theorem, including exact source-ID registry queries. This is provisional priority, not an assurance that all related literature has been found.

The separate binary high-rank obstruction also received two independent analytic PASS reviews. They checked indicator-polynomial reduction at zero, distinct-exponent coefficients via generalized Moore determinants, cyclic carries, the no-extra-carry boundary condition, ordinary consecutive Moore index set for k=±2, the degree-five single-bit coefficient, and the even-degree collision argument. The independent exact arithmetic checker `high-rank-checker.js` runs with Node and recorded 68,514 cyclic-carry cases, 2,104 boundary checks, 48 ordinary k=2 checks, and 930 independent basis pairs in F32, with no contradictions. These are arithmetic diagnostics of proof mechanisms, not a census of all high-rank subspaces. The proof excludes proper binary spaces of more than half dimension except the known cubic trace-zero plane; it leaves the other dimensions unresolved.

Independent root replay of both staged exact Node.js checkers reproduced every reported count. Staged checker SHA-256 a30d6b1817c40e171a2921d783e654c75e459ed85babf7b6363112c023bca0c4; high-rank-checker SHA-256 93e922f36a8b6b4bed785ede0c01aec818edeb3c50651010fecdaad0ad3677ff. Final seven-page TeX compiled twice and visually inspected, no undefined references or overfull warnings.
