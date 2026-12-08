# Five distances on a nonsymmetric four-anchor line: 214 explicit parameter fibers

**Theorem (computer-assisted).** Let a planar set with at least 17 points have at most eight distinct distances and contain four collinear anchors of exactly five inter-anchor distances. Use the gap parametrizations \(A=(1,1,t)\) or \(B=(1,t,1+t)\) of the [degree-two theorem](asymmetric-five-color-degree2.md). Then \((A,t)\) or \((B,t)\) belongs to the [explicit 214-fiber index](asymmetric-five-color-214-index.json). The index contains 22 rational and 192 quadratic fibers. Every entry is a necessary parameter, not a verified realizable configuration.

More specifically, either an off-line AP radius triple uses only known line colors and has positive height, or there is a nonlifting dependence between two parallel projected AP sum rows. All branches where the actual AP sum dependencies lift are excluded unless an old-only triple exists. Nonlifting minimal circuits of length at least three are also excluded. Off-line pair distances are not used in this reduction.

## Constant AP triples and their preserving branches

As before, at least 13 points off the anchor line require seven distinct ordered triples of squared radii to its AP of step \(d_{\rm AP}\). Write the original AP row as \(S=r_{\rm left}-2r_{\rm mid}+r_{\rm right}-2d_{\rm AP}^2=0\), and use the same remaining linear-in-parameter row \(D\) for each complete four-radius pattern as in the [previous proofs](asymmetric-five-color-degree3.md).

If an actual \(S\) row has zero unknown-color part, its three radii are all old: the coefficients \(1,-2,1\) permit zero unknown contribution only if an unknown appears in all three slots, which is geometrically impossible. In that case its sum identity either yields a nonzero polynomial of degree at most two, or is identically zero. The latter has zero height by the exact earlier AP triple check. The old-only limits in the present replay isolate every root of the nonzero polynomial and require positive height at that root.

Assume now that no actual AP triple is old-only and that all dependencies among the variable parts of realized \(S\) rows lift to dependencies of their full affine polynomial rows. Then the symbolic rank-one bound of three AP triples per proportional affine class still applies at the actual ratio, so from seven distinct triples the constant rank is 2 or 3. All actual sum rows are symbolically compatible within the chosen basis space.

- **Constant rank 3.** Use the exact rank-three enumeration in the cubic proof, giving a palette over a fixed constant denominator. Factor every nonzero remaining profile residual of degree at most three. Aggregate support for each real linear/quadratic root together with identity profiles. Each AP triple contributes just once to the count. An actual palette with seven identity profiles would contradict the generic checker. For every remaining low-degree root with enough support, test exact strict order of the palette (and positive height if still needed). There are 40 supported origin/root instances, all in the first A chamber; every one fails strict order.
- **Constant rank 2.** Use the exact rank-two pencil enumeration with at least seven symbolically compatible AP triples. With \(A_i(T)z+B_i(T)=0\) denoting the remaining profile relation, the no-pin case uses the common roots of \(A_i,B_i\) for each profile. Otherwise select a profile with \(A_i(t)\ne0\) and use the residual \(A_iB_j-A_jB_i\) for every other profile; its low-degree factors are counted together with all identity residuals. The no-pin branch includes roots of a nonzero \(A_i\) at rational \(t\), not just identically zero \(A_i\). An all-identity completion contradicts the generic replay. Across 248 rank-two spaces and 820 bases, there is no low-degree root having seven AP triples in either case.

## Nonlifting projected AP sum circuits

If a dependency fails to lift, choose a basis of the actual projected sum rows. For every nonbasis row, its expression in the basis supplies a relation; delete the basis terms having zero coefficient in that expression. These fundamental minimal circuits span the entire projected relation space. At least one fails to lift, because otherwise every relation would lift. Its length is at most four in three unknown palette variables. All participating profiles lie in the same actual ordered palette, not separate chambers.

