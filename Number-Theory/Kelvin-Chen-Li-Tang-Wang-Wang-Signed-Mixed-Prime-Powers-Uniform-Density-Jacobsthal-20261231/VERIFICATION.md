# Verification and attribution

All three components passed two separate nonauthor analytic reviews (the original mixed modular criterion/universal extremum, the fixed-radix interval obstruction, and the uniform relative density gap). Reviewer reconstruction checked exact source assumptions, quantitative sieve estimates, arbitrary prime-power modulus lifts, Evertse cancellation pruning, CRT digit probability, Fermat prime-factor realization, distinct-exponent padding, exact prior word-length formula, and boundary cases including Q=1. No formal Lean compilation or outside expert validation of this manuscript is claimed.

## Reproduce exact diagnostics

Run each with Node.js (no dependencies):

- `node verify-modular.js`: 4,900 base/modulus cases; 247,450 full-vs-radical gcd equivalences; 111,118 eventual lifts; 148,040 signed interval collapse checks and 148,040 parity bridges.
- `node verify-radix.js`: 360 first-gap checks; 6,000,000 weight evaluations; 195 consecutive thresholds; 2,593 bounded-power direct BFS comparisons; 958 signed-length padding checks; 12,411 positive interval checks; 130 positive first-gap boundaries.
- `node verify-gap.js`: 24,158 noncover systems, 3,567,316 residue tests, 69,759 digit constraints; seven explicit Fermat divisors with order/primality checks, 254 dyadic exponent cases, and 35,978 compatible-pair linear bounds.

Actual unchanged V8 runs by the author and independent cold reviewers reproduced these counts. These integer diagnostics verify finite combinatorial ingredients, NOT analytic prime-density results (those follow from the manuscript proofs and cited prior sieve and S-unit theorems).

## Precise prior art and limits

- Chen et al. arXiv2612.48630v1, §3 and §9.3: direct source, all-positive arbitrary mixed-base criterion prior, one-/two-power signed cases, Lemmas3.1, 3.2, 3.7 exact analytic ingredients.
- X.-G. Sun 2010 DOI10.1007/s10114-010-8013-y: characterization of prime-plus-a-power-of-two APs and a quantitative form of Romanoff's theorem, publisher abstract checked; full text unavailable, no assertion its exact quantitative scope is absent.
- Salavatov Hexagon2612.02030v2 §4.1, Eq.3 and gS<=P s inequality, already implies binary local linear survivor lower bounds by classwise Cauchy; Hexagon2612.02376v3 §§3.1,5.1 records class first-moment and upper cap. No first binary class-moment claim. Other prior Romanoff, Habsieger–Roblot, Elsholtz–Schlage-Puchta credited.
- Evertse (1984) Compos. Math.53 p228 Theorem2 eq13–14 (direct scan inspected) supplies nondegenerate integer S-unit cancellation growth, not new.
- Hajdu–Saradha (2012) DOI10.1090/S0025-5718-2012-02581-6 provides classical odd Jacobsthal function identities and finite extremal search; no primorial-extremality assertion.
- Nathanson arXiv0812.0560 and Bell–Lawson–Pritchard–Yasaki arXiv1711.00809v2 Thms3.6–3.7 give EXACT fixed-radix first weight gaps. The Appendix is an independent recurrence reconstruction, not a new result.
- Iwaniec, Demonstratio Math.11 (1978), 225–231, DOI10.1515/DEMA-1978-0121 supplies classical Jacobsthal bound. OpenAI's Sept25 2026 release (immutable repository links in bibliography), formalization scope docs021 specifically states the strengthened H(r) bound with iterated-logarithm denominator. Independent prior invocation only; no local rerun of its Lean development. Our main results do not depend on it.

Rolling-90-day and older prior searches included exact source titles/ID, mixed signed Romanoff covering systems, Jacobsthal extremum, fixed-radix word lengths and class moments, and current repository. No exact match for the combined sharp uniform count gap and fixed/universal Jacobsthal applications found; registry coverage and Sun2010 full-text access incomplete. Originality externally provisional. No matching existence upper bound for arbitrary fixed radix or exact density limits, and no negative-prime-only dichotomy.

