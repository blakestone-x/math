# Lean formalization: full Green 95 sharp-order theorem

Parent manuscript: [immutable source](https://github.com/blakestone-x/math/tree/9ef903a9cfd503838c22b24d613e506162518cfb/Number-Theory/Zakharov-CillerueloLucaBaxter-Green95-TwoPalindromeSums-SharpSquareRootLogarithmicOrder-20270101).

The final actual theorem is `Palindrome.Acount_sharp_real` in `PalSharp.lean`:

```lean
theorem Acount_sharp_real (g:ℕ) (hg:2≤g):
    ∃ c C:ℝ,0<c ∧ 0<C ∧ ∃ X0:ℝ,∀ X≥X0,
      c*X/Real.sqrt (Real.log X)≤(AcountReal g X:ℝ) ∧
      (AcountReal g X:ℝ)≤C*X/Real.sqrt (Real.log X)
```

This proves the entire two-sided sharp order of Theorem 1 for each fixed integer base g≥2 and all sufficiently large real cutoffs X. `AcountReal g X` is the actual count of positive integers ≤floor(X) that are representable as sums of two positive base-g palindromes. The literal representation predicate `Representable` quantifies over arbitrary positive digit lengths and two exact legal reflected digit sequences with nonzero leading/units digit; `val` is the actual sum of digits times base powers. The finite set `Aset` intersects the representation predicate with the integers from 1 through X. This includes no assumption about the distribution of representations. Constants are positive reals, not claimed to be optimal; if desired they can be enlarged to have c<C without changing the order.

The first 30 modules are byte-identical to the independently replayed finite package [immutable baseline](https://github.com/blakestone-x/math/tree/20fba3be8c004692eb1a5e1acdc64ac1478209c2/Number-Theory/Zakharov-CillerueloLucaBaxter-Green95-TwoPalindromeSums-SharpSquareRootLogarithmicOrder-20270101/LeanCompleteFinite). They prove the complete finite digit/probability mechanism: reflected switches, collision rigidity, all overlap probability cases, exact uniform free-digit count, block second moment, disjoint block independence, first-success selection, reciprocal averaging, and bad-window union bound. For actual ordered numeric palindrome pairs P of lengths m+d and m, the finite upper theorem is |sum(P)| ≤ |P| (1−a/(1+8a))^J, a=((g−1)/g)^4, J=floor((m/2−1)/(2g^d+d+2)); the lower theorem is |sum(P)| ≥ |P| [1−2(m+d)/g^(d−2)−2d/g^(floor(d/2)−1)] for d≥2.

Seven new analytic modules convert the finite bounds to the final theorem. The formal proof uses a simpler inverse-linear upper bound on the block factor (Bernoulli inequality), then a finite geometric scale split at floor(log_g n), avoiding an infinite exponential series. The critical gap d=floor(log_g n)+6 yields a good fraction ≥1/2 for n≥g^12. Actual size bounds transfer fixed-length sums to integer cutoffs; a cumulative geometric sum yields the upper bound. Natural-log comparison and floor comparison give the claimed real-cutoff form. No prior theorem about the order of two-palindrome sums is assumed.

Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Build via MATHLIB_ROOT=... LEAN_BIN=... bash build.sh. Worker direct complete monolithic source replay returned exit 0, 159 standard-only axiom reports, no warnings. No interface stubs occur in these sources; the script compiles each source module and compares fresh-import reports. This is mathematical formal verification, not a claim of external priority or peer review.
