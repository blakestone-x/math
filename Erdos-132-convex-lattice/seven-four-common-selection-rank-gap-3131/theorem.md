# Four equal selected displacements force a rank gap on a seven-path (3131)

**Abstract.** Four marked turns cut the seven-vertex path into two regular circular pieces joined at a single free turn. A three-variable exact cover uses the weight of a distance gap, not only the number of visible lengths. This rules out every choice of four equal selected displacements in an eleven-distance failure without a displacement threshold.

Let a finite planar set have greatest two distinct distances \(D>1\) and one. Suppose seven distinct sites \(P_0,\ldots,P_6\) form an induced diameter path: \(P_jP_{j+1}=D\) and nonconsecutive pairs have length at most one. A selection at \(1\le j\le5\) is an actual diameter-isolate \(Y_j\) with \(Y_jP_{j-1}=Y_jP_{j+1}=1\). Its displacement is \(Y_jP_j\).

**Theorem.** Suppose four distinct internal pivots have selections of one common displacement \(q\). If the ratio of each realized distance to its immediate predecessor in increasing order is at most two, then there are at least twelve distinct distances.

Equivalently, with at most eleven distinct distances, some pair of consecutive realized distances has ratio greater than two. The ratios concern the **whole set**, not just the eleven marked sites. There is no assumption that \(q\) is minimal, that the marked pivots are consecutive, that the full diameter graph is a forest, or that \(q\) exceeds a positive guard.

**Rarity corollary.** With at most eleven distances and these marked sites, there are at least two rare distances, where rare means occurring on at most \(n\) unordered pairs of an \(n\)-site set. Indeed the diameter is rare by the planar diameter bound, and [1319][1319] gives a next-distance ratio strictly below two after each rich length. This forces the lower member of the gap to be a second rare length. For \(n\le24\) the distance-count restriction is unnecessary: a failure with twelve or more lengths would need \(\binom n2\ge6+11(n+1)\), false in this range. In particular, in a failure at orders 23 or 24 no four internal pivots on such a path can be selected at the same displacement. This does not exclude three selections or four unequal displacements.

For comparison, [2822][2822] concerns four **consecutive** common selections on six path sites under a ten-label bound and \(q\ge1/13\). Here the seventh vertex and the global ratio condition are essential inputs to the proof; no classification or completion result for small palettes is assumed.

## 1. Two circular pieces at one free turn

Mark four pivots, ignoring any fifth selector, and let \(M\) be the unmarked pivot index. By reversal it suffices to take \(M=1,2,3\), corresponding to marked sets \(2345,1345,1245\). These include the reflections of \(1234,1235\). All four selectors are distinct: apply the positive-disk-arc argument in [2265, §§1–2][2265] to the seven path vertices and an individual selecting site, *before* any minimum hypothesis. The restricted diameter graph is the bare path plus this isolate, and an isolate has at most two active unit supports. The distinct marked pivots require distinct pairs of supports.

By the path argument in [3055, §2][3055] the vectors \(E_j=(-1)^j(P_{j+1}-P_j)\) rotate strictly in one sense with full turn below \(\pi\), each turn in \((0,\pi/3)\). Reflect so the turns are positive. For a marked turn of span \(x=P_{j-1}P_{j+1}\le1\), the far unit-circle intersection is farther than one from \(P_j\). The near intersection gives
\[
                 q=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
\]
This increases strictly with \(x\) by rationalization, so the four marked turns have a common angle \(t\), with \(x=2D\sin(t/2)\). Write \(y\) for the remaining turn. In particular
\[
                  0<t<\pi/4,\quad 0<y<\pi/3,\quad 4t+y<\pi .
\]
The four cross distances between the endpoints of \(P_0P_1\) and \(P_4P_5\) are at most one. Their mean square is \(D^2/2\) plus the square of the distance between the two midpoints, giving \(D^2\le2\).

Put \(R=D/\sqrt{2(1+\cos t)}\). All the following coordinates are in units of \(R\). With the unmarked pivot at \(1\) in the complex plane and after a rigid motion, write \(Z_j=(-1)^j e^{ijt}\). For \(i=1,\ldots,M\) and \(j=1,\ldots,6-M\) we have
\[
 P_{M-i}=Z_{-i},\qquad P_M=1,\qquad
 P_{M+j}=1+e^{i(y-t)}(Z_j-1).                                       \tag{1}
\]
Here \(i\) in an exponential denotes the imaginary unit. Indeed the unbent model \(Z_j\) has the required spoke lengths and alternating vectors turning by \(t\); rotating the right part about 1 by \(y-t\) changes just the unmarked turn. Successive displacements then determine the path.

Each marked pivot on its own piece has mate midpoint on the radius through the pivot, on the other side of the circle center. The near intersection therefore replaces its \(Z\) by \(\lambda Z\) in (1), with \(\lambda=1-q/R\). This holds even at the first marked pivot next to \(M\), since its shared mate \(P_M\) belongs to both pieces. We have \(0<\lambda<1\), as \(R>1/2\) and
\(q\le(\sqrt7-\sqrt3)/2<1/2\). This is the two-piece version of the concentric construction of [2816][2816].

## 2. Squared distances to be tested

