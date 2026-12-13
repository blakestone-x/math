# When does an extra dimension increase stochastic heat transport?

[Seven-page paper](Dimension.pdf) · [LaTeX source](Dimension.tex) · [Prior work](prior-art.md) · [Research note](../../notes/Dimension-2026-12-12.md)

**Proposed computer-assisted theorem, 12 December 2026.** With fixed horizontal periods $2\pi$, adding a horizontal direction can make new wavelengths available. For a height-one slab and a fixed total gradient cost $B^2$, write $N_d$ for maximum vertical heat flux in total dimension $d$. The [underlying model](../paper/Heat-Transport.pdf) optimizes the covariance of prescribed stirring.

- For $0<B\le 1/20$ the hierarchy is $N_2=N_3<N_4<N_5=N_6=\dots$. The active squared frequencies are 25 in dimensions 2 and 3, 22 in dimension 4 and 23 thereafter.
- The equality $N_2=N_3$ holds at least through $\sqrt{10}$. At $B=13.2879$ a [standalone exact certificate](onset-132879/README.md) proves $N_2<N_3$. Hence the infimum of budgets with a strict gap is in $[\sqrt{10},13.2879)$. Its exact location and the behavior at every higher budget are open.
- At $B=14,8,4$ respectively [single-frequency examples](gaps/README.md) show a gain from dimension 2 to 3, 3 to 4 and 4 to 5. Once there are four horizontal coordinates, the four-square theorem leaves no more squared lengths to add.
- The larger examples below sharpen the [previous common bounds](../../transport-extensions/finite/README.md). At $B=1000$, a [standalone exact certificate](b1000-gap/README.md) now proves $N_3<N_4$; the older common dual bound alone did not resolve this comparison.

## Sharper first strict endpoint

[Standalone certificate](onset-132879/README.md) · [Fresh adversarial audit](onset-132879/132879-adversarial-audit.md) · [Second objection review](onset-132879/132879-objection-review.md)

The exact bounds
$N_2(13.2879)\le1.775608697777<1.775608697882\le N_3(13.2879)$
improve the earlier strict witness at 13.29. The first private verifier had a
cell-coordinate gluing defect. The published verifier applies the required
common-slope congruence, includes structural input assertions and passes two
independent corrected replays. This narrows only the certified bracket; it
does not locate the transition.

## When the gain disappears

[Three-page supplement](equality/Return.pdf) · [Proof and independent checks](equality/README.md)

Four dimensions beat three at budgets 8 and 16. Every dimension has the same optimum throughout $11.9999\le B\le12.0001$. The [supplement](equality/Return.tex) certifies an interval of exact equality by bounding the error in the optimal temperature gradient. The strict-advantage set is disconnected.

## Reproduction

Use Python 3.10 or later with assertions enabled. All proof checks use only the standard library. Run these commands from this directory. The two checks in each subdirectory use its own data. The SHA file covers the manuscript, all proof inputs, scripts and expected logs.


```sh
set -e
sha256sum -c SHA256SUMS
python3 check_small.py
python3 trig.py
python3 check_onset.py
(cd onset && python3 check.py && python3 independent.py)
(cd gaps && python3 gaps.py && python3 gap_crosscheck.py)
(cd b1000-gap && sha256sum -c SHA256SUMS && python3 -B certify.py && python3 -B audits/independent_planar.py && python3 -B audits/independent_primal.py && python3 -B audits/adversarial_reconstruction.py)
python3 verify.py
python3 bernstein.py
python3 dual_cells.py
python3 strip_check.py
```


| Claim | First transcript | Additional check |
|---|---|---|
| Clamped spectrum | [Sine constraints](small.txt) | [Differential equation](trig.txt) |
| Exclusion and continuation | [Two rational inequalities](onset.txt) | Theorem 2 of the paper includes the analytic reductions |
| Strict at 13.29 | [Primary](onset/checked.txt) | [Different trial and scalar pivots](onset/results.txt) |
| Three adjacent gains | [Primary](gaps/verified.txt) | [Separate verifier](gaps/gap_crosscheck.md) and [output](gaps/gap_crosscheck.txt) |
| Strict $N_3(1000)<N_4(1000)$ | [Exact comparison](b1000-gap/certificate.txt) | [Three independent replays](b1000-gap/audits/transcript.txt) |
| Large-budget lower bounds | [Primary](verified.txt) | [Bernstein check](bernstein.md) and [output](bernstein.txt) |
| Large-budget upper bounds | [Primary](verified.txt) | [Step functions](dual_cells.md) and [outputs](dual_cells.txt), [scalar elimination](strip_check.md) and [outputs](strip_check.txt) |

