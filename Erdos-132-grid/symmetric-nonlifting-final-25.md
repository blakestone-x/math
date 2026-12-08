# An explicit 25-ratio reduction for symmetric anchors outside the affine index

**Theorem (computer-assisted).** Suppose a planar set with at least 17 points and at most eight distinct distances has no five collinear points and contains four collinear anchors with successive gaps \(a,b,a\). If \(t=b/a\) is outside the [explicit affine index \(E\)](symmetric-affine-exception-index.json), then \(t\) is one of the [25 explicit ratios in the circuit index](symmetric-nonlifting-final-25-index.json). They are all greater than 1: six rational and nineteen quadratic. They are necessary candidates, not realizable configurations. This paper does not test their off-line pair geometry.

The rational ratios in the 25 are \(7/3,7/2,11/3,7,9,11\). As a uniform corollary, every rational symmetric gap ratio in an at-least-17-point eight-distance set has reduced numerator and denominator at most 14, and every quadratic ratio has primitive minimal-polynomial coefficients of absolute value at most 16. For the corollary, outside-\(E\) cases without a five-point line use the displayed index; inside \(E\) use its exact linear/quadratic coefficient maxima 14 and 16. For a set with a five-point line, the [five-collinear theorem](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md) gives \(t^2\) as a quotient of integers at most 16; the rational case then has reduced numerator and denominator at most 4.

## A minimal projected circuit

By the [rank-loss theorem](symmetric-four-sum-rank-loss.md), the full adjusted sum rows have larger rank than their projections to the four unknown squared colors. Choose a basis of the projected rows. For each nonbasis row, express its projection as a linear combination of this basis. Discard basis members of coefficient zero in that expression. The remaining basis members together with the nonbasis row form a minimal projected dependency: they have a one-dimensional relation space, and its relation has no zero coefficient. These fundamental relations span the full projected relation space by eliminating the nonbasis-row coefficients. At least one relation must lift to a nonzero full row, or every projected dependency would lift and the two ranks would agree.

Such a circuit has \(r+1\) rows of projected rank \(r\le4\). Length one or two would give an individual or pair affine inconsistency in the [construction of \(E\)](symmetric-affine-projection-degree24.md): the one or two actual profiles contain those same generically inconsistent sum equations. Their simultaneous validity at the actual ratio then puts that ratio in \(E\). Thus only lengths three, four and five need be considered. The circuit is taken from a single actual palette, not assembled from separately possible color orders. Adding further actual profiles cannot change the fact that the witnessed relation fails to lift.

## Exact ordered palette projection

Fix one of the 70 interleavings of the four known squared colors with the four unknown ones on either side of 1. Use all eligible right-half radius profiles and their adjusted sum directions as in the [four-sum checker](symmetric-cubic-four-sum-fibers.md). The excluded profiles using too few unknown colors are already covered by \(E\). Proportional full adjusted rows express the same sum relation and may be grouped, while preserving every eligible profile that supplied the direction. Group these full directions a second time by their projected direction. Each search circuit uses different projected groups. A raw projected adjusted row has even entries of absolute value at most four, so divide by its signed gcd (2 or 4) and multiply the normalized full row by 4. Its variable part is now four times a fixed primitive vector, with integral old-color entries.

Enumerate \(r\) independent primitive projected directions and a later direction depending on all of them with no coefficient zero. This is just the increasing-index enumeration of all circuits of size \(r+1\). Pivot minors and cofactors compute the exact dependence and the program checks it in all four variable columns. Choose one full direction from each participating projected group, all in this same palette order. The prior pair ordering obstruction is safe to use: if two rows have a common strictly positive gap vector, every nonzero row combination evaluated on their gap columns must have both signs. A circuit's lifted old-color combination is a polynomial of degree at most two. Keep only its exact positive real roots outside \(E\) and the certified excluded intervals. Rational roots are reduced fractions; quadratic roots are encoded by their primitive polynomial and the sign of the quadratic formula. The saved affine index replay verifies the special degree-one and degree-two exclusions, including any positive conjugate on either tested side.

