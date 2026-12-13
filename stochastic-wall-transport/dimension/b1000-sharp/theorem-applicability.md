# Theorem-applicability audit

## Normalization

At \(B=1000\), the reduced budget is
\[
b=B^2/2=500000,
\]
which is exactly the constant BUDGET used in both certificate computations.
The mode energy is
\[
E_t(w)=\int_0^1\left(tw^2+2(w')^2+t^{-1}(w'')^2\right)\,dz
\]
for squared horizontal radius \(t\). Multiplying
\(E_t(w)-\lambda^{-1}\int H^2w^2\) by \(t\) gives precisely the form checked
by the dual code.

## Dual implication

With the exact multiplier reserve (1+1/80000), the replay proves
\[
\int H^2w^2\le\lambda E_t(w)
\]
for every clamped \(w\) and every admissible planar squared radius. With
\(h=H/\int H\), the standard dual Cauchy--Schwarz bound yields
\[
N_3(1000)\le
\frac{\int H^2+b\lambda}{(\int H)^2}.
\]
All integrals and the final quotient are recomputed exactly from the saved
integer witness.

## Correct shell set

Total dimension three has two horizontal coordinates. Its squared Fourier
radii are exactly the positive integers \(t=x^2+y^2\), with zeros permitted.
At unresolved leaves the replay searches \(0\le x\le\sqrt t\), checks whether
\(t-x^2\) is a square, and individually tests every represented leaf. No
factorization predicate or precomputed shell list is trusted.

## Interval cover

For \(a\le t\le c\), the reduced form is quadratic in \(t\), with positive
leading coefficient \(\int w^2\). The endpoint chord exceeds the form at
\(t\) by \((t-a)(c-t)\int w^2\), at most
\((c-a)^2\int w^2/4\). The replay therefore subtracts
\((c-a)^2/4\) from the mass coefficient at both endpoints. Positivity at both
endpoints then proves positivity throughout the block. Failed blocks are
bisected. The independent traversal uses all-integer endpoints, a stronger
test than choosing only represented endpoints.

## Local remainder and Bernstein bound

On each cell the polynomial part retains the projected second, first and
zeroth derivative norms. The clamped remainder satisfies
\[
\|r\|^2\le
\frac{\|r''\|^2}
{16(p-3)^2((p-3)^2-1)}.
\]
Completing the square against the unprojected part of \(H^2v\) gives the
fifth, negative matrix term used in the checker. The required condition
\(a\|H\|_\infty^2C^2<1\) is checked cell by cell.

The replay independently converts each power polynomial \(H\) to degree-28
Bernstein coefficients, then applies four exact degree-elevation steps.
The convex-hull property bounds \(\|H\|_\infty\); degree elevation can only
tighten the maximum coefficient. This produces the valid tail cutoff
\(176711340\). For every larger integer \(t\), the mass coefficient
\(t-H^2/\lambda\) is nonnegative, so the derivative terms prove the tail.

## Rounding and pivots

Every local matrix entry is floored after a common positive scaling. The
checker subtracts the full matrix dimension from each diagonal, which
dominates the symmetric entrywise rounding error by diagonal dominance.
Each scalar Schur complement is likewise rounded downward with a diagonal
reserve. All eliminated pivots are strictly positive. At the midpoint,
reflection reverses the slope and cancels the value--slope cross term, so
strict positivity of both remaining diagonal entries completes the form
test. The independent pivot order differs from the discovery checker.

## Physical four-dimensional lower bound

The lower witness uses explicit three-component horizontal lattice vectors,
so it is admissible in total dimension four. The replay recomputes its
energy and resistance directly. Cubic-Hermite profiles are clamped and lie in
the \(H^2_0\) closure of smooth no-slip profiles, so smooth approximation
preserves the lower bound.

## Strict comparison

Integer/Fraction arithmetic proves
\[
N_3(1000)<\frac{271723963}{10^6}
<\frac{271726982}{10^6}\le N_4(1000).
\]
No decimal output decides an inequality. The exact difference between the
dual upper rational and the four-dimensional rational threshold is positive
and is printed in transcript.txt.

## Remaining review scope

This audit checks the saved witness and its applicability to the stated
variational problem. It is internal, not external peer review. It does not
prove uniqueness or necessity of the shell support, nor does it formally
verify the analytic local-remainder lemma in a proof assistant.
