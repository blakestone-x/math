# Contactless reflected three-novel crossings cannot extend to seventeen points

**Theorem.** Let a planar set of seventeen points have at most eight distances and a degree-four diameter vertex with short-arc gaps \((a,b,a)\), \(0<b<a\). A true crossing reflected about the arc bisector cannot be contactless and reveal exactly three novel arc distances. Together with the [reflected double-contact exclusion](../d4-symmetric-short-reflected-three-double/README.md) under diameter vertex cover at least four, this rules out every reflected three-novel crossing in that chamber with the cover hypothesis: reflection makes the two extreme contact flags equal. This does not exclude nonreflected three-novel crossings.

## 1. Full palette and extension boxes

Use the [short-arc lens geometry](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support) and normalize the diameter to one. Write \(A=a+b/2\), \(B=b/2\), \(T=\sin A,s=\sin B,C=\cos A,c=\cos B\). The anchors are \((C,-T),(c,-s),(c,s),(C,T)\), in order, and the crossing endpoints are \(P=(h,-1/2)\), \(Q=(h,1/2)\) with \(0<h<C\). The chamber has \(0<B<A/3\), \(0<A<\pi/6\); hence \(0<s<1/5,\ T>3s-4s^3>2s,\ T<1/2\).

The four old nonunit chord squares are \(4s^2,(c-C)^2+(T-s)^2,(c-C)^2+(T+s)^2,4T^2\), followed by unit. The increasing incidence list at \(P\) is \(F_i=(x_i-h)^2+(1/2+y_i)^2\) at the four anchors. Exactly one entry is old, because the lists at \(P,Q\) reverse and the three novel labels are distinct. The other three entries, with the five old labels, give the full palette. There are sixteen choices of the old position and the old short chord, with no appeal to the global angular profile enumeration. If the assigned square is \(L\) at slot \(i\) then
\[
 h=x_i-\sqrt{L-(1/2+y_i)^2}.
\]
The minus sign is forced by \(h<C\le x_i\). Also \(F_0\ge(1/2-T)^2\) and \(L\le4T^2\), so \(T\ge1/6\).

Some choices are skipped analytically. The far square \(F_3\ge(1/2+T)^2>4T^2\) is never old. Number squared old labels by the spans \(b,a,a+b,2a+b\). We have \(F_1>S_a\) and \(F_2>S_{a+b}\). For the first, subtract \(S_a=(c-C)^2+(T-s)^2\) from \(F_1=(c-h)^2+(1/2-s)^2\); both differences are positive. For the second subtract \(S_{a+b}=(c-C)^2+(T+s)^2\) from \(F_2=(c-h)^2+(1/2+s)^2\), with the same conclusion.

For the remaining cells test the short-gap inequality, \(0<h<C\), ordered arc entries, no contacts, and radial square \(\rho=h^2+1/4<1\) in the nonunit palette. Any additional point has all its squared distances to \(P,Q,A_2\) among the eight known labels. For each of the \(8^3=512\) ordered assignments \(r_P,r_Q,r_A\), subtract the squared equations:
\[
 y=(r_P-r_Q)/2,\qquad
 x=\frac{r_P-r_A-(1+2s)y-\rho+1}{2(c-h)}.
\]
The denominator is uniformly positive: \(s<T/2\), so \(c-h>c-C=(T^2-s^2)/(c+C)>3T^2/8\ge1/96\). These formulas give an interval box that contains the unique candidate at each fixed phase. Filter against the original three assigned equations, the four other reference incidences, and squared radius below one (the four radius-one slots at the center are already occupied). Each convenience test uses only necessary interval conditions.

Ordinary boxes close when there are at most nine candidate assignments, or when the candidates group into nine or fewer boxes of squared diameter below the least allowed nonzero square. A lone assignment represents at most one point in its whole interval box even if the box is wide. More generally the same grouping can include all seven references, using the second-smallest palette lower bound as diameter threshold; within each merged group only one nonzero distance is then permitted, giving at most three points. A group count proving at most sixteen points is enough.

