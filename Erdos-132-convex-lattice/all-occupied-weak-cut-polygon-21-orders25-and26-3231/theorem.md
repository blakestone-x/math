# All jumps occupied in the weak 21-site cut polygon (3231)

Let \(S\) have \(n=25\) or \(26\) distinct planar sites with second-largest distance normalized to one and diameter \(D>1\). A distance is rare if at most \(n\) original unordered pairs realize it. Let \(A\) be the diameter endpoints; a cut is an original unit pair of diameter isolates; \(C\) is the set of cut endpoints.

**Theorem.** Suppose there is at least one real cut, every original component jump is occupied by a cut, \(|A|+|C|=21\), and \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\) for the original minimum \(m\). Suppose at least three original edge-bearing diameter components exist and one has retained order at least eight. Retention suppresses strictly intermediate original true fan leaves only in the description. Then two distinct distances are rare. Both matching and shared cuts are allowed.

## 1. Original saturation and a bare component

Assume failure. The original forest, rare diameter, and \(p>\delta\) for \(p=D^2-1,\ \delta=1-d^2\), where \(d\) is the third-largest distance, follow from [2199][2199]. Every other distance is rich. By [3200][3200] there are exactly twelve realized distances, no actual selected seam, and \(h+q\le8\) for respectively the numbers of edge-bearing components and occupied jumps. Equality with a cut requires 22 active-or-cut sites, so \(h+q\le7\). Every jump is occupied, hence \(h=q=3\).

Label increasing ranks \(\lambda_1=m,\lambda_2=\ell,\lambda_3=\tau,\ldots,\lambda_{10}=d,\lambda_{11}=1,\lambda_{12}=D\). The strict polygon is the original \(A\cup C\). By [2444 §1][2444] every cut has nine open sites on one shore and ten on the other. Every actual open-arc chord is below one and strictly increases when its index interval is properly enlarged. The same strict nesting holds with one cut endpoint whenever none of its cut mates is in the interval. Indeed any far active has its diameter mate in the opposite open arc; any far cut endpoint there has a cut mate either in the opposite open arc or at the other boundary endpoint (disjoint cuts cross). The other boundary endpoint is also on the correct far side of the strict cyclic diagonal comparison. Equivalently use [2444 §1][2444], which requires only a mate other than the endpoint from which distance is measured. In particular this strict nesting holds for every one-endpoint interval of a matching cut. At most ten ranks are available below one and at most eleven for chords ending at a cut endpoint.

We will twice use this consequence: **a span-nine interval in a long closed arc, not containing both cut endpoints and not containing any cut mate of its sole cut endpoint if present, cannot have rank nine or lower.** The strict chain gives rank at least nine and forces rank equal to span throughout every subinterval if the whole rank were nine. In particular the ten sites have equal sides \(m\) and equal two-step chords \(\ell\). The strict convex order makes the successive identical triangles turn the same way, so these ten sites are on a circle with ordered constant positive angular step \(2\alpha\). A single traversal has \(9\alpha<\pi\). Strict nesting gives \(\sin(9\alpha)>\sin(8\alpha)\), hence \(\alpha<\pi/17\) by the sine difference identity. Then \(\ell/m=2\cos\alpha>\sqrt{2+\sqrt3}\), violating the first rich-minimum gap bound of [1319][1319].

In particular each actual long open span-nine chord equals \(d\). Extending it at either end to an actual cut endpoint gives a strict increase and hence a unit distance unless the far vertex is already its cut mate, in which case the extension is unit by definition. In the matching branch, there is one cut per jump: if two matching cuts were in the same jump, their first two pairs in the consecutive advancing lists would be consecutive on both shores by [1960 §1][1960]. The forced far endpoint extension on the first cut's long open arc would then give a different cut to the very next cut endpoint, violating matching. This local argument is from [3214 §2][3214] and uses only the original long arcs, not a vacant jump. Thus the cut graph has \(g=q=3\) components if it is matching; otherwise \(g\ge q=3\).

The no-selector hypothesis leaves only ordinary double supports outside \(C\); these cannot occur at the occupied jumps because both disjoint support units would have to cross the cut while the two supported ends lie on opposite sides of it. This is the original local support listing in [3202 §1][3202]. Hence \(j=0\) in the unit ledger [1960][1960]. Let \(\beta,u,b,w,i\) count multiedge components, omitted original leaves, missing original switch marks, missing actual occupied arms and pins, respectively. Then
\[
  1\le\mu(1)-n=6-g-\beta-u-b-w-i\le3-\beta-u-b-w-i.
\]
There is a bare original component (\(\beta\le2\)), and \(w\le1\). There is a genuine marked switch among the \(R-3\ge5\) original positions of the long retained component (see [3207 §1][3207]). Select five induced original diameters: the first, fourth and seventh edges of eight consecutive vertices of the long retained path, and one edge in each other component. The head-exchange comparison of [3207 §1][3207] gives
\[
                 p/D^2\le\sin^2(\pi/10)<1/10 .
\]

