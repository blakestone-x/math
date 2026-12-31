# Exact CP rank with symmetrizable pair interactions

An exact restricted answer to Putievskiy's higher-dimensional CP-rank question. For a three-way cube generator with zero triple contrast, invertible pair matrices A, B, C, and symmetric S = A^{-T} C B^{-1}, the recursive tensor is equivalent to a signed-star tensor on qr nonanchor directions, where each mode has q+1 generator coordinates and r digit levels.

The signed-star tensor has ordinary and weighted symmetric rank 2m exactly when the diagonal quadratic form Q(t)=Σ w_i t_i² represents the central scalar at a nonzero vector; otherwise its rank is 2m+1. This holds over every infinite field of characteristic different from 2 (the recursive capacity must be nonzero in the field). Weighted symmetric rank is understood as weighted pure tensor rank, not an unweighted cube decomposition. No polynomial/tensor diagonal identification is used in characteristic 3.

Over the reals, the exact rank is 2qr for mixed signature; for definite sign ε it is 2qr if ε γ>0 and 2qr+1 otherwise. Over the complexes the rank is 2qr if qr≥2, with the stated one-direction exception. As a consequence, the definite real cubic x0(x1²+...+xm²) has ordinary and Waring rank 2m+1, giving an independent proof of the value asked for in Carlini–Guo–Ventura Remark 5.4 and reported subsequently by Shitov (2020, p.3; repeated 2024, Introduction, DOI:10.13140/RG.2.2.17574.13125). The known real rank report and complex results are credited; no first all-n real value or still-open claim is made; we do not claim the first correct complex Coppersmith–Winograd rank.

- [Putievskiy 2612.48704](https://arxiv.org/abs/2612.48704), Remark 7.10/Conclusion explicitly leaves CP rank open; matrix flattenings are already solved.
- [Carlini–Guo–Ventura 1512.04905](https://arxiv.org/abs/1512.04905), Proposition 5.2, Proposition 5.3, Remark 5.4 and established complex rank results.
- [Landsberg–Michałek 1504.03732](https://arxiv.org/abs/1504.03732), classical substitution technique and conflicting historical complex rank statement, already contradicted by established Waring ranks and later ordinary-rank examples.

Run `python checker.py` for exact rational and symbolic checks, including all 5040 zero-fixing binary cube permutations (336 meet the hypotheses, 228/108 rank classes). The proof is analytic; the checker is supporting verification, not empirical rank fitting.

Not claimed: arbitrary CP rank, nonsymmetric S, singular pair matrices, nonzero triple contrast, finite-field rank, or new general Waring theory.


[Proof PDF](paper.pdf) · [Verification](VERIFICATION.md)

**Forest pair interactions (all fields):** [Exact ordinary CP rank and recursive formula](Forest-Pair-Interactions-Exact-CP-Rank/) treats arbitrary rectangular and singular edge blocks, all singleton and central terms, and forest pair support. The formula is exact even in positive characteristic with the scalar/geometric-sum correction. This is distinct from the preceding triangle theorem.

**Nonsymmetric pair stars:** [Alternating-defect theorem](Nonsymmetric-Pair-Star-Alternating-Defect/) gives exact base CP rank 2m+1 for alternating rank two and general bounded rank in terms of higher alternating defect, with recursive bounds. Classical determinant case and substitution are credited.

**Triangle with attached trees:** [Exact rank with the attachment removing scalar defect](Triangle-Core-Attached-Trees-Exact-CP-Rank/) extends the invertible symmetrizable triangle to arbitrary nonzero attached tree edges over infinite fields of characteristic not two, including singular rectangular tree matrices. Exact recursive formula and constructive rational checks.

**Recursively matching-cut graphs (all fields):** [Exact CP rank, including all hypercube subgraphs, triangle-free cacti and Cartesian products](Recursive-Matching-Cut-Graphs-Exact-CP-Rank/) is the broader closure of the earlier forest formula. It includes arbitrary singular/rectangular edge blocks and positive-characteristic recursive scalar correction. The known six-party rank-eight K3,3 obstruction is outside the class.

**Matrix-aware exact closure:** [Direct incident-image peeling and separated cuts](Matrix-Aware-Direct-Image-Peeling-Separated-Cuts/) generalizes the matching-cut criterion from graph structure alone to fixed edge-image subspaces. It includes dense graphs with independent ports and strict examples with triangles and no initially peelable vertex, over all fields.
