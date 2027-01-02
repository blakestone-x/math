# Divisor-window variance: exact finite cyclic Fourier operator

Parent: [immutable manuscript](https://github.com/blakestone-x/math/blob/82ad00b3e56d302f0783d5cea96ee5d6b32ff870/Number-Theory/Erdos450-Ford-Ramanujan-UniversalDivisibilityWindowVariance-SharpOperatorBound-TypicalAllLongerLengths-20270102/proof.md), §2 and first two finite kernel estimates in §3.

This package uses actual `ZMod P` and Mathlib's standard complex additive character and discrete Fourier transform. `GcdEven` literally means equality on each class of gcd of the canonical residue representative with P. Definitions of finite uniform mean, centered variance and length-L window (shifts 1 through L) are explicit normalized finite sums.

The main proved statements are:
* `variance_freq` and `variance_window`: exact normalized Parseval identities including the centered zero coefficient and Dirichlet multiplier of the window;
* `gcd_orbit`, `freq_gcd_even`: the gcd classes are exactly the unit orbits, and gcd-invariance is preserved by the Fourier transform;
* `variance_classes`, `variance_window_classes`: exact orbit-wise decomposition into weighted elementary kernel energies, including the zero variance of the constant class;
* `class_card_totient`, `orbitEnergy_primitive`: for P=g*d the class of gcd g has exactly φ(d) frequencies and exactly the manuscript's normalized primitive-denominator energy K_L(d). The explicit bijection is multiplication by g of unit representatives modulo d, with literal character compatibility.
* `exact_operator_bound`: a bound B for the squared centered-window operator on all gcd-even complex functions is equivalent to the same bound for every nonconstant gcd orbit. `pure_ratio` proves exact attainment on the individual orbit by its inverse Fourier indicator.
* `raw_parseval`, `rawKernel_remainder`, `primitive_middle_bound`, `primitive_small_bound`: exact all-residue energy dL when L≤d, reduction of nontrivial frequencies modulo the full period, and the first two rational upper bounds d/(φ(d)L) when L≤d and d²/(φ(d)L²) for d>1.

No external Fourier, orbit, or finite normalization premise is introduced. The large denominator Ramanujan estimate, logarithmic universal bound from arithmetic asymptotics, bounded-real lower asymptotic, concentration, and the profinite extension are not asserted as checked in this package.

Direct combined source execution exit 0: 51 standard-only axiom reports, no warnings. The build verifies hashes and independently compares fresh-import and source axiom reports on pinned Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.
```bash
MATHLIB_ROOT=/absolute/pinned/mathlib LEAN_BIN=/absolute/pinned/lean bash build.sh
```