## 2. Literal placements and the reciprocal identity

Choose an actual bare edge, and its preceding and following occupied jumps in the physical component cycle. Choose the actual last–last cut at the preceding jump and the actual first–first cut at the following jump. These extreme pairs exist by the monotone cut cells [1960 §1][1960]: if both first vertices did not pair, each would have a partner later in the opposite list, giving a strict inversion, and likewise in reverse for the last vertices ([3213 §1][3213]). The chosen pairs bound precisely one original active position in each advancing list, with no intermediate cut endpoint. Start at the preceding cut and swap shores if necessary so its forward span is ten. In original cyclic indices modulo 21 the cuts are therefore \(0\)--\(10\) and \(2\)--\(12\), and the bare diameter is \(1\)--\(11\). The common short open vertices for these two cuts are \(3,\ldots,9\). This is an original cut projection as in [1960 §1][1960], not a statement about optional arm slots.

For any diameter \(AB\) and sites \(U,X\) on the same strict side of its line, if \(UB=XA=1\) and \(AU=x,\ BX=y\), put \(r_s=(p+s^2)/(2Ds)\). Squared subtraction in coordinates \(A=(0,0)\), \(B=(D,0)\) gives \(U=(xr_x,x\sqrt{1-r_x^2})\) and \(X=(D-yr_y,y\sqrt{1-r_y^2})\), reflecting the frame if necessary. Thus, as in [3216 §2][3216],
\[
 UX^2=1-p-2xy\bigl(\sqrt{1-r_x^2}\sqrt{1-r_y^2}-r_xr_y\bigr)<d^2
 \quad\text{if } r_x^2+r_y^2<1 .
\]
The inequality uses positivity of the parenthesis and \(1-p<d^2\).

## 3. An actual third-rank active side

Any active-active side has rank at most three by nesting inside either open arc of any cut. If cuts share an endpoint, then in cyclic indices beginning there its two mates must be 10 and 11 (these are the only spans compatible with both open arcs having at most ten vertices). The two long open arcs are exactly the index lists 1 through 10 and 11 through 20. They cover all active-active polygon sides, since the remaining sides meet the shared endpoint or one of its two cut mates. Long open nesting bounds each such side by rank two, as in [3213 §1][3213]. Thus in the rank-three case the cuts match. If an active-active side has rank three, it belongs to the open short arc of every cut, because all sides in a long open arc have rank at most two. Strict nesting from a true interior rank-three side gives rank \(k+2\) for a containing short-arc interval of span \(k\) not using both cut endpoints: start at rank three and extend up to the nine-step one-endpoint interval of rank at most eleven. In each cut the eight-step open chord is consequently \(d\) and both short arms are units. No vacancy is used in these local comparisons from [3214 §2][3214].

For each cut there is true reflection of the terminal active pairs in its line. In fact opposite true terminal diameter diagonals are both \(D\), both opposite-shore extreme chords within the respective shores are \(d\), and all four arms are present. If \(L_1,L_2\) are the two forward-near extremes on opposite shores, then their perpendicular bisector reflects the other two extremes into one another: these other extremes lie on the same strict side of \(L_1L_2\) by convex order and have interchanged distances \(D,d\) to its endpoints. Both cut endpoints lie on that common reflection line by their two actual arms. This is the local reflection of [3214 §4][3214], using only the four actual extreme contacts. The near active-cut sides on the long shore have ranks at most two by the strict ten-step one-endpoint prefix. The corresponding short sides reflect to them. Thus each terminal side pair \((a,s)\) has both entries in \(\{m,\ell\}\).

At any completed opposing terminal arm pair the actual local calculation of [3214 §3, (4)][3214] gives
\[
 p=a^2s^2/2+2as\sqrt{1-a^2/4}\sqrt{1-s^2/4}>(3/2)as .
\]
Since \(\ell/m<1.933\) by [1319][1319], this implies \(\max(a,s)/D<.36\) (square and use \((2/3)(.1)(1.933)<.36^2\)). Also \(p\le2as\) by the equivalent formula \(p=2as\cos(\arcsin(a/2)-\arcsin(s/2))\); thus \(r_a\le (s+a/2)/D<.54\) and likewise for \(r_s\).