Use squared units \(R^2\) and put
\[
 A_h=2-2(-1)^h\cos(ht),\qquad
 B_h=\lambda^2 A_h,\qquad C_h=(1-\lambda)^2+\lambda A_h,\qquad
 U=C_1.
\]
Here \(A_1=D^2/R^2,\ U=1/R^2\). The longer piece (right, up to a tie) supplies
\[
       A_1,\ldots,A_{6-M};\qquad B_1,\ldots,B_{4-M};
                     \qquad C_0,\ldots,C_{5-M}.
\]
They cover all distances within either piece: the \(A\)'s use path pairs, \(B\)'s use selector pairs, \(C\)'s use mixed pairs. Each displayed lag occurs, including mixed lag zero at a marked pivot.

For a cross pair at offsets \(-i,j\) let \(a,b\in\{0,1\}\) indicate path site (0) or selector (1) on the left and right. The end indices \(i=M\) and \(j=6-M\) admit only 0 on their respective sides. Write \(F_{h,0}=A_h,\ F_{h,1}=C_h\), and
\[
                    W_k=(-1)^k\cos(y+(k-1)t),\quad 0\le k\le6.
\]
Subtract the common pivot in (1) and expand the squared difference. This gives
\[
 F_{i,a}+F_{j,b}-
     2\left(\lambda^{a+b}W_{i+j}+W_0-\lambda^a W_i-\lambda^b W_j\right).
                                                                         \tag{2}
\]
In particular the path pair across the unmarked turn, \((i,j,a,b)=(1,1,0,0)\), has squared distance \(2A_1(1-\cos y)\), used directly. Every cross value is positive and at most \(U\), since each path pair across the pivot is nonconsecutive and every selector is a diameter-isolate.

## 3. Gap-weighted rank certificates

Suppose for contradiction that at most eleven distances occur. Index their squares, in the present common scale, by increasing ranks starting at 1. Each successive square is at most four times its predecessor. If two squared-distance enclosures \(I,J\) are strictly ordered with \(0<\sup I<\inf J\), a lower bound on their rank difference is the least positive integer \(w\) such that
\[
                         4^w\sup I\ge\inf J .                         \tag{3}
\]
This pays for any necessary intermediate ranks even if their pairs use unmarked sites. Equality at a factor of four uses the smaller admissible weight.

Sort enclosures by upper endpoint, discarding repeated identical intervals (one representative is enough). Assign to each interval the maximum of 1 and the previously assigned bound plus the edge weight (3), over all strictly separated predecessors. By induction each assigned number is a lower bound on its true rank. An interval with upper endpoint at most zero is impossible, and a bound of twelve or more contradicts the assumed palette. The test need not discover all inconsistencies in a box. It uses no numerical logarithms.

## 4. Exact cover and reproduction

Write \(T=\tan(t/2)\), \(V=\tan(y/2)\). The intervals in the checker have integer endpoints in units of \(1/S\), \(S=2^{22}\), with products rounded outwards using the four corner products. At a grid endpoint \(u/S\) of a half-angle tangent range, the corresponding unit complex number has exact numerator \(S^2-u^2+2iSu\) and denominator \(S^2+u^2\). Products and powers of these triples give exact cosines and sine signs at the needed endpoints before directed rounding.

The cover includes \(T\in[0,5/12]\), \(V\in[0,3/5]\), with the upper endpoints rounded up; \(\sqrt2-1<5/12,\ 1/\sqrt3<3/5\). All \(ht\) for \(1\le h\le5\) and \(y+(k-1)t\) for \(1\le k\le6\) stay in \([0,2\pi)\) even on these outer ranges, by \(\arctan x\le x\). The least cosine is therefore at an endpoint or at \(\pi\), included whenever the endpoint sine signs go from nonnegative to nonpositive. The largest is at an endpoint. For \(y-t\in(-\pi,\pi)\), the smallest cosine is at an endpoint and the largest is 1 if zero is included, otherwise at the endpoint nearer zero. The sign of the sine of the lower argument of \(4t+y\) rules out a box when even this lower endpoint exceeds \(\pi\).

The third coordinate is \(\lambda\in[0,1]\). Test the diameter cap \(A_1\le2U\) and \(A_h\le U\) for \(h\ge2\) in the side list. Apply §3 first to this list, then after adjoining (2); the cross enclosures are intersected with \([0,\sup U]\), rejecting an empty interval or a nonpositive upper endpoint. If undecided, bisect a longest coordinate into two closed intervals, using the first longest coordinate and the floor midpoint in grid units. Work or depth exhaustion and an unsplittable live interval raise an error, not a rejection.

The [checker](verify.py) visits respectively **16,525, 18,931 and 32,691** boxes for \(M=1,2,3\), all to depth at most 27. All three trees have zero open leaves. Thus under the ratio condition no eleven-label realization exists. \(\square\)

Run `python3 -IB verify.py | cmp - replay.txt` with the Python standard library. The [replay](replay.txt) lists the leaf counts by reason. The [sources](antecedents.tsv) pin the five cited texts.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2816]: https://github.com/blakestone-x/math/blob/f886aef30b241aa9cd301d2273f948830b90a5dc/Erdos-132-convex-lattice/concentric-all-pair-seam-normal-form-2816/theorem.md
[2822]: https://github.com/blakestone-x/math/blob/3491fbf8d9a6505e05ea3e4365b859d70cfd056b/Erdos-132-convex-lattice/four-equal-seam-run-heptagon-2822/theorem.md
[3055]: https://github.com/blakestone-x/math/blob/e10426bede68a52dc9f0df8520f66baa08d2bd78/Erdos-132-convex-lattice/sharp-odd-path-diameter-ratio-3055/theorem.md
