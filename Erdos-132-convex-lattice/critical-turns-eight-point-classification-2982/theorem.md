# Four exceptional eight-point configurations at a critical pair of turns (2982)

This is a local classification by the **number of distinct lengths**. The main theorem has no population, multiplicity, or successive-ratio hypothesis. The last section gives a separate consequence for two components of a diameter forest.

## 1. The eight points and the sharp angle

Use
\[
 D\ge21/20,\quad x=\sqrt{D(D-1)},\quad
 z=x/(2D),\quad \alpha=2\arcsin z,\quad
 s=\tfrac12\sqrt{(D-1)(3D+1)} .
\]
The four outer points, written with the middle edge horizontal, are
\[
 P_0=(D/2,0),\quad P_1=(-D/2,0),\quad
 P_2=(1/2,s),\quad P_3=(-1/2,s).
\]
Their path in order is \(P_2,P_1,P_0,P_3\); each edge has length \(D\), both two-step spans are \(x\), and the closing length is one. Assume \(D\le4/3\) in defining the remaining formulas; this upper bound is **automatic** from the conditions on the exterior edge below.

Put
\[
 R=\frac{D}{2\sqrt{1-z^2}},\qquad O=(0,Rz),\qquad
 m=D\sqrt{1-z^2}-\sqrt{1-D^2z^2},\qquad
 \lambda=\frac{1-m^2}{D^2},\quad V=\lambda D.
\]
Complete the six-point core by the two inner points
\[
               P_{4+i}=O+\lambda(P_i-O)\qquad(i=0,1).
\]
These points have unit distance from both path neighbors of their respective middle vertices. Here \(m\) denotes the actual radial displacement of these two points; we do **not** assume it is the minimum distance.

Take a further edge \(AB\) of length \(D\), with each of its endpoints at distance at most one from each of the six points. Write \(h\) for the **absolute cosine** of the angle between this edge and the middle edge. Require eight distinct points and
\[
                              h\ge1/8.
\]
Name the higher endpoint \(A\), and reflect the picture left to right if needed (reindexing the symmetric core) so \(A_x\ge B_x\). For a horizontal edge choose either endpoint and reflect if needed. The sum of the vectors \(P_0-P_1\) and \(A-B\) is also the sum of \(P_0-B\) and \(A-P_1\), so
\[
                  D^2(1+h)\le2,\qquad D\le4/3.
\]
Thus all displayed radicals are defined, \(0<z\le1/4,\ 0<\alpha<\pi/6\), and
\(D=(1-4z^2)^{-1}\). Here and below angles are in radians from the positive horizontal axis when describing bearings; the strict upper bound on \(\alpha\) follows from \(\sin(\pi/12)>1/4\).

**Theorem.** Under these conditions the eight points realize at least eleven distinct positive lengths **except for exactly four configurations**, up to the declared symmetries and rigid motion. In each exception \(h=z\), and \(A,B\) lie on the circle about \(O\) of radius \(R\). Use
\[
 T=2R^2(1+\sin(3\alpha/2)).
\]
The exceptions are as follows. The interval entries give strict bracketing endpoints in units of \(1/10000\).

| Case | Condition | Bracket for \(z\) | Bearings of \(A,B\) at \(O\) | Number of lengths |
|---|---|---|---|---:|
| I | \(\alpha=\pi/9\) | 1736, 1737 | \(\pi/2-\alpha,-\pi/2\) | 9 |
| II | \(m^2+\lambda T=V^2\) | 1664, 1665 | \(\pi/2-\alpha,-\pi/2\) | 10 |
| III | \(\alpha=\pi/11\) | 1423, 1424 | \(\pi/2,-\pi/2-\alpha\) | 10 |
| IV | \(T=V^2\) | 1385, 1386 | \(\pi/2-\alpha,-\pi/2\) | 10 |

In particular \(h>\sin(\pi/18)\) forces at least eleven lengths and the strict threshold cannot be reduced. In I and III the six outer points belong to a regular nonagon and a regular eleven-gon, respectively. The other two cases are specified by unique roots, not approximate equality tests.

## 2. Length identities

