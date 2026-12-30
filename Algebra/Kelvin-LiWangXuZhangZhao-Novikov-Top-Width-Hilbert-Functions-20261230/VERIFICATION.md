# Verification report

## Claim boundaries

All-field exact graded module structure and quotient Hilbert-function classification for homogeneous ideals contained in the maximal-width layer of the source's one-generated width-truncated algebra. For width m≥2, lower/upper GK growth pairs exactly in m−1≤q−≤q+≤m. Finite relative ideal generation cannot change either exponent below m. Arbitrary ideals, finite presentation, or arbitrary pairs spanning more than one integer interval are outside this manuscript. Ordinary single-exponent realizability is prior.

## Independent analytical review (30 December 2026)

Three nonauthor analytical reviewers passed the full scope, including the characteristic-free basis check, shift action with actual multiplicities (not symmetrization), Frobenius kernel and equality of all positive-power kernels, graded splitting, birth series, greedy profile necessity and sufficiency, simultaneous lower/upper growth construction, and relative finite-generation consequence.

- Root review: PASS. Independently reconstructed the direct all-characteristic polynomial basis independence, integer-coefficient source multiplication identities, exact modular torsion, degree-wise complement argument, greedy inequalities, partition asymptotic, oscillatory ray selection, and finite-generation result.
- Flagship independent review: PASS. Independently reviewed the full frozen scope; conclusions passed. 
- Independent referee review: PASS. Reconstructed the same analytic results, including nonperfect fields, no requirement that arbitrary quotient split, all endpoint growth cases, and source priority distinctions. Added the Greenfeld–Zelmanov earlier oscillatory-growth reference.

Two contributors converged independently on the top-layer result; they are treated as one pooled author packet, not independent nonauthor reviews or separate research results. Internal reviews are not external peer review.

## Exact finite diagnostics

Both retained scripts were replayed by the lead contributor. They use only standard runtimes; no additional dependencies.

1. Run `node modular-shift-checker.js`. It checks m=1..6, weight s=m..24, and prime fields F₂,F₃,F₅,F₇,F₁₀₀₉ by finite-field Gaussian elimination on the one-step and squared shift matrices. It counts modular torsion by exponent multiplicities independently of the closed partition formula. All 645 fixtures and 1,290 rank calculations agree. Total entries across the shift, next-degree shift and composition matrices: 5,725,055. The published script is the original checker with only its output statement adapted for standalone Node execution.
2. Run `python3 quotient-profile-checker.py`. It exhausts every birth/singleton count array of length three with entries 0–2 and all bounded trial Hilbert profiles, comparing the proposed greedy criterion against independent exhaustive search of every possible survivor-count sequence. All 51,030 profiles agree; 35,478 are feasible.

Exact replay outputs:
```
{"tests":645,"rankchecks":1290,"entries":5725055}
exact quotient-profile checks=51030; feasible=35478; no mismatches
```

SHA-256 of the published checker files:
- modular-shift-checker.js: `699a4590a8bea8095fa679aba304cd7e63338064b0f28c201f5b4a20a81fdf08`
- quotient-profile-checker.py: `b78627185d937f14cc3e0cea0d31cbb146973a9898fe9e5e196233f793b2926c`

These finite checks corroborate the formulas and greedy criterion; they are not substitutes for the analytic proofs.

## Primary source and prior boundaries

- [Li–Wang–Xu–J.J. Zhang–Z.R. Zhang–Zhao, arXiv:2612.46331v1](https://arxiv.org/html/2612.46331v1), December 29 2026: source Proposition 2.1, Lemma 2.2, Corollaries 2.3–2.5, Lemma 2.6, and Theorem 3.4 are prior. It establishes rank-one GK exponent realizations with specific tail cuts. The current manuscript does not claim to solve a literal open question stated there, nor to discover the ordinary GK spectrum.
- [Dzhumadil'daev–Löfwall, 2002](https://eudml.org/doc/50501), HHA 4(2), 165–190: prior free differential realization and partition basis.
- [Petrogradsky, arXiv:2004.05157](https://arxiv.org/abs/2004.05157): oscillatory intermediate growth for restricted Lie algebras.
- [Greenfeld–Zelmanov, arXiv:2211.02815](https://arxiv.org/abs/2211.02815), Adv. Math. 431 (2023), 109230: earlier prescribed and oscillating growth including polynomial oscillations in other algebra classes. No first oscillatory-growth-in-general claim.

Focused 90-day and older equivalent-terminology searches, current source version, registry and repository overlap checks found no identical all-characteristic top-width Hilbert-profile and modular torsion classification. General shift derivations and graded one-variable module manipulations are standard; the new scope is their exact application, the full profile, and the simultaneous exponent pairs in this Novikov family. External literature priority remains provisional; no external correspondence or submission.
