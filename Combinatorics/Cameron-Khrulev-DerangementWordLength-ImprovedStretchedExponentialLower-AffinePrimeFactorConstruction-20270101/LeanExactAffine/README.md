# Lean: H77 exact affine derangement word-length construction

Parent: [Cameron–Khrulev affine prime-factor construction](https://github.com/blakestone-x/math/tree/488226004906554862c88899de3dc2f7aa8070a9/Combinatorics/Cameron-Khrulev-DerangementWordLength-ImprovedStretchedExponentialLower-AffinePrimeFactorConstruction-20270101).

The literal signed alphabet A,A⁻¹,B,B⁻¹ acts on the disjoint union of labelled prime-field affine lines, one compulsory 2-point component, u extra 2-point components and v extra 3-point components. The actual permutation maps and left-to-right action are defined. The multiplier on each field is c_i raised to the signed A-exponent, with the unique fixed-point obstruction proved. The compulsory pair forces an odd signed exponent; the product divisibility argument is on actual distinct primes and absolute signed exponent. The b-count lower bound uses a field's zero point. The witness is the explicit positive word a repeated L times followed by b.

- `exact_minimum_both` proves the signed lower bound and positive witness of exactly L+1 for all supplied exact-order multipliers.
- `exists_multipliers` supplies those multipliers using Cauchy's theorem in the actual prime-field unit group.
- `all_distinct_odd_prime_factors` gives the exact construction and absence of singleton orbits for every finite nonempty set of distinct odd prime factors with q_i dividing p_i−1.
- `card_omega`, `padding_arithmetic`, `padded_exact_derangement` give the exact degree and realize every padding of at least two without changing L+1.

The analytic shifted-prime reservoir and stretched-exponential estimates, and the metabelian classification of the generated subgroup, are not claimed as formally verified in this package.

Lean 4.30.0-rc1, Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. Supply `MATHLIB_ROOT` and `LEAN_BIN`; `bash build.sh` compiles three modules and checks matching source and fresh-import reports for 48 names.
