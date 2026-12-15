# Equal selections at 1, 3 and 5 force a symmetric seven-path (3154)

**Abstract.** The four even path vertices form a chain of three equal sides. The odd pivots and their selecting sites are the points over the side midpoints at two fixed heights. Six families of strictly ordered distances in the two gaps force the free turns to agree under an eleven-distance bound and the global ratio condition. No switch equality or unit closing leg is assumed.

Let \(S\) be a finite set of distinct planar sites with largest two distinct distances \(D>1\) and one. Let \(P_0,\ldots,P_6\) be seven distinct sites forming an induced diameter path: consecutive pairs have distance \(D\) and every other pair among them has distance at most one. At \(i=1,3,5\), assume there is a site \(Y_i\) unit from \(P_{i-1},P_{i+1}\), with
\[
                          P_1Y_1=P_3Y_3=P_5Y_5=q .
\]
There is no assumption that \(q\) is minimum, that the selected sites have been designated as isolates, or that the remaining diameter graph is a forest.

**Theorem.** If \(S\) realizes at most eleven distinct distances and every consecutive distance ratio in its increasing list is at most two, then the turns at \(P_2,P_4\) are equal. Equivalently \(P_1P_3=P_3P_5\). Reflection in the perpendicular bisector of \(P_2P_4\) reverses the seven path vertices and their three specified selectors. This need not be a symmetry of the rest of \(S\).

**Rarity corollary.** For unequal free turns and at most eleven distances, two distinct lengths each occur on at most \(n=|S|\) unordered pairs: as in [3131][3131], the diameter is rare by the planar diameter bound, and the lower member of the forced ratio gap is rare by [1319][1319]. At \(n\le24\) the same holds without a palette bound, since failure with twelve lengths would require at least \(6+11(n+1)>\binom n2\) pairs. No exclusion for the equal-turn case is asserted.

## 1. Geometry and parameters

Take just the seven path sites and let \(U_0\le1\) be their second-largest distinct distance, which need not be one. Scaling this restricted set by \(1/U_0\), apply the geometric facts of [2265, §§1–3][2265] before any special minimum premise and [2956, §1][2956]. Its diameter graph is the bare path. Thus \(D<1.194U_0\le1.194\); the five two-step spans are strictly below \(U_0\), as are \(P_0P_4,P_2P_6\), which are neither possible closing nor switch units in the restriction. The alternating vectors \((-1)^j(P_{j+1}-P_j)\) turn strictly in one sense, taken counterclockwise after reflection, with total turn below \(\pi\).

For a selected span \(z=P_{i-1}P_{i+1}<1\), put \(a_0=\sqrt{D^2-z^2/4}, b_0=\sqrt{1-z^2/4}\). The far unit intersection lies beyond \(D\) from the pivot, since \(D-a_0<1/4<b_0\). The near one has displacement \(q=a_0-b_0\), and is the convex combination of the pivot with coefficient \(b_0/a_0\) and each mate with coefficient \((1-b_0/a_0)/2\). All three coefficients are positive. Hence the site is strictly inside the triangle and cannot be a diameter endpoint of \(S\). Applying the two-active-support bound of [2265][2265] to the seven sites and any one selector (second largest distance now one) gives distinctness of the selectors, as in [3148, §1][3148]. No mark hypothesis from that result is used.

The displacement increases strictly with \(z\). Consequently the full turns have the form
\[
                 t,\ s,\ t,\ p,\ t,\qquad
                 0<t,s,p<\pi/3,\qquad 3t+s+p<\pi .
\]
To obtain a contradiction suppose \(s\ne p\). Reverse the path if necessary and reflect as needed to have \(s<p\) and the chosen sense of turn. Since \(q<2(D-1)/\sqrt3<1\) by integrating the derivative of \(\sqrt{v^2-z^2/4}\) from \(1\) to \(D\), and the unit has rank at most ten in the **original** palette, \(q\ge1/512\). Thus
\[
          1.0015<D<1.194,\quad U=D^{-2},\quad
          1/400<K=1-U<.3,\quad
          \tan(\alpha/2)<1/\sqrt{4D^2-1}<.5769
\]
for every turn \(\alpha\). No rank or ratio property is used on a subset alone.