The optional probe.py scans the single-frequency branch with floating Jacobi polynomials and quadrature. Its eigenvalue ordering can suggest where to look. All mathematical claims below use the inequalities and exact arithmetic in the proof. The work has undergone internal review only.

## Finite-budget enclosures by Hermite elements

Let d include the vertical direction. With periods \(2\pi\), the unrestricted supremum \(S_d(b)\), \(b=B^2/2\), satisfies

| d | B | certified lower | certified upper |
|---:|---:|---:|---:|
|2|100|11.050186|11.050275|
|3|100|11.056287|11.056965|
|≥4|100|11.056369|11.056965|
|2|1000|271.652915|271.663534|
|3|1000|271.720966|271.758971|
|≥4|1000|271.726982|271.758971|

In particular the optimum in three dimensions is strictly larger than in two dimensions at both budgets. The separate $B=1000$ certificate improves the three-dimensional upper bound to $271.7267244291325\ldots$, below the four-dimensional lower bound $271.7269824199117\ldots$.

Run `python verify.py` here with assertions enabled. This reads the eight JSON witnesses and uses standard-library integer and rational arithmetic. Output in verified.txt gives the endpoints in millionths, then the cutoff, number of form tests including subdivision attempts, and unresolved failures. Floating arithmetic in the failure diagnostic never decides an inequality. The correctness of the argument and implementation still requires human review.

## Lower bound

