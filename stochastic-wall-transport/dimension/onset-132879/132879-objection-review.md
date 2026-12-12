# Second objection review: strict dimensional separation at \(B=13.2879\)

## Verdict

The numerical claim survives, but the submitted verifier does **not** prove it
as written.

I found a material coordinate-assembly defect in
independent_rebuild.py. Its local Hermite matrix is expressed in
cell-dependent coordinates

\[
 (w_0,h w'_0,w_1,h w'_1),
\]

but dual_upper adds endpoint blocks from adjacent cells without changing
them to a common slope coordinate. The saved mesh has both
\(h=4166666666/(84\cdot10^{12})\) and
\(h=4166666667/(84\cdot10^{12})\), so this is not an exact change of notation.
Consequently certify_132879.py plus the unmodified
independent_rebuild.py is not a valid formal certificate.

I then made the necessary exact congruence

\[
 A_h\longmapsto
 \operatorname{diag}(1,h,1,h)\,A_h\,
 \operatorname{diag}(1,h,1,h)
\]

before fixed-point rounding. A full exact replay for all radii
\(1,\ldots,22\) passes and retains the strict gap:

\[
\begin{aligned}
 S_2 &\le 1.7756086977761694\ldots,\\
 S_3 &\ge 1.7756086978824743\ldots,\\
 10^{12}(S_3-S_2)&=106.3050243132\ldots>100.
\end{aligned}
\]

The corrected replay is corrected_dual_132879.py; its smallest reported
terminal diagonal is

    15286774191765525935589348844.

Thus strict separation at \(B=13.2879\) has a surviving exact certificate,
but the coordinate correction must be incorporated into the verifier and
rerun before the result is described as reviewed or published.

## Clean replay and comparison with the \(13.29\) certificate

I reran the target wrapper from the supplied integer JSON. Before the defect
was noticed, it reproduced

    budget B 132879/10000
    planar universal upper 1.7756086977761694
    three-dimensional lower 1.7756086978824743
    strict gap times 10^12 106.30502431326879
    radii checked 22

The published \(13.29\) programs were also rerun unchanged and reproduced the
existing \(9.912\times10^{-9}\) separation. I adapted only their file and
budget inputs to replay the \(13.2879\) witnesses. The older method proves
the target three-dimensional lower bound and all planar spectral inequalities
with 70 subdivisions and shrink factor \(0.999999987\), but its upper bound is
too loose to separate the dimensions:

    lower d=3: 1.7756086978
    upper d=2: 1.7756087065
    certified radii: 1 through 22

This is consistent with, but does not independently establish, the sharper
claim. A closer adaptation using 84 subdivisions and shrink
\(0.999999998\) gives a sufficiently small objective but its older local-form
bound fails at radius 5. That failure is inconclusive rather than a
counterexample: the corrected stronger local form proves the exact quadratic
inequality at radius 5 and every other required radius.

## Exact inequality audit

### Three-dimensional lower bound

The two frequencies are \((5,0)\) and \((5,1)\), hence squared radii 25 and
26. Exact cubic Hermite integration gives

\[
 E=1.0000000074039714\ldots,
\]

and upward rounding to \(10^{-24}\) gives

\[
 \bar E=1.0000000074039714\ldots,\qquad
 \bar E-E=2.7921879581\ldots\times10^{-25}>0.
\]

Scaling the profiles by \(B/\sqrt{\bar E}\) therefore respects the gradient
budget. The reciprocal-conductivity routine uses exact Bernstein convex-hull
bounds, exact dyadic restriction, the first eight geometric-series terms,
and the pointwise upper remainder
\(\rho^8/(1-\rho)\), with \(\rho\le1/64\). Its returned resistance is an
upper bound, so inversion is in the correct direction. The independently
replayed flux lower bound is

\[
 S_3\ge1.7756086978824743\ldots.
\]

I found no sign, normalization, factor-of-two, frequency, reflection, or
rounding error in this part.

