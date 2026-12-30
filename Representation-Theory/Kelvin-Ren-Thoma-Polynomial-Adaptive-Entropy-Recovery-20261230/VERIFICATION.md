# Verification

**Scope:** uniform positive-power Wasserstein error using (r+1) adaptive entropy observations on (Omega_r), one deterministic Borel query scheme independent of (delta). The exponent is not optimal, and neither practical efficiency nor external review is claimed.

## Independent analytic review 1

PASS (30 December 2026). Independent direct reconstruction checked the real-multiplicity sign-count reduction from Ren §7.1, including zero padding and coincident positions; compact semialgebraic dual-price family and Wasserstein metric; same-list and arbitrary-list quantitative inverse; sublevel set measure bound; uniform pressure continuity including (x=-1); reciprocal multiplicity band and representative count; exponent arithmetic; and noise-independent Borel avoidance and minimum-residual estimator. This review found no gap.

## Independent analytic review 2

PASS (30 December 2026). Direct source comparison and independent inequality reconstruction confirmed the finite real-weight extension; the strict Chebyshev determinant and Rolle argument for derivative zeros; continuity and semialgebraicity of the dual price maximum over the middle half of each sample gap; the zero-free-interval integration argument and the polynomial sublevel bound; pressure Hölder estimates and Wasserstein coupling; compact ordered-list representatives, empty-band pigeonhole argument, and all constants/exponents. The reviewer checked that the measurable bad sets use the actual compact candidate set rather than discontinuous representatives. The reviewer explicitly limits the result to a positive-power bound, not optimal error.

## Endpoint and semialgebraic checks

The author independently derived a second pressure regularity argument, included in the manuscript, directly differentiating (v=z[1+x(1-v^2)/2]). The inverse derivative is globally bounded and (v) is uniformly Lipschitz in (x). Splitting the pressure integral at a logarithmically distant negative price gives a half-Hölder bound including (x=-1). The referee checks used Ren's Eq. (3.3) instead, so the kernel continuity has two mechanisms. The entropy curve itself is not assumed semialgebraic; only the dual price and finite-atom Wasserstein distance are.

## Prior art and exact source

- [G.-z. Ren, arXiv:2612.46390v1](https://arxiv.org/abs/2612.46390), DOI 10.48550/arXiv.2612.46390; submitted 29 December 2026, 11:05:33 UTC. Only v1 was listed on the author-side recheck. Lemma 3.1, Lemma 3.3, Section 7.1 and Section 7.2 provide the pressure, variation-diminishing, qualitative consistency and Borel avoidance machinery. Theorem 1.11 supplies the minimum query count and consistency; the final question in Section 7 is about optimal worst-case error for three queries.
- [E.D. Sontag, For differential equations with (r) parameters, (2r+1) experiments are enough for identification](https://doi.org/10.1007/s00332-002-0506-0), Journal of Nonlinear Science 12 (2002), 553–583, gives a generic exact analytic identification theorem and is cited by Ren. It does not establish this noisy adaptive modulus.
- Bochnak, Coste and Roy, *Real Algebraic Geometry*, Springer, 1998, Theorem 2.6.6 supplies the classical semialgebraic Łojasiewicz inequality.

Rolling 90-day and older searches of exact title, source identifier, Thoma entropy adaptive recovery, three adaptive entropy queries, power-law/Hölder stability and semialgebraic inverse methods located no matching earlier rate theorem. Search of the canonical research repository at revision 00753821e047669be09911064d82ebc46db292b0 returned no exact source identifier/title match. These checks do not establish definitive external priority.

**Verification level:** two independent internal analytic audits; no Lean proof, numerical experiment, or external referee endorsement. The main result is not a solution to the sharp-rate question.
