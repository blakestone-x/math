# Lean formalization: Euclid–Mullin sequences with prime initial term

This package formalizes the actual least-prime-factor recurrence, the exact finite-prefix congruence criterion and CRT count, and the full qualitative finite-delay and exact first-occurrence results from Donkin–Cameron H19.

- `actual_prefix_iff`: exact equivalence between every selected prime in a finite prescribed prefix and the local residue conditions, for a prime initial term exceeding the target cutoff.
- `allowedCRTEquiv`, `reducedCRTEquiv`, `exact_cylinder_fraction`: actual finite CRT bijections and the factorized fraction of reduced residues meeting the prefix constraints.
- `each_allowed_residue_unbounded`: every admissible reduced residue is realized by arbitrarily large prime initial terms, using Mathlib's proved Dirichlet theorem.
- `finite_delay_any_forbidden`: arbitrarily long avoidance of any prescribed finite set of odd primes for infinitely many prime initial terms.
- `first_occurrence_infinite`, `exact_first_occurrence_stronger`: every odd prime first occurs at any prescribed original position at least 3, for infinitely many prime starts; all earlier terms except the obligatory second term 2 can exceed the prescribed prime. `first_three_any_position` includes positions 1 and 2 for 3.

Positions are zero-indexed in Lean, so original position L+3 in prose is `originalTerm P (L+2)`. The reduced residue fraction is exact arithmetic; the analytic prime-density limit, prime-counting rates, probabilistic tail bounds and almost-sure infinite-process results are not claimed by this package.

Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, Lean 4.30.0-rc1. Set `MATHLIB_ROOT` and `LEAN_BIN` and run `bash build.sh`; it compiles all six modules in a fresh directory and checks matching source and fresh-import reports for 75 declarations, allowing only the three standard axioms.

Parent manuscript: Donkin–Cameron Euclid–Mullin Complete Finite Delay Question, source Git blob `37869a8e6b0acad9bee72e61b801e1d6905b4f80`.

Immutable parent: https://github.com/blakestone-x/math/tree/40fa8ba145a44c09c0e30c437376248383bdb135/Number-Theory/DonkinCameron-EuclidMullin-CompleteFiniteDelayQuestion-ExactPrimeResiduePrefixLaw-20270101
