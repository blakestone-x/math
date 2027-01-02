# Unconditional sharp lower variance for every integer L≥4

Parent: [immutable manuscript](https://github.com/blakestone-x/math/blob/82ad00b3e56d302f0783d5cea96ee5d6b32ff870/Number-Theory/Erdos450-Ford-Ramanujan-UniversalDivisibilityWindowVariance-SharpOperatorBound-TypicalAllLongerLengths-20270102/proof.md), Theorem A lower inequality (2). This is an alternative elementary proof of the lower order, replacing manuscript's PNT and Mertens steps by a proved primorial Euler-product and harmonic estimate.

Dependencies: sibling LeanFiniteFourierOrbit, LeanRamanujanEnvelope, and LeanSharpWitnessAndMertensInterface, source manifests respectively 21c7c796604a641313d839243f51d563b9cc56660b29ccb1af4840c9c6558312, ae25d0291519e163e57b2f3da19a8d4988e8d7df528f12af1db2d96a7a1ab4da, 7aba0b8a3c81bc79ccce5f16373638f6474698f9cf95d0414cd1a504afe3c0c8.

Main actual result `DivisorWindow.unconditional_sharp_lower`: for every integer L≥4, there is a nonzero period d and a literal gcd-even function f:ZMod d→ℂ with imaginary part zero, real values in [0,1], positive centered variance, and exact normalized window variance ratio at least 4 log(log(3L))/(9 π² L). There are no arithmetic asymptotic hypotheses. The theorem is on the actual complex finite cyclic model, restricted to real-valued functions; the positive variance ensures nonconstancy.

Proof: Mathlib's local finite smooth-prime Euler product gives the harmonic lower H_k≤Q/φ(Q) for Q=primorial k: each integer between 1 and k is a distinct smooth-number index contributing its reciprocal. The ordinary harmonic lower yields Q/φ(Q)≥log(k+1). Take k=Nat.log 4 L, so Q≤4^k≤L by the proved primorial bound, and d=Q*(floor(2L/Q)+1) lies between 2L and 3L. Divisor inclusion gives d/φ(d)≥Q/φ(Q). Elementary real logarithm inequalities give log(k+1)≥log(log(3L))/3. The prior exactly verified finite Fourier sharp witness then completes the explicit lower inequality.

All dependencies and the new nine theorem declarations use standard axioms only. The modular script independently verifies source file hashes and compiles each dependency and current source with a fresh-import axiom replay, using pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The upper arithmetic Mertens-type input, typical concentration and profinite extension remain separate.
```bash
MATHLIB_ROOT=/absolute/pinned/mathlib LEAN_BIN=/absolute/pinned/lean bash build.sh
```
