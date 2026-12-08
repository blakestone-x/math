# Coefficient bounds on the remaining symmetric gap ratios

**Result.** Suppose a planar set with at least 17 points and at most eight distances contains four collinear anchors of successive gaps \(a,b,a\), and put \(t=b/a>0\).

- If \(t=u/v\) in lowest terms, then either \(u\le 800,\ v\le1250\), or \(u\le1250,\ v\le950\). In particular both are at most 1250, replacing the earlier bound of 614,400.
- If \(t\) is quadratic, its primitive minimal polynomial \(A T^2+B T+C\) with \(A>0\) has \(A,|C|\le1808\) and \(|B|\le3616\).
- A more restrictive exceptional branch is when rational dependencies among the unknown-color projections of the realized adjusted sum rows do not lift to dependencies of their full rows. A quadratic \(t\) in that branch satisfies \(A\le97,\ |B|,|C|\le390\).

These are search bounds, not assertions that any enumerated ratio is geometrically realizable.

## Radius determinant

Use the [radius-only finite reduction](symmetric-radius-only-reduction.md). Outside its explicit affine exception set \(E\), in the no-five-collinear case choose four independent variable rows of the realized radius system, at least two of which are sum rows. Append a nongeneric realized equation and the augmented column. This gives a nonzero integer polynomial \(P(T)\) vanishing at \(t\). All row coefficients below refer to this determinant, not to a determinant after division by a potentially vanishing factor.

Write \(e_i\) for the unit vector of palette label \(i\), \((i_0,i_1,i_2,i_3)\) for a radius tuple, and \(B_0,D_0\) for the old labels having colors \(T^2,(T+2)^2\). Use the full palette row vectors
\[
\begin{aligned}
S &=(e_{i_0}-e_{i_1})+(e_{i_3}-e_{i_2})-\tfrac12(e_{D_0}-e_{B_0}),\\
D &=T(e_{i_0}-e_{i_3})-(T+2)(e_{i_1}-e_{i_2}).
\end{aligned}
\]
The first vector represents the original sum equation without scaling: the shift by the half-incidence contributes \(-\frac12[(T+2)^2-T^2]=-2(1+T)\) to the augmented entry and contributes zero to every variable column. Thus the sum row as entered in the five-column determinant is integral, despite the half weight used to expand it. The signs of the augmented entries are immaterial if one consistently chooses the color evaluation rather than its negative.

## Incidence determinant lemma

Take \(r+1\) oriented edges on the eight labeled palette vertices, permitting loops and parallel edges. Form a matrix with the incidence columns of \(r\) variable vertices and one augmentation column whose edge entry is the difference of the assigned polynomial values on the two endpoints. Give the variable vertices assigned value zero for this augmentation, and call every other vertex pinned. The determinant is either zero or, up to sign, one difference of two pinned values.

A loop has zero row. A cycle, including parallel edges as a two-edge cycle, gives a signed linear dependence of the full incidence rows, which persists in the selected columns and their linear augmentation. Thus a nonzero case must be a forest on all eight vertices, including isolated vertices. If any component has no pinned vertex, the sum of its variable columns is zero, so the determinant again vanishes. A forest with \(r+1\) edges has \(8-r-1\) components and \(8-r\) pins, so the only remaining pattern is one component with two pins and one pin in each other component.

Delete a variable leaf by expansion along its variable column; this deletes one row and one column and changes only the sign. All one-pin trees reduce to isolated pins; the two-pin tree reduces to the unique path joining its pins. Orient the remaining path consistently by changing row signs if necessary. Replace its first row by the sum of all path rows, a sequence of determinant-preserving additions. The new row has all variable entries zero and augmentation equal to the difference of the two pinned values. Expand along it. With that first path edge removed, the remaining variable minor is the incidence matrix of a one-pin tree, whose determinant has absolute value one by the same variable-leaf deletion. This proves the lemma, including the case of a single-edge path.

## Exact coefficient envelopes

Write \(P(T)=\sum_j p_jT^j\), and let \(k\) be the number of sum rows, \(2\le k\le5\). Expand row by row using multilinearity. The sums of the coefficientwise absolute values of the incidence weights are \(5/2\) for a sum row, and \(T+(T+2)=2+2T\) for a difference row (here \(T\) is a formal nonnegative-coefficient majorant variable). Each resulting edge determinant is zero or one signed difference of old colors by the lemma with \(r=4\). For old colors \(1,T^2,(T+1)^2,(T+2)^2\), the coefficientwise absolute values of every pair difference are bounded by \(4+4T+T^2\).

