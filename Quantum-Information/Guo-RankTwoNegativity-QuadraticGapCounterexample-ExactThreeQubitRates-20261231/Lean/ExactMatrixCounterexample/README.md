# Guo rank-two three-qubit negativity gap: exact finite algebra and quadratic counterexample

The formalization constructs the literal 8-by-8 real three-qubit state
from the two source amplitude vectors, actual partial transpose, parity
blocks, and AC and AB partial traces. The state after normalization has
trace one, positive quadratic form and exactly two-dimensional image
(the image is explicitly the span of the two independent vectors).
The source parameters are algebraically simplified to c=2L/r,
q1=4L^3/r^2, q0=4L/r^4, t=4L(1-r^(-4)); the defining identities are
kernel-checked.

The odd and even auxiliary blocks have the exact negative eigendirections
of the paper. A direct one-negative-square decomposition proves
nonnegativity on their orthogonal complements, without relying on a
computational eigensolver. The theorem `source_rankone_quadratic_bound`
gives the paper's sharp-for-purpose second-order odd-block lower
Rayleigh bound using an elementary square completion. The AB and AC
Rayleigh evaluations are exact.

For every real L≥16, `source_explicit_parameter_bounds` proves
16L^4≤Z≤64L^4, 0≤t≤16, L≤q0−t, and AC unnormalized Rayleigh≤−L^2.
`SpectralData` is an explicit standard finite real orthonormal eigenbasis
with its expansion property. For any such data, `negWeight` is the exact
sum of negative eigenvalue magnitudes. Its Rayleigh lower bound and
one-negative-eigenvalue upper bound are proved, as are the necessary
even-block lower and odd-block perturbation bounds.

In particular `source_quantitative_gap` proves, for all L≥16 and any
spectral data of the actual odd/even global blocks and AB/AC matrices,
the normalized global-minus-AB gap is at most 16/L^5 and the normalized
AC negativity at least 1/(128 L^2). `source_quadratic_gap_disproof`
shows AC negativity is positive and the gap strictly smaller than
C times its square whenever C>0 and C L>262144.

Existence of the standard finite real spectral decompositions, and
identifying the two global blocks with the normalized state's complete
negative spectrum, are the external classical spectral-theorem steps;
they are not formalized here. No axioms are introduced for them. The
formal quantitative result is explicitly conditional on the spectral
data, with all matrix, algebraic, variational and finite numerical
inequalities checked. The companion's exact asymptotic constants and
the general p<5/2 exponent corollary are not separately formalized.

Build with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2,
setting MATHLIB_ROOT and LEAN_BIN. This package uses only already
available pinned Mathlib imports. The finite exact matrix expansion and
large parameter arithmetic proof may take a few minutes. All source and
fresh-import theorem reports must agree and use only standard axioms.
