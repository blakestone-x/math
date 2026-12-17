# Why pure binary trees cannot prove the sharp unaugmented K8 entropy bound

This is a limitation of a proof method, not a counterexample to the inequality. The target reads 4H(Y,D)+H(X|Y,D)≤145M for the stated measurement rows. A binary partition tree that charges only shared linear information about the output cannot reach it within a budget of 145 rows, even if the tree or a mixture of trees is chosen after seeing the law.

Two complementary proofs are included. Rank tests force all 149 rows in any fixed exact scheme of this kind. One explicit packed integer law also defeats adaptive mixtures: it forces a definite loss in their required shared-information charge while itself satisfying the target bound. Conditional information, X-dependent charges with a compensating step, and non-tree methods remain open.

- [Fixed-mixture obstruction and peeling lemma](theorem.md)
- [Adaptive-mixture obstruction](adaptive-law.md)
- [Independent mathematical audit](independent-audit.md)

The surrounding context is the [entropy formulation of arithmetic Kakeya](https://doi.org/10.1007/s10998-018-0270-z); this is a specific finite measurement configuration, not a result resolving the arithmetic Kakeya conjecture.