Direct substitution puts \(P_0,\ldots,P_3\) on the circle of radius \(R\) about \(O\), at bearings
\[
           -\alpha/2,\quad \pi+\alpha/2,\quad
              3\alpha/2,\quad \pi-3\alpha/2.
\]
For example \(\cos\alpha=(D+1)/(2D)\), \(s=D\sin\alpha\), so the direction of \(P_1P_2\) is \(\alpha\). The defining difference of square roots gives
\[
  D^2-1+m^2=2mD\sqrt{1-z^2},\qquad
  \lambda=1-m/R.
\]
In particular \(0<\lambda<1\), since \(0<m\le (D-1)/\sqrt{1-x^2/4}<1\) by rationalizing. For any point \(Q\) on the circle,
\[
             |Q-P_{4+i}|^2=m^2+\lambda|Q-P_i|^2.                \tag{1}
\]
This proves the unit assertions. In coordinates \(P_4=(V/2,mz),\ P_5=(-V/2,mz)\). The full core and edge \(AB\) use the following six squared expressions, each realized:
\[
              m^2,\quad J=(D-1+m^2)/D,\quad x^2,\quad
              V^2,\quad 1,\quad D^2 ,
\]
where \(J=m^2+\lambda x^2\). Put
\[
       a_i=|A-P_i|^2,\qquad b_i=|B-P_i|^2,\qquad 0\le i<6,
\]
and use three lists
\[
 E=(a_0,a_3,b_0,b_1),\qquad F=(a_4,b_4,b_5),\qquad
 K=(a_1,b_2,b_3).
\]

## 3. Finite reduction to separated groups

The exact integer search [verify.js](verify.js) proves this finite reduction:

> If there are at most ten lengths, \(B_y<0,\ A_y>s\), and at least one of the following four rows has **strict separation** between successive groups. That is, every value in an earlier group is strictly less than every value in any later group.

Each row begins with the two singleton groups \(m^2;J\) and ends with the singleton \(D^2\). Semicolons separate groups. A list name inside parentheses is expanded in place.

\[
\begin{array}{cl}
{\rm I}& (x^2,a_2);\ F;\ E;\ V^2;\ a_5;\ (1,K)\\
{\rm II}& x^2;\ a_2;\ F;\ E;\ (V^2,a_5);\ K;\ 1\\
{\rm III}& x^2;\ b_5;\ (a_2,a_3,b_1);\ (a_4,a_5,b_4);\
       (a_0,a_1,b_0,b_3);\ V^2;\ (1,b_2)\\
{\rm IV}& x^2;\ a_2;\ F;\ E;\ a_5;\ (V^2,K);\ 1 .
\end{array}                                                       \tag{2}
\]

Here is the complete search method. Write
\[
 A=(u,v),\qquad B=(u-Dh,v-D\sqrt{1-h^2}).
\]
The two distances from \(A\) to \(P_0,P_1\) are at most one, so \(|u|\le1-D/2\le1/2,\ |v|\le1\). The root is the full closed box
\[
 [21/20,4/3]\times[-1/2,1/2]\times[-1,1]\times[1/8,1].
\]
Cover all expressions in §§1–2 by intervals. Prune when \(D^2(1+h)>2\) throughout or a cross squared interval misses \([0,1]\); otherwise intersect each of the twelve cross intervals with that closed range. Sort the eighteen squared intervals by right endpoint. Greedily keep an interval if its left endpoint is strictly larger than the preceding kept right endpoint (start below zero). Eleven kept intervals already force eleven different lengths. No equality test or forced choice of label inside overlapping intervals is needed.

For the remaining boxes require both strict height tests throughout and test (2) by comparing the closed hulls of the group intervals. Upon success the box is passed to the analytic argument below, **not** declared feasible or infeasible. If no such row is certified, bisect a widest coordinate (weight four on \(D\)) with the split boundary in both children. Depth or grid exhaustion is a failed assertion, never a decision. The exact run covers 97,649 boxes including internal nodes: 11,229 geometric rejections, 37,464 rank rejections, and \(33,33,57,9\) terminal boxes of the four respective rows. The maximum depth is 36 and there is no unresolved box. The counts of boxes do not count solutions.

The integer grid has denominator \(2^{24}\); interval products take all four signed corners and division uses an outward reciprocal of a strictly positive interval. All integer floors are corrected against the exact numerator, and square-root seeds against squared integers; signed products or correction products outside the safe integer range use BigInt. The root bounds and all operations include endpoints. Branching weights and interval sorting are comparisons of integers. [Reproduction notes](sources.md) give the exact invocation and controls.

