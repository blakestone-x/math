# Adversarial audit of the (B=13.2879) dimension certificate

## Verdict

The strict mathematical separation survives, but the originally supplied
`independent_rebuild.py` is not a valid certificate as written. I found a
material endpoint-coordinate mismatch in its planar dual assembly.

`lower_local_form(t,g,h)` is a unit-cell cubic-Hermite form. Its endpoint
coordinate vector is

\[
  (w(0),h w'(0),w(1),h w'(1)).
\]

The original `dual_upper` adds outgoing and incoming endpoint blocks from
successive cells without changing slope coordinates. This identifies
\(h_-w'\) with \(h_+w'\), rather than identifying the physical derivative
\(w'\). The rounded parent mesh contains both widths (4166666666/10^{12})
and (4166666667/10^{12}), each divided into 84 subcells, so the error is
not merely notational. The original Schur chain therefore proves positivity
for the wrong interface matching condition.

The exact repair is to conjugate every local form, before fixed-point
rounding, by

\[
 T_h=\operatorname{diag}(1,h,1,h),\qquad
 M_h^{\rm phys}=T_h^{\mathsf T}M_hT_h.
\]

Equivalently, entry ((i,j)) is multiplied by
\(h^{(i\bmod 2)+(j\bmod 2)}\). I implemented this only in the private
`corrected_132879.py` and reran all 22 nontrivial planar radii with exact
rational/integer arithmetic. The corrected certificate passes. A separate
researcher independently found the same mismatch, implemented the same
congruence, and obtained the same corrected minimum terminal diagonal.

Thus the result

\[
 N_2(13.2879)<N_3(13.2879)
\]

still has an internally checked exact certificate, but the original verifier
must not be published or described as valid without this correction.

## Clean corrected result

The corrected replay reports

```text
budget B 132879/10000
planar universal upper 1.7756086977761694 <= 1.775608697777
three-dimensional lower 1.7756086978824743 >= 1.775608697882
strict gap times 10^12 106.30502431326879
```

All radii (k=1,\ldots,22) pass. The smallest terminal diagonal, attained
for (k=5), is

```text
15286774191765525935589348844
```

at fixed-point scale (10^{34}). The other terminal diagonal for (k=5) is

```text
91376248861576589149163991376206470.
```

The exact gap (D=10^{12}(N_{3,\mathrm{lower}}-N_{2,\mathrm{upper}}))
satisfies

\[
 106.305024 < D < 106.305025.
\]

This comparison was made with exact `Fraction` objects. The displayed float
is diagnostic only.

Corrected private artifacts and hashes:

```text
b4bb57671083e60223f60733a78151a524c17c1983be0d7eab28d6122c49fb49  corrected_132879.py
8cdbeeeb711085eb10922e7621f0c9aaa161d5be69ad090889b8b54d0ea4bf34  corrected-132879.txt
bee410f830abc2435e2e65e7566d01284e009077d8b496bbca5027185ae93078  explore/132879.json
0a6f7fb9914d2da84c4abd799c2a84652fda744b65ff1b5cadd25485cc2a3427  explore/dim3-132879.json
```

The original files audited had hashes

```text
0bb6fc457218e7cbaa5a6b6bcf4260d1c022993a6afc9609195e91a056249f68  certify_132879.py
f8b8ea1946711cf9cde50297ac4bb2bb442b6371cbd2acdc128be88cb030f9bd  independent_rebuild.py
```

## JSON and normalization audit

I checked the two JSON inputs independently of their consumers.

- Each has 121 strictly increasing integer nodes, beginning at 0 and ending
  at (5\cdot10^{11}), representing the half interval ([0,1/2]).
- Every profile row has (2\cdot121=242) integer entries.
- Every row has value and physical derivative zero at (z=0), and derivative
  zero at (z=1/2), so even reflection is clamped and (H^2).
- The planar witness uses radius 5. The three-dimensional witness uses
  integer vectors ((5,0)) and ((5,1)), hence squared radii 25 and 26.
- Saved scales are positive integers. They affect only construction of the
  explicit dual witness and are not trusted as optimality evidence.

For the three-dimensional primal witness, exact cubic-Hermite integration
gives raw total energy

\[
 E=1.0000000074039714\ldots.
\]

The code rounds this upward once at scale (10^{-24}); the exact positive
rounding slack is approximately (2.7921879582\times10^{-25}). Dividing the
conductivity contribution by this upper energy therefore produces a feasible
unit-energy witness and can only lower the reported flux.

The reciprocal-conductivity calculation is directionally correct. Exact
Bernstein controls enclose each degree-six conductivity polynomial. Dyadic
restriction continues until

\[
 \rho=(F_{\max}-F_{\min})/(F_{\max}+F_{\min})\le1/64.
\]

The first eight terms of the geometric series are integrated exactly and the
remaining pointwise contribution is bounded above by
\(\rho^8/(1-\rho)\). This is an upper bound on resistance; inversion gives a
lower bound on flux. I found no missing factor of two, frequency factor,
reflection factor, or reversed inequality in the primal calculation.

As a structurally different check, the older onset arithmetic, adapted only
to the exact budget and the new files, rigorously floors the three-dimensional
lower bound at (1.7756086978) (scale (10^{-10})). This independently
confirms enough primal accuracy to lie above the corrected sharp planar
upper bound.

## Planar dual-form audit

For (t=k^2), multiplying the desired inequality by positive (t) gives

\[
 \int\left((w'')^2+2t(w')^2+t(t-g^2)w^2\right)\,dz\ge0.
\]

On a cell of length (h), after scaling to the unit interval, put

\[
 a=th^2,\qquad c=t(t-g^2)h^4,
 \qquad V=90+\min(c,0).
\]

Writing (w=p+r), where (p) is the cubic endpoint interpolant and (r) is
clamped, gives \(\int p''r''=0\). Integration by parts makes the remaining
cross term

\[
 2\int(cp-2ap'')r.
\]

The clamped inequality
\(\int(r'')^2\ge\pi^4\int r^2>90\int r^2\), together with the nonnegative
term (2a\int(r')^2), permits exact completion of the square. The code's
symmetrized (G_{02}) term has the correct sign and factor. Across all cells
and radii the minimum (V) is positive (numerically just below 90 only
because (c<0) is tiny after the (h^4) scaling).

After applying the missing physical-slope congruence, I rechecked the two
rounding layers:

1. Each exact local (4\times4) entry is multiplied by (10^{34}) and
   floored. Subtracting four more units from every diagonal dominates the
   fewer-than-one-unit error in each independent entry by symmetric strict
   diagonal dominance. The integer matrix is therefore a Loewner lower
   bound.
2. Each exact (2\times2) Schur complement is floored entrywise and two
   units are removed from each diagonal. Again, the error matrix is positive
   by strict diagonal dominance. Integer assertions verify a positive first
   pivot and positive determinant before every elimination.

At (z=1/2), reflection preserves the value and reverses the physical slope.
Consequently the mixed endpoint term cancels between the two halves, and
strict positivity of the two corrected terminal diagonals is sufficient.

The step witness has 10,080 half-domain cells and is positive. Its maximum is
approximately (22.535792144928), and exactly

\[
 529-\max g^2>21.138.
\]

Thus, after checking (k=1,\ldots,22), every (k\ge23) follows directly
from the nonnegative mass term (t(t-g^2)w^2). The zero horizontal frequency
does not supply a nonzero no-slip incompressible vertical mode. This exhausts
the planar frequency lattice.

The exact dual objective is unchanged by the coordinate correction, since
the same explicit (g) is used:

\[
 U=\frac{\int g^2+b}{(\int g)^2}
  =1.7756086977761694\ldots.
\]

The correction affects only the proof that this (g) is admissible.

## Directed decimal enclosures

The exact rational lower bound exceeds (1.775608697882) by approximately
(0.47435\times10^{-12}). The exact rational upper bound lies below
(1.775608697777) by approximately (0.83067\times10^{-12}). Therefore

\[
 N_2(13.2879)\le1.775608697777
 <1.775608697882\le N_3(13.2879)
\]

is a valid outward-rounded statement after the coordinate repair. The
rounded endpoints themselves show a (105\times10^{-12}) gap; the exact
unrounded certificate gives (106.305024\ldots\times10^{-12}).

## Other adversarial findings and limitations

- The original verifier omits several structural assertions (mesh endpoints
  and monotonicity, integer types, clamping, positive radii, and positive
  saved scale). The supplied files satisfy all of them, but a publication
  verifier should enforce them.
- The exact command that generated the `132879` JSON files was not preserved.
  The checked-in `search.py` hardcodes (13.29) and names files only to
  hundredths. This is a reproducibility/provenance defect, not a logical
  defect once the hashed integer JSON files are treated as explicit
  certificate inputs.
- A variant of the older, weaker local-form method using the sharper 84-cell
  dual witness fails at (k=5). This is an inconclusive lower bound, not a
  counterexample; the corrected stronger form passes (k=5) with a positive
  exact terminal margin.
- The result proves strict separation at this single budget. It does not
  locate the first departure, prove continuation of a branch, or exclude an
  earlier asymmetric/nonlocal transition.
- All reviews here are internal computational and mathematical checks, not
  formal proof-assistant verification or external peer review.

## Required action before publication

Replace the invalid dual assembly with the exact (T_h) congruence, add the
input assertions above, preserve the full corrected transcript and hashes,
and rerun from a clean checkout. The corrected certificate is ready for
another internal review; the original `certify_132879.py` plus unmodified
`independent_rebuild.py` is not publication-ready.
