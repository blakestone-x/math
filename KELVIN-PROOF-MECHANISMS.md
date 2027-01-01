# Kelvin proof-mechanism bank
Initial version 2027-01-01. Companion to [pipeline v2](KELVIN-RESEARCH-PIPELINE.md) and the [audited research index](KELVIN-RESEARCH-INDEX.md). Cards are for reuse, not claims that the mechanism is historically novel in isolation. All main results below have independent internal proof checks; outside review remains separate.

## HHR-01 — Hall–Hessian capacity for independent polynomial factors
**Verified input/output.** An exact rational residue-frame obstruction and integer-balanced support counts for determinants yield a geometric border determinantal lower bound for independent irreducible polynomial factors, including an exact complete scalar matrix-product family of arbitrary positive widths. See [#1102 proof](https://github.com/blakestone-x/math/blob/1b125abbf3ecce955fe43022d9803409b03819a6/Complexity-Theory/Kelvin-Lempers-Complete-Scalar-IMM-All-Positive-Widths-Hall-Hessian-Resource-Exact-Border-Determinantal-Complexity-20270101/paper.pdf).

**Dictionary.** Integer-balanced support sets → disjoint actual affine-frame levels; exact volume character → pivot dimensions; restricted Hessian rank → capacity; Hall minimal surplus → selection of a contradictory union; explicit affine pencil → matching upper where available.

**Prerequisites and credited sources.** Lempers's characteristic-zero support-packing framework; earlier all-characteristic affine frames and iterative residues; classical Hessian lower bounds and path determinant representation. The input requires independent variable blocks and the specific frame identities, not generic algebraic factorization.

**Failure modes.** Capacity may be too weak. Equality is not automatic; arbitrary shared variables, repeated edge labels and general complexity-class separations are not obtained. Do not transfer a dimension count without checking the exact integer volume and all-characteristic rank.

**Verified transfer (2027-01-01).** Restricting Hessians to their tangent kernels and allowing a subset-sum capacity sharpened the resource theorem; exact independent products of disjoint monomial sums of unequal lengths now follow over every field, including the characteristic-two exception. [#1105 proof](https://github.com/blakestone-x/math/blob/89a18b2a8278d707cd421dafd26f0a8ad16f4a8b/Complexity-Theory/Kelvin-Lempers-Tangent-Hessian-Hybrid-Subset-Sum-Resource-Exact-Independent-Disjoint-Monomial-Sum-Products-20270101/paper.pdf). This is a concrete observed reuse event, not a causal estimate of pipeline efficacy.

**Next transferable question.** For a new polynomial family, can one compute or bound its restricted Hessian capacity from the support combinatorics and construct a matching pencil? If no, identify an explicit balanced set witnessing the obstruction. This is a research question, not a deferred proven claim.

## ODE-02 — Two-tail differential comparison to sharp dispersive order
**Verified input/output.** For a nonzero positive Howland–Kato commutator, finite variance of one normalized derivative law implies a sharp logistic dispersive bound on the other; when both variances are finite their product is at least π²/36, with rank-one equality. See [#1104 proof](https://github.com/blakestone-x/math/blob/e0f94087d6e1d715d43d24d54314fc959611913d/Operator-Algebras/Kelvin-Howland-Kato-Sharp-Logistic-Dispersive-Uncertainty-Rank-One-Trace-Stability-20270101/paper.pdf).

**Dictionary.** Two-point kernel positivity and a finite second moment → a scalar inequality y″≤c²y for y=p^−1/2; two half-line comparison solutions and normalization ∫p=1 → sharp logistic pointwise bound; invert CDF → quantile order; monotone quantile difference → covariance, convex order and Wasserstein bounds; explicit extremizer → equality and operator stability.

**Prerequisites and credited sources.** The crucial ODE is already due to Herbst–Kriete (2018); new work is the sharp two-tail comparison and consequences. Strictly positive density and justified smoothing are essential; rank-one classification is Kato's prior result.

**Failure modes.** No conclusion for arbitrary quantum states or nonpositive commutators. Finite first moment alone is not the finite-variance hypothesis. This does not prove the general Kato conjecture. Do not assume analogous ODEs have the same normalizing integral or extremizers.

**Next transferable question.** Search for other positivity constraints yielding a scalar differential inequality with two-sided comparison solutions. Can normalization and a pair of integral inequalities identify a sharp quantile envelope without solving the full operator classification?

## DYN-03 — Tagged transient cores and arithmetic definability
**Verified input/output.** The first-order arithmetic structure augmented by reachability for a fixed map dividing by d when possible and otherwise applying (d^t+1)n+c defines multiplication when gcd(c,d)=1. See [#1103 proof](https://github.com/blakestone-x/math/blob/96d51292762915d99263eeda31ecab30024ed4db/Logic/Kelvin-Dhiman-Power-Plus-One-Piecewise-Affine-Reachability-Multiplication-Definability-20270101/paper.pdf).

**Dictionary.** A residue tag excludes cycles until first affine step → definable maximal division core; additive fingerprints → base valuation; power-plus-one seeds → second multiplicatively independent power set; modular exclusions and two distinct cycle predecessors → enough transient target instances; Bès theorem → multiplication.

**Prerequisites and credited sources.** Dhiman's original Collatz reachability proof, Dhiman–Pandey's explicit power-extraction/nonautomaticity techniques and Bès's theorem. The particular affine coefficient, divisor, fixed parameters, and scaling conditions must be checked; purely numerical orbit evidence is not a proof.

**Failure modes.** Complete first-order theory equivalence is not undecidability of the individual reachability relation, a proof of the Collatz conjecture, or a uniform formula with arbitrary variable parameters. An unverified transient tag may admit cycles or fail to distinguish a true core.

**Next transferable question.** For a different deterministic arithmetic dynamical system, can residue or valuation tags provide a definable transient core and two independent power sets? Use exact counterexample search on each algebraic identity, not on a few long trajectories.

## Method usage log
New cards should cite immutable proofs and distinguish proposed transfer hypotheses from verified consequences. Record each successful transfer and failed hypothesis as a linked follow-up; update existing cards rather than creating duplicates. A negative priority screen is not an originality certificate.