At each root, solve the independent sum equations for \(r\) palette colors with the remaining \(4-r\) free. These equations have constant variable coefficients, so Cramer's rule uses constant determinant and degree-two old-color values. Express positivity and strict order by eight consecutive gap inequalities, including the first color above zero. Eliminate each free variable from these strict linear inequalities: carry forward rows with coefficient zero and combine every positive coefficient row with every negative coefficient row to cancel the variable using positive weights. If there is only one bound direction, it imposes no additional inequality on the others. This is exact even with strict inequalities: for a single variable all lower bounds must be strictly below all upper bounds, and with finitely many there is an admissible intermediate value. At the end evaluate each polynomial inequality exactly at the selected algebraic root.

## Additional radius checks on lengths four and five

For a length-five circuit the four independent sum rows already determine the palette. Recheck both radius equations for every candidate tuple. Every witnessed sum direction must have at least one compatible radius tuple, and there must be capacity for 13 off-line points. Noncentral profiles have at most four points each; central profiles have at most two each and at most four altogether. These are only upper bounds, so retaining some impossible profiles would be harmless. No length-five circuit with this necessary capacity exists outside \(E\).

For a length-four circuit the palette has one free variable \(z\). In each of the four witnessed directions, the possible tuples give equations \(A_i(t)z+B_i(t)=0\). A tuple is automatic if both coefficients vanish; an equation with \(A_i(t)=0\), \(B_i(t)\ne0\) cannot hold. If a group has no automatic tuple, pick such a group, and try the finitely many \(z=-B_i(t)/A_i(t)\) it permits. The program allows the case where all groups are automatic without any further restriction; it has no survivors either. For a pinned \(z\), match the other groups by the equality \(A_iB_j-A_jB_i=0\) or a genuinely automatic profile, and recheck all eight order gaps. Test the two radius identities and positive height for all possible radius tuples at the pinned palette. If the numerator of the first squared radius is \(R\), the second is \(V\), and the common denominator is \(D\), positive height is equivalent to \(4DR-(R-V+D)^2>0\). Demand the same 13-slot upper capacity. No length-four circuit survives.

For signs at \(\alpha=(-b+\epsilon\sqrt{b^2-4ac})/(2a)\), reduce the polynomial modulo \(aT^2+bT+c\) by pseudoremainders, multiplying by the positive \(a\) as needed. Then compare the signs and magnitudes of the two terms in a real expression \(X+Y\sqrt{b^2-4ac}\). The final height comparisons use exact 256-bit limb products for the squares. To bound this implementation, the primitive variable rows have entries of magnitude at most 2; three-row determinants are at most 48 and their \(2\times2\) cofactors at most 8. The scaled old augmented row coefficients are at most 160, so the three-sum palette numerator coefficients are at most 3840 and free coefficients at most 192. The pinned numerator coefficients are below 12 million and the height coefficients below \(3\cdot10^{15}\). Even using the global primitive quadratic coefficient caps \((390,390,97)\), five pseudoreduction steps multiply these bounds by at most \((390+390+97)^5\), which fits signed 128-bit arithmetic before the final comparisons of squares. Rational substitutions are exact homogeneous evaluations.

## Replay

| Side | Circuit length | Exact ordered circuit/root instances | After witness/radius checks | Distinct necessary ratios |
|---|---:|---:|---:|---:|
| Above 1 | 3 | 4,115 | 4,115 | 25 |
| Below 1 | 3 | 0 | 0 | 0 |
| Above 1 | 4 | 155,706 | 0 | 0 |
| Below 1 | 4 | 5,886 | 0 | 0 |
| Above 1 | 5 | 2,623,836 | 0 | 0 |
| Below 1 | 5 | 341,099 | 0 | 0 |

The length-three branch uses just exact order and the affine/interval exclusions, so its 25 remain candidates. No off-line pair-distance graph is tested in this projection.

```sh
set -o pipefail
g++ -std=c++17 -O3 verify_symmetric_nonlifting_final_25.cpp -o /tmp/e132-nonlift
/tmp/e132-nonlift | python verify_symmetric_nonlifting_final_25_index.py
```

[The completed symmetric classification](symmetric-four-complete.md) separately checks the planar geometry of each of these 25 ratios and rejects them all.
