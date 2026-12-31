# An operator-theoretic criterion for second-order Fréchet differentiability

This note extends Wang's December 2026 infinite-dimensional Alexandrov theorem in three precise directions:

1. **Any real Banach space:** if a bounded operator into a Hilbert space is noncompact, then there exists a globally convex C¹,¹ function on the space with no point of second-order Fréchet Taylor differentiability.
2. **Separable smooth spaces:** if an equivalent squared norm is C² away from zero with bounded Hessian, the universal dense second-order Fréchet property is equivalent to compactness of every bounded Hilbert-valued operator. Every second derivative that exists for a convex function is then compact.
3. **All separable closed subspaces of real Lᵖ, p>2:** the property holds precisely when the subspace contains no isomorphic copy of ℓ². This includes all closed subspaces of ℓᵖ, but excludes nonatomic Lᵖ([0,1]).

The necessity proof constructs an explicit positive-part quadratic pullback along asymptotically orthogonal image directions. The sufficiency proof transfers [Wang, arXiv:2612.00623v1](https://arxiv.org/abs/2612.00623v1), §3.2, by replacing the smooth regularization and applying the classical positive-form Hilbert factorization. The original scalar example by [Deville–El Haddad, Proposition 4.4(1), 1995](https://doi.org/10.1017/S0004972700014076), the Deville–Godefroy–Zizler variational principle, Kadec–Pełczyński and Johnson–Odell are fully credited.

The converse is not claimed for arbitrary nonsmooth Banach spaces. The theorem concerns second-order Taylor expansions, not differentiability of the derivative mapping.

See `paper.tex` and `VERIFICATION.md`. Two independent analytic checks passed; there is no machine-formalization or external peer-review claim.

[Paper PDF](paper.pdf) · [TeX](paper.tex) · [Verification](VERIFICATION.md)
