# Independent referee report: universal Hermite complementarity

**Date:** 13 December 2026  
**Object reviewed:** `README.md`  
**Verdict:** **PASS**, conditional on the four explicitly application-specific
finite obligations listed below.  I found no sign, function-space,
wall-singularity, Loewner-concavity, Schur-completion, zero-trace, or density
error in the universal theorem.

This verdict is for the universal continuation theorem, not by itself for a
particular coefficient-two data set.  The theorem correctly turns validated
endpoint matrices into a continuum statement.  It does not validate the
endpoint data, potential envelopes, wall-arc identification, or the external
normalization relating the abstract form to the transport residual.

## 1. Clean reconstruction

Let `p` be the cubic Hermite interpolant of `w` on a fixed cell and put
`v=w-p`.  Then `v=v'=0` at both ends and

\[
 \int p''v''=0.
\]

The two successive one-dimensional Poincare inequalities give

\[
 \|v\|\le \eta\|v''\|,
 \qquad \eta=h^2/\pi_0^2,
 \qquad \pi_0<\pi.
\]

For an interior tangent cell,

\[
 q_t(w)=\int((w'')^2+2t(w')^2+C(t)w^2),
 \qquad C(t)=(2\tau-8W)t-\tau^2.
\]

Direct expansion, with one integration by parts in the derivative cross
term, gives

\[
 q_t(p+v)=q_t(p)+q_t(v)+\langle-4tp''+2C(t)p,v\rangle.
\]

Dropping the nonnegative derivative contribution and treating only a negative
mass by Poincare gives

\[
 q_t(v)\ge\gamma(t)\|v''\|^2,
 \qquad \gamma(t)=1+\min(C(t),0)\eta^2.
\]

Therefore Cauchy--Schwarz and one scalar square completion give exactly

\[
 q_t(p+v)\ge q_t(p)-{\eta^2\over4\gamma(t)}
 \|-4tp''+2C(t)p\|^2.
\]

All signs and factors `4`, `2`, and `1/4` agree with the reviewed theorem and
the production implementation.

On a left wall cell, `p=z^2(a+bz)`, so both `p/z^2` and the singular cross
function are ordinary polynomials.  For the clamped remainder,

\[
 v(z)=\int_0^z(z-s)v''(s)\,ds
\]

implies

\[
 \int_0^h{v^2\over z^2}\,dz
 \le {1\over3}\int_0^h z\int_0^z|v''(s)|^2\,ds\,dz
 =\int_0^h{h^2-s^2\over6}|v''(s)|^2\,ds
 \le {h^2\over6}\|v''\|^2.
\]

Thus the singular pure-remainder coefficient is `-8t*(h^2/6)`, namely
`-(4/3)t h^2`, and the cross function is

\[
 -4tp''+2m(t)p-16t,p/z^2.
\]

These are the reviewed formulae.  Reflection at the right wall changes the
global slope sign and hence conjugates the active block by `diag(1,-1)`, also
as stated.

## 2. Continuation and the Schur issue

The critical point is to continue the **uncompleted lower lift**, not the
nonlinear reduced nodal matrix.  On the fixed product space of shared nodal
data and clamped cell remainders, define

\[
 \mathcal B_t(p,v)=q_t(p)+\langle f_t,v\rangle+
 \gamma(t)\|v''\|^2.
\]

The first two terms are affine in `t`.  The map
`t -> min(affine(t),0)` is concave, so each `gamma` is concave.  Hence

\[
 \mathcal B_{(1-\theta)a+\theta b}
 \succeq(1-\theta)\mathcal B_a+\theta\mathcal B_b.
\]

This argument is valid on a genuinely fixed space: the mesh, Hermite trace
map, and local clamped remainder spaces do not vary with `t`.  It makes no
false claim that the completed matrices containing `1/gamma(t)` are affine
or Loewner-concave.

At an endpoint, completion gives
`B_e >= X^T L_e X`.  If `X != 0`, positive definiteness of `L_e` is strict.
If `X=0`, every local cubic is zero, the cross term is zero, and

\[
 \mathcal B_e(w)=\sum_K\gamma_K(e)\|w''\|_K^2>0
\]

for nonzero `w`.  A piecewise function with all these second derivatives zero,
zero traces, and matched value/slope data would be identically zero.  Thus the
zero-nodal-trace case is not a kernel missed by finite assembly.

## 3. Function space, walls, and density

The identity

\[
 H^2_0(0,1)=\{w\in H^2:w(0)=w'(0)=w(1)=w'(1)=0\}
\]

is correct in one dimension.  Interior value and derivative traces are
continuous, local remainders are in the clamped cell spaces, and the
piecewise reconstruction with shared value/slope traces lies in global
`H^2`.

For potentials bounded by
`C(1+z^{-2}+(1-z)^{-2})`, first-order Hardy at each wall makes the potential
form continuous on `H^2_0`.  Therefore smooth compactly supported density is
legitimate.  The local integration by parts also works directly in `H^2`
because the cubic is smooth and the remainder has zero value and derivative
traces.  The stronger Hardy--Rellich estimates quoted later are not needed
for the universal form itself, but are compatible with the separate residual
terms for which they are cited.

The only editorial addition I recommend is to say explicitly that `V` is
measurable.  This is normally implicit in the word “potential” and does not
affect the proof.

## 4. Exact arithmetic audit

The supplied symbolic script correctly derives the cubic Hermite mass,
first-derivative, second-derivative, mixed, singular-wall, and cross Gram
matrices.  It ran successfully.

Its scope is narrower than its prose header suggests:

1. `C`, `m`, and `pot` are declared positive, so SymPy reduces
   `Min(C,0)` and `Min(m,0)` to zero.  The negative-mass branches are not
   tested there.
2. It checks local symbolic identities but not the fixed-space Loewner
   argument, density, endpoint strictness, or equality with the production
   implementation.
3. It records, but does not prove, the rational lower bound for `pi`.

These are checker-coverage limitations, not theorem defects.  The independent
checker `check_hermite_referee.py` covers exact positive- and negative-mass
expansions, the wall `h^2/6` inequality on independent polynomial tests,
zero-crossing concavity, and exact equality of independently integrated local
matrices with both production routines.  Its output was:

```text
PASS exact interior and singular-wall expansion signs
PASS negative-mass and wall h^2/6 remainder branches
PASS independent local matrices equal production exact arithmetic
PASS fixed-space gamma concavity across zero crossings
```

Finite polynomial tests are not being used to infer the theorem; they are
only independent exact regression checks for the formulas already proved
analytically above.

## 5. Application obligations not discharged by the universal theorem

Before promoting a coefficient-two certificate, independently verify:

1. the first and last mesh cells lie wholly in regions where the potential
   is exactly the claimed inverse-square wall potential;
2. every interior rational `W_j` is an upper bound almost everywhere for the
   actual potential, including target-indicator jumps;
3. every endpoint local `gamma` is positive and both assembled endpoint
   matrices pass an exact positive-definite test;
4. the external identity identifying `Q_{t,alpha}` with the desired transport
   residual has the stated normalization.

Subject to those finite obligations, the universal Hermite-complementarity
continuation theorem is mathematically sound and does establish positivity
for all nonzero functions in the continuum clamped space, not only for a
finite-dimensional Ritz space.
