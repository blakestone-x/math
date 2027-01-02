# Complete unconditional Theorem A: sharp-order divisor-window variance

Parent: [immutable manuscript](https://github.com/blakestone-x/math/blob/82ad00b3e56d302f0783d5cea96ee5d6b32ff870/Number-Theory/Erdos450-Ford-Ramanujan-UniversalDivisibilityWindowVariance-SharpOperatorBound-TypicalAllLongerLengths-20270102/proof.md), Theorem A (both inequalities).

This final module proves `DivisorWindow.unconditional_theorem_A`, the literal full universal sharp-order finite gcd-invariant variance theorem. The upper holds for all nonzero periods P, all integer L>0, and every complex-valued gcd-even function on ZMod P, with an absolute positive constant multiplying log(log(3L))/L and one-site variance. The lower holds for every integer L≥4, with a literal finite period and a gcd-even function taking real values in [0,1], strictly positive variance and ratio at least 4 log(log(3L))/(9π²L). No external theorem hypotheses on prime asymptotics or primitive orbits remain.

This final package removes the earlier explicit classical totient hypothesis by proving `elementary_mertens_envelope`, the actual standard upper n/φ(n)≤M log(log(3n)) for an absolute M≥0 and all n>1, in Lean. The elementary alternative argument counts prime divisors of each integer up to k and uses Mathlib's Chebyshev theta upper bound to prove ∑_{p≤k} (log p)/(p−1)≤6 log k. The real p-series bound is proved by antitone integral comparison. The exact smooth-number Euler product at s=1+1/log k, combined with the prime-by-prime exponential comparison, gives the finite prime product upper exp(6)(1+log k). Splitting the prime factors of n at k=ceil(log n) and bounding the residual product by exp(2/log 2) finishes the totient bound. The already formalized full three-range Ramanujan estimate yields the claimed universal variance inequality. The preceding unconditional primorial-harmonic lower is incorporated without changes.

Exact dependencies (in relative sibling folders):
* LeanFiniteFourierOrbit, 51 reports, source manifest SHA256 21c7c796604a641313d839243f51d563b9cc56660b29ccb1af4840c9c6558312.
* LeanRamanujanEnvelope, 22 reports, ae25d0291519e163e57b2f3da19a8d4988e8d7df528f12af1db2d96a7a1ab4da.
* LeanSharpWitnessAndMertensInterface, 26 reports, 7aba0b8a3c81bc79ccce5f16373638f6474698f9cf95d0414cd1a504afe3c0c8.
* LeanElementarySharpLower, 9 reports, 7aa077583c553c3a79763d15c4ee42a31379b2d587e08d91a44023365a315892.

All 15 new axiom reports passed direct combined source execution exit 0, standard axioms only. The whole chain has 123 theorem reports. The reproducible modular build independently compiles and fresh-imports the complete dependency stack with verified exact manifests on Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Theorem B, the Ford application, and the profinite extension are not asserted as checked in this package.
```bash
MATHLIB_ROOT=/absolute/pinned/mathlib LEAN_BIN=/absolute/pinned/lean bash build.sh
```
