# Algebraic versus non-D-finite mesh-pattern distributions

This paper proves a decidable dichotomy for full joint distributions of fixed MSO tuple queries on finite ranked regular tree languages without unary nodes. Such a distribution is algebraic if and only if it is D-finite if and only if every query has uniformly linear output size. The proof transfers the effective ambiguity and bounded-fiber MSO reparameterization theorems of Gallot–Lhote–Nguyễn into a weighted deterministic tree grammar, and uses a formal superfactorial-growth obstruction in the converse.

Canonical substitution trees give the same criterion for mesh patterns on every permutation class with finitely many simple permutations (effective with finite basis and simple-label data). At length two on separable permutations:

- The distribution is non-D-finite precisely when each selected point has a clear opposite diagonal pair of incident mesh cells. Such patterns attain order-quadratic occurrences by two monotone blocks.
- Every other pattern has at most one completion after fixing the opposite point, hence at most (n-1) occurrences even on arbitrary permutations of size (n>0), and has an algebraic distribution on separables.
- Of 1024 individual length-two patterns, 232 are non-D-finite and 792 algebraic (116/396 per underlying permutation).
- Independent of growth, exact finite-size joint distributions for any fixed finite collection of tuple queries are computable in polynomial bit time in the size parameter, with a possibly large formula-dependent exponent.
- Fixed-count slices, residue classes and mixed factorial moment size series are algebraic.

**Source and scope.** Gao–Kitaev–Li–Li, [arXiv:2610.08865v1](https://arxiv.org/abs/2610.08865v1), Section 5, leaves fourteen distribution classes to enumerate. Our theorem classifies the algebraicity of every one of their individual patterns and gives a general coefficient algorithm; it does not claim fourteen explicit closed-form generating functions or new equidistribution identities. Mandatory close prior: Gallot–Lhote–Nguyễn, [arXiv:2501.10270v5](https://arxiv.org/abs/2501.10270v5), Corollary 3.12 and Theorem 3.13 (version 1 Corollary 33/Theorem 34). The paper credits the classical MSO/tree-automata and finite-simple permutation literature, including the adjacent Marström–Räty and Jelínek–Opler results. No claim is made for unbounded simple quotients, uniform polynomial complexity in query input length, external acceptance, or mathematical priority.

The two exact diagnostic checkers confirm the finite cases only. The analytic/combinatorial proofs in `paper.tex` establish the infinite statements. See `VERIFICATION.md` for test scope and internal independent proof reviews.
