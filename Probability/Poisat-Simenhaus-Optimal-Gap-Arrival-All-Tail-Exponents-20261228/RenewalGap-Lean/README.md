# One-gap absorbed walk, exact conditional moments and deterministic failure envelope (Lean)

This standalone proof accompanies §§1–2 of `Poisat-Simenhaus-SoftRenewalObstacles-ConditionedHitting-AllGapTailIndices-Exact-BesselMarkedStableClock-QuenchedRandomMeasures-PhysicalDistance-Companion-20261229.md`. Source 2201.05377v2 §1.3 comment(4) Eq1.25 concerns survival to prescribed target. Earlier Poisat–Simenhaus arXiv1809.08866 §3.3–3.4 and Caravenna–Pétrélis give the one-gap transform; that classical formula is prior. The formalization checks the actual discrete finite-interval recurrence and sums, plus the load-bearing deterministic failed-contact convolution bound used in the new clock proof.

## Exact checked mathematics

* The actual `hitMass t n j` is defined recursively, with mass one at time zero and target t, zero at time zero elsewhere; at positive times both boundaries reset to zero and an interior state j takes one symmetric step to j−1 or j+1. It therefore encodes the first-exit-at-upper-target successful mass at exactly n steps of the finite absorbed symmetric walk, not a freely chosen probability or numeric certificate. `hitMass_bounds` proves all terms lie between zero and one, and `hitMass_boundary` proves exact boundary masses.
* `Dirichlet` is a general real finite interval difference equation with specified two boundaries and source term. `zero_unique` proves uniqueness for coefficient a≥2 by sign/strict-growth argument, and `dirichlet_unique` handles inhomogeneity. For positive κ, `sinh_dirichlet` computes the exact solution at coefficient 2 cosh κ. `discountedMass` is the actual infinite sum of hitMass weighted by exp(−s)^n. `discountedSummable` proves convergence for s>0 by geometric comparison, `discounted_first_step` derives the actual recurrence by summability and series shift, and `actual_discounted_hitting_formula` proves the exact sinh-ratio solution. `actual_conditional_crossing_transform` proves the exact normalized transform for a crossing starting at lower boundary with forced first right step, dividing by its actual eventual success probability: t exp(−s) sinh κ / sinh(t κ), coshκ=exp s. No stochastic recurrence was postulated in this actual mass theorem.
* `hit0`, `hit1`, `hit2` are explicit polynomial Dirichlet solutions for successful mass and first two unnormalized hitting-time moments. `exact_first_step_moments` proves the exact moment formulas for any solutions to the three first-step equations, including the initial step. Then the formalization **proves the actual series meet those equations**: `massMom` is the literal partial sum of n^r times hitMass for r=0,1,2; `massMom_first_step` derives all three exact finite recurrences; `partial_moment_bound` proves comparison with nonnegative polynomial solutions for every finite horizon, which yields actual `hitMass_moment_summable`. Passing to convergent limits, `momentTotal_first_step` derives the genuine infinite-series recurrences. `actual_success_moments` proves M0(1)=1/t and that the first-right-step conditioned crossing moments are exactly (t²+2)/3 and (7t⁴+10t²+28)/45 for every integer t≥1. `crossing_second_bound` proves this second moment is at most t⁴, with constant one. Both moments, including summability, are proved for the actual recursive absorbed-walk mass.
* The actual finite symmetric index window `near m h i` is defined by the two index inequalities |i−j|≤h within the array. `near_card` proves cardinality ≤2h+1; `near_sum` proves the exact finite convolution bound by exchanging sums. `geometric_envelope_sum` proves the genuine infinite geometric series ∑_{h≥0}p^h(2h+3)=(3−p)/(1−p)² for 0≤p<1. `failedEnvelope` is the manuscript's actual p^h-weighted local gap-length sum at distance h+1; its summability and total bound are proved in `failedEnvelope_time_summable` and `failedEnvelope_total`. Consequently `failed_clock_bound` proves that if each failed-clock expected value is bounded by its actual contact-visit envelope divided by 1−p, then their total is at most [(3−p)/(1−p)^3] times total gap length, uniformly all finite positive arrays (indeed nonnegative lengths). The finite convolution, exact infinite sum, and multiplication factor are all checked; the independence and contact survival bound supplying the expected-duration premise are prose.

## Scope

This is a substantial standalone finite-discrete-time calculation and the actual analytic deterministic bound for the manuscript. The equivalence of the recursive mass to a Markov path measure is interpreted by its literal first-step definition; no separate Mathlib random-walk probability space is claimed. The random geometric regeneration law, strong Markov conditioning, contact excursion duration argument, convergence to 3D Brownian exit, regular variation/PPP marking, stable/critical limits, quenched random measure and finite-second-moment coupling are not formalized. No claim to solve the source's distinct optimal-gap hitting time under survival to deterministic n.

## Reproduction

Rename the source and two companion files `RenewalGap.lean`, `Check.lean`, `build.sh`. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and all dependency pins are verified inside the wrapper. Compatible precompiled dependencies needed.

```sh
RENEWALGAP_DEPS=/path/to/pinned/project/.lake/packages \
LEAN_BIN=/path/to/lean-4.30.0-rc1/bin/lean bash build.sh
```

Fresh author proof object and separate importer both EXIT0 in `/tmp/renewal-gap-build.ZkmnSk`; 37 theorem axiom reports in each, 74 total, all exactly `[propext, Classical.choice, Quot.sound]`. No warnings, errors, admitted proofs or custom axioms. Author local replay against pinned dependency cache, not public CI.

SHA-256 frozen:
- RenewalGap.lean: 26821 bytes, `b0fb73b1333c97fe0aceab063bd9db2fe05ec9eb1b1a834ae62162e59df59020`
- Check.lean: 3424 bytes, `05769c51588f17a4bdd6a92c01c327ceef1234930a5a8e9618280f27883aebcd`
- build.sh: 1632 bytes, `8f613b2f4df70be8e1808eb8d87418c691e6703ff911fdb7286d1d2e21f76ef6`

Independent fresh source and importer replay: 74 axiom reports (standard or subsets); no warnings/errors. [Replay log](root-replay.log), SHA256 `99024646e8cfafdd30749fd298a4d6113731b6175e22b78c43f99291be9b4be4`.
