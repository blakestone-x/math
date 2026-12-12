# At least two frequent root colors in the split quartic dyadic case

**Reduction.** Let \(P\) be a hypothetical 17-point Erdős–Pach #132 counterexample with squared-distance ratios in a real quartic field. By [the strict-place reduction](rare-distance-strict-principal-splitting-17.md), the unsettled dyadic type has 2 inert and the metric split over the unramified quartic completion \(K/\mathbb Q_2\), of residue field \(\mathbb F_{16}\). In the independently normalized split-coordinate grid, its coarsest (root) layer contains **at least two frequent colors**. Thus a single root color is impossible, and so is a root palette of exactly one frequent color and the diameter. This is only a partial local reduction; no claim is made about the cases with two or more frequent root colors.

The proof also applies to any real ratio field with a split metric at a dyadic place unramified over \(\mathbb Q_2\), if the same 17-point hypotheses hold. Its new geometric ingredient is that a square-free planar set of diameter \(\Delta\) cannot have two four-point groups whose cross distances all belong to the **same pair of lengths** \(\{r,\Delta\}\) for \(r<\Delta\).

## 1. The split root layer, and why there are no squares

Write the points locally as \(x_i+y_i\sqrt{-\delta}\) from the usual metric normalization, with \(x_i,y_i\in F\) and the positive Gram class \([\delta]\). In the split place choose \(\eta\in K^\times\) with \(\eta^2=-\delta\). Use \(U_i=x_i+\eta y_i\), \(V_i=x_i-\eta y_i\); a squared difference is the product of the two coordinate differences. These products are all nonzero. Independently translate \(U,V\), and independently divide them by uniformizer powers determined by the minimum valuation among the differences in that coordinate. After this every coordinate is integral and each coordinate has at least two distinct residue digits. This changes all squared products by one common nonzero local factor, so it preserves equalities of the **original** squared colors, and their multiplicities, with no use of a local ordering. A pair attains valuation zero precisely if its two digits both differ. Such a pair exists: take a pair differing in one digit, and if their other digit is shared choose a point with a different digit there; its first digit differs from at least one of the original pair's. Call pairs differing in both digits root pairs. All remaining pairs lie in a row or column, with strictly higher product valuation. Hence no actual squared color can mix root and deeper pairs.

A real square would force \(i\in F(\sqrt{-\delta})\) by taking the quotient of adjacent edge vectors. This forces \([\delta]=[1]\) over \(F\), by comparing real and imaginary components in the quadratic metric field. But the split place would then require \(i\in K\), impossible in an unramified extension of \(\mathbb Q_2\): \(i\) would reduce to 1 in characteristic 2, implying that both \(i-1\) and \(i+1\) have valuation at least one, whereas \((i-1)(i+1)=-2\) has valuation one. Thus no squares occur in \(P\).

By [the 17-point core restrictions](rare-distance-core-exclusions.md), the diameter is the only rare color (multiplicity at most 17), \(4\le\mu_\Delta\le10\), and the other seven colors are frequent (multiplicity at least 18). No 14-point subset uses at most seven distances and no 13-point subset uses at most six.

## 2. The needed complete bipartite bounds

A monochromatic \(K_{2,3}\) is impossible by intersecting two equal-radius circles. With any two prescribed radii, a \(K_{2,9}\) is impossible since two centers and four choices of ordered radius pairs give at most eight intersections. If the two radii are \(r,\Delta\), then \(K_{2,8}\) is already impossible. The two intersections of the two circles of radius \(\Delta\) centered at the two distinct points, at separation \(d\le\Delta\), would have mutual distance \(2\sqrt{\Delta^2-d^2/4}>\Delta\). At most one of them belongs to the set, leaving at most seven possibilities.