## 4. Rigidity on the four rows

In the ten-group rows II, III, IV every group must be constant. In the nine-group row I at most one group can fail to be constant. In particular a row certificate does not assert equalities by numerical closeness.

**Common reflection.** When \(a_0=b_0\) and \(a_4=b_4\), the perpendicular bisector of \(AB\) is the line \(P_0P_4=OP_0\), at angle \(-\alpha/2\). Thus \(A,B\) are reflections across that line. If in addition \(b_0=b_1\), then \(B\) lies on the vertical axis, below \(O\) by the height test. The bearings of \(A,B\) are \(\pi/2-\alpha,-\pi/2\). If instead \(a_0=a_1\), then \(A\) lies vertically above \(O\) since \(A_y>s>Rz\), and the bearings are \(\pi/2,-\pi/2-\alpha\). In each alternative \(A,B\) have equal radius around \(O\), and the chord \(D\) with separation \(\pi-\alpha\) forces that radius to be \(R\). In both cases \(h=\sin(\alpha/2)=z\).

**Row I.** If \(E,F\) are both constant, the first alternative applies. At least one of \((x^2,a_2)\) and \((1,K)\) is constant. In the former case the angle from \(P_2\) to \(A\) at \(O\) is \(\pi/2-5\alpha/2\), giving the same chord as the angle \(2\alpha\); hence \(\alpha=\pi/9\). In the latter case the angle from \(A\) to \(P_1\) is \(\pi/2+3\alpha/2\), with the same chord as the angle \(\pi-3\alpha\) from \(P_2\) to \(P_3\), again giving \(\alpha=\pi/9\). All compared angles are between zero and \(\pi\).

Otherwise both \((x^2,a_2)\) and \((1,K)\) are constant. The two unit distances \(BP_2=BP_3=1\) give \(B=(0,s-\sqrt3/2)\) by the height test. We have \(AP_1=1,\ AP_2=x\). If \(\beta\) is the bearing of \(P_2A\), then
\[
 \cos(\beta-\alpha)=\frac{1-D^2-x^2}{2Dx}
                  =-\sin(3\alpha/2)
\]
using \(x=2Dz,\ 1/D=1-4z^2\). The alternatives modulo \(2\pi\) are \(\beta=\pi/2+5\alpha/2\) and \(-\pi/2-\alpha/2\). The latter is impossible since \(A_y>s\). Now \(|AB|=D\) gives
\[
     D^2=1+x^2+2x\cos(\pi/6+5\alpha/2).
\]
The last cosine must be \((D-1)/(2x)=z\), hence \(\alpha=\pi/9\) by strict monotonicity of cosine on \([0,\pi]\). These formulas give the same configuration: the above-\(P_2\) intersection \(A\) and the below-axis \(B\) were uniquely fixed by the four prescribed lengths and the height signs, and the first alternative at \(\pi/9\) has exactly those lengths and signs.

**Rows II and IV.** Here \(E,F\) are constant, giving the first reflection alternative. Consequently all three entries of \(K\) are \(T\) (their angle is \(\pi/2+3\alpha/2\)), and \(a_5=m^2+\lambda T\) by (1). Row II requires this last value to equal \(V^2\), whereas row IV requires \(T=V^2\).

**Row III.** The second reflection alternative applies. The angle between \(B\) and \(P_2\) is \(\pi/2+5\alpha/2<\pi\), and \(b_2=1\). Thus \(\pi/2+5\alpha/2=\pi-3\alpha\), so \(\alpha=\pi/11\).

## 5. Existence, uniqueness of scalar roots and distinctness

Throughout \(0<z\le1/4\), \(D,R,x\) strictly increase. So does \(m\): the difference \(\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}\) is strictly increasing in each variable for \(D>1,\ x>0\) here. Hence \(\lambda,V\) decrease, while \(T\) strictly increases. In II the equation is
\[
             T=1-m^2-m^2/\lambda ,
\]
with strictly decreasing right side. In IV the right side \(V^2\) also strictly decreases. In I the equation \(\sin(3\alpha/2)=1/2\) singles out \(\pi/9\). In III the chord equation \(2R^2(1+\sin(5\alpha/2))=1\) is strictly increasing on its left and singles out \(\pi/11\) by the angle comparison. In terms of \(z\) the two sines are exactly \(3z-4z^3,\ 5z-20z^3+16z^5\), respectively.

