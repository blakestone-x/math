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

## AG-04 — Transfer a geometric construction by checking its exact proof interface
**Verified source-relative input/output.** A different blown-up quadric/anticanonical elliptic input meets the explicit residue, pencil, trace and finite-jet conditions of OpenAI's September #048 Lipman–Zariski manuscript. Conditional on the original analytic and algebraization transfer, this yields lower exceptional genera 15,17,19 and exact local invariants. [#1106 proof](https://github.com/blakestone-x/math/blob/c7b982520955eab49bf2341ae8d46b3d0c2091f8/Algebraic-Geometry/Kelvin-OpenAI048-Lipman-Zariski-Lower-Exceptional-Genus-Valuation-Ring-Multiplicity-Normalized-Blowup-20270101/paper.pdf).

**Dictionary.** Break a long source proof into a finite geometric-input interface and a downstream analytic/algebraization engine. Alter the geometric input, recompute each numerical and residue compatibility, and verify that every downstream step remains within its actual scope. Then compute additional invariants of the explicit construction.

**Failure modes.** This is source-dependent, not an independent proof of the original conjecture's disproof. A claimed source theorem may contain a gap; do not conflate a fully checked interface with independent verification of the whole source. No minimal genus or priority claim follows. Do not silently change the number or type of marked points in a jet argument.

**Verified transfer example.** The initial 21-genus construction's six-point geometry becomes a three-, four- or five-point input; a proof-interface audit by two independent reviewers checked the exact source dependencies. This is a concrete reuse event, not a causal estimate of pipeline efficacy.

## Method usage log
New cards should cite immutable proofs and distinguish proposed transfer hypotheses from verified consequences. Record each successful transfer and failed hypothesis as a linked follow-up; update existing cards rather than creating duplicates. A negative priority screen is not an originality certificate.

## SEL-06 — Clone syndrome selectors and parked-path disjointness

