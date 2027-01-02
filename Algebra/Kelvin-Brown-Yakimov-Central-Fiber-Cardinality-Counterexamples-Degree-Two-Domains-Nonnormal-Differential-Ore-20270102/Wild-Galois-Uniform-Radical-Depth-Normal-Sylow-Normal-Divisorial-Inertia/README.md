# Uniform radical depth for wild Galois matrix orders with normal Sylow and divisorial inertia

**Status:** complete prose theorem, independently internally audited; external review pending. January 2, 2027.

Let C be an excellent regular local domain of positive characteristic p, S its normalization in a finite Galois extension L/Frac(C) of degree n, and R a finite unital C-subalgebra of b-by-b matrices over S. Assume the Sylow p-subgroup is normal and each divisorial inertia subgroup is normal in the full Galois group. Then the radical depth of R/mR has a uniform bound depending only on b,n, regardless of dimension, branch intersections or Cohen–Macaulay defect. In particular this includes nonabelian p-groups all of whose subgroups are normal, such as Q8 × (C2)^a in characteristic two.

The new ingredient is a common tame intermediate: take T to be the normalization in the fixed field of the wild Sylow subgroup. For each global normal subgroup, the associated p-group torsor on its affine purity open has a free underlying T-localized module by trivial-quotient filtration. Scale a basis to obtain a finite free full order. Combine these orders into F, a finite T-subalgebra of S with at most n^(2^n) T-module generators. Purity identifies every local inertia group using divisorial groups, so Spec(S)→Spec(F) is a universal homeomorphism. A common Frobenius power lands in F. A faithful module and free T-presentation permit a bounded-size matrix lift over T; the earlier tame invariant-word theorem applies.

**Prior results credited explicitly:** [all finite abelian positive-characteristic depth](https://github.com/blakestone-x/math/commit/00dbaa22cd1acf017c31f6fc8d44e37ce66e453e) (stronger generator bound for its scope); [tame integral-word theorem](https://github.com/blakestone-x/math/commit/c3f2e12f57627529d390ecda01894fe7ab527ebf), and classical modular representation theory, purity, invariant residue fields, and Frobenius factorization. The novel extension is the bounded presentation over a common tame normalization, even when this intermediate itself is not free over C.

**Limits:** No general wild nonabelian theorem without the normality hypotheses. No assertion that F is free over C, or that S is free, Cohen–Macaulay, or has bounded fiber dimension. No uniform numerical exponent for the Frobenius contraction; the argument needs only existence, and the matrix size is independent of that exponent. No numerical value asserted for the earlier word-bound function.

See paper.tex / paper.pdf and VERIFICATION.md.
