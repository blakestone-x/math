# The (a,a,2a) short-arc regime does not occur at degree four

**Theorem.** Let a finite planar set have at most eight distinct distances. Suppose its diameter graph has vertex-cover number at least four, and a diameter vertex \(O\) has degree exactly four. Its successive short-arc angular gaps cannot be \((a,a,2a)\) or its reflection. In particular this excludes one of the four angular regimes remaining at degree four for the seventeen-point case of Erdős–Pach #132. It does not exclude the other degree-four regimes or the lower-degree cases.

## 1. Reduction to one crossing and 9,883 palettes

Use the [degree-four structure](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support). Its first section uses no size or multiplicity cutoff. Normalize the diameter to one, \(O=0\), and set the anchor arguments to \(0,a,2a,4a\), where \(0<a<\pi/12\); the two interior anchors have no diameter edge in \(G-O\). The graph \(G-O\) is bipartite and has a three-edge matching by the vertex-cover assumption. At most two of those edges can touch an anchor, so a true crossing \(P Q\) exists. The matching uses at least four distinct points outside the five-point star, so the whole set has at least nine points. Orient \(P\) below the first ray and \(Q\) above the last. Write their respective arc squared incidence lists \(d=(d_0,d_1,d_2,d_4)\), \(e=(e_0,e_1,e_2,e_4)\). The first is strictly increasing and the second strictly decreasing, and the arc points and crossing endpoints, together with \(O\), are seven distinct reference points.

The [three-old witness exclusion](three-old.md) was stated at seventeen points, but its last count actually gives at most seven points in any containing set. Thus each endpoint's four distinct arc incidences use one or two of the five old squared values \(s_j=2-2\cos(ja)\) for \(1\le j\le4\) and \(s_5=1\). At most three other squared values exist. Complete the ordered nonunit palette to seven entries if necessary by inserting unused positive placeholders below one. Choose the four old positions among these seven in order, append the diameter, and generate each ordered four-subset for \(P\) and the reverse order for \(Q\), subject to the one-or-two old restriction. Remove unused novel labels and normalize their names in increasing order, then deduplicate. This procedure captures every physical pair of lists, including when a distance is only present elsewhere in the set. It produces 9,883 distinct directed profiles, with two or three used novel labels.

## 2. Linear reduction and exact elimination

Write \(b=\cos a\), \(g=1-b^2\) and \(k=2(1-b)\). For a point \((X,y)\) use \(Y=y\sin a\) and squared radius \(\rho\). Its arc squared incidence at angular index \(i\) is
\[
 d_i=1+\rho-2 X\cos(ia)-2Y\,\frac{\sin(ia)}{\sin a}.
\]
The first three entries \(d_0,d_1,d_2\) determine
\[
 \rho=\frac{d_0-2b d_1+d_2}{k}-1,\qquad
 X=\tfrac12(1+\rho-d_0),\qquad
 Y=\tfrac12(1+\rho-d_1)-bX.
\]
These follow from the sine/cosine recurrence at consecutive multiples of \(a\). The fourth entry adds one linear relation: the coefficient vector at angular indices \(0,1,2,4\) is
\[
 w=(1+2b,\;-4b(1+b),\;2b(1+2b),\;-1).
\]
Direct substitution shows it kills each of the constant, cosine, and scaled-sine columns; every coefficient is nonzero in the phase interval. Since the first three entries determine the three auxiliaries uniquely, this fourth relation is sufficient.

The two endpoints thus yield two linear rows in their two or three used novel values. In the two-value case the verifier solves the first row for one value and keeps the other row as an extra equation. In the three-value case it checks for each coefficient pattern that some two-column minor does not vanish on \(24/25<b<1\); the exact root-count check removes \(b-1\) only at the excluded endpoint. It then solves the two rows by Cramer's rule leaving one scalar free. One can also see why no rank obstruction is expected: when one novel is private, a minor using its column and a nonzero entry of the other row is a product of nonvanishing weights. The only pattern with all three shared has one old slot per endpoint. In the sixteen possibilities, the gcd of the three minors is, up to sign, one of \(1,2b,4b(b+1),(2b-1)(2b+1),(2b+1)(4b^2+4b-1)\), none of which vanishes for a physical \(b\).