**Verified input/output.** A small control block chooses a data-route catalog entry in a Cartesian product. Cloning every syndrome label sufficiently often lets a Boolean majority choose distinct controls with the same parking behavior. This yields original-distance additive two even under mixed failures, at optimal fixed-f maximum-degree order. The move from binary cube to arbitrary connected bounded-degree Cartesian factors required an explicit early-destination repair, not an analogy. [Latest proof and exact tests](https://github.com/blakestone-x/math/commit/8ee38092043467618d576676c246480d2c61f8a4).

**Transfer dictionary.** Surjective label selector → clone labels, including zero; desired data route → multiple distinct usable slices; factor geodesic → progress vector; off-route neighbor → uniquely parked coordinate; on-route predecessor → cyclic elementary-step order; common-endpoint hazard → single changed-factor direct repair. Test multistep, nonbipartite, equal data, zero syndrome, and adjacent endpoints. Formalize the abstract progress/interval/parking lemmas separately before attempting full graph encoding.

**Prior and failures.** Classical Hamming selectors and block-parity lift (AHK/NSSW), classical cyclic and parked cube routes (Saad–Schultz), and full-product Menger/path counts are prior. Neither same-size factor nor transitivity is needed, but factor degree controls the data lift. No universal optimal leading coefficient, arbitrary graph analogue, all-pairs concurrent route disjointness, or unbounded parameter theorem follows. Twenty explicitly named Lean declarations compile; full theorem remains analytic.

## TAIL-07 — Cutoff-independent margin and observable-level heavy-tail transfer

**Verified input/output.** In random two-spin quantum Hamiltonians, a uniform small-ball lower bound survives bounded truncation with constants independent of cutoff. Pairwise independent observable-level symmetrization controls the heavy-tail Hamiltonian without controlling its underlying coupling-matrix norm. This yields an extensive entanglement gap even for anisotropic, uniformly integrable second moments. [Main and gauge proof](https://github.com/blakestone-x/math/commit/0d8b8a4cf2860a2367729450f8d364394ac837e1).

**Dictionary.** Uniform integrability → single tail-energy cutoff and fixed truncated small-ball mass; variance-only random matrix estimate → cutoff-independent bounded-core coupling norm; deterministic state-improvement theorem → extensive gap independent cutoff; conditional sign trace moment before averaging → finite-second-moment quantum norm bound; block-level Efron–Stein → high probability. For gauge dependence, optimize local phases after uniform complex transverse amplitude bound.

**Dependencies and failures.** Mourrat's deterministic state improvement and block bound, Bandeira–van Handel, symmetrization and Efron–Stein are prior. Independence across blocks, centeredness, and dense good covariance fraction are essential. Do not demand a tail coupling norm bound, apply high-moment estimates directly to heavy tails, or infer rank-three minimality for entanglement itself from the rank-three covariance criterion.

## CONE-08 — Radial-half rigidity transfers decision problems between comparison metrics

**Verified input/output.** An exact pointed CAT(0) finite-sample undecidability reduction can be transferred to nonzero model curvature by replacing each radius with algebraic radial coordinates, adding a half-radius marker, and recording rational “cos/cosh” codes. Exact midpoint equality propagates by model interpolation in each radial coordinate and yields the original tangent metric in a limit. The companion uses exact semialgebraic midpoint feasibility and complete ultrapower reconstruction for rejection. [Undecidability proof and rejection companion](https://github.com/blakestone-x/math/commit/a67801fb1fd59c05a391aa0c8aeffe1f4f544434).

**Dictionary.** Pointed metric with finite squared-distance alphabet → rational Pythagorean-type radial code; duplicate radii on same ray → equality marker; equality at interior midpoint → two-sided propagation via strict comparison and positive interpolation coefficients; rescaling to tip → tangent-metric recovery; algebraic normalized input → RCF feasibility at each finite formal-midpoint depth. For positive curvature, explicitly control perimeter, and use hemisphere and bounded ultrapower rather than continuity of antipodal midpoints.

**Prior and failures.** Original LP CAT(0) undecidability and ultracompletion argument, BH cone geometry, AKP comparison/tangent theory and quantifier elimination are established inputs. The new contribution is the nonzero-curvature transfer and compatible algebraic decision model. Ordinary rational distances, positive codes beyond principal π, compact witness, lower curvature or finite-dimensional target restrictions do not follow. This is a concrete new use of source results shortly after release, not a claim that the pipeline causally improves research output.

## VAL-09 — Independent valuation probes force symbolic character identities

**Verified input/output.** For families of translated torus monomial maps with coefficients in fixed finite-rank group, choose fresh valuation probes independent of coefficients using weak approximation and norm descent. Geometric forward/backward avoidance then follows by a unique minimal term; in characteristic zero, finite-rank coset covers transfer equality at one arithmetically independent point into exact character identities on the entire graph closure. [Core and graph-fiber companion](https://github.com/blakestone-x/math/commit/f58a1f118faf02592a6ec390a297f74fdfad76f5).

**Dictionary and failure checks.** Moment-curve probes or n² dimension-incidence probes → simultaneous nonvanishing against finite differences in any invertible rational transform; fresh place valuations → coefficient units; Laurent/ESS coset cover → primitive character lattices; one independent evaluation → entire monomial identity → exact set-theoretic fiber and graph closure reconstruction. Geometric avoidance works on global function fields because valuation matrices remain rational; the coset cover argument used here is characteristic zero. Do not extend to arbitrary projective maps, scheme multiplicities, or optimal probe count without proof.

## TOWER-10 — Nonzero inverse-tower defect after denominator stabilization
**Verified input/output.** In Nagata's infinite-dimensional block-polynomial domain, fraction-field cohomology has nonzero second Ext for every stated uncountable-field construction, and first Ext is nonzero exactly when a block is one-dimensional. [#1135 proof](https://github.com/blakestone-x/math/blob/d27c3c0f0597b02890c7f24a5c6977a26d40d6cc/Algebra/Kelvin-Sather-Wagstaff-Totushek-Nagata-Question29-Exact-First-Fraction-Field-Ext-20270101/paper.pdf).

**Dictionary.** Finite character → eventually constant quotient tower modulo each nonzero denominator; product difference map → explicit nonzero cokernel from infinitely many local poles; snake lemma → uniquely divisible fraction-field vector space; vanishing first Ext of finite semilocal pieces → connecting injection into second Ext globally. Pairwise shared height-one primes glue the local principal-completion residues.

**Prerequisites and credited sources.** The algebraic completion identity and ordinary countable derived inverse limits are classical; Thorup's nonzero-ideal completeness and Thompson's countable-field Nagata results are prior. The exact block geometry and pole witness are needed. Do not replace this with projective dimension alone.

**Failure modes.** Finite character is not h-locality: the cross-bilinear prime lies in two maximal blocks. Without denominator stabilization or a demonstrably nonzero tower cokernel the injection does not prove nonvanishing. No unbounded Ext-degree claim.

**Next transferable question.** Find another domain or category with a countable localization exhaustion, eventual quotient stabilization, low-degree local vanishing, and a concrete obstruction to compatible lifts. This is an open transfer direction.

## ENERGY-11 — Dualize a recursive geometric quantity into a fixed-grid probability energy
**Verified input/output.** Yokoyama's optimized ordered binary splitting quantity on compact subsets of the line is equivalent to a fixed dyadic probability energy and intrinsic inverse ball-mass integral, with a single-measure divergence witness and finite-trie constant-factor evaluation. [#1134 proof](https://github.com/blakestone-x/math/blob/ec8264b4f909bde643480d5841abdb28600210ec/Analysis/Kelvin-Yokoyama-Critical-Values-Sharp-Entropy-Integrability-20261230/Dyadic-Probability-Energy/paper.pdf).

**Dictionary.** Recursive ℓ^n costs → finite-tree probability duality; cut the tree at each dyadic scale → charge only geometric bands to ancestor radii; atomic representatives preserve truncated energy → compact passage; three-neighbor good-mass estimates → intrinsic ball formula; sparse probability mixture → one divergent witness.

**Prerequisites and credited sources.** Yokoyama's exact inverse-Hölder/critical-value characterization and its dyadic ingredients are prior, as are related nonshrinking embedding methods; the new comparison is the fixed-grid and intrinsic energy equivalence. The previous sharp entropy examples are not new here.

**Failure modes.** One-dimensional ordered partitions and the geometric charge are essential to this proof. An arbitrary metric or higher-dimensional target does not follow without a new comparison. The finite-trie operation count is not a real-arithmetic bit complexity theorem.

## DIGIT-12 — Variance-adaptive mixed-radix collision obstruction
**Verified input/output.** Universal edge-label bounds sharpened from an explicit degree 20 to an upper bound of Δ^(11+o(1)). [#1133 companion](https://github.com/blakestone-x/math/blob/bd81d28b749874005e44bffeea6eecb2742b8a6d/Graph-Theory/Kelvin-Ahadi-Dehghan-Saghafian-Universal-Labeling-Degree-Twenty-Moment-Digits-20270101/frugal-paper.pdf).

**Dictionary.** Frugal primary colors → small repeated-color neighborhoods; distinct primes → recover equal counts by divisibility with no count digit; moments → nonnegative common variance D; mismatching neighbors ≤D; high digit embeds local binary subset marker with error proportional to D; integer prime gap overcomes the perturbation unless D=0, when common-edge orientation contradicts unique bit occurrence.

**Prerequisites and credited sources.** Ahadi's original label model and powers-of-two idea, December 5 and 11 accepted polynomial proofs, asymmetric local lemma, König line-coloring, Molloy–Reed frugal coloring and its corrigendum, prime number theorem. This is a new upper-bound construction, not first polynomial existence or optimal degree.

**Failure modes.** If integer moments have carry, color primes are too small, or the common edge bit is not locally unique, the separation proof fails. The factor 2^b is subpolynomial for b~log Δ/log log Δ, not bounded; do not claim O(Δ^11).

## CUTOFF-13 — A sign-preserving cutoff resolvent on a noncompact particle system
**Verified input/output.** Arbitrary real-supported weak initial root laws, with no support or moment bound and unrestricted complex outliers, converge along the backward polynomial heat ray; a finite-degree uniform cutoff-resolvent error is controlled by the initial weak metric and degree. [#1128 companion](https://github.com/blakestone-x/math/blob/ec8264b4f909bde643480d5841abdb28600210ec/Probability/Kelvin-Hall-Vu-Backward-Heat-Universality-Asymptotically-Real-Unrestricted-Complex-Outliers-20270101/unbounded-paper.pdf).

**Dictionary.** Bounded Hessian tests and antisymmetric pair sums → uniform tail and transverse confinement; compact transverse cutoff preserves transform sign and holomorphic dependence on probe point; pair divided differences → closed Burgers equation plus bounded bad-pair error; backward characteristic stays in safe half-plane → direct Gronwall comparison; Stieltjes uniqueness identifies real limit.

**Prerequisites and credited sources.** Hall–Vu compact-source framework, Kabluchko real-rooted limits, classical root ODE and Biane free convolution subordination. Need actual antisymmetric pairing, a sign-preserving cutoff, negligible bad mass and collision-continuity justification.

**Failure modes.** Raw planar resolvent can see arbitrarily near complex outliers, so this is a cutoff transform, not a uniform raw transform bound. No arbitrary planar weak law, general forward complex time or moment convergence claim.

## JET-01 — Exact first-jet preservation under structural perturbation
**Verified input/output.** A quadratic deficit coercivity to an extremal set plus vanishing value and all tangent first derivatives of the perturbed functional on that same set gives exact neighborhood stability. Applied to generic Marcus–de Oliveira determinant polygons, preserving multiplicity strata, including open simple-spectrum regions; [immutable proof](https://github.com/blakestone-x/math/blob/615c5338c5cb9fcbd0a3f6ed77d9c2cbb687ea65/Linear-Algebra/Kelvin-Huang-Marcus-de-Oliveira-Open-Spectral-Perturbation-Generic-Polygon-20270101/paper.pdf).
**Dictionary.** Source coercivity → uniform comparison; fixed spectral projections → persistent blocks; block adjugate → off-block first derivative zero even singular; exponential paths → local second-order error relative to squared distance.
**Prerequisites/limits.** Requires edge gaps, unchanged degeneracy labels and exact tangent first jets, not merely supnorm closeness. No multiplication splitting or general conjecture. Huang's estimates are prior.

## FILT-01 — Exact mixed-moment lift across stratified invariant quotients
**Verified input/output.** Restriction to simple-summand strata, boundary vanishing on coordinate hypersurfaces and partition-lattice Möbius moments produce exact successive ideal quotients as shifted symmetric invariant modules. This resolves all-size reduced anti-commuting CM and exact Hilbert series; [immutable proof](https://github.com/blakestone-x/math/blob/c8c3af1d823df7ca3278a7f6c63b53f6908d5bcd/Algebra/Kelvin-Turdibaev-Umarova-Invariant-Anticommuting-All-Size-Cohen-Macaulay-Filtration-Hilbert-Series-20270101/paper.pdf). Unequal-dimensional quantum-plane strata give exact sequential CM depth via the depth lemma, [companion](https://github.com/blakestone-x/math/blob/95081c3f39549eddeac985e7f84b72ab6b97d5fd/Algebra/Kelvin-Turdibaev-Umarova-Invariant-Anticommuting-All-Size-Cohen-Macaulay-Filtration-Hilbert-Series-20270101/All-Quantum-Plane-Parameters-Exact-Sequential-Cohen-Macaulay-Depth/paper.pdf).
**Dictionary.** Simple-representation boundary → principal vanishing ideal; distinct-slot mixed moments → surjection onto shifted symmetric plane module; subtract pure-axis trace contamination by product-length induction; equal-dimensional CM quotients → common regular sequence, unequal dimensions → sequential CM exact depth.
**Failure modes.** Requires characteristic zero and reduced invariant quotient, boundary degenerations exactly into lower strata, independent polynomial coordinates and trace moment generation. Not a result about the nonreduced equation scheme or positive characteristic. Chen–Wang/Chen–Lu component geometry prior.

## RESH-01 — Finite entropy plus local modulus forces periodic infinite-system aggregate limits
**Verified input/output.** Translation symmetry converts finite incident-clock sums into exact expected mass per cell, even nonamenable groups. Weighted harmonic entropy has deterministic bounded ceiling and nonnegative dissipation, upgrading logarithmic-time integrability via local Poisson modulus to almost-sure aggregate convergence; harmonic jump martingales give exact log growth, incidence injectivity gives full deterministic limits. [Immutable critical WARM theorem](https://github.com/blakestone-x/math/blob/5c18a8bdfba3621498b2d6549224205c2f104bf2/Probability/Kelvin-Holmes-Kleptsyn-Periodic-Critical-WARM-Aggregate-Homogenization-Logarithmic-Exponents-20270101/paper.pdf).
**Prerequisites/limits.** Translation-invariant initial state, finite local patterns, exact finite KKT weights and Poisson envelopes. Source harmonic method and finite aggregate geometry prior. Nontrivial incidence kernel does not disprove stochastic convergence; no unrestricted lattice individual linear limit or arbitrary nonperiodic graphs.