Each JSON lists half-domain knots in units of \(1/Z=10^{-12}\), frequency data, a scale, and rows of alternating values and physical derivatives in units of \(1/Y=10^{-20}\). The unprefixed files specify integer radii for d=2. The dim3 and dim4 files specify lattice vectors, padded by zeros in higher dimensions. The files prefixed all specify auxiliary squared radii in millionths solely to generate a dual function. They need not be realizable lattice vectors and give no primal claim. In every case k in the energy loop is \(10^6\) times a squared radius. Interpolate by cubic Hermite polynomials and reflect evenly. The rows give clamped \(H^2\) functions \(w_i\), which suffice by smooth approximation and renormalization. Set
\[
 E=\sum_i\int(k_i^2w_i^2+2(w_i')^2+k_i^{-2}(w_i'')^2).
\]
The checker rounds each modal panel energy up at precision \(1/P=10^{-25}\), summing to \(\bar E\) including reflection. The three matrices are 420 times the Gram matrices of the standard unit Hermite basis and its first and second derivatives. On length \(d/Z\), multiply derivative coordinates by \(d/Z\) before applying them. The phase pairs with vertical profiles \(B w_i/\sqrt{\bar E}\) give resistance \(\int 1/f\) for \(f=1+b\sum_i w_i^2/\bar E\).

Subdivide each panel into N equal cells. For B=100 and 1000 respectively use N=16 and 12 in d=2, N=10 for both lattice-vector families and N=10 and 9 for the all-dimension dual. On each unit-rescaled cell, q in the code is the power coefficient vector of \(f\) multiplied by base, a positive common denominator. The cubic coefficients before squaring come from substituting \((j+x)/N\) on panel coordinate and multiplying the profile by \(ZY N^3\). For a polynomial \(q\), use its mean \(m\), variance \(v\) and minimum Bernstein coefficient \(\ell>0\) in degree six. The Bernstein basis gives \(q\ge\ell\). The identity
\[
 1/q=1/m-(q-m)/m^2+(q-m)^2/(qm^2)
\]
gives mean reciprocal at most \(1/m+v/(\ell m^2)\). Multiply by base and reflected cell length, round up to units of \(1/P\), sum and invert.

## Upper bound

Take symmetric piecewise constant \(g\) obtained by flooring scale times shrink divided by \(10^6\) and the mean of \(f\), then dividing by \(G=10^8\). Shrink equals 999994 or 999978 respectively for d=2 and 999965 or 999930 for the all-dimension dual. For any such g, the vertical Dirichlet trial with derivative proportional to g gives
\[
 S(b)\le (\int g^2+b)/(\int g)^2
\]
provided \(\int g^2 w^2\le E_k(w)\) for every radius and clamped profile. For d=2 the squared radius t ranges over positive integer squares. For all dimensions it suffices to cover every positive integer t. Above \(\max g^2\) the inequality holds immediately. Enumerate contiguous blocks of candidate indices through the cutoff. For a singleton test use \(\gamma=1\). To certify an entire block with extreme squared radii a and c use \(\gamma=4ac/(a+c)^2\) and prove nonnegativity at both endpoints of
\[
 \int [(w'')^2+2t(w')^2+(\gamma t^2-tg^2)w^2].
\]
Indeed, the difference between the desired quadratic and linear interpolation of the reduced quadratic equals
\[
 t^2-\gamma((a+c)t-ac)=\left(t-\frac{2ac}{a+c}\right)^2.
\]
If either endpoint test fails, bisect the candidate list. Blocks of three or fewer indices are tested individually. Only an unsuccessful individual test prevents certification.

On a cell of length \(L=d/(ZN)\) rescale to unit length. After removing \(L^{-3}\), lower the derivative and mass coefficients to \(2A,C\), where
\[
 A=\min(1,tL^2),\qquad C=\min(1,(\gamma t^2-tg^2)L^4)
\]
are rounded down at precision \(10^{-24}\). Write \(w=p+r\) with p the cubic endpoint interpolant. Then \(\int p''r''=0\) and \(\|r''\|^2\ge\pi^4\|r\|^2\) by the Dirichlet and mean-zero Poincaré inequalities. After one integration by parts the cross term is \(2\langle Cp-2Ap'',r\rangle\). Completing the square with \(D=81+\min(C,0)>0\) and using \((x+y)^2\le2x^2+2y^2\) gives the lower form
\[
 (1-8A^2/D)\|p''\|^2+2A\|p'\|^2+(C-2C^2/D)\|p\|^2.
\]
Restore the length factor. In code each of these three coefficients is multiplied by \(10^{24}P/d^3\) and floored, valid because each Gram matrix is positive semidefinite. The omitted multiplier is common and positive. Shared nodal coordinates are value and physical derivative divided by \(ZN\), so derivative columns and rows get a factor d.

Start with clamped left data and eliminate successive two-coordinate nodes by Schur complement. Every eliminated pivot block must be positive definite. Floor each independent entry of the outgoing symmetric matrix, subtracting one extra unit from each diagonal. The resulting matrix is a lower bound in quadratic form order by diagonal dominance of the error. If the outgoing matrix is positive semidefinite and all remaining original mass coefficients are nonnegative, one can stop. Otherwise at the midpoint it suffices that both diagonal entries are nonnegative. Adding the reflected half cancels the mixed term because the derivative reverses sign. This proves the inequality for arbitrary clamped profiles without a symmetry assumption.

## When the gain disappears

[Three-page supplement](equality/Return.pdf) · [Proof and independent checks](equality/README.md)

Four dimensions beat three at budgets 8 and 16. Every dimension has the same optimum throughout $11.9999\le B\le12.0001$. The [supplement](equality/Return.tex) certifies an interval of exact equality by bounding the error in the optimal temperature gradient. The strict-advantage set is disconnected.

## Reproduction and cross-check

The optional `audit.py` recomputes all three reference matrices exactly from the Hermite polynomials. In d=2 it evaluates energies via the squared second-order operator and 64-point Gauss integration of the spline resistance. It also tests the unmodified full-domain cubic matrices via banded Cholesky at up to 1500 integer radii per budget, sharing g with the verifier. These floating checks are diagnostics. See audit.txt.

For optional searches run `OPENBLAS_NUM_THREADS=1 python fit.py`, then likewise warm.py and lattice.py in a disposable copy with NumPy and SciPy. These commands overwrite witnesses. The first script fits integer modes at B=100. The second jointly adjusts profiles and continuous log radii before fixing frequencies and optimizing profiles again. It produces the integer design for B=1000 and auxiliary dual profiles for both budgets. The third script fixes the lowest vector and rounds other frequencies to lengths of explicit two-component vectors before refitting. Numerical libraries can change these searches. The proof uses only the saved witnesses.
