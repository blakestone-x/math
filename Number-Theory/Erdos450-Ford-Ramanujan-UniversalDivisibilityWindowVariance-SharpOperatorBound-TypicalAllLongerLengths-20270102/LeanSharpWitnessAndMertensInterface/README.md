# Exact bounded-real sharp witness and analytic arithmetic interfaces

Parent: [immutable manuscript](https://github.com/blakestone-x/math/blob/82ad00b3e56d302f0783d5cea96ee5d6b32ff870/Number-Theory/Erdos450-Ford-Ramanujan-UniversalDivisibilityWindowVariance-SharpOperatorBound-TypicalAllLongerLengths-20270102/proof.md), Theorem A and §§3–4. Exact dependencies: LeanFiniteFourierOrbit (manifest SHA256 21c7c796604a641313d839243f51d563b9cc56660b29ccb1af4840c9c6558312) and LeanRamanujanEnvelope (ae25d0291519e163e57b2f3da19a8d4988e8d7df528f12af1db2d96a7a1ab4da).

Actual cyclic Fourier and gcd-invariant definitions are inherited. Main literal theorems:
* `bounded_orbit_attains`: the actual pure primitive orbit (shifted and scaled to f=(1+c_d/φ(d))/2) is gcd-even with imaginary part zero and real part in [0,1] for every residue, strictly positive centered variance for d>1, and exact normalized window variance ratio K_L(d).
* `primitive_lower`: the literal geometric-series and sine proof gives K_L(d)≥4/(π²φ(d)) whenever d≥2L>0. `lower_from_totient_witness`: if 2L≤d≤3L and T≤d/φ(d) then an explicit such bounded-real even function has ratio at least 4T/(3π²L). This is the full finite lower mechanism; a classical arithmetic existence theorem for such a totient witness at every large L is not assumed to be proven here.
* `universal_from_mertens`: actual universal upper of Theorem A given exactly the classical arithmetic estimate (9), expressed as explicit real nonnegative M with n/φ(n)≤M log(log(3n)) for each n>1. The conclusion is the literal centered-window variance bound with absolute constant M+(1+M)/log(log 3) and scale log(log(3L))/L for all L>0 and every period. All intermediate logarithmic envelope estimates are proved in Lean; the classical Mertens-derived number-theoretic input is an ordinary theorem hypothesis, not a new axiom.

Together with the 73 directly verified dependency reports, this completes both sides of Theorem A's finite mechanism and all analytic comparison steps from specified totient inputs. The classical arithmetic asymptotic inputs themselves, typical simultaneous probability and profinite transfer are not formalized in this package.

Direct combined source run exit 0: 51+22+26=99 standard-only reports, no warnings. The modular clean build verifies exact hashes, compiles each dependency and this module from separately imported source, compares fresh-import axiom reports, and rejects forbidden axiom/warning markers.
```bash
MATHLIB_ROOT=/absolute/pinned/mathlib LEAN_BIN=/absolute/pinned/lean bash build.sh
```
Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; override FOURIER_ROOT and RAMANUJAN_ROOT as needed.