From now on divide coordinates by \(D\); squares of the diameter and unit are \(1,U\). The even vertices form an oriented chain of three sides, each of length \(x=2\sin(t/2)\). At each side midpoint the corresponding odd vertex and its selector are on the same left normal, at respective heights
\[
           c=\cos(t/2),\qquad h=\sqrt{U-x^2/4},\qquad
           \delta=c-h=K/(c+h)=q/D>0.
\]
Indeed the even side vector is the difference of two successively oriented unit diameter vectors turning through \(t\); their sum points along the left normal. The successive side directions differ by \(t+s,t+p\).

Put \(\gamma_v=(t+v)/2\) for \(v=s,p\). The squared chord over the two sides bounding this gap is
\[
                           L(v)=4x^2\cos^2\gamma_v<U .
\]
Since \(2(t+s)<3t+s+p<\pi\), we have \(\gamma_s<\pi/4\) and therefore
\[
        2x^2<U,\qquad \tan(t/2)<1/\sqrt7<.378,\qquad
        c+h>\sqrt{7/8}+\sqrt{.7-1/8}>\sqrt2>2x.             \tag{1}
\]
These are strict inequalities on actual configurations.

## 2. Strict orders in one gap

All quantities in this section named as distances are **squares** in diameter units. The distance from the first even endpoint of two sides to the pivot or selector over the second (equally, from the last endpoint to that over the first) gives, respectively,
\[
\begin{aligned}
 F(v)&=1+x^2(1+\cos(2\gamma_v))-2cx\sin(2\gamma_v)=1-H(v),\\
 G(v)&=U+x^2(1+\cos(2\gamma_v))-2hx\sin(2\gamma_v),\\
 H(v)&=4x\sin(v/2)\cos\gamma_v .
\end{aligned}
\]
For example, in coordinates along the first side the pivot over the second is \((x,0)+(x/2)(\cos(2\gamma_v),\sin(2\gamma_v))+c(-\sin(2\gamma_v),\cos(2\gamma_v))\). Since \(F(v)\le U\), we have \(H(v)\ge K\). By (1),
\[
      F(v)-G(v)=\delta(c+h-2x\sin(2\gamma_v))>0 .
\]
Each of \(F,G,L\) is strictly decreasing in \(v\) on the interval between \(s\) and \(p\). For \(F,G\) the derivative with height \(y=c\) or \(h\) is
\[
    -x^2\sin(t+v)-2xy\cos(t+v)
     =-2x\sqrt{x^2/4+y^2}\cos(t+v-\phi_y),
        \qquad \phi_y=\arctan(x/(2y)).
\]
Here \(t/2=\phi_c\le\phi_h<\pi/2\), and \(t+v<t+\pi/3<\pi/2+t/2\). Thus the cosine is positive. For \(L\) use \(0<\gamma_v<\pi/2\).

Write
\[
          R_c=2c\sin\gamma_v-x\cos\gamma_v=2\sin(v/2),\qquad
          R_h=R_c-2\delta\sin\gamma_v .
\]
To see their geometric role take the two side directions at angles \(-\gamma_v,\gamma_v\). For heights \(y,z\in\{c,h\}\), the difference of points over the two midpoints has components \(x\cos\gamma_v-(y+z)\sin\gamma_v,(z-y)\cos\gamma_v\). Thus the two pivots, a mixed pair and the two selectors respectively have squares
\[
         Y(v)=R_c^2,\qquad A(v)=\delta^2+R_cR_h,\qquad B(v)=R_h^2.
\]
In particular the mixed square is the same for either assignment of the two heights.

The signs and strict inequalities matter. Since \(K\le H(v)\),
\[
 \delta\sin\gamma_v\le
       \frac{2x\sin(2\gamma_v)}{c+h}\sin(v/2)<\sin(v/2)
\]
by (1), hence \(R_c>R_h>0\). The identity for \(R_c\) yields \(x\cos\gamma_v<(2c-\delta)\sin\gamma_v=(c+h)\sin\gamma_v\). Therefore \(\delta\le H(v)/(c+h)<4\sin(v/2)\sin\gamma_v\). We obtain
\[
       B(v)<A(v)<Y(v),\qquad
       Y(v)-A(v)=\delta(4\sin(v/2)\sin\gamma_v-\delta)>0 .
\]
Each of \(B,A,Y\) strictly increases from \(s\) to \(p\): \(R_c\) is strictly increasing and \(R_h\) has derivative \(\cos(v/2)-\delta\cos\gamma_v>0\), since \(\delta<1\) and \(v/2<\gamma_v\). The positivity already proved at \(s\) suffices for the whole intervening interval.

## 3. Remaining squares

