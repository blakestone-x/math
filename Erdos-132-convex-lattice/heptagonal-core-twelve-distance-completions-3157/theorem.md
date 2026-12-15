# Completions of a heptagonal selected path with at most twelve distances (3157)

**Abstract.** A ten-site, eight-distance configuration has a diameter path on seven vertices, three equal actual selections and no unit chords at path separation three. There are precisely sixty supersets with at most twelve distances, even if the diameter is allowed to change. Exactly one of them has no consecutive distance ratio exceeding two. It has twelve lengths and only one additional site. A finite linear reconstruction over a real cubic field gives the complete list and the sharp successive-ratio tradeoff.

## 1. A fixed configuration and its extensions

For \(j\) modulo seven, put
\[
 w=2\cos(2\pi/7),\qquad A_j=(\cos(2\pi j/7),\sin(2\pi j/7)),\qquad B_j=wA_j .
\]
Write \(O\) for the origin. Fix the core
\[
 \mathcal C=\{A_0,\ldots,A_6,B_4,B_5,B_6\}.
\]
Set
\[
 U_j=(w-1)A_j,\qquad V_j=(1-w-w^2)A_j,\qquad T_j=(w^2-2)A_j,
 \qquad X=(w^2-w-1)A_5 .
\]

For any finite set \(S\supseteq\mathcal C\) of distinct planar sites, let \(d(S)\) be its number of distinct positive distances and
\[
 R(S)=\max_{1\le i<d(S)}\ell_{i+1}^2/\ell_i^2
\]
where \(\ell_1<\cdots<\ell_{d(S)}\) are those distances. This uses **squared** ratios. All extensions are counted in the fixed coordinates, not modulo symmetries.

**Theorem 1 (complete list).** The possibilities for \(S\setminus\mathcal C\) under \(d(S)\le12\) are exactly the following:

* **At most ten:** any subset of \(\{O,B_0,B_1,B_2,B_3\}\).
* **Eleven:** \(\{U_5\}\) or any nonempty subset of \(\{V_1,V_2\}\).
* **Twelve, one extra site:** any one entry of
  \[
  \begin{array}{ll}
  2A_5,\ (1+w)A_5,\ X;&\\
  T_j & j=0,1,2,3,5;\\
  U_j & j=1,2,4,6;\\
  V_j & j=0,3;\\
  -(w+w^2)A_j,\ (w-w^2)A_j & j=1,2 .
  \end{array}
  \]
* **Twelve, two extra sites:** one of
  \[
    \{T_0,T_3\},\quad\{V_2,B_0\},\quad\{V_1,B_3\},\quad
    \{V_2,V_3\},\quad\{V_1,V_0\},\quad\{O,U_5\}.
  \]

There are respectively \(1,16,15,4,24\) sets with \(8,9,10,11,12\) distinct distances. The largest order is fifteen, attained uniquely by both full heptagons and \(O\). No condition on new diameter or unit edges is imposed.

**Theorem 2 (sharp tradeoff).** For each budget \(k\) the minimum of \(R(S)\) over \(S\supseteq\mathcal C\), \(d(S)\le k\), and its equality cases are
\[
\begin{array}{c|c|l}
 k & \min R(S) & S\setminus\mathcal C\\ \hline
 8,9,10 & 3+5w+2w^2 &\text{every admissible set of extras}\\
 11     & 4+3w+w^2  &\{U_5\}\\
 12     & 1+w+w^2   &\{X\}.
\end{array}
\]
In fact every such extension through twelve distances except \(\mathcal C\cup\{X\}\) has \(R(S)>4\), while \(1+w+w^2<4\). Thus the least possible distance count for an extension in which consecutive **lengths** have ratio at most two is twelve, with a unique extremizer.

**Rarity is not contradicted.** Every listed configuration has two distinct distances each realized on at most \(n=|S|\) unordered pairs: otherwise at least seven distances have multiplicity at least \(n+1\) and another occurs, requiring \(7(n+1)+1>\binom n2\) pairs for \(10\le n\le15\). In particular the sharp twelve-distance ratio example is not a failure of rarity.

## 2. The realized selected path

The identity \(1+\zeta+\cdots+\zeta^6=0\), \(\zeta=\exp(2\pi\mathrm i/7)\), grouped into conjugate pairs, gives
\[
 f(w)=w^3+w^2-2w-1=0 .
\]
Here \(1<w<2\), \(f\) increases on this interval and \(1.246979<w<1.246980\) by substitution. The monic cubic has no rational root, since neither \(1\) nor \(-1\) is one. Thus arithmetic in \(\mathbb Q(w)\) has unique reduced coefficients in \(1,w,w^2\).

Write
\[
 q=(w-1)^2,\quad a=2-w,\quad b=4-w^2,\quad c=1+w+w^2,\quad D=c+1.
\]
In this note \(q,D\) denote **squares**. In increasing order the eight squared distances of the core are
\[
                     q,\ a,\ 1,\ w^2a,\ b,\ 2w^2,\ c,\ D .
\]
Indeed inner pairs at circular index separation \(1,2,3\) give \(a,b,c\). Outer pairs at separations \(1,2\) give \(w^2a,w^2b=c\). Mixed pairs at separations \(0,1,2,3\) give \(q,1,2w^2,D\). These follow from the cosine rule and \(f(w)=0\); the displayed isolating interval certifies the order.

