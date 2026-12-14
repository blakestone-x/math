# Every minimizing three-area partition of a rectangle has connected labels (3074)

## Abstract

For arbitrary positive prescribed areas, we prove that a least-perimeter partition of a free-wall rectangle into three labels has one connected chamber of each label. The interface graph consists either of two unbranched crosscuts or of a single Y. The argument first reduces a hypothetical two-triple tree to a small least area, then exhausts the cyclic wall incidences. In the remaining three-wall pattern, an exact common-circle identity forces congruent end wedges. Such a pair is either excluded by a negative second variation or too expensive by reflection. This is a topology theorem; it does not select the winning geometry for every area vector.

## 1. Statement and inputs

Scale the shorter side to one. In \(Q=(0,W)\times(0,1)\), \(W\ge1\), fix three positive label areas
\[
                        0<m\le n\le l,\qquad m+n+l=W .
\]
Minimize \(L=\tfrac12\sum_i P(E_i;Q)\) over all labeled finite-perimeter partitions modulo null sets. Interfaces count once, walls cost nothing. Labels may a priori consist of any number of pieces. For a physical short side \(h\), divide lengths by \(h\) and areas by \(h^2\) for this normalization.

**Theorem.** Every minimizer has a regular representative in which each label occupies exactly one connected open chamber. Each of these three chambers is a Jordan domain. The entire internal graph (including wall tips but no wall segments) consists of either

* two disjoint unbranched crosscuts, each a perpendicular straight span or a corner quarter-circle; or
* one Y with its three arms ending on the walls.

These are necessary forms, not assertions that every such drawing minimizes. The statement concerns the regular representative, not the literal connectedness of every set obtained by arbitrary null-set changes.

Use the following established inputs:

1. [2673] gives existence and the finite regular representative. The straight or circular true interfaces have positive length and meet only at interior \(120^\circ\) triples of three different labels, or meet open sides singly and perpendicularly, away from corners. Their signed curvatures are the left minus right **label** pressures; disconnected pieces of one label have the same pressure.
2. [3058] gives at most two triples and the necessary graph alternatives for all positive areas. [3062] shows that a Y component must stand alone. Thus with two triples there must be a tree with one joining arc and two wall arms at each end, possibly with corner quarters as separate components.
3. [3065] gives at most two internal graph components, and independence of the area-transfer columns of disjoint positive-load traces. We use the latter only for the two ends of a tree in §6.
4. [3070] excludes a pair of wall arms from the **same triple** ending on one wall in the two-triple case. The two wall arms at either end must therefore contact two different walls.

By [3058, §2][3058] and [3062, §5][3062], with
\[
             K=\sqrt{4\pi/3-\sqrt3},\qquad
             g=\pi/6+\sqrt3/4,\qquad \alpha=1/\pi ,
\]
we have the global comparisons
\[
        L\le2,\qquad L\le1+K\sqrt m,\qquad
        L\le\sqrt\pi(\sqrt m+\sqrt n).                              \tag{1}
\]
The last is a consequence of a comparison using capped floors, not a claim that two arbitrarily large quarters fit. No classification of the minimizing type at a smaller or larger area vector is assumed below.

## 2. A two-triple minimizer would require \(m<3/20\)

Let \(N\) be the number of interior triples and \(\lambda_i\) the whole relative perimeter of label \(i\). Put
\[
 S=m+n,\quad u=\min(1,\sqrt{\pi m}),\quad
 v=\min(1,\sqrt{\pi n}),\quad w=\min(1,\sqrt{\pi S}).
\]
By [3058, §§1–3][3058], the three floors for \(\lambda_m,\lambda_n,\lambda_l\) are \(u,v,w\), respectively. In particular \(w\) accounts for the possibly small **complement** of \(l\), since \(l\ge W/3\ge1/3>\alpha\). The grouped pressure bound and the same convex maximization, this time using the actual length, give
\[
 4\sqrt3\,N\le\sum_i\frac{\lambda_i^2}{a_i}
       \le\frac{(2L-v-w)^2}{m}+\frac{v^2}{n}+\frac{w^2}{l},           \tag{2}
\]
where \(a_i\) are the label areas. Indeed the total excess \(2L-u-v-w\) is nonnegative; its maximizing placement is all at \(m\), because the floor divided by the area is largest there and \(m\) is least. Thus \(2L-v-w\ge u>0\), and any upper bound for \(L\) can be substituted in (2).

