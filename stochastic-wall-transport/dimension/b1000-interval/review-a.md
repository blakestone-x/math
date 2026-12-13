# Independent review of the B=1000 interval extension

**Internal review, 12 December 2026:** PASS after an independent exact endpoint
reconstruction and a rerun of the previously independent all-shell spectral
checker. It has not been externally peer reviewed or formally verified.

## Verdict

The fixed certificates prove, for every real

\[
B\in[B_-,B_+]
=\left[\frac{1999993}{2000},\frac{2000007}{2000}\right],
\]

that

\[
 N_3(B)<N_4(B),\qquad N_4(B)-N_3(B)>\frac{47}{500000}.
\]

No blocking discrepancy was found.  `interval_review.py` imports neither the
candidate endpoint script nor a public primal/dual verifier.  It parses the
two integer witnesses directly and independently rebuilds the dual
integrals, multiplier, physical Hermite trial, upward energy rounding,
conductivity polynomials, Bernstein floors, reciprocal bounds and exact
rational comparisons.

The B-independent spectral statement was also rerun with the cycle-4
structurally independent exact checker.  That checker is not a third new
spectral implementation, but it is independent of the discovery checker and
of the endpoint candidate.  Its complete output is in `spectral.txt`.

## Exact endpoint reconstruction

From the dual witness the new implementation obtains

\[
 I=\int_0^1H
 =\frac{376856656350719073}{102400000000000000000},
\]

\[
 J=\int_0^1H^2
 =\frac{3367003791766997927843747972142629977692991032398505901997}
 {3957443372575029017640960000000000000000000000000000000000000},
\]

and

\[
 \lambda=\frac{5658876025}{10^{18}}\left(1+\frac1{80000}\right)
 =\frac{18108629635041}{3200000000000000000000}.
\]

At the upper endpoint this gives exactly

\[
 U_3(B_+)=
 \frac{58258251406831118995517595942734844909235268987194023607988}
 {214401178564933891465512923434616375103875498261190682875}.
\]

This agrees exactly with the candidate output.

The independent physical-coordinate replay at the lower endpoint gives an
exact lower rational with 343,452 numerator digits and 343,450 denominator
digits.  Its canonical `numerator/denominator` SHA-256 is

`89d91fc6c48117b25366c19ca5943c9dbe6801c1a56e8dd5f3fb54a4698fb793`.

This also agrees with the candidate.  The exact computation proves the
strict chain

\[
 L_4(B_-)
 >\frac{3396569}{12500}
 >\frac{135862713}{500000}
 >U_3(B_+),
\]

and the middle difference is exactly

\[
 \frac{3396569}{12500}-\frac{135862713}{500000}
 =\frac{47}{500000}.
\]

The exact endpoint gap has canonical fraction SHA-256
`5215f4955dfcd11d86044c9c67aa7508d238f35184f78f3f282ce2843eecc4fd`.
Decimals, used only diagnostically, are

\[
 L_4(B_-)=271.7255200634271\ldots,
 \quad U_3(B_+)=271.7254251901742\ldots,
\]

with gap `0.00009487325290585248...`.

## Why the endpoint substitutions are valid

The all-shell checker proves the B-independent inequality

\[
 \int_0^1 H^2f^2\le \lambda E_t(f)
\]

for every clamped profile and every planar squared lattice radius
\(t=x^2+y^2>0\).  Hence every normalized \(q\in K_3\) satisfies
\(\int H^2q\le\lambda\).  Weighted Cauchy--Schwarz gives

\[
 \left(\int H\right)^2
 \le \left(\int H^2(1+bq)\right)
       \left(\int\frac1{1+bq}\right)
 \le (J+b\lambda)N_3(B)^{-1},
\]

where \(b=B^2/2\).  Therefore

\[
 N_3(B)\le U_3(B):=\frac{J+(B^2/2)\lambda}{I^2}.
\]

Because \(I^2>0\), \(\lambda>0\), and the whole interval is positive,
\(U_3(B)\) is increasing there.  Thus \(U_3(B)\le U_3(B_+)\).

