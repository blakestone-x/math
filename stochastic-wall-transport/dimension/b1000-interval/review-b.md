# Fresh adversarial review: B=1000 interval extension

Date: 12 December 2026. Internal adversarial review.

## Verdict

**Pass.** I found no blocking defect in the proposed closed-interval claim

\[
B\in[1999993/2000,2000007/2000]
\quad\Longrightarrow\quad
N_4(B)-N_3(B)>47/500000.
\]

I independently traced the monotonicity directions, the fixed-dual
applicability, the lower-endpoint physical scaling, endpoint inclusivity, the
exact rational chain, and the B-independence of the all-shell spectral cover.
I also reran the complete 1,845-call spectral replay, not only `--quick`.

This remains an internal computer-assisted result built on the public sharp
certificate's analytic local-form lemma and physical Fourier reduction.  It is
not external review or proof-assistant verification.

## 1. Dual endpoint and monotonicity

The saved planar step function `H` and multiplier `lambda` satisfy the
B-independent spectral statement

\[
\int H^2w^2\le \lambda E_t(w)
\]

for every clamped profile and every squared radius representable by two
squares.  For any normalized planar design `q`, this implies
`integral H^2 q <= lambda`.  Cauchy--Schwarz therefore gives, with
`b=B^2/2`,

\[
N_3(B)\le U(B):=
\frac{J+b\lambda}{I^2},\qquad
I=\int H,\quad J=\int H^2.
\]

The replay confirms `I>0`, `J>0`, and `lambda>0`.  Hence

\[
U'(B)=B\lambda/I^2>0
\]

on the entire positive interval.  The direction used in the proposal is
therefore correct:

\[
N_3(B)\le U(B)\le U(B_+).
\]

No optimizer support, continuity, or interpolation assumption enters this
step.  Although `H` was discovered from B=1000 data, once fixed its spectral
feasibility contains no budget parameter.

## 2. Primal lower endpoint and scaling

Let the half-slab cubic profiles in `dim4-1000.json` have total reflected
energy `Eraw`.  The endpoint replay computes

```
energy_units = sum over modal half-panels ceil(2*10^25*panel_energy)
ebar = energy_units/10^25 >= Eraw.
```

At `Bminus`, put `bminus=Bminus^2/2`.  The conductivity used in the reciprocal
calculation is

\[
F=1+(b_-/{\bar E})\sum_iw_i^2.
\]

Equivalently the physical sine/cosine pairs are scaled by
`Bminus/sqrt(ebar)`.  Their total gradient cost is

\[
(B_-^2/{\bar E})E_{raw}\le B_-^2.
\]

Thus the field is feasible at the lower endpoint.  Keeping this *same scaled
field* unchanged makes it feasible for every `B>=Bminus`; its flux remains the
certified number `L(Bminus)`.  Consequently

\[
N_4(B)\ge L(B_-)
\]

throughout the interval.  The argument does not rescale the trial separately
at interior budgets and does not require monotonicity of this particular
trial's flux.

The reciprocal-conductivity bound has the correct direction.  On every exact
subcell, if `m` is the mean of `F`, `v` its variance and `ell>0` a Bernstein
lower bound, then

\[
\operatorname{mean}(1/F)
\le 1/m+v/(\ell m^2).
\]

Summing gives an upper bound for resistance and inversion gives a lower bound
for flux.  Reflection and subcell Jacobians are both present.  Smooth
approximation of the clamped piecewise cubics preserves the supremum lower
bound, so actual attainment by the spline is unnecessary.

## 3. Closed endpoints

At `B=Bplus`, the fixed dual is feasible and its objective equals the computed
`U(Bplus)`.  At `B=Bminus`, the scaled physical trial obeys the non-strict
budget constraint exactly as above.  The strictness is supplied by the
interior rational thresholds, not by an open endpoint.  Hence both endpoints
are included.

The same reasoning covers every real `B` in the interval.  The computer only
needs rational arithmetic at the two rational endpoints; monotonicity is an
analytic statement for real `B`.

## 4. Exact rational chain

The independent endpoint reconstruction produced

```
U(Bplus) =
58258251406831118995517595942734844909235268987194023607988 /
214401178564933891465512923434616375103875498261190682875
```

and exact comparisons

```
135862713/500000 - U(Bplus)
= 694510445299146669944166691049764380115161095853809119 /
  857604714259735565862051693738465500415501993044762731500000
> 0,

3396569/12500 - 135862713/500000 = 47/500000,

L(Bminus) - 3396569/12500 > 0.
```

The last positive rational has 343,446 numerator digits and 343,454
denominator digits; the full `L(Bminus)` fingerprint reproduced as

```
sha256 89d91fc6c48117b25366c19ca5943c9dbe6801c1a56e8dd5f3fb54a4698fb793
```

Thus

\[
N_3(B)\le U(B_+)
<\frac{135862713}{500000}
<\frac{3396569}{12500}
<L(B_-)\le N_4(B),
\]

and subtracting the middle thresholds gives the claimed strict uniform gap.
The diagnostic endpoint gap `0.0000948732529...` is not used to decide any
inequality.

One presentation detail is mildly confusing but harmless: the transcript line
`strict rational chain` prints the larger/lower-bound threshold first and the
smaller/upper-bound threshold second.  The assertions and README display the
correct mathematical order.

## 5. All-shell transfer

The full replay checked the hashes of the three public inputs and reproduced

```
cutoff 176711340
exact local-form calls 1845
certified blocks 644
unresolved leaves 58
```

Every represented unresolved leaf was tested directly.  The form, multiplier,
cutoff and set of admissible planar radii are independent of `B`.  Only the
final affine objective term `b lambda` changes.  Therefore the public
all-shell feasibility transfers unchanged to the whole interval.

There is no hidden need to prove that the nine displayed radii remain active,
optimal, or even present in an optimizer at nearby budgets.  They are support
of a fixed dual certificate only.

## 6. Claim boundaries retained

- Passed: strict `N3(B)<N4(B)` and gap `>47/500000` on the stated closed
  interval.
- Not claimed: optimizer continuity, fixed optimizer support, uniqueness,
  minimum driver count, or maximality of the interval.
- Dependency boundary: this review replays and audits the exact certificate;
  it does not formally reprove the public local Hermite-remainder theorem in a
  proof assistant.

## Reproduction performed

From `run5/b1000-extension`:

```
sha256sum -c SHA256SUMS
python3 -B interval_certificate.py --quick
python3 -B interval_certificate.py
```

All commands exited zero.  The full run output is preserved in
`full-replay.txt`.