The root tests in [verify.js](verify.js) verify strict opposite signs at the rational endpoints in §1. Thus each root exists and is unique. At a root use the indicated reflection construction. For the first alternative \(A=(Dz,R(z+1-2z^2)), B=(0,R(z-1))\); for the second, \(A=(0,R(z+1)), B=(-Dz,R(z-1+2z^2))\). These give \(AB=D\) and the stated heights. In the first alternative the four entries of \(E\) use the common angle \(\pi/2-\alpha/2\); those in \(F\) correspond via (1) to this angle. We already verified \(K\) and the remaining equalities. In the second alternative \(a_2,a_3,b_1\) have angle \(\pi/2-3\alpha/2\), and \(a_0,a_1,b_0,b_3\) have angle \(\pi/2+\alpha/2\); (1) gives the three associated equal mixed entries. This proves all claimed within-group equalities analytically. On each whole root bracket the checker verifies the **unclipped** group separations, all pair distances positive, all nonunit groups below the unit group (except the diameter), and the lower bounds on \(h,D\). Together with the proved equalities this checks all cross distances at most one and gives exactly the stated label counts, not merely upper bounds.

## 6. Consequence for a second nonstar component

In a finite planar set whose two largest distinct lengths are \(D\ge21/20\) and one, suppose the diameter graph is a forest. Assume one component has an actual diameter path \(L,U,W,K'\) on four distinct sites, with
\[
          LW=UK'=x=\sqrt{D(D-1)}.
\]
Suppose further that an original diameter-isolate is unit from \(L,W\) and another is unit from \(U,K'\). If **another** component is a nonstar then at least eleven lengths occur in the original set.

Indeed the forest forbids \(LK'\) at the diameter, and a diameter external to the path has both its endpoints at distances at most one from all six named sites. The external edge and \(UW\) imply \(D\le\sqrt2\) by orienting one for a nonnegative dot product and exchanging endpoints. Normalize \(W=P_0,\ U=P_1\); then \(L,K'\) must lie on the same side of \(UW\) since otherwise their squared separation would be \(1+4s^2>D^2\). They are exactly \(P_2,P_3\) up to reflection. For each unit-support pair, the two possible unit-circle intersections have distances from the common pivot \(\sqrt{D^2-x^2/4}\pm\sqrt{1-x^2/4}\). The far one is impossible for an isolate. In particular the near ones are distinct (already a common one would lie at unit distance from \(U\), whereas the near displacement from \(U\) is below one). The sharper bound \(D\le4/3\) follows next, so (1) identifies the near points as the two specified inner sites.

In the external nonstar take any simple diameter path of three edges. With its central edge from \((0,0)\) to \((D,0)\), the other two endpoints have forms \(D(\cos a,\sin a)\) and \(D(1-\cos b,\sin b)\) after reflection, with \(0<a,b\le\pi/3\). Indeed the two-step chords are at most \(D\), giving the angle bounds. If the ordinates have opposite signs, the squared distance between the two endpoints divided by \(D^2\) is
\[
   1+2(1-\cos a)(1-\cos b)+2\sin a\sin b>1 .
\]
The two outer edges cross properly: their endpoints lie on opposite sides of each other's lines, as is seen from \(\sin(a+b)>\sin a,\sin b\) when \(a,b<\pi/3\). The strict upper bounds follow from the absence of diameter triangles. Hence Ptolemy on this quadrilateral gives
\[
        (2D\sin(a/2))(2D\sin(b/2))\ge D^2-D ,
\]
since the three-edge end distance is at most one (a diameter would close a cycle). Thus \(a+b\ge2\sqrt{1-1/D}\). The smaller projective separation of the outer directions is \(\min(a+b,\pi-a-b)\ge 2/\sqrt{21}\), as \(a+b\le2\pi/3\). At least one must be at projective distance at least \(1/\sqrt{21}\) from the perpendicular to \(UW\); its absolute cosine with \(UW\) is at least \(\sin(1/\sqrt{21})>1/5\) by \(\sin t\ge t-t^3/6\). Use this edge as \(AB\); then \(D^2(1+h)\le2\) implies \(D<4/3\) as promised. Since \(1/5>\sin(\pi/18)\), the eight-site theorem applies.

This corollary does not assert the existence of a marked pair of turns in every diameter forest. Neither it nor the classification alone resolves the rare-distances conjecture.
