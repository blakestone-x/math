# Analytic dependencies and literature boundary

**13 December 2026 · review note**

The new finite work proves the target `alpha=2` once the inherited analytic
reduction is granted. It does not silently replace that reduction.

For `t=k^2`, the exact normalized target form is

$$
Q_{t,\alpha}(w)=8t\left(R_k(w)-\alpha\int_Jw^2\right).
$$

The low branch uses the strict projected estimate
`t R_k > (37973/10000)||w||_I^2`. The continuum bridge replaces `t^2` by
its tangent `2 tau t-tau^2`; the lost term is `(t-tau)^2>=0`. On each
spatial cell the remaining coefficient is affine in `t`, and
`1+eta^2 min(C(t),0)` is concave. Therefore the uneliminated lift
Loewner-dominates the convex interpolation of its endpoint lifts. This is the
continuum argument; the Schur-reduced matrices need not be affine.

The high branch combines the inherited residual, collar and joint-boundary
budgets with a positive-definite multiplier matrix. Its rank-one subtraction
has coefficient one. The target `alpha=2` enters only after multiplying the
residual budget by `rho`; replacing the rank-one coefficient by two would be
an invalid stronger assertion.

The wall potential is singular. Density does not use an `L^infinity` bound.
It instead uses the classical one-dimensional Hardy--Rellich controls

$$
\int\frac{|w'|^2}{z^2}\le4\int|w''|^2,
\qquad
\int\frac{|w|^2}{z^4}\le\frac{16}{9}\int|w''|^2.
$$

## Method precedents

No direct source was found for the operator-specific coefficient-two theorem
or its constants in a bounded search of the current stochastic-transport
preprints and distinctive exact constants. This is not a priority claim.

The general methods are classical or established. Relevant precedents
include:

- C. Wieners, “Bounds for the N lowest eigenvalues of fourth-order boundary
  value problems,” *Computing* 59 (1997), 29--41,
  <https://doi.org/10.1007/BF02684402>.
- I. Sebestova and T. Vejchodsky, “Two-sided bounds for eigenvalues of
  differential operators with applications to Friedrichs', Poincare, trace,
  and similar constants,” arXiv:1303.7416.
- C. Carstensen and D. Gallistl, “Guaranteed lower eigenvalue bounds for the
  biharmonic equation,” *Numerische Mathematik* 125 (2014), 33--51,
  <https://doi.org/10.1007/s00211-013-0559-z>.
- C. Carstensen, B. Grassle and Q. Zhai, “Higher-order guaranteed lower
  biharmonic eigenvalue bounds,” *CMAME* 451 (2026), 118617,
  <https://doi.org/10.1016/j.cma.2025.118617>.
- J. Derezinski and V. Georgescu, “On the domains of Bessel operators,”
  arXiv:2101.01001, <https://doi.org/10.1007/s00023-021-01058-9>.

The defensible distinctive object is the stochastic-transport residual with
its optimizer-induced potential and exact all-real constant certificate, not
a new general interval, Hermite, complementarity, continuation or
Hardy--Rellich method.

The physical model and fixed-shape context originate in F. Flandoli,
T. Lange and C. Nobili, “Wall-to-wall heat transport by stochastic velocity
fields,” arXiv:2611.41078. The present enstrophy-constrained correction
problem and its dependencies are documented in the parent project.

