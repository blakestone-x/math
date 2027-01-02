# Complete unconditional Theorem B: concentration simultaneously at all longer lengths

Parent: [immutable manuscript](https://github.com/blakestone-x/math/blob/82ad00b3e56d302f0783d5cea96ee5d6b32ff870/Number-Theory/Erdos450-Ford-Ramanujan-UniversalDivisibilityWindowVariance-SharpOperatorBound-TypicalAllLongerLengths-20270102/proof.md), Theorem B, inequality (3).

`DivisorWindow.unconditional_theorem_B` gives the literal finite-period probability inequality: for every nonzero P, L0≥2, 0<ν≤1, gcd-even function f on ZMod P with nonnegative real part and positive real mean μ, the exact fraction of starting residues for which there exists any integer L≥L0 with relative window-average real-part deviation greater than ν is at most an absolute constant times V log(log(3L0))/(μ² L0 ν³). Here V is the actual one-site squared complex centered variance. The real nonnegative setting of the manuscript is included exactly. `testBad_relative` and `badAll_relative` identify the threshold and infinite-length event with the literal relative deviation. The theorem is unconditional and uses the preceding proved universal Theorem A upper.

The alternative proof uses an explicit integer dyadic mesh instead of assuming a rounded geometric grid. In the block starting s=L0·2^j, mesh length is h=max(1,floor(s/K)), K=ceil(8/ν), and the number of tested offsets is 2K+2. For short blocks h=1, every integer is tested exactly. Otherwise, all intermediate lengths lie between test lengths whose ratio is at most 1+ν/4. A deterministic monotone partial-sum bracket gives the desired ν tolerance if all grid tests meet ν/4 tolerance. Chebyshev is proved by literal finite cardinal sums, and the union over infinitely many tests is covered by a finite witness-index set since the sample space has only P residues; no independence or countable-probability axiom is used. The explicit dyadic geometric sums and elementary logarithm bound complete the ν^-3 estimate.

The complete stack now has 146 theorem reports, of which 23 are new in this package. Direct combined source execution exited 0 with all new reports using only standard axioms, no warnings. The modular script verifies each exact manifest, builds each dependency and this module, and compares independent fresh-import axiom reports byte-for-byte.

Exact dependency manifests:
* LeanFiniteFourierOrbit: 21c7c796604a641313d839243f51d563b9cc56660b29ccb1af4840c9c6558312
* LeanRamanujanEnvelope: ae25d0291519e163e57b2f3da19a8d4988e8d7df528f12af1db2d96a7a1ab4da
* LeanSharpWitnessAndMertensInterface: 7aba0b8a3c81bc79ccce5f16373638f6474698f9cf95d0414cd1a504afe3c0c8
* LeanElementarySharpLower: 7aa077583c553c3a79763d15c4ee42a31379b2d587e08d91a44023365a315892
* LeanUnconditionalTheoremA: d6b0b23f4867f277e264fb53b43c92c2f6a138893a9dff59a7715335f0f4e293

The Ford density theorem and profinite/infinite-sieve transfer remain outside this formal package. Theorem B's direct indicator specialization to V=ρ(1−ρ) is not separately formalized here.

Pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.
```bash
MATHLIB_ROOT=/absolute/pinned/mathlib LEAN_BIN=/absolute/pinned/lean bash build.sh
```