For the lower certificate, let \(w_i\) be the reflected piecewise-cubic
profiles from the saved physical witness.  The exact energy calculation is

\[
 E_t(w)=\int(tw^2+2(w')^2+t^{-1}(w'')^2),
\]

panel by panel.  After doubling for reflection and ceiling each modal-panel
contribution to units of \(10^{-25}\), the recomputed energy upper bound is

\[
 \bar E=9999999999974890764362117/10^{25}.
\]

Scaling all profiles by \(B_-/\sqrt{\bar E}\) therefore has total energy at
most \(B_-^2\).  It is admissible at every \(B\ge B_-\), without any
assumption about continuity or support stability of an optimizer.  Its
certified flux is the fixed value \(L_4(B_-)\), so
\(N_4(B)\ge L_4(B_-)\) throughout the interval.

Combining these two endpoint substitutions proves the displayed uniform
strict gap for every real B in the closed interval.  Rational endpoint
arithmetic is sufficient even when the interior B is irrational because
only order and monotonicity are used.

## Physical lower-bound reconstruction

The seven saved horizontal vectors use at most three integer coordinates,
so, after zero padding, they are admissible in total dimension four.  Their
squared radii are

\[
33,500,3977,22122,101457,530858,3898514.
\]

At the wall every value and slope vanishes; at the reflection plane every
slope vanishes.  Adjacent Hermite cubics share value and slope, so the
reflected profiles are clamped and in \(H^2_0\).  Standard smooth
approximation preserves the strict lower bound.

On each of ten exact subcells per panel, the implementation converts the
degree-six conductivity polynomial \(F\) to degree-six Bernstein form.  If
\(\ell\) is its least Bernstein coefficient and \(\mu=\int_0^1F\), then
\(F\ge\ell>0\), and the exact identity

\[
 \frac1F=\frac1\mu-\frac{F-\mu}{\mu^2}
          +\frac{(F-\mu)^2}{\mu^2F}
\]

implies

\[
 \int_0^1\frac1F
 \le \frac1\mu+
 \frac{\int_0^1(F-\mu)^2}{\ell\mu^2}.
\]

Thus the summed exact quantity is an upper bound on resistance, and its
reciprocal is a valid flux lower bound.  Every checked Bernstein floor is
strictly positive.

## Full spectral feasibility and its implication

The separate exact replay reports:

- multiplier reserve `1 + 1/80000` and the same exact lambda above;
- elevated-Bernstein tail cutoff `176711340`;
- 1,845 exact local-form calls and 644 certified integer blocks;
- 58 unresolved integers, classified by direct two-square enumeration;
- all 24 represented unresolved leaves checked individually and passed;
- the tail handled for every larger integer by the nonnegative mass term.

This proves the dual form for every allowed planar shell, not merely the nine
radii used to construct H.  The spectrum and lambda do not involve B.
Changing B changes only the nonnegative scalar budget term in the dual
objective, so no new spectral replay is required for an interval of budgets.

## Falsification attempts and claim boundary

The independent arithmetic was tested at larger symmetric half-widths.  The
fixed endpoint gap is still positive at `delta=0.00360` but negative at
`delta=0.00362`.  Thus the method changes sign strictly between those values,
while the claimed `delta=0.00350` retains the exact margin above
`47/500000`.  This reproduces the candidate's nearby-failure behavior and
makes an accidentally reversed endpoint, monotonicity direction or hidden
decimal comparison unlikely.

The failure at `0.00362` concerns only these two fixed endpoint witnesses. It
does not show that the true dimension gap closes there.  Conversely, the
passing interval does not prove optimizer continuity, optimizer uniqueness,
support stability, shell necessity, or a minimum driver count.

## Reproduction

From this directory:

```bash
python3 -B independent_interval_review.py
python3 -B falsification.py
sha256sum -c SHA256SUMS
```

The full spectral replay command was

```bash
python3 -B ../b1000-sharp/independent_nine_shell.py
```

Its output is preserved in `spectral.txt`.