Now take \(A=1,\ B=11,\ U=2,\ X=10\) in the literal indices of §2. Strict convex order places \(U,X\) on the same side of \(AB\). The short arms \(2\)--\(11\), \(10\)--\(1\) are actual units, and the two nearby side lengths belong to their respective completed terminal charts, so their \(r_x,r_y\) are each below .54. The reciprocal identity gives \(2\)--\(10<d\). But \(2\)--\(10\) is a span-eight interval in the closed short arc \(0,\ldots,10\) and contains the common actual rank-three side, so its rank is ten. Contradiction.

## 4. Every actual active side is among the two smallest

The genuine marked switch of §1 has two true same-shore fan sides \(z_1,z_2\) among \(m,\ell\). Its actual unit corner gives \(p=2z_1z_2\cos(\arcsin(z_1/(2D))+\arcsin(z_2/(2D)))\) by [3207 §2][3207], hence \(p\le2\ell^2\). Also \(p\ge2m^2\): the ledger gives \(w\le1\) so some actual terminal has both arms for its adjacent extreme cut pair. Indeed the first–first and last–last actual pairs at each jump give four distinct arm slots in that jump and only one arm in total may be missing. This holds also when the extreme cuts share an endpoint. For its local sides \(a,s\ge m\), the completed-strip formula of §3 is strictly increasing in each variable on \((0,1)\) (differentiate \(a\sqrt{1-a^2/4}\)); at \(a=s=m\) it equals \(2m^2\). No reflection or short-arc rank saturation is assumed for this branch.

For \(x\in[\ell,\tau]\), \(p/(2Dx)\le p/(2D\ell)\le\sqrt{p/(2D^2)}\), and \(x/(2D)\le\ell/D<1.933/\sqrt{20}\) by \(\tau\le2\ell\) from [1319][1319] and \(m/D<1/\sqrt{20}\). So \(r_x<(1+1.933)/\sqrt{20}<.66\). For \(x\in[m,\ell]\), convexity in \(x>0\) gives the maximum at \(m\) or \(\ell\). Using \(p\le2\ell^2\) in the form \(\sqrt{p}/m\le\sqrt2\,\ell/m\), we get \(r_m<(1.933+1/2)/\sqrt{20}<.55\); the other endpoint was already covered.

Use the same bare diameter \(A=1,\ B=11\), but now take the other cut endpoints \(U=0,\ X=12\). They lie strictly on the same side of \(AB\). The extensions \(0\)--\(11\), \(12\)--\(1\) are the long-arm extensions for their chosen boundary cuts and hence are actual units by §1. In particular the chosen cut endpoints 0 and 12 are unshared even if other endpoints are shared: the only possible mates of 0 are 10 and 11, and of 12 are 1 and 2, and 11 and 1 are bare active sites. The near sides \(0\)--\(1,\ 12\)--\(11\) are the first sides of the respective short arcs, and each has rank at most three by the strict nine-step one-endpoint prefix. Thus their two \(r\) values are below .66, giving \(0\)--\(12<d\). But the literal interval \(12,\ldots,20,0\) is span nine within the closed long arc of \(0\)--\(10\), so §1 proves its rank is at least ten. Contradiction.

Both cases are excluded, proving the theorem. The original graph, arms and supported sites are never modified. \(\square\)

**Reproduction.** Run sha256sum -c 3231.sha256 and python3 -IB verify.py | diff -u replay.txt -. The checker verifies auxiliary exact rational and index inequalities; the theorem's geometry is analytic.

[1319]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2444]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[3200]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[3202]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[3207]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[3214]: https://github.com/blakestone-x/math/blob/044fa782bb1d6124ef6746adcaf8400321a9e48d/Erdos-132-convex-lattice/matching-cut-polygon-21-vacancy-orders25-and26-3214/theorem.md
[3216]: https://github.com/blakestone-x/math/blob/ba74a22b54ac2f8888ba90398bc1c0b2440ab494/Erdos-132-convex-lattice/third-smallest-side-matching-cut-polygon-21-orders25-and26-3216/theorem.md
[3213]: https://github.com/blakestone-x/math/blob/6fd7d44bb4e118ec7607a36880a57632ac51381b/Erdos-132-convex-lattice/shared-cut-polygon-21-vacancy-orders25-and26-3213/theorem.md