### Planar dual upper bound

The step function is merely an explicit witness; no optimality property of
the floating-point generator is used. Exact integration gives

\[
 U=\frac{\int g^2+b}{(\int g)^2}
  =1.7756086977761694\ldots.
\]

For squared radius \(t=k^2\), the required form is

\[
 \int\left((w'')^2+2t(w')^2+(t^2-tg^2)w^2\right)\,dz.
\]

On a cell of length \(h\), setting
\(a=th^2\), \(c=t(t-g^2)h^4\), and
\(V=90+\min(c,0)\) is valid because
\(\|r''\|_2^2\ge\pi^4\|r\|_2^2>90\|r\|_2^2\).
Completing the square yields exactly the local form implemented by
lower_local_form. The only defect was the subsequent coordinate gluing.

After the common-slope congruence, every local exact rational entry is floored
at scale \(10^{34}\) and four units are subtracted from each diagonal.
This is a lower matrix because the entrywise rounding-error matrix is
dominated by \(4I\) via strict diagonal dominance. Each two-by-two Schur
step is again floored and loses two diagonal units, also a safe lower
rounding. All exact pivot and determinant assertions pass. Reflection at
the midpoint reverses the slope, cancels the mixed term, and leaves two
strictly positive diagonal terms.

The corrected program checks \(k=1,\ldots,22\). It also verifies
\(\max g^2<23^2\), so for every \(k\ge23\) the mass term is nonnegative and
no further spectral test is needed. This exhausts the planar integer
frequency lattice.

### Directed endpoint rounding

The exact rational values satisfy

\[
 U\le1.775608697777,\qquad
 S_3\ge1.775608697882.
\]

The displayed decimal enclosure therefore retains 105 units at scale
\(10^{-12}\). The exact gap retains 106.305 units. No floating-point value
participates in an assertion.

## Data provenance and input checks

Witness hashes:

    bee410f830abc2435e2e65e7566d01284e009077d8b496bbca5027185ae93078  explore/132879.json
    0a6f7fb9914d2da84c4abd799c2a84652fda744b65ff1b5cadd25485cc2a3427  explore/dim3-132879.json

Both files contain 121 strictly increasing integer nodes from 0 to
\(5\cdot10^{11}\), integer profile data, correctly sized rows, and clamped
endpoint data. The planar file has radius 5; the three-dimensional file has
vectors \((5,0)\) and \((5,1)\). These facts were checked separately because
independent_rebuild.py does not currently assert all of them.

The profiles were reportedly generated at 16:46:50 by the copied
onset/search.py algorithm generalized to \(B=13.2879\) and a
higher-precision filename. That exact generator invocation was not
preserved, and the checked-in search.py hardcodes \(13.29\) and names output
only to hundredths. This is a reproducibility defect in provenance, although
it does not affect the theorem once the integer JSON is treated as the
explicit witness.

## Required changes before publication

1. Apply the common-slope congruence in independent_rebuild.py before
   fixed-point rounding, and preserve a clean full replay transcript.
2. Add structural assertions for mesh endpoints and monotonicity, row lengths
   and clamping, integer types, positive radii, and positive saved scale.
3. Preserve or reconstruct a generator that exactly reproduces the two
   132879 witness files, while keeping the SHA-256 hashes above as the
   certificate identities.
4. Have the corrected verifier rerun once more from a clean checkout. The
   present review is internal; it is not external peer review.

No other mathematical defect or contradictory numerical result was found.

## Resolution after this review

The four required changes above are now implemented in
`dimension-132879/`. The corrected standalone verifier applies the common
slope congruence, makes all listed structural assertions, and has a preserved
clean exact transcript. The reconstructed generator invocation reproduces
both JSON witnesses byte for byte on Python 3.12.16, NumPy 2.3.5, and SciPy
1.17.0. The JSON witnesses remain authoritative because generator
reproducibility across floating-point platforms is not assumed.
