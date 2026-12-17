# Independent audit: no residual caps

**2026-12-17.** Manuscript SHA-256
`f35b97e0c8f25874e5b3944b792ecb4dd978119bffa9848dfa13daf286ef4aa0`
and checker SHA-256
`675ea11fe2019e7e132595822f46bb2a149d9ca6a8c918e4ba0da66635b68dcc`.

**Verdict:** PASS, internal analytic and exact arithmetic review.
The result concentrates all exceptional material into one contact
component. It neither asserts separate connectedness of each label
nor identifies the optimal shape of that component.

## Geometric and variational reduction

I checked the relevant statements of the pinned [2673], [3388],
[3407], [3413] and [3421] directly.

* The assumed positive residual gives two-sided freedom for its
  square-root price. The trimmed width slack in [3413] restores
  ordinary areas without extra cost. The horizontal dilation
  identity includes every exceptional interface once, since
  the local ordinary pressures vanish and variations may be
  tapered in the pure collars. The area-derivative graph rank
  is the rank of a spanning-tree incidence matrix, treating
  ordinary labels as background. Since \(p_H\ge p_A>0\),
  discarding negative contributions gives the indicated maximum
  of 1 and \(2sI/P-1+s^2\): use the second bound only if both
  remaining exceptional pressures are positive.
* Removing all \(H\) by recoloring saves exactly \(L_{Hj}\).
  In an end block, one extra unit interface and one new ordinary
  label restore the two-ordinary baseline; in an interior block the
  two distinct colors are already present. Extending pure collars
  to meet the 166-area hypothesis is legal in the auxiliary problem,
  not a proposed reassembly with the original areas. The two
  surviving exceptional amounts remain in \([.0545,.302]\) all
  along the increase. The paired derivative estimates use the
  half-area chart with no missing factor of two; substituting
  \(x=.075\) in the stated upper bound gives less than .02725.
  The two tangent floors .09 and .18 give sine floors .57 and
  .64. Division by \(y\) gives more than \(5/8\) in each of
  those two ranges. The independent derivative bound, diagonal
  continuation and \((5/8)\sqrt{.109}/K>.131\) also check.
* A highest chamber with no positive-curvature side would admit
  at most one neighboring color: two tied positive pressures
  alone would violate (4). A full straight crossing between
  long walls contradicts (5); the ordinary collar excludes
  the transverse alternative. Three such highest chambers would
  yield a nonzero potential vector under the two first-order
  area constraints. Exact corrections via interior bumps leave
  the first velocities unchanged. The signs of all terms in (6)
  agree with [3421] and the positive-curvature edge gives strict
  negativity, including when the residual label itself is highest.
* The single-sector property excludes pinched cycles. Nonnegative
  turns and one strictly positive edge force the listed disk
  cases and \(w_i<4\). A proper wall interval has two tips,
  and can then contain at most one occupied corner. At two
  collars no corner is available. The perimeter floors in (8)
  round down after the indicated reflections. Each highest
  chamber has an exceptional neighbor by contact connectedness.
  In the summed bound (9) the pressure-weighted lengths for each
  neighbor are bounded **after** summation, so the same \(R\)
  really occurs only once. Negative pressures only improve the
  upper bound.

## Certificate

I replayed the exact BigInt arithmetic with the pinned source.
The scale conversions and cross products are exact except for
the identified directed rounding or bisection. The closed panels
cover the interval through \(1/\sqrt2\); the .57 switch is
covered on the sharper side. Using the left endpoint for \(D,d\)
and the right endpoint for \(s,1-X_0\) relaxes all bounds. On the
nonnegative clipped box one may first increase to maximal total
sum and then optimize the convex sum of squares at the two
endpoints. Enumerating both orders therefore covers the full box,
including the zero-padding row. My replay gave:

| Collars | Highest | Ordered checks | Minimum floor in units of \(10^{-12}\) | Witness panel and rows |
|---|---|---:|---:|---|
| 1 | split | 45,312 | 151410433221 | 378, W1, C0 |
| 1 | full | 45,312 | 178262977120 | 410, W1, C0 |
| 2 | split | 25,488 | 22647221854 | 451, W1, W1 |
| 2 | full | 25,488 | 7537913128 | 513, W1, W1 |

An additional separately written floating-point diagnostic on
panels of width \(1/2000\), explicitly evaluating both segment
endpoints, had smallest margin above .00771. This diagnostic is
not needed in the proof; the rigorous checks are the rational
inequalities and 141,600 exact panel tests.

No formal verification or external peer review is implied.
