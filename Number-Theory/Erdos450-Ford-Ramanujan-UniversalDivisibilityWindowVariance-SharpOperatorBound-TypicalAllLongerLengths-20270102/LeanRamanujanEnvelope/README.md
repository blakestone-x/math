# Exact Ramanujan bound and all three finite ranges for universal divisor-window variance

Parent: [immutable manuscript](https://github.com/blakestone-x/math/blob/82ad00b3e56d302f0783d5cea96ee5d6b32ff870/Number-Theory/Erdos450-Ford-Ramanujan-UniversalDivisibilityWindowVariance-SharpOperatorBound-TypicalAllLongerLengths-20270102/proof.md), §§2–3. Exact dependency: sibling LeanFiniteFourierOrbit, source manifest SHA256 21c7c796604a641313d839243f51d563b9cc56660b29ccb1af4840c9c6558312.

The actual Mathlib `ZMod` and standard additive character are used throughout. The package proves:
* `ramOne_moebius`: the primitive character sum at 1 is literally the Möbius function, by partitioning the full cyclic character sum into gcd classes and Mathlib's proved Möbius inversion.
* `sum_surjective_group`: exact uniform averaging under a surjective finite group homomorphism, via elementary double counting; `ramSum_exact` then derives the full classical Ramanujan identity, and `ramSum_bound` its norm upper bound (with q=d/gcd(k,d)).
* `raw_unit_double`: exact double sum over the two window indices of the real parts of the actual Ramanujan sums; `denominator_large`: every off-diagonal reduced denominator exceeds L for d>L².
* `primitive_large_bound`: K_L(d)≤1/L+B*(L−1)/L when d>L² and B bounds 1/φ(q) for every q>L.
* `primitive_uniform`, `universal_from_totient_envelope`: the exact finite three-range variance theorem, conditional only on the explicit numerical arithmetic envelopes C≥0, d/φ(d)≤C for 2≤d≤L² and 1/φ(q)≤C/L for q>L. The conclusion is the literal normalized centered variance bound (1+C)V/L, uniformly in every period and every gcd-even complex function.

Together with the prior 51-report finite Fourier orbit theorem, all three kernel estimates in §3 and the complete finite operator implication are therefore formalized. The analytic Mertens asymptotic supplying logarithmic C, the PNT-based every-L lower sharp asymptotic, typical concentration and profinite extension are not formally asserted.

Direct combined source execution exit 0, 51 dependency plus 22 new reports, standard axioms only, no warnings. The reproducible modular build verifies exact hashes, independently compiles the baseline and this package, then compares fresh import reports byte-for-byte.
```bash
MATHLIB_ROOT=/absolute/pinned/mathlib LEAN_BIN=/absolute/pinned/lean bash build.sh
```
Toolchain Lean 4.30.0-rc1; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set FOURIER_ROOT to override the default sibling dependency path.