We prove both the two-color \(K_{4,5}\) bound in the absence of squares and the stronger special \(K_{4,4}\) bound when the two cross colors are \(\{r,\Delta\}\). Fix four distinct anchors \(A_i\); the opposite points are called centers. If all four anchors are collinear, both radius classes for any center must use two anchors, and the center's projection to the anchor line is the common midpoint of the two pairs, necessarily the centroid of the four. If any centers exist, translate this midpoint to the origin; the anchor positions are then \(\pm a,\pm b\) along the line with \(0<a<b\). Each center on the perpendicular line sees squared radius pair \(h^2+a^2,h^2+b^2\). A fixed pair fixes \(h^2\), allowing at most two centers.

If the four anchors are concyclic and noncollinear, a center off their circumcenter sees at most two anchors at each radius (two distinct circles intersect at most twice). It must pair them into two pairs reflected across its axis to the common circumcenter, giving one of at most two fixed-point-free reflection axes. Indeed such reflections induce the double transpositions on the anchors; if two distinct occur, their product is a nontrivial rotation of order two on the anchors and hence a half-turn. The anchors are then a rectangle and the two axes are its midaxes. Along any one axis the fixed squared palette allows at most two nonzero signed offsets: the difference fixes the offset's magnitude via the nonzero anchor separation across the axis. Four centers would need both axes (one axis and the center of the circle can hold at most three). The sum of the two squared radii fixes the absolute offset on both axes, and the difference then forces the two rectangle half-widths to be equal. The rectangle would be a square, impossible in our setting. Hence there are at most three centers.

If the anchors are noncollinear and not concyclic, let \(\lambda_i\) be their nonzero affine dependence, so that \(\sum\lambda_i=\sum\lambda_iA_i=0\). The value \(B=\sum\lambda_i|A_i|^2\) is nonzero: otherwise the squared norms are affine in the anchors, putting them on a common circle. Orient \(\lambda\) so \(B>0\). For squared palette \(r^2<s^2\), a center with binary larger-radius mask \(\varepsilon_i\in\{0,1\}\) must satisfy
\[
 \sum_i\lambda_i\varepsilon_i=B/(s^2-r^2)>0.
\]
Every mask specifies at most one center, since three noncollinear anchors suffice to recover it by subtracting their squared-radius equations.

The classification of when a positive subset sum can have multiplicity four is elementary:

- With signs \(3+1\) or \(1+3\), a given nonzero sum gives an antichain of subsets of three positive magnitudes (take complements for the latter sign pattern). Its size is at most three. Two zero entries are impossible for a nontrivial affine dependence of distinct points.
- If there is one zero coefficient, the three other anchors are collinear. Their middle point has negative coefficient and the extremes positive under \(B>0\), by strict convexity of the real square. Call the positive coefficients \(p,q\). At positive target sum the middle cannot be selected. The only way to have two choices on these three anchors is \(p=q\) at target \(p\). Then the collinear three are equally spaced and the two choices each select exactly one extreme. The free fourth bit doubles the multiplicity to at most four.
- For sign pattern \(2+2\), let \(a,b>0\) and \(-c,-d<0\), with \(M=a+b=c+d\). The only possible target \(M\) is the two positives together. For a target \(h\) strictly between 0 and \(M\), singleton and triple contributions are the occurrences of \(h\) among \(a,b,c,d\). Mixed pairs contribute at most two, since their four differences come in opposite pairs. If not all coefficients have the same magnitude, three occurrences of \(h\) among \(a,b,c,d\) are impossible (three equal and equal pair sums would force all four equal). If two mixed differences equal the same positive \(h\), they are not in opposite positions, so \(a=b\) or \(c=d\). In this case the equal pair has magnitude \(m\) and the other pair has magnitudes \(m-h,m+h\), with \(h<m\), so at most one occurrence of \(h\) among the four magnitudes is possible. Consequently four masks can occur only when \(a=b=c=d\), at target equal to that common magnitude.

This gives at most four centers in every case, proving the \(K_{4,5}\) bound (with square exclusion in the cyclic case). For the special \(K_{4,4}\) with \(s=\Delta\), both four-mask geometries also fail:

- In the one-zero case, put the equally spaced three anchors at coordinates \(-1,0,1\) and rescale \(\Delta,r\) accordingly. Four centers would include two with the same three-bit pattern, in which one extreme has radius \(\Delta\) and the other extreme and the midpoint have radius \(r\). Their projection is \(\pm1/2\) and their heights are opposite with \(h^2=r^2-1/4\). The equation to the large-radius extreme gives \(\Delta^2-r^2=2\). The opposite-height pair would have squared gap \(4h^2=4\Delta^2-9>\Delta^2\), since the anchor endpoints force \(\Delta\ge2\). This contradicts the diameter.
- In the equal-magnitude \(2+2\) case the two positive anchors are \(\pm u\) and the negatives \(\pm v\) about their common midpoint. Write \(U=|u|^2,V=|v|^2\). The target implies \(\Delta^2-r^2=2(U-V)\). The four masks include both singletons selecting one positive anchor. Their centers are negatives of one another, by central symmetry and uniqueness per mask; each has squared radius-from-origin \(r^2-V\) from its two equal radii to \(\pm v\). Their squared gap would be \(4(r^2-V)=4\Delta^2-8U+4V>\Delta^2\), since \(\Delta^2\ge4U\). Again impossible.

Thus no \(K_{4,4}\) with cross colors in \(\{r,\Delta\}\) occurs. If a displayed complete bipartite graph uses only one of its two allowed colors, the earlier monochromatic \(K_{2,3}\) obstruction also applies.

## 3. Population reduction

Let \(R\) count root pairs. Choose a point of minimum root degree \(t\), so \(t\le\lfloor 2R/17\rfloor\). Use \(C\ge1\) for its cell population, \(A\) for the rest of its row, \(B\) for the rest of its column. The \(t\) points outside its row and column are its root neighbors, so \(A+B+C+t=17\). The root graph contains the disjoint complete bipartite graphs \(K_{A,B}\) and \(K_{C,t}\), giving
\[
 R\ge AB+tC.
\]
If all row and column totals are at most \(M\), also \(A,B\ge17-M-t\).

**Only one root color.** All rows and columns use at most seven deeper colors, hence \(M\le13\). If the lone color is the diameter, \(R\le10\). Otherwise the deeper six frequent colors and diameter contribute at least \(6\cdot18+4\), so \(R\le24\) in either case. Thus \(t\le2\). If \(t=2\), \(A,B\ge2\) and \(AB+2C=(A-2)(B-2)+26>24\). If \(t=0\) or \(1\) then \(A,B\ge3\), giving a monochromatic \(K_{2,3}\), also impossible.

**Exactly one frequent root color and root diameter.** Then the six deeper colors are all frequent, so \(22\le R\le28\) and \(M\le12\). Hence \(t\le3\), \(A,B\ge5-t\). Take \(A\le B\) by symmetry.
- For \(t=0\), \(A,B\ge5\), contrary to the two-color \(K_{4,5}\) bound.
- For \(t=1\), \(A,B\ge4\) and that bound forces \(A=B=4\), contrary to the special \(K_{4,4}\) bound with the diameter.
- For \(t=2\), \(AB+2C=26+(A-2)(B-2)\le28\) and \(A,B\ge3\). Thus \((A,B)=(3,3)\) or \((3,4)\), with \(C\ge8\). The graph \(K_{C,2}\) violates the \(K_{2,8}\) bound with the diameter.
- For \(t=3\), \(AB+3C=33+(A-3)(B-3)\le28\), \(A,B\ge2\). Hence \(A=2\), \(B\ge8\), immediately contradicting the same \(K_{2,8}\) bound.

All permitted root palettes with fewer than two frequent colors are excluded. These short integer steps have an optional exact replay, with Node.js 18 or later and no data inputs:

    node verify_split_root_two_colors_17.js