Assume \(m\ge3/20\). If \(n\ge1/2\), then \(v=w=1\), and (1) bounds (2) by \(4K^2+4<8\sqrt3\). For
\[
                         3/20\le m\le n\le 1/2
\]
we first establish the comparison \(L\le S+g\) at this lower mass. We adapt [3053, §2][3053], not its conclusion at a different floor.

Write \(I(d)=\int_0^d\sqrt{1-s^2}\,ds\), \(F(d)=I(d)-d\sqrt{1-d^2}\). For \(1/4\le t\le1/2\) set
\[
             N_t=F(t)+F(1-t),\qquad D=S-N_t .
\]
Since \(F'(d)=d^2/\sqrt{1-d^2}\) increases, \(F\) is convex and
\[
 \frac{d^3}{3}\le F(d)\le\frac{d^3}{3\sqrt{1-d^2}},\qquad
 .09<2F(1/2)\le N_t\le F(1/4)+F(3/4)<.22.
\]
Thus \(D>0\). Draw a horizontal stem of length \(D\) from the left wall at height \(t\), with right arms described by
\[
         X=D+\sqrt{1-s^2}-\sqrt{1-d^2},\qquad 0\le s\le d,
\]
where \(s\) measures height from the bottom or top and \(d=t\) or \(1-t\), respectively. The drawing fits since \(W-D=l+N_t>1/3+.09>1-\sqrt7/4\). Its two left areas sum to \(S\). The lower area \(tD+F(t)\) equals \(S/2\ge m\) at \(t=1/2\); at \(t=1/4\) it is
\[
       S/4+3F(1/4)/4-F(3/4)/4 < S/4-.03<m ,
\]
using \(S/4-m=(n-3m)/4\le.0125\). Choose an intermediate height giving the required pair. The cost is
\(D+\arcsin t+\arcsin(1-t)=S+I(t)+I(1-t)\le S+g\)
by concavity of \(I\). This drawing need not be stationary.

For completeness the remaining guards on (2) are:

* If \(S\le\alpha\), then \(n/m\le(\alpha-3/20)/(3/20)<64/25\), so [3058, (1) and §3][3058] gives \(N\le1\).
* If \(S>\alpha,\ n\le\alpha\), then \(v=\sqrt{\pi n},\ w=1\), and \(1/l\le3<\pi\). Bound (2) by
  \[
         \frac{[2(m+n+g)-1-\sqrt{\pi n}]^2}{m}+2\pi .
  \]
  The bracket is convex and positive on the whole triangle \(3/20\le m\le n\le\alpha\). The perspective \(x^2/m\) is convex and increasing in \(x\ge0\). Thus the displayed function is convex, and at the three vertices its values are all below 12.
* If \(\alpha\le n\le1/2\), use
  \[
                   4(m+n+g-1)^2/m+2/n .
  \]
  This function is convex by the same perspective and convexity of \(2/n\). Its values are below \(8\sqrt3\) at all four vertices
  \((3/20,\alpha),(\alpha,\alpha),(3/20,1/2),(1/2,1/2)\).

Consequently (2) excludes \(N=2\) at and above \(m=3/20\).

## 3. The four wall intervals of a tree

Assume for contradiction \(N=2\), so now \(m<3/20\). By §1 take the five-edge tree with at most one additional quarter. For the geometry of the tree alone, temporarily delete any quarter and keep all labels along the tree. This means looking at the tree's own complementary regions, without yet assuming whether the tree is inside or outside a quarter disk, and without attributing any such region's area to an entire label. Before using the areas of the tree regions in §6 we will explicitly rule out an enclosing quarter.

The tree alone cuts out four Jordan regions. In fact the two leaf pairs at the respective triples give disjoint proper crosscuts. They cut off two end regions not containing the central arc, and that arc splits the remaining region in two. Equivalently, each consecutive interval of the cyclic boundary between the four distinct tips bounds a region with the tree path between its ends. The two end regions, bounded by two arms at one triple each, have the same label \(A\), since the joining edge separates fixed labels \(B,C\) and each triple sees all three labels. Call the end regions \(A_1,A_2\). The two other regions \(B,C\) each use the joining edge and a leaf arm from each triple. The notation describes the tree sectors even before any areas are assigned.

Let \(c_1,c_2,c_B,c_C\) be the numbers of rectangle corners on their respective boundary intervals. They sum to four. Since each leaf pair hits two different walls by [3070],
\[
               1\le c_1,c_2\le3.
\]
By relabeling the ends and the other two regions we may assume \(c_1\le c_2,\ c_B\le c_C\). The entire list is
\[
 \begin{array}{c|c}
 (c_1,c_2)&(c_B,c_C)\\\hline
 (2,2)&(0,0)\\
 (1,3)&(0,0)\\
 (1,2)&(0,1)\\
 (1,1)&(1,1)\ \text{or}\ (0,2).
 \end{array}                                                        \tag{3}
\]

For each Jordan region orient its boundary positively, with that region on the left. The signed total smooth turning of its interface arcs is
\[
        2\pi-2(\pi/2)-c(\pi/2)-t(\pi/3)
             =\pi-c\pi/2-t\pi/3 ,                                  \tag{4}
\]
where \(t=1\) for an end and \(t=2\) otherwise. This follows from perpendicular tips, right-angle wall corners and the \(120^\circ\) sectors along the bounding path. In particular the smooth turning on each arc is its length times the corresponding pressure jump from the inside label to its neighbor. This uses only the actual tree arcs and the original pressures. Filling is not being asserted to preserve optimality or volumes.

* \((2,2)\): both leaf pairs are crosscuts between opposite walls. Their lengths are at least one each, plus a positive joining arc, contradicting \(L\le2\).
* \((1,3)\): \(A_1,B,C\) have positive total smooth turning by (4). Each of their three labels would have to exceed some neighboring pressure. This is impossible for a least-pressure label.
* \((1,2)\): \(A_1\) and \(B\) have positive smooth turning, so \(C\) has strictly least pressure. The smooth turning of \(A_2\) is \(-\pi/3\). Its arm against \(C\) contributes positively, so its arm against \(B\) contributes **less** than \(-\pi/3\). Hence \(B\) has strictly highest pressure. The same arm alone contributes **more** than \(\pi/3\) for \(B\), whose other contributions are positive. But its total in (4) is exactly \(\pi/3\).

It remains to handle \((1,1)\).

## 4. All four wall gaps contain one corner

Here the paired end regions occupy opposite corners. By choosing the axes and reflecting, write the triples as \((x,y)\) and \((W-X,1-Y)\), where \(x,y,X,Y>0\) are the respective distances to their two incident walls. Write \(e\) for the sum of the four leaf-arm lengths, \(s\) for the joining length and \(P\ge0\) for the length of any quarter. Then
\[
 e\ge x+y+X+Y,\qquad
 s\ge\frac{W+1-x-y-X-Y}{\sqrt2}
    \ge\frac{W+1-e}{\sqrt2}.
\]
The second estimate is just projection onto the unit diagonal, valid even for a negative projection. Since \(\lambda_A\le e+P\) and every whole-label perimeter is at least \(u=\sqrt{\pi m}\) by §2,
\[
        L=e+s+P\ge \sqrt2+(1-1/\sqrt2)\sqrt{\pi m}>1+K\sqrt m .
\]
For the strict inequality, \(0<m<3/20\) and
\[
       \big(K-(1-1/\sqrt2)\sqrt\pi\big)\sqrt{3/20}<\sqrt2-1 .
\]
This contradicts (1), with no equality or pressure assumption on the four arms.

## 5. The remaining wall order forces congruent ends

Now \(c_1=c_2=1,\ c_B=0,\ c_C=2\). The interval for \(B\) lies on a single wall. Its two ends are tips from opposite triples. On either side of this interval the end regions each run through one corner. Hence they occupy the two adjacent corners at the ends of this wall; the other two tips lie one each on the two other sides incident to these corners. Orient the common wall as the bottom, of length \(D\) (either rectangle side length). Number the triples left and right according to the **wall corners** of their end regions, not an assumed order of the actual junction abscissae.

The end regions and \(B\) have positive smooth turning by (4), so \(C\) has strictly least pressure. Set
\[
       a=p_A-p_B,\qquad b=p_A-p_C>0,\qquad d=b-a=p_B-p_C>0 .
\]
Work at either end \(i=1,2\) in coordinates with that wall corner as origin, abscissa pointing inward along the bottom, ordinate upward. Thus the second coordinate system is a reflection and translation of the first. Let the junction be \((x_i,y_i)\) in its own coordinates. Write \(\beta_i\) for the signed turn of the bottom arm against \(B\) on the positive boundary of \(A_i\) (from bottom tip to junction), and \(\gamma_i\) for the turn against \(C\) (from junction to side tip). In these coordinates the region is still on the left under this choice of orientation. By perpendicular tips and (4),
\[
 \begin{gathered}
    -\pi<\beta_i,\gamma_i<\pi,\qquad
    \beta_i+\gamma_i=\pi/6,\\
    \sin\beta_i=a y_i,\qquad \sin\gamma_i=b x_i,\qquad \gamma_i>0 . \tag{5}
 \end{gathered}
\]
Indeed each arm is an embedded circular arc of turn magnitude less than \(2\pi\), or a straight arm; its positive normal displacement to or from its endpoint wall is its length times the sine of its turn divided by that turn. This gives the real turn interval and the sine equations also in the straight limit. Reflection reverses orientation and the positive traversal reverses accordingly, so the jumps \(a,b\) refer to the same labels at both ends.

In the local coordinates the central arc directed from this junction toward the other one starts at bearing
\[
          \eta_i=\pi/3-\gamma_i=\pi/6+\beta_i
\]
modulo \(2\pi\), with \(C\) on the left. Indeed the outgoing side arm begins at \(\pi-\gamma_i\), the outgoing bottom arm at \(-\pi/2+\beta_i\), and the remaining ray is fixed by the three \(120^\circ\) angles. The central curvature in this direction is \(-d\), so its supporting circle has local center
\[
     F_i=x_i+\frac{\sin\eta_i}{d},\qquad
     G_i=y_i-\frac{\cos\eta_i}{d}.
\]
There is only one circle underlying the joining arc, hence
\[
                   F_1+F_2=D>0,\qquad G_1=G_2 .                    \tag{6}
\]
No small-turn condition on this arc is required.

The key identity is
\[
 \begin{pmatrix} bF_i\\ aG_i\end{pmatrix}
       =\frac1d
         \begin{pmatrix}
               b-a/2&\sqrt3\,a/2\\
               -\sqrt3\,a/2& b-a/2
         \end{pmatrix}
         \begin{pmatrix}\cos\beta_i\\ \sin\beta_i\end{pmatrix}.    \tag{7}
\]
Expand the angles in the center expressions and use (5). The matrix before division by \(d\) has orthogonal columns of common squared norm \(b^2-ab+a^2>0\). Thus \(b^2F_i^2+a^2G_i^2\) is independent of \(i\). By (6) and \(b>0\) this gives \(F_1^2=F_2^2\), and the positive sum gives \(F_1=F_2=D/2\). Invertibility in (7) now gives equal sines and cosines, hence \(\beta_1=\beta_2\) by (5). The center expressions then give both \(x_1=x_2=x\) and \(y_1=y_2=y\). There is no division by \(a\), so this includes a straight bottom arm.

Write \(\beta,\gamma,\eta\) for the common angles. Corresponding leaf arms have identical local geometry: the normal displacements, turns and terminal wall directions determine the lengths and the arcs, also for zero turn. Thus the two filled end regions are reflections in the vertical midline. In particular \(x<D/2\): otherwise a side arm joining its side to its junction would meet the midline, and its reflected partner would share that point, contradicting disjointness of the two arms. Consequently
\[
                       \sin\eta=d(D/2-x)>0.                       \tag{8}
\]

## 6. Congruent ends cannot minimize

Let \(s_B,s_C\) be the lengths of one end's bottom and side arms. The two \(A\)-traces formed by the distinct leaf pairs are edge-disjoint, and each has the same area-transfer column
\[
                     s_B(e_A-e_B)+s_C(e_A-e_C)
\]
with \(e_A,e_B,e_C\) coordinate vectors of the three labels. Their common load in [3065, (1)][3065] is
\[
                       \mathcal D=a^2s_B+b^2s_C+(a+b)/\sqrt3 .
\]
Indeed each leaf arm has just one triple endpoint. If \(\mathcal D>0\), independence in [3065] is contradicted. Thus \(\mathcal D\le0\). In particular \(a<0\) since \(b>0\). The nonpositive case, including zero, needs a different argument.

Put \(\rho=-a/b>0,\ t=-\beta>0\). By (5), \(\gamma=\pi/6+t<\pi\), and (8) gives \(\sin(\pi/6-t)>0\). Hence \(0<t<\pi/6\). We have
\[
 s_B=\frac{t}{\rho b},\qquad s_C=\frac{\gamma}b,\qquad
 0\ge\mathcal D/b=\gamma+1/\sqrt3-\rho(1/\sqrt3-t).
\]
Since \(t<\pi/6<1/\sqrt3\),
\[
              \rho\ge\frac{\gamma+1/\sqrt3}{1/\sqrt3-t}
                  >1+\frac{\pi}{2\sqrt3}>\frac32 .
\]
Let \(L_T\) be the tree length and \(E=2s_B\) its total \(A\)-\(B\) interface length. As \(L_T>2s_C\),
\[
      \frac{E}{L_T}<\frac{t}{\rho\gamma}
                       <\frac1{2\rho}<\frac13<\sqrt2-1 .           \tag{9}
\]

For the tree alone write \(U\) for the sum of the two end areas and \(V\) for the area of \(B\). Each end has area \(U/2\) by §5 and touches just the two adjacent walls. Region \(B\) touches only the bottom. Reflecting each end across its two walls gives relative perimeter at least \(\sqrt{\pi U/2}\) per end; reflecting \(B\) across its wall gives at least \(\sqrt{2\pi V}\). These are the planar isoperimetric inequality on four or two copies, with wall contributions canceled by the reflections. The sum of the two labels' relative perimeters in the tree drawing is \(L_T+E\), since each \(A\)-\(B\) interface counts twice and every other tree interface once. Hence by (9),
\[
                 \sqrt\pi(\sqrt U+\sqrt V)
                  \le\frac{L_T+E}{\sqrt2}<L_T .                    \tag{10}
\]

Finally the tree here contacts both the left and right walls. A separate quarter could not contain it, since the quarter disk meets only two adjacent walls. There is at most one such quarter, by [3065]. Set \(P\) equal to its length, or zero if absent. Its disk has area \(C_q=P^2/\pi\). Filling that disk with the host label gives precisely the tree drawing used in (10). Relative to that drawing the original partition transfers just \(C_q\) from one label to one other label, with no assumption on which labels. At most one of the actual \(A,B\) areas increases, by at most \(C_q\). Since \(m,n\) are the two smallest **whole** areas,
\[
 \sqrt m+\sqrt n\le\sqrt{|A|}+\sqrt{|B|}
               \le\sqrt U+\sqrt V+\sqrt{C_q}.
\]
Combining this with (10) gives \(\sqrt\pi(\sqrt m+\sqrt n)<L_T+P=L\), contradicting (1). The final row of (3) is exhausted.

## 7. From triple count to connected labels

Thus \(N\le1\) at every positive area vector. For \(N=1\) the Y stands alone by [3062]; its three distinct tips and one embedded triple cut out three Jordan regions by successive crosscuts. All three labels occur, one per region.

For \(N=0\) the graph consists of at most two spans or corner quarters by [3058] and [3065], and every component is a simple proper crosscut. There must be exactly two: zero or one could not accommodate three positive labels. The first crosscut divides the rectangle into two Jordan domains. The second, with distinct tips away from the first and interior disjoint from it, cuts one of those into two Jordan domains. This includes nested quarters at one corner, quarters at different corners, a quarter beside a span, and the parallel cuts leaving a slab between them. Each of the three resulting open regions carries a single label; positivity of all three prescribed areas forces distinct labels. This is the connectedness assertion regardless of which of these forms actually wins. There is no extra contact, zero-length arm, tip on a corner or pinched chamber to include under [2673].

## 8. Checks and scope

Run `python3 -IB verify.py | diff -u replay.txt -` for rational enclosures of the constants and all vertex guards in §2, the strict projection in §4 and the algebraic coefficient check of (7). These checks do not replace the geometric exclusions. Exact repository dependencies are listed in [sources.tsv](sources.tsv). Earlier [3053] determines minimizing branches when the smallest normalized mass is at least \(1/\pi\); here the comparison in §2 is established explicitly at the new floor, and the final topology statement has **no** mass floor.

The disk in [Cañete and Ritoré][disk] and the infinite strip and rectangular cylinders discussed by [Corneli et al., Corollary 6.5 and Remark 6.6][corneli] have different wall conditions from a finite free rectangle. [Sroysang and Wichiramala][rects] constrain the components in a planar enclosure to be rectangles, not the present problem with a rectangular container and curved interfaces. No historical priority or external peer review is claimed. The theorem neither computes the full unequal-area phase diagram nor supplies quantitative stability.

[disk]: https://arxiv.org/abs/math/0307207
[corneli]: https://arxiv.org/pdf/math/0308262
[rects]: https://thaijmath.com/index.php/thaijmath/article/view/68

[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[3053]: https://github.com/blakestone-x/math/blob/9206ed30b3565c7377de7b2a47da0c741bbcbe66/equal-area-square-partitions/three-area-phases-above-cut-floor-3053/theorem.md
[3058]: https://github.com/blakestone-x/math/blob/aa2b60ae55a91951c5ad57cbb51182698158da1b/equal-area-square-partitions/three-label-two-triple-bound-3058/theorem.md
[3062]: https://github.com/blakestone-x/math/blob/6c2f4ae613e87e02b7390b95d023c4128074c814/equal-area-square-partitions/isolated-y-three-label-3062/theorem.md
[3065]: https://github.com/blakestone-x/math/blob/d7b25b76531c4f8d07ef9340d9eb3289793538c6/equal-area-square-partitions/pressure-trace-component-independence-3065/theorem.md
[3070]: https://github.com/blakestone-x/math/blob/8af00c7741cb501f9ac9a031fbbbd4df4cdc6f5b/equal-area-square-partitions/no-same-wall-terminal-pair-3070/theorem.md
