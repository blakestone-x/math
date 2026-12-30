# Lean formal verification: odd prime-power alternating incomplete Gauss sums

This package proves the prime-power part of Antonio Pulido Iniesta, arXiv:2612.30581v1, Conjecture 9.2 (December 2026). The exponent-one case was already covered by the source Theorem 5.7. The full odd-composite conjecture remains outside this package.

## Actual end-to-end statement

The theorem `PulidoIntervals.gauss_prime_power_iff` proves, in any characteristic-zero field F, for natural prime p ≥ 3, h ≥ 0, a,K,L integers with p not dividing a and L ≥ 0, and any primitive p^(h+1)-th root μ in F,

```lean
theorem gauss_prime_power_iff {F : Type*} [Field F] [CharZero F] (p h : ℕ)
    (hp : Nat.Prime p) (hp3 : 3≤p) (hpo : (p:ℤ)%2=1) (h2 : ¬(p:ℤ)∣(2:ℤ))
    (a K L : ℤ) (ha : ¬(p:ℤ)∣a) (hL : 0≤L)
    (μ : F) (hμ : IsPrimitiveRoot μ (p^(h+1))) :
    (∑ k∈interval K L, (oddSign k : F)*μ^(a*k^2))=0 ↔
      L%2=0 ∧ (((p:ℤ)^(h+1))∣L ∨ ((p:ℤ)^(h+1))∣2*K+L-1)
```

Here `interval K L` is the literal finite integer interval `Icc K (K+L-1)`, and `oddSign k` is +1 or −1 according to parity. The power is a field integer power: negative a and negative K are allowed. The hypotheses `hpo` and `h2` explicitly record elementary consequences of an odd prime p; the theorem includes the empty interval. The primitive root hypothesis is the actual standard Mathlib predicate, not an assumed cyclotomic divisibility conclusion. Taking F=ℂ and μ=exp(2πi/p^(h+1)) instantiates the root theorem using the standard primitive-root fact. No analytic/exponential or physical probability-plateau model is formalized here.

## Proof structure

* Integer progression uniqueness, parity changes and endpoint pairing rigorously show short intervals of even length at most p^e must have their double centre divisible by p^e if their unit square classes cancel.
* Unit square roots mod prime powers are proved by factorization and prime-power cancellation. Nonunit residues are proved to be either empty or one/two complete odd-step integer progressions, including the zero square class. Their signed finite counts are bounded in absolute value by 2 for every residue.
* Every signed residue coefficient is defined by its literal filtered finite integer interval sum. The integer polynomial of these coefficients is explicitly constructed, and its degree, evaluation at any primitive root, and each coefficient proved.
* The exact cyclotomic minimal-polynomial divisibility result is used from pinned Mathlib. A degree bound and the prime-power cyclotomic geometric polynomial show that each relevant block of p coefficients is equal. The sum of the p coefficients is the signed count mod p^(e−1), already bounded by 2; hence the block constants vanish. This coefficientwise cancellation is checked by `cyclotomic_implies_zero_coeffs`.
* Period removal, parity, complementary intervals, and the unit square residue argument yield necessary conditions for all length and start values. The reflection and whole-period arguments supply the converse. `prime_power_all_coeff_iff` proves the complete coefficientwise equivalence independently of field roots, then `gauss_prime_power_iff` proves the actual Gauss sum statement.

The completed-square linear term extension and physical plateau uniqueness argument in the accompanying paper remain prose, not checked here. No claim covers arbitrary odd composite moduli with distinct prime factors beyond the source squarefree case, or the other conjectures in that paper.

## Reproduce

Pinned Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a) and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; dependencies must match its lake-manifest. After the usual pinned Lake dependency/cache preparation:

```bash
MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script compiles `Full.lean` in a fresh build directory, then directly imports it in `Check.lean` and compares the 57 source axiom reports with 57 importer axiom reports. It refuses warnings, errors, missing or duplicate reports, dependency revision mismatches, modified tracked dependency sources, and axioms outside Lean's standard foundation (`propext`, `Classical.choice`, `Quot.sound`). The initial exact source run passed using the pinned toolchain, with 57 standard-or-fewer axiom reports and no warnings. Separate fresh module/importer replay is performed before release.