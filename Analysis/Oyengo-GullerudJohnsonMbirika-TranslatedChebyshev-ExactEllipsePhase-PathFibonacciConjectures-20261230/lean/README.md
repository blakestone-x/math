# Chebyshev ellipses: exact all-conic counterexample and phase algebra

Pinned Lean 4.30.0-rc1, Mathlib. This formalization covers the original literal n=8 counterexample in the Oyengo/Fibonacci path manuscript and meaningful other ingredients of its all-phase ellipse analysis.

## Complete negative result for the actual path polynomial
`ChebyshevEllipse.n8_actual_no_conic`: for every six real coefficients a,b,c,d,e,f, if
  a Re(z)^2 + b Re(z) Im(z) + c Im(z)^2 + d Re(z) + e Im(z) + f = 0
for every complex z satisfying `pathPoly 8 z = fib 9`, then all six coefficients are zero. The path polynomial and Fibonacci sequence are the literal recurrences in the paper, initialized by f_0=1,f_1=−z,F_0=0,F_1=1. This is stronger than excluding real nondegenerate ellipses; no nonzero real quadratic equation vanishes on the entire actual root set.

There is no assumed root existence or numerical evidence: Lean proves the n=8 polynomial factorization, constructs a positive cubic root r∈(9/2,5) by the intermediate-value theorem, constructs actual complex roots ±√r, ±i, and off-axis roots from square roots of (s±u)/2, where u=(8−r)/2, s=√(33/r). It proves their polynomial equalities and shows every real quadratic through the six explicitly used points has all coefficients zero. A necessary squared relation would require a polynomial identity whose remainder is 251r²−1208r+462; Lean checks the polynomial division and proves the remainder strictly positive for r>9/2, so no irreducibility theorem is needed. The graph determinant-to-recurrence identification is the known continuant formula from the source, not a graph library theorem in this module.

## General phase and normalization ingredients
- `sin_nat_bound`: all natural m and real t, |sin(mt)|≤m|sin t|.
- `phase_sine_iff`: for m>0, B>0, the all-angle inequality B sin²(mt)≤A sin²t holds iff Bm²≤A. Necessity uses actual continuous sinc and the punctured neighborhood limit at zero.
- `shifted_ratio_iff`: for any B>1, equivalent exact minimum-threshold criterion for every shifted quotient (A−sin²(mt))/(B−sin²t) to be at least A/B. This is the precise even-degree all-unit-phase boundary modulus algebra after the source's hyperbolic normalization.
- `radial_product_strict`: every nonempty finite product of true squared-distance factors to real roots strictly in (−1,1), with q increasing from q≥1 and angular cosine u∈[−1,1], is strictly increasing. The zero-factor boundary case is proved separately. `actual_radial_distance` identifies the factor with the actual complex normSq from a to cosh(r) cos(t)+i sinh(r) sin(t).
- `path_cheb` and `cheb_imaginary_fibonacci`: all n, exact normalization f_n(z)=(-1)^n U_n(z/2) and U_n(i/2)=i^n F_(n+1), literal recurrence definitions.
- `half_sinh_cosh_five` and `half_sinh_all_odd`: from sinh(τ)=1/2, prove the exact threshold cosh(5τ)=5 cosh τ and cosh(mτ)≥m cosh τ for every odd m≥5, without numerical hyperbolic estimates.
- `cheb_joukowski`: all n and nonzero complex w, U_n((w+w⁻¹)/2)*(w−w⁻¹)=w^(n+1)−(w⁻¹)^(n+1), with recurrence proof.

## Exact scope
The literal no-conic obstruction is proved in full for the recursive path polynomial. The broader all-phase root inclusion, odd case minimum, Joukowski unique exterior coordinate, factorization over known real Chebyshev roots, all-path root containment, minimal confocal ellipse and uniform O(1/n) angular-grid/Hausdorff theorem in the paper still require their prose connections (not all formalized). No claim of complete Lean verification of those broader theorems, priority, or independent expert acceptance. Source and paper contain exact references.

## Reproduce
Set MATHLIB_ROOT to pinned Mathlib, MATHLIB_DEPS to pinned dependency checkouts if separate, LEAN_BIN to the exact executable. Run ./build.sh. It verifies pins and tracked dependency files, compiles in a fresh temporary directory and independently reimports Full.lean via Check.lean. Exactly 20 axiom reports per module/importer. Standard propext, Classical.choice, Quot.sound only; no admissions or native_decide. Local exact stdin build passed clean; independent root fresh replay required for public release.
