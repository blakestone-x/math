# Polynomial strategy catalogues for finite-output Gelfand–Pinsker channels

A fixed strategy alphabet, polynomial in the state and input alphabet sizes for fixed output size and number of expected costs, suffices for the exact single-letter optimization. The construction is independent of the state prior and budget values.

The catalogue is optimal for universal posterior-weighted feature preservation: its cardinality equals the number of vertices of the unweighted sum of the state feature polytopes. A central arrangement with H comparison hyperplanes in dimension d=q−1+k yields at most 2 sum_{j=0}^{d−1} binom(H−1,j) strategies, except the singleton case H=0. Rational two-input examples attain the bound. Rational construction is polynomial for fixed d. The resulting concave optimization has polynomial size; without costs, additive approximation is polynomial in input bit length and 1/epsilon for fixed q.

Prior: [Spivak–Permuter, arXiv:2612.46112v1](https://arxiv.org/abs/2612.46112), Theorem 1/Corollary 1 (binary-output no-cost sufficient strategies) and Section V (larger outputs); [Dupuis–Yu–Willems, ISIT 2004](https://www.comm.toronto.edu/~weiyu/absummary_2.pdf), Theorem 1 and equations 2–4 (full exponential strategy formulation and decoder variational objective). Classical Minkowski normal fans and arrangement counting supply the geometric ingredients.

Scope: not a minimum active auxiliary-support theorem, not an induced-degradation theorem, not a new operational coding theorem, and not a constrained bit-complexity or exact transcendental optimization claim. Independent analytic checks and finite exact geometry diagnostics are described in VERIFICATION.md.


[Compiled proof](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md) · [Exact checker](independent-checker.py).

[Cost-constrained additive FPTAS companion](Rational-Cost-Constrained-Additive-FPTAS/README.md): extends polynomial bit-time approximation to affine expected-cost constraints while preserving exact rational feasibility.
