# Alkauskas A220420: complete uniform recurrence sign theorem

Parent immutable source: blakestone-x/math commit
`7663dca5f1de06faa6e452f1e25bd5025301fc3a`,
`Number-Theory/Alkauskas-A220420-PartitionPowerProduct-FullSignConjecture-SharpAsymptotic-20261231/proof.md`.
Git blob `d71b077bfa2b4a5392576dcfbb50f3b0afc7a62d`,
SHA-256 `e198dacab8e32994b5bec264d632847bb336281cf2e04b95a4f0f148c62b2243`.
The identical source is included.

This formalization proves the complete **uniform sign theorem for any
integer sequence satisfying the parent's exact reduced divisor
recurrence**. It uses a smaller and somewhat different exact finite
certificate (255 rather than 2048 terms).

* `Recurrence` is literally n b_n = c_n + Σ_{d|n, d<n}
  d(-b_d)^(n/d), with c_n = 2σ(n)−2·1_{2|n}σ(n/2).
  `c_bounds` proves 0≤c_n≤2n², and
  `recurrence_unique_initial` proves uniqueness of every positive term.
* `Table` contains the exact integer entries for 1≤n≤255;
  `base_certificate` uses the Lean kernel to check each recurrence
  equality, strict sign, and required small/large bound. No native
  evaluator or external Python certificate is used as an axiom.
  `matches_table` proves that any recurrence solution matches every
  positive table entry by strong induction.
* `dominant_sign` checks the exact d=1,2 term sum
  s(n)2^n, where s(n)=3 for 4|n and −1 otherwise.
  `reduced_recurrence` proves the exact residual identity.
* For the 126 small divisor indices 3≤d≤128, the proof replaces
  the parent's common exponential factor by a tighter per-divisor
  initial power  ceil(256/d). The actual exact integer inequality
  `small_sum_certificate` uses a common denominator 2^384 to
  establish Σ d(|b_d|/2^d)^ceil(256/d)<3/5. The finite initial table
  also verifies each small normalized base is ≤1; monotonicity of
  powers then proves the bound uniformly for every n≥256.
* For proper divisors d≥129, the strong induction bound
  d|b_d|≤4·2^d gives the exact termwise inequality
  d(|b_d|/2^d)^(n/d) ≤ (32/n)(1/2)^(n/d−2).
  `quotient_inj` proves distinct proper divisors give distinct
  quotients, so `large_part_bound` bounds the whole sum by 64/n.
  The residual c-term is bounded by 1/32. For n≥256 the total is
  <3/5+1/4+1/32<1.
* `uniform_sign_and_bound` establishes the complete inductive bound
  and signs for all natural n, with finite base only up to 255.
  `full_sign_conjecture` proves b_n>0 iff n≡0 mod4 and b_n<0
  otherwise for every n≥5. `all_original_signs` proves the original
  four congruence-class claims for every k≥1 (including b_4=14).

This is a proof of the uniform recurrence result, **not merely a
finite sign check**. The derivation from the original infinite formal
partition product to the reduced recurrence, existence/integrality of
every term from the formal product, and the leading/first-correction
asymptotic formulas are not formalized by this package. The recurrence
itself is an explicit hypothesis of the final actual theorem.

Build using Lean 4.30.0-rc1 and Mathlib
a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built dependencies:

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script checks exact source hashes, builds all six modules in an
empty temporary directory, and fresh-imports them to reproduce 35
theorem-axiom reports with only standard Lean axioms.