Let \(H_0=t+(s+p)/2,\ W=(p-s)/2\), and denote their cosines and sines by \(C_H,S_H,C_W,S_W\). The side directions may be taken as \(-H_0,-W,H_0\). In particular \(2H_0+t<\pi\) gives \(C_H>\sin(t/2)\). Put \(P=C_H+C_W\).

The square \(P_0P_6\) in these coordinates is \(x^2(1+4C_HP)\), by summing the three sides. To compute the squares between the points over the first and last midpoints with heights \(y,z\in\{c,h\}\), use the squared norm of
\[
                  (xP-(y+z)S_H,\ (z-y)C_H-xS_W).
\]
For each height \(y\) the squares from either terminal even vertex to the point over the opposite terminal side are the squared norms of
\[
      \left(x(P+C_H/2)-yS_H,\quad
                    yC_H-xS_H/2\ \pm\ xS_W\right).
\]
These expressions follow by adding the indicated side and normal vectors. Together with \(x^2,\delta^2,U\) and both sets of the six squares \(Y,A,B,L,F,G\), they are all realized nondiameter entries. No claim that different expressions yield distinct values is needed beyond the orders proved above.

## 4. Exact exclusion

The [checker](verify.py) uses integer endpoints on scale \(M=2^{26}\). The starting box for \(T=\tan(t/2),a=\tan(s/2),b=\tan(p/2),K\) has lower endpoints \(0,0,0,\lfloor M/400\rfloor\) and upper endpoints \(\lfloor .378M\rfloor,\lfloor .577M\rfloor,\lfloor .577M\rfloor,\lfloor .3M\rfloor+1\). These strictly cover the angular bounds above. For \(a<b\) exclude \(\inf a\ge\sup b\) and otherwise narrow the upper \(a\) and lower \(b\) accordingly. The half-angle cosine and sine at tangent \(v\) are \(1/\sqrt{1+v^2},v/\sqrt{1+v^2}\), computed by endpoint monotonicity. Their complex products give the sum and difference angles in §§2–3. For \(V=\tan(v/2)\) use
\[
 H(v)=8TV(1-TV)/((1+T^2)(1+V^2)).
\]
The upper endpoint of \(K\) may be lowered by \(K\le H(s),H(p)\), \(2x^2\le1-K\), and the fact that \(Y(p),L(s),L(p)\) and the terminal even chord square do not exceed \(1-K\). The height radicand is positive by the scale and tangent bounds. Operations use all endpoint products, squares including a possible zero, outward reciprocals for positive denominators and integer square roots with one unit added to the upper bound.

Every measured square is positive and at most \(U\), so its rank is at most ten (the strictly larger diameter occupies one more). Intersect the interval with \([0,\sup U]\), rejecting empty intervals or nonpositive upper endpoints. For any predecessor with upper endpoint \(e\) below the current lower endpoint \(l\), require the current rank to exceed its predecessor's by at least the least \(j\ge1\) with \(4^j e\ge l\). This is the original squared-ratio bound. Each strict order in §§1–2 also forces one rank step, even for overlapping enclosures. The code additionally compares \(x^2\) with \(Y(v)\) whenever \(T,V\) are strictly ordered by the endpoints. An incompatible strict interval order is impossible.

Starting all rank lower bounds at one, repeatedly propagate these weighted inequalities. Each update is valid by induction. Exceeding ten rejects; if the checker stops after twelve passes without rejection the box remains live. A live box bisects the longest side at its floor midpoint, first on ties, retaining both closed children. Work, depth or precision exhaustion raises an error. The [replay](replay.txt) closes 13,385 nodes at depth at most 25 with zero unresolved leaves. This excludes \(s<p\), and hence \(p<s\) by reversal.

Finally \(s=p\) gives identical side turns and \(W=0\); reflection in the perpendicular bisector of the middle side interchanges the two end sides and their equal-height points, fixing the middle ones. This proves the theorem. \(\square\)

**Reproduction.** Run `python3 -IB verify.py | cmp - replay.txt` with the standard library. See the [pinned antecedents](antecedents.tsv). The symmetric family is not decided by this certificate.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3131]: https://github.com/blakestone-x/math/blob/fe91fda3145a75955ace8d71a31ff82082090cef/Erdos-132-convex-lattice/seven-four-common-selection-rank-gap-3131/theorem.md
[3148]: https://github.com/blakestone-x/math/blob/7aa28b07765b991132eea68e75922198a6d9d934/Erdos-132-convex-lattice/induced-seven-second-rank-vacancy-3148/theorem.md
