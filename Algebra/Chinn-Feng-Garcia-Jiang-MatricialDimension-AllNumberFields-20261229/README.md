# Computing matricial dimension over any number field

**Claim (algorithmic, numerical semigroups).** For every numerical semigroup specified by finitely many generators and every effectively specified number field, a single terminating algorithm determines the smallest matrix size whose integral powers occur exactly at the prescribed exponents. It also produces a minimum-size representing matrix.

**Source question.** Chinn–Feng–Garcia–Jiang, [Numerical semigroups from rational matrices IV](https://arxiv.org/abs/2510.15209), Bulletin of the Australian Mathematical Society 114 (2026) 333–348, introduction, identifies exact determination of arbitrary matricial dimension as open. The source computes small Frobenius-number/genus classes. [Chinn–Garcia–Tanaci–Zhu](https://arxiv.org/abs/2612.41322) recently extended the dimension-two classification to number fields and established field dependence in higher dimension.

**Mechanism.** Encode all generator integrality and finite gap nonintegrality conditions in the decidable first-order ring theory of finite adeles. Uniform local valuation-ring formulas capture all finite primes, including ramified primes. The polynomial membership conditions are open in the appropriate local topology, so elementary simultaneous approximation returns a field-valued matrix from an adelic witness. The existing multiplicity bound terminates the dimension search.

**Scope.** Exact computability, not an efficient runtime, explicit numerical classification, or a closed-form formula. Also proves that isomorphic finite adele rings imply equality of all numerical-semi-group matricial dimensions, and gives a broader decision procedure for finite Boolean combinations of polynomial integrality conditions. This paper does not handle infinite gaps. The independent proposed all-additive-submonoid extension is a separate result under review.

**Credit and verification.** The model-theoretic decidability of adele rings is established work of Weispfenning and Derakhshan–Macintyre; uniform valuation-ring definability is due to Cluckers–Derakhshan–Leenknegt–Macintyre. The multiplicity bound is due to Chhabra–Garcia–O'Neill. The reduction and descent proof received two independent internal cold audits and a director review. External mathematical review and exhaustive priority confirmation remain outstanding; no claim of peer review. Exact source IDs and indexed topical prior searches did not identify an earlier all-semigroup decision application; direct WRS access remained unavailable.

The standalone manuscript is supplied in TeX and PDF. No implementation, benchmark, or formal Lean proof is claimed.


**Companion:** [Extension to arbitrary additive submonoids](../Chinn-Feng-Garcia-Jiang-MatricialDimension-AllAdditiveSubmonoids-20261229/README.md).

Root compiled both manuscripts twice and inspected every page. Independent cold reviews passed; external peer review and priority remain provisional.