For fixed \(b\), all candidate coordinates and radii are affine functions of the scalar \(z\). The two radius identities and the crossing identity in the scaled metric are
\[
 X_P^2+Y_P^2/g=\rho_P,\qquad X_Q^2+Y_Q^2/g=\rho_Q,\qquad
 (X_P-X_Q)^2+(Y_P-Y_Q)^2/g=1.
\]
Clear denominators, yielding polynomials of degree at most two in \(z\) with integral polynomial coefficients in \(b\). The verifier uses any scalar-constant conditions and every nonzero pair resultant. An actual common scalar root annihilates these even if some degrees specialize downward. It removes only factors of the already nonvanishing linear minor and \(b(1-b)(1+b)\), then takes a univariate gcd. No profile has all necessary conditions identically zero. A nonconstant gcd is root-tested on the overinclusive rational interval \(24/25\le b\le1\); here \((24/25)^2<(2+\sqrt3)/4=\cos^2(\pi/12)\).

| Old counts at \(P,Q\) | Profiles | Constant phase gcd | No roots in overinclusive interval | Needs phase specialization |
|---|---:|---:|---:|---:|
| 1, 1 | 169 | 79 | 82 | 8 |
| 1, 2 | 1,248 | 1,111 | 98 | 39 |
| 2, 1 | 1,248 | 1,114 | 102 | 32 |
| 2, 2 | 7,218 | 6,284 | 652 | 282 |
| Total | 9,883 | 8,588 | 934 | 361 |

## 3. Exact sign filtering and the eighth-point obstruction

Isolate every real root of every irreducible factor of the necessary phase gcd in the rational phase interval. Enforce the strict short-arc condition \(s_4<1\), equivalent throughout this interval to \(b>\cos(\pi/12)\). At each retained root use its exact number field and compute the gcd in \(z\) of all original scalar equations after specialization. An identically empty specialized system would be reported as a failure, not ignored. A common scalar polynomial is at most quadratic. Its real roots are represented as \(A+B\sqrt{E}\) over the phase field with the positive square root and both coefficient signs as needed. Evaluate signs without floating point: first use Sturm refinement for each field coefficient, then when the two summands have opposing signs compare \(A^2\) and \(B^2E\). If the radical happens to lie in the base field, the equality and inverse tests still refer to the selected real branch.

There are 320 short-arc phase occurrences, 319 producing a nonconstant scalar gcd, and 331 real scalar-root occurrences before physical filtering. Check the open unit-radius condition, strict directions and arc order, positivity and distinctness of each novel value against all old labels, and the overall palette cap after including both squared radii. Exactly seven support rows pass; all have all eight labels already known. (The generation allows a conservative overcount; it is not necessary to establish that each surviving row gives a realizable stand-alone support.) Three rows have one old at each endpoint and four have two at each. The ledger and exact isolating intervals are in the replay.

Suppose an eighth point extended any remaining support. Since all eight squared labels are used, its distances to the three noncollinear references \(O,A_0,A_1\) must take ordered assignments from those eight labels. The metric in the \((X,Y)\) coordinates is \((\Delta X)^2+(\Delta Y)^2/g\). Subtraction gives two linear equations determining the candidate, after which its original absolute distance, radius relative to \(O\), and all seven support distances are checked exactly. In each of the seven rows all \(8^3\) assignments fail to give any allowed extra point. Radius one is not allowed at this step, because \(O\) already has exactly four designated diameter neighbors. Therefore the set would have at most seven points, contradicting the three-edge matching's requirement of at least nine.

**Replay.** Python 3 and SymPy 1.14. The paired three-old verifier and this verifier are exact, with no numerical root sampling or reconstruction assumption. Run both against their paired receipts.