Products preserve this form of coefficientwise absolute majorization. Therefore each \(|p_j|\) is bounded by the coefficient of \(T^j\) in
\[
 (5/2)^k(2+2T)^{5-k}(4+4T+T^2).
\]
The determinant itself is an integer polynomial, so floor each entry:

| Sum rows | Coefficient bounds in ascending powers of \(T\) |
|---|---|
| 2 | 200, 800, 1250, 950, 350, 50 |
| 3 | 250, 750, 812, 375, 62 |
| 4 | 312, 625, 390, 78 |
| 5 | 390, 390, 97 |

For a positive rational root, apply the rational-root theorem after deleting any powers of \(T\). The numerator divides the first nonzero coefficient; the denominator divides the last. Their positions are strictly ordered, since a monomial cannot have a positive root. Inspection of the table gives the two stated rectangles.

For quadratic roots the table gives \(\sum_j p_j^2\le3270000\). To justify the coefficient transfer, for a nonzero polynomial \(H=h_d\prod_i(T-z_i)\) put \(M(H)=|h_d|\prod_i\max(1,|z_i|)\). This quantity is multiplicative, and \(M(H)\ge1\) for nonzero integral \(H\). For a radius \(R>1\) avoiding the finitely many root moduli, the mean on the circle of \(\log|Re^{i\theta}-z_i|\) is \(\log\max(R,|z_i|)\): factor out the larger modulus and use the uniformly convergent logarithm series for \(1-w\) with \(|w|<1\), whose nonconstant Fourier terms have mean zero. The geometric-to-quadratic mean inequality and orthogonality of powers \(e^{ij\theta}\) give
\[
 |h_d|\prod_i\max(R,|z_i|)\le \left(\sum_j|h_j|^2R^{2j}\right)^{1/2}.
\]
Let \(R\) decrease to 1. Gauss's lemma lets us write \(P=fH\) with \(f\) the primitive minimal polynomial and \(H\) integral, so \(M(f)\le M(P)\le\sqrt{3270000}\). For \(f=A(T-z_1)(T-z_2)\), both \(A\) and \(|C|\) are at most \(M(f)\), and \(|B|\le2M(f)\) by the triangle inequality. Taking integer floors yields 1808 and 3616.

The cases outside this determinant argument also satisfy the bounds. The exact [affine index](symmetric-affine-exception-index.json) has 28 distinct primitive linear factors and 210 primitive quadratic factors, with maximum absolute coefficients 14 and 16, respectively. If there is any five-point line, the [five-collinear classification](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md) gives \(t^2\) as a quotient of two positive integers at most 16, bounding the coefficients of its primitive degree-one or degree-two factor.

## Dependencies that fail to lift

Let \(r\le4\) be the rank of the unknown-color projections of the realized sum rows \(S\). If their full rows have larger rank, take \(r\) rows with independent unknown-color projections and one more not in their full span. Choose \(r\) independent variable columns. Appending the augmented column now gives a nonzero polynomial of degree at most two, vanishing at \(t\). Indeed, the cofactors supply a nonzero rational relation on the selected variable columns, which kills **all** variable columns by the projection rank. The corresponding full vector is nonzero, is supported on the four old labels, and has coordinate sum zero. On such coefficient vectors the four old color polynomials are injective: a zero polynomial and zero sum force the coefficients of \(1,T^2,(T+1)^2,(T+2)^2\) separately to be zero by coefficient comparison. Thus the cofactor combination of old colors is not the zero polynomial.

Apply the incidence lemma on the selected \(r\) variable columns, treating omitted variable labels as additional pins assigned value zero. Differences between a zero pin and an old color still satisfy the \(4+4T+T^2\) envelope. There are \(r+1\le5\) sum rows and no difference rows, so the coefficient envelope is \((5/2)^{r+1}(4+4T+T^2)\), giving at worst \((390,390,97)\) after flooring. If the actual ratio is quadratic, its primitive minimal polynomial divides this nonzero degree-two polynomial, so the same componentwise bounds apply.

## Arithmetic replay

`python verify_symmetric_coefficient_height.py < symmetric-affine-exception-index.json`

This checks the coefficient budgets, the degree-one and degree-two affine factors, and exact rational search-size arithmetic. The rational rectangles contain 868,522 coprime positive pairs. The six previously certified real exclusions reduce the search to 816,144 pairs, still only a superset. The arithmetic replay is not a geometry search.