## 2. Boundary groups

A deterministic boundary test with \(s\le1/5000\) uses two more covers. The interval code verifies containment of **all** reference and remaining candidate boxes, and checks every required separation of palette values. There is no assumption that the limiting configurations or the assignments retained by intervals actually occur.

**Six neighborhoods, one short level.** Center neighborhoods of coordinate half-width \(1/100\) on the interval positions of the center, either inner anchor, the two outer anchors, and \(P,Q\), allowing both inner anchors in their common neighborhood if the containment test succeeds. Check that at most one palette level can occur within a neighborhood; then each has at most three points. If two selected neighborhoods can have only one cross-distance squared level \(L\), with \(L\) exceeding their squared diameters, their combined cap drops from six to three. If both are occupied, neither can have three points: a short equilateral triple's sole equidistant center has squared radius a third of its short square, not \(L\). Nor can both contain two points: the two radius-\(\sqrt L\) circles about the first pair meet, if at all, in points at squared separation \(4L-d^2\), where \(d\) is the first pair's distance. The checker requires \(4L\) greater than the sum of the two squared diameters. If either neighborhood is empty their cap is already three. Thus all six neighborhoods together contain at most fifteen points. Each actual site is assigned to a containing neighborhood; overlap cannot invalidate an upper bound.

**Four neighborhoods, two short levels.** At \(T\ge2499/5000\) use the center, either inner anchor, and the merged pairs \((A_0,P)\), \((A_3,Q)\). Besides containment, require the inner-near old hit \(F_1=S_{a+b}\). The only possible squares within a neighborhood are the two short labels \(S_b=4s^2\) and \(F_0\) (or a subset); this follows from the interval count of at most two short candidates, together with the fact that these are the two smallest here, verified by comparing every other label with the squared neighborhood diameters. Require \(\rho\) to agree only with \(F_3\) or \(S_\delta\), using separation from all other nonunit labels.

Put \(w=C-h>0,\ \eta=1/2-T,\ v=\eta/w\). The assigned old hit gives
\[
 s/w=\frac{2(c-C)+w+v(1/2+T)}{1+2T},\qquad
 \frac{F_0}{S_b}=\frac{1+v^2}{4(s/w)^2}.
\]
Indeed subtract \(S_{a+b}\) from \(F_1\) and use \((1/2-s)^2-(T+s)^2=(\eta-2s)(1/2+T)\). If \(\rho=F_3\), expansion gives \(2hC=1+T\) and \(v=C/(1+T)\). If \(\rho=S_\delta=4T^2\), use \(h=\sqrt{4T^2-1/4}\) and \(C^2-h^2=5\eta(1/2+T)\) to get \(v=(C+h)/(5(1/2+T))\). On either available branch evaluate the ratio with \(w=\eta/v\). The accepted ratio bands are \([37/20,19/10]\) and \([59/20,299/100]\).

There is no five-point planar set using two squared values with ratio in these bands. The elementary local certificate scales the shorter square to one, assigns either one or the ratio to all ten pairs, and requires the doubled Gram determinant to vanish for each of the five four-point subsets. A four-point determinant has degree at most three in the ratio. Evaluate each exactly by directed integer polynomial intervals on 1,024 subintervals of each band. In each of the 2,048 subintervals no ten-pair assignment passes all five tests. Therefore each neighborhood has at most four points (this includes the case that only one distance actually occurs), and all four have at most sixteen.

## Replay

The verifier uses only outward fixed-point arithmetic (denominator \(2^{55}\)), exact integer square roots and dyadic subdivision of \([1/6,1/2]\times[0,1/5]\). Each child includes its side of the splitting boundary. A cell without a valid rejection or cardinality certificate at the depth limit hard-fails. Run the paired Node verifier and compare its stdout to the paired receipt. This is a directional cover of the entire contactless reflected case, not a finite sample or a claim about nonreflected crossing profiles.
