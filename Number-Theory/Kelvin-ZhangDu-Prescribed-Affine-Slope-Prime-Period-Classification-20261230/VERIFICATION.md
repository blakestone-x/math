# Verification and scope

## Analytic verification

Two independent mathematical reviews passed both the general finite-cover theorem and determinant-one CRT classification. Reviews reconstructed the determinant polynomial comparison, primitive projection frame, exact signed factor placements, boundary entry signs and cutoff uniformity, period divisibility and set-cover optimum, and the prime-type CRT obstruction.

## Exact finite diagnostics

Author Python/Sympy checker: 27,397 unit pairs (h,a) for 2≤h≤300, including 16,840 admissible pairs; all direct gcd tests agree with the structural table. General matrix checks: 822 slope fixtures, 66,400 exact determinant/congruence checks, 1,480 integral cases, 4,144 boundary inequality checks; all passed.

Independent JavaScript checker 1: all units for 2≤h≤260, 20,599 fixtures, 12,706 admissible; direct unit-prime-residue enumeration, gcd criterion and structural table agree. Independent general matrix checks: 216 fixtures, 18,656 determinant/denominator-period checks, 1,024 integral cases and 14,784 boundary comparisons, all passed.

Independent JavaScript checker 2: 17,543 unit pairs for 2≤h≤240, 10,858 admissible, 1,758,026 direct n-residue iterations, zero discrepancies. Ranges overlap; counts are separate executions, not additive distinct fixtures.

The finite checks are diagnostics rather than the proof, and do not establish Dirichlet's theorem. The source's selected Lean results are prior, not a certification of this extension.

## Priority and limitations

Primary source [Zhang–Du arXiv:2612.46658v1](https://arxiv.org/html/2612.46658v1), 29 December 2026, directly checked. Theorem 1(iii) fixes slope and period before cutoff; Proposition 5 supplies the determinant-one primitive image/kernel factorization, Proposition 7 establishes existence of all sufficiently large prime periods, Theorem 8 already gives period 41 and 11 primes in its uniform determinant-one setting. Theorems 1–2 establish unrestricted existence and sharp uniform bounds. Classical Dirichlet and CRT are credited by name.

Targeted recent/older exact and semantic searches and canonical repository checks found no matching prescribed-slope theorem. This is a bounded priority check, not exhaustive novelty proof. No claim about arbitrary fixed small primes, polynomial-time set cover, unrestricted determinant-one minimum period/prime count, or the prime-type table for boundary slopes or general determinants.