Group the nonzero projected rows by primitive direction, normalizing each full row to have twice that primitive variable vector; this uses an integral multiplier since the original variable gcd is 1 or 2. A length-two circuit uses two different affine rows in the same projected direction. A longer circuit uses \(r\) independent directions and one dependent direction whose coefficient on each of the basis directions is nonzero. Exact integer cofactors compute the dependency and the solver checks it in all three variable columns. For each such projected circuit choose a full row from each participating group. The nonzero lifted polynomial is of degree at most two. Isolate its positive real roots in the same chamber. At each one solve the independent sum equations with at most two free palette coordinates and impose strict palette order. The exact Fourier–Motzkin procedure of the [symmetric circuit projection](https://github.com/blakestone-x/math/blob/1f30f1dda3d18e2f0de26bf0f476cb4a2d051fd9/Erdos-132-grid/symmetric-nonlifting-final-25.md) applies to the strict inequalities: lower bounds must all be below upper bounds, and if one side has no bounds it adds no conditions.

For a length-four circuit, its three independent sum rows determine the entire palette. Each of the four witnessed sum rows must have a matching complete radius profile with positive height. Require also at least seven distinct positive-height AP triples across all eligible complete profiles. No origin survives.

For a length-three circuit, the two independent sum rows leave one free palette parameter \(z\). For each witnessed sum row there are finitely many possible AP triples and corresponding complete radius patterns. At the fixed ratio each added difference row is automatic, inconsistent, or pins \(z\). If some witnessed sum row has no automatic completion, enumerate its pinning options. Otherwise count all distinct AP triples for which a complete profile's sum and difference are both automatic. If there are seven, this safely retains the ratio as an overcount. If fewer than seven, any hypothetical completion has a nonautomatic sum or difference equation that pins \(z\); enumerate those pinning options over all complete profiles. In each pinned palette recheck strict order, at least one matching complete profile in each witnessed direction, and seven distinct AP profiles with positive height. No origin survives. The height numerator used here is
\[
 4D\,d_{\rm AP}^2R-\big(R-V+D d_{\rm AP}^2\big)^2=4D^2 d_{\rm AP}^2y^2
\]
for palette denominator \(D\) and first two AP radius numerators \(R,V\). This is exact regardless of the sign of \(D\).

The length-two branch only requires exact order. Its remaining roots, united with the viable old-only ratios, produce the index. This is an intentional overcount, not a graph feasibility claim.

## Replay data

| Chamber | Old-only ratios | Parallel-sum ratios | Distinct union | Rational in union |
|---|---:|---:|---:|---:|
| A: \(0<t<1\) | 7 | 49 | 50 | 5 |
| A: \(1<t<2\) | 6 | 43 | 44 | 2 |
| A: \(t>2\) | 2 | 60 | 60 | 5 |
| B: \(0<t<1\) | 5 | 30 | 32 | 6 |
| B: \(t>1\) | 2 | 27 | 28 | 4 |

The native checker uses exact rational and quadratic substitution. For a primitive quadratic \(aT^2+bT+c\) with \(a>0\), reduce any tested polynomial by positive-scaling remainder steps and compare \(X+Y\sqrt{b^2-4ac}\) using exact signs and squared magnitudes. Integer pseudoremainders use signed 128-bit arithmetic and the final squares use exact 256-bit limb products. For example, in a two-sum pencil the normalized old right-side coefficients are at most 144, the \(2\times2\) projected determinant at most 8, palette numerator coefficients at most 576 and free coefficients at most 16. Substitution from a pin gives numerator coefficients below 370,000, and the height coefficients are below \(3\cdot10^{12}\). Pure-sum degree-two guard coefficients in this case are at most 3456, so the at-most-five pseudoreduction steps and the subsequent exact sign operations fit these integer widths.

```sh
set -o pipefail
node verify_asymmetric_five_color_low_rank2.js | python verify_asymmetric_five_color_low_rank2.py
g++ -std=c++17 -O3 verify_asymmetric_five_color_low_rank3.cpp -o /tmp/e132-ap-low3
/tmp/e132-ap-low3
g++ -std=c++17 -O3 verify_asymmetric_five_color_nonlifting.cpp -o /tmp/e132-ap-nonlift
/tmp/e132-ap-nonlift | python verify_asymmetric_five_color_214_index.py
```