The only diameter edges are the consecutive pairs of
\[
             (P_0,\ldots,P_6)=(A_0,B_4,A_1,B_5,A_2,B_6,A_3) .
\]
After division by \(\sqrt c\), the second largest distance is one. The only units among the displayed vertices are \(P_0P_6\) and \(P_1P_5\); in particular no \(P_jP_{j+3}\) is unit. For \(i=1,3,5\) take \(Y_i=A_{(i+7)/2}\). These three distinct sites have no diameter edge. Each is unit from exactly \(P_{i-1},P_{i+1}\) among the path vertices and displaced by \((w-1)/\sqrt c\) from its pivot \(P_i\). Thus the configuration is realized with genuine selectors. Reflection in the line \(OA_5\) reverses the path and the selector order.

The extra site \(X\) gives just four additional squared distances in the unscaled coordinates:
\[
         qc,\quad 2w^2a,\quad 1-w+2w^2,\quad -4-5w+9w^2 .
\]
Every distance from \(X\) to the core has square below \(c\). Hence this extension preserves the entire diameter graph on the original vertices and all the indicated support and unit roles, with \(X\) isolated in the diameter graph. The same strict bound to the core holds for \(U_5\). The classification, not merely the visible gap of the ten-site core, is needed to conclude that no extension through eleven distances fills the gap.

## 3. Exhaustive linear reconstruction

Let \(L_0\) be the set of eight core squares. Call a square old if it is in \(L_0\). Every additional site \(Q\) has at most four distinct nonold squares to the core, since all eight old ones still occur. We show that every such site occurs in a finite search using only linear systems over the cubic field. We do not assume in advance that \(Q\) has algebraic coordinates.

### Away from the seven axes

Equality of two distances to different \(A_j\)'s puts \(Q\) on a perpendicular bisector. This is one of the lines \(OA_i\): the angular midpoint of the two indices is an integer index modulo seven, since two is invertible modulo seven and the axis is unoriented. Thus off these lines the seven squares to the inner sites are distinct. At least three must be old.

For every triple \(P,Q',R'\) of inner sites and ordered distinct old squares \(r,s,t\), solve
\[
     2(Q'-P)\cdot Q=r-s,\qquad 2(R'-P)\cdot Q=r-t.
\]
Three different sites on a circle are noncollinear. Test the first square \( |Q-P|^2=r \); subtraction then forces the other two. The procedure may also return axis points, which causes no harm.

### On an axis

Include \(O\) separately. Otherwise write \(Q=tA_i\) with real \(t\ne0\), allowing both signs. A core site \(P\) has projection \(p=A_i\cdot P\) and squared radius \(h\) equal to 1 or \(w^2\). The squared distance to \(Q\) is
\[
                            t^2+h-2tp.
\]
For each axis the seven inner sites have four distinct projections. The three outer ones have at least two distinct projections. The two projection sets are disjoint, as checked exactly for all seven axes. On a given ring, distinct projections have distinct squared distances because \(t\ne0\).

* If at least two inner projection classes give old squares, use all pairs of distinct inner projections and distinct old squares. The same enumeration is made for two old outer classes.
* If both rings have an old square, use all mixed projection pairs and all ordered pairs of old squares, **allowing equality**.
* In all these tests two assigned squares \(r,s\), for projections \(p,p'\) and radii squared \(h,h'\), determine
  \[
                     t=(h'-h+r-s)/(2(p'-p)).
  \]
  Test the first assigned square to remove extraneous solutions.
* If none of these tests applies there is at most one old projection class across the two rings. There are at least six classes altogether, and at most four nonold values. At least two classes share a nonold square. They must be on different rings. Enumerate every mixed projection pair with \(r=s\); the same formula for \(t\) now needs no value of that square. This last enumeration may safely retain extra candidates before filtering.

This proves coverage without a circle-intersection sign choice or a missed tangency.

## 4. Exact verification and certificates

The [checker](verify.py) uses \((a_0,a_1,a_2,d)\) for \((a_0+a_1w+a_2w^2)/d\), with positive denominator and common factors removed. Multiplication uses \(w^3=1+2w-w^2\), \(w^4=-1-w+3w^2\). Inversion uses the cross product of the last two rows of the multiplication matrix and asserts the product is one. Points \((x,y)\) encode \((x,y\sin(2\pi/7))\) in physical coordinates; the dot product therefore uses weight \(1-w^2/4\) on the second coordinate. The two linear systems above determine both encoded coordinates in the field. The computation never approximates a circle by sampled points.

The triple reconstruction returns 56 distinct candidate positions after its first-square test; the axis reconstruction returns 118 including \(O\). Reject core sites and any candidate making more than twelve distances together with the core. The two searches then leave four and 26 sites, respectively, with union of size 26. These counts are of positions, not necessarily of off-axis positions in the first search.

The checker recursively appends the 26 candidates in increasing index order, carrying the exact set of squares. Each added point is measured against every earlier point including all core sites. Discarding a set with more than twelve squares cannot discard a permissible superset, since realized distances never disappear. The resulting family is compared for equality with the explicit list in Theorem 1, including the rank categories.

For any needed strict sign of a reduced field element, bound the linear and quadratic terms separately with the rational interval in §2 and clear the positive denominators. Equality is tested by exact reduced tuples; a comparison not certified in either direction raises an error. Sorting each surviving set of squares and comparing consecutive quotients this way proves Theorem 2. This also verifies the strict scale conclusions in §2.

**Reproduction.** With Python 3.10 or later run
```
python3 -IB verify.py | cmp - replay.txt
```
The [transcript](replay.txt) records the check. This classification concerns only supersets of the displayed heptagonal core; it neither classifies all symmetric seven-paths nor settles the general rare-distance problem.
