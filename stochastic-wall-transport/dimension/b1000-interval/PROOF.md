# Exact proof structure

Let

```text
Bminus = 1999993/2000,
Bplus  = 2000007/2000.
```

All comparisons below are performed with exact rational arithmetic by
`certify_interval.py`.

## 1. Uniform planar upper bound

The reviewed `b1000-sharp` package supplies a piecewise-polynomial dual weight
and multiplier `lambda`.  Its local quadratic-form inequalities and all-shell
cover contain no budget parameter.  The full replay checks every planar shell
`x²+y²`, with the positive mass term controlling the exact tail.

For any budget `B`, the same feasible dual gives

\[
N_3(B)\le U_3(B)=\frac{J+(B^2/2)\lambda}{I^2}.
\]

Because `lambda>0`, `I>0`, and the interval is positive, `U3` is increasing.
Thus `U3(B)≤U3(Bplus)`.  The exact endpoint comparison is

\[
U_3(B_+)<\frac{135862713}{500000}=271.725426.
\]

## 2. Uniform physical lower bound

The public D4 file specifies seven smooth no-slip incompressible modes through
cubic-Hermite profiles.  The checker reconstructs their reflected total energy
panel by panel and rounds every positive modal-panel contribution upward,
obtaining `Ebar≥E`.

Scale the base velocities by `Bminus/sqrt(Ebar)`.  Their total energy is

\[
\frac{B_-^2}{\bar E}E\le B_-^2.
\]

The factor `1/2` in the covariance makes the scalar vertical-conductivity
coefficient `Bminus²/(2 Ebar)`, exactly the coefficient used in the checker.
On ten exact subcells per panel, a Bernstein lower bound proves positivity and
the reciprocal-conductivity inequality bounds resistance from above.  Hence

\[
L_4(B_-)\le N_4(B_-),\qquad
L_4(B_-) > \frac{3396569}{12500}=271.72552.
\]

The feasible sets are nested with budget.  The same trial is therefore feasible
for every `B≥Bminus`, so `N4(B)≥L4(Bminus)`.

## 3. Strict interval comparison

For every `B` in the closed interval,

\[
N_4(B)-N_3(B)
>\frac{3396569}{12500}-\frac{135862713}{500000}
=\frac{47}{500000}>0.
\]

This proof uses no optimizer identification and no finite-sampling inference.

## 4. Exact-computation boundary

The endpoint lower fraction has hundreds of thousands of decimal digits because
the reciprocal bounds are accumulated as unreduced exact rational expressions.
The checker compares it directly and records a reproducible SHA-256 fingerprint
of its canonical reduced numerator/denominator.  The theorem itself relies on
the compact rational thresholds above, both asserted strictly.
