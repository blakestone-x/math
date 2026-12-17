# Independent audit: three-way interactions in rectangle partitions

**December 17, 2026. Internal analytic and exact-arithmetic review: PASS.**

Reviewed SHA-256:
* theorem `420fc05d600e92c2ce2a6d4b676bffcb2cb3d056989bef8f0645db35a9c59e3f`
* guard `a17d215a83ffcbd43295366064e8edf7339589c7b2f8a22df34b929e5f5fd29a`

I checked the stated inequalities and hypotheses against the pinned
[3352], [3359], [3388] and [3392] manuscripts, replayed the exact
guard in Node, and independently recomputed the numerical gates by
rational arithmetic. This is not external peer review or formal
verification. It verifies a strict comparison and concentration
bounds, not a classification of three-label minimizers.

## Geometry and whole-interval arithmetic

The area beyond the vertical column is \(t^2F(A)\) for each end
cell and \(d^2F(B)/2\) for the middle one. The arcs only meet the
column at the joints; the parabola amplitude is positive and smaller
than \(t\). The displacement integral is \(2wh/3=e\), so the areas
at the initial scale are exact, and horizontal stretch multiplies
them by \(z\). For each parabola the squared slope integrates to
\(16h^2/(3w)\), yielding the stated total upper length after
the half-factor and doubling. For an outer circular piece of radius
\(R\), horizontal tangent-square integrates to
\(R(u-\sin u\cos u)/2\) from zero to angle \(u\). This checks
both \(D\) and \(X\) in the stretched-cost bound.

The supplied guard returned
`PASS: exact stack, interval comparison, concentration and cutoffs.`
It uses nonnegative interval arithmetic with checked subtraction,
integer square roots, and alternating series with valid last-term
signs. The factor \(z^2-1\) vanishes exactly at the lower endpoint,
so the zero case also respects the guard. For a separate check
I used rational fractions, the identity
\(\pi=4(\arctan(1/2)+\arctan(1/3))\) from tangent addition, 100
and 101 terms for the arctangents, 24 and 25 terms for each sine
and cosine, and integer square roots at scale \(10^{45}\).
The following are conservative bounds from that check:

| Quantity | Bound |
|---|---:|
| largest stack half-width, even with stretch \(7/5\) | \(<.289074\) |
| \(3P-U-.000020\) at \(.109\) | \(>3.9438\cdot10^{-7}\) |
| \(3P-U-.000020\) at \(.151\) | \(>.011856\) |
| \(5Y/2-U-2P\) at \(.151\) | \(>.0045777\) |
| \(23P+\eta-8U\) at \(.128,.142\) | \(>.003821,\ >.004474\) |
| sufficient ordinary cutoff at \(m=3,v=.151\) | \(<1.188162\) |

These checks control intervals rather than discrete samples:
\(3P-U\) and \(23P+\eta-8U\) are concave, and the other
branch has negative derivative
\(5v_0-D-zX-P/z\). For assembly, half of each inserted area is
taken from each adjacent strip by reflection symmetry. The cap
half-width is below .25 and depth below .44; opposite walls on
one cut fit. Distinct cuts cannot interfere at ordinary widths at
least one. The price inequality in (8) has slack
\((2q-s)(P-\theta)\ge0\), including \(q=1,s=2\).

## Pair envelope and fractional pricing

For both masses at most \(v\), the square-root balancing path
stays in this box. The independent branch is constant along it,
since \(v<K^{-2}\). The paired derivative along the path is
\(2(\sqrt a\,p_a-\sqrt b\,p_b)<0\) off the diagonal by
[3392, §3, (2)]. The local continuing-envelope statement in
[3388, §2] permits integration across ties. On the diagonal the
phase formula in [3392] gives the indicated minimum of \(K\)
and \(\sqrt u+C/(2\sqrt u)\), nonincreasing on this range.
This proves (9) even when not all chart solutions exist. Summing
the per-share bounds uses only nonnegative terms and
\(\sqrt x\ge x\) for shares in \([0,1]\). The isolated-pair
claim invokes [3392]'s ordinary cutoff below one, not the earlier
large-area cutoff.

For recolorings the affected coordinate can reach \(2v\), but
\(2v\le.302<K^{-2}\). The independent branch therefore has both
derivatives above \(1/2\). On the active paired branch the
half-mass arguments cancel the factor 2 in \(2H-1\).
The derivative in the larger mass is
\(\sin(\pi/6+\delta)/y_{\rm chart}\ge1/2\), and the smaller-mass
derivative is at least that large by [3388, (2)]. The diagonal and
active ties obey the same one-sided estimate by continuation.
Thus a merge into a positive remaining exceptional coordinate
gains at least \(vx/2\) in price, using the full envelope, not a
misapplication of (9) above \(v\).

## Cuts, recoloring and concentration

The strip perimeter alternative in [3392, §4] applies after zero
extension at the two short ends. The sum is precisely \(2L+2\)
because the two full end traces contribute one each. The strict
upper bound (1) forces positive measure of pure levels for each
ordinary under (2), including equality at the cutoff. BV slicing
and exclusion of charged sections give a simultaneous finite
selection. For any allowed family the cut sequence sees all \(r\)
colors, so it contains at least \(r-1\) changes even with repeats.

Merging ordinary labels preserves the designated cut colors and
cannot increase cost. The matching collars add no seam, and their
width 167 exceeds [3388]'s 166 and [3352]'s requirement for two
ordinary labels. In a one-color or end block a second ordinary
strip at a collared side adds exactly one unit of cost and one
baseline unit. For the coarser estimate, one ordinary color
contributes 2 in the perimeter sum and two contribute 4; after
the end-trace subtraction these give the respective baselines
zero and one. No saturation hypothesis of [3359] is used.

For the designated-label estimate **before** adding a second
ordinary strip, two different collars keep that label off both
ends. With just one ordinary color, reflect across the opposite
end: the seam is free by matching traces, the two outer collars
remain pure, and \(2vx\le .302<2/\pi\). This gives the respective
perimeter coefficients \(\sqrt{2\pi}\) and \(\sqrt\pi\).
The sum of the shared lengths saved by all possible recolorings
is the full designated perimeter. There are at most \(k=3,4\)
choices as stated, and exactly \(k\) with two other exceptional
shares positive. In that case two gains of \(vx/2\) must also
be averaged. The independent arithmetic check gives lower bounds

| \(k\) | \(H_k/(kK)\) | \((H_k+\sqrt{.109\cdot .432})/(kK)\) |
|---|---:|---:|
| 3 | \(>.37694\) | \(>.42308\) |
| 4 | \(>.39980\) | \(>.43441\) |

Finally \(\eta/\theta>.799\) and the root-sum extreme for all
shares at most .9 is attained at \((.9,.1)\), so only labels with
over .9 in a crowded block can fall below the price \(\theta\).
Equations (8) and (11) then give (12). With three labels the
designated-color switch between the selected block and all other
blocks leaves the first two grouped contributions at least one.
Solving \(\lambda\sqrt x+\sqrt{1-x}<1\) gives
\(x>(2\lambda/(1+\lambda^2))^2\), strictly above .432351 for
\(\lambda=3/8\), then strictly above .509857 for \(\lambda=.420\).
Only the selected block needs the stronger coefficient. This
proves the common strict majorities and uniqueness of their block,
not their mutual adjacency or nonsplitting.
