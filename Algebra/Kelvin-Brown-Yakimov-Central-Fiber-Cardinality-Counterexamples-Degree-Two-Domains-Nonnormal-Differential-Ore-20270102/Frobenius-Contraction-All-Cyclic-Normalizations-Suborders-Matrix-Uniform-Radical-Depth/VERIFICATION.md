# Verification

## Mathematical audit

- Exact 14,287-byte private proof underwent two independent full mathematical cold audits (Matroid and Jordan), both **PASS**; lead independent reconstruction also PASS.
- Reviewed: finite bad height-one conductor support, lifting residual separable tuples and iterated Frobenius contraction; flat relative Frobenius of regular C and injectivity using finite separable L/K; entrywise (not matrix-power) Frobenius for noncommutative matrix subalgebras; exact residue-algebra field Frobenius scalar extension and descent; compatible affine Artin–Schreier–Witt representatives on nested branch complements and monic triangular free order construction; inertia field residue separability even over imperfect residue; coprime tame/wild contraction.
- Exact 22,227-byte LaTeX has been frozen. Final-source fidelity verified by an independent reviewer; root compiled the materialized source twice (one terminal newline added), obtaining a seven-page PDF with no final warnings, and inspected all rendered pages. Analytic theorem: no numerical or Lean proof claim.
- Prior absolute matrix theorem, actual [pinned public source](https://github.com/blakestone-x/math/blob/526e505b9225b35ea398141589c695ce1d625fac/Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102/Absolute-Uniform-Loewy-Bound-Integral-Matrix-Azumaya-Lattices-Smooth-Surfaces/paper.tex), blob SHA `1923693406bb8138a30ca6bd2765580619686e8a`, Theorem 1. The rank bound is applied to an actual integral matrix embedding after relative Frobenius, not to merely generic splitting.
- Direct primary checks: [Kunz, Stacks 0EC0](https://stacks.math.columbia.edu/tag/0EC0) (flat regular Frobenius); [purity, Stacks 0BMB](https://stacks.math.columbia.edu/tag/0BMB); [Saïdi, math/0405529v1 §2](https://arxiv.org/abs/math/0405529v1) (affine Witt H¹=0 and triangular monic equations); [Stacks inertia §15.115 Lemmas 15.115.9, 15.115.11](https://stacks.math.columbia.edu/tag/09E3) (inertia fixed field etale with purely inseparable residual remainder; inertia surjectivity under Galois restriction); Roberts tame abelian normalization [primary source](https://www.jstor.org/stable/2042312). These are credited classical inputs.

## Repository and novelty screen

Canonical prior depth pin `858dcb59b0ad465cd7a3646cf3c7c9e7333f68aa`; fresh actual live main `daf6836e229d28f5a90136993c4e0e85cda068bd` at 09:49 UTC, January 2. Exact comparison: 9 commits, 99 changed files, no overlapping Frobenius-contraction depth theorem. The older depth theorem handles defect at most one; the original integral matrix theorem requires integral embedding. Neither claims this all-cyclic, arbitrary-defect, arbitrary-dimension suborder result. The matrix-word theorem and known cyclic star width results are used as prior, not reproduced as new.
 
Rolling 90-day (October 4, 2026 to January 2, 2027) and older targeted primary searches for relative Frobenius contraction of finite orders, cyclic AS-Witt normalization, ramification purity and fixed-rank radical-depth bounds over regular centers produced adjacent classical results, no identical contraction theorem or all-cyclic suborder depth bound. Search is a novelty screen, not proof of priority.

Explicit open limits: noncyclic residue configurations not automatically captured by one free order; arbitrary PI orders with only a generic splitting field; mixed characteristic. No claim of external acceptance or unrestricted uniform smooth-center depth theorem.

