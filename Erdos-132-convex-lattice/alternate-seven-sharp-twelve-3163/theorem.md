# A sharp twelve-distance bound for three alternate selections on a seven-path (3163)

**Abstract.** Three equal displacements over alternate diameter spans force at least twelve distinct distances if successive length ratios are at most two. There is no assumption on other diameter edges or on unit chords joining the path vertices. The symmetric case reduces to one family on a regular heptagon and two configurations on a regular nonagon. A reconstruction from anchor distances rules out filling the required rank gap. A twelve-distance example shows sharpness.

Let \(S\) be a finite set of distinct planar sites with greatest two distinct distances \(D>1\) and one. Suppose \(P_0,\ldots,P_6\) form an **induced diameter path**: the seven sites are distinct, consecutive distances are \(D\), and every other distance among the seven is at most one. Let \(Y_i\in S\), \(i=1,3,5\), satisfy
\[
          Y_iP_{i-1}=Y_iP_{i+1}=1,\qquad
          P_1Y_1=P_3Y_3=P_5Y_5=q .
\]

**Theorem.** If consecutive distinct lengths of \(S\), in increasing order, have ratio at most two, then \(S\) has at least twelve distinct distances. The bound is attained.

No minimum hypothesis on \(q\), no population hypothesis, and no prescribed extra edges or nonedges outside the path are required. Additional sites may be diameter endpoints. The three specified selections are actual sites, not just available circle intersections.

**Rarity corollary.** With at most eleven lengths this gives two distinct distances of unordered-pair multiplicity at most \(|S|\): the diameter by the planar diameter bound, and the lower member of a forced ratio gap by [1319][1319], as in [3131][3131]. The sharp ratio example is not a counterexample to rarity.

## 1. Reduction to an alternating circular configuration

Assume towards a contradiction at most eleven lengths and the ratio bound on the original \(S\). By [3154, theorem and §1][3154], the five successive turns of the alternating oriented diameter vectors, in the positive sense after reflection, are
\[
   t,s,t,s,t,\qquad 0<t,s<\pi/3,\qquad 3t+2s<\pi .
\]
The three selectors are distinct and strictly inside their respective pivot triangles, hence are not diameter endpoints. The same geometric bounds give
\[
             U=D^{-2},\qquad \tfrac1{400}<K=1-U<.3 .
\]
From now through §3 divide coordinates by \(D\), so the squared diameter is 1 and the next square is \(U\). Set
\[
 \phi=(t+s)/2,\quad p=2\cos\phi,\quad k=p^2,\quad
 x=2\sin(t/2),\quad y=2\sin(s/2).
\]
The even sites form a chain of three equal sides \(x\), successive side directions differing by \(2\phi\). Over the three midpoints the respective odd pivots and selectors are on the left normals at heights
\[
 c=\cos(t/2),\quad h=\sqrt{U-x^2/4},\quad
 \delta=c-h=K/(c+h)=q/D,\quad z=y-2\delta\sin\phi .
\]
Here the even chain is inscribed on a circle of radius \(x/(2\sin\phi)\). With its center as origin and \(e(v)=(\cos v,\sin v)\), we may take
\[
\begin{aligned}
 P_{2j}&=\frac{x}{2\sin\phi}\, e(2j\phi) &&(0\le j\le3),\\
 P_{2j+1}&=\frac{y}{2\sin\phi}\, e(\pi+(2j+1)\phi) &&(0\le j\le2),\\
 Y_{2j+1}&=\frac{z}{2\sin\phi}\, e(\pi+(2j+1)\phi) &&(0\le j\le2).
\end{aligned}                                                       \tag{1}
\]
Indeed the inward normal points towards the origin, the midpoint radius is \(x\cot\phi/2\), and \(c-x\cot\phi/2=y/(2\sin\phi)\). Positivity of \(z\) is justified below.

We have \(\phi<\pi/4\) since \(4\phi+t<\pi\). Both second chords \(px,py\) are at most \(\sqrt U\), so \(2x^2,2y^2<U\). In particular \(T=\tan(t/2), A=\tan(s/2)<1/\sqrt7<.378\) and
\[
           c+h>\sqrt{7/8}+\sqrt{.7-1/8}>\sqrt2>2x .
\]
Also \(4\cos\phi\,\sin(\phi/2)\le p\max(x,y)<1\), since the larger half-turn is at least \(\phi/2\). The left side is increasing for \(0<\phi<\pi/4\), with derivative \(2\cos(\phi/2)(1-6\sin^2(\phi/2))>0\); it equals one at \(\pi/5\). Thus
\[
               \phi<\pi/5,\quad p>(1+\sqrt5)/2,\quad k-1>p.
\]

Put \(X=x^2,\ Y=y^2,\ Z=z^2,\ d=\delta^2\) (unsubscripted \(Y\) is a square). Besides the diameter, all squares among the ten sites are given by
\[
\begin{array}{c|l}
\text{even pairs} & X,\ X_2=kX,\ X_3=(k-1)^2X\\
\text{odd pairs} & Y,\ Y_2=kY\\
\text{selector pairs} & Z,\ Z_2=kZ\\
\text{odd to selector} & d,\ M=d+yz,\ M_2=d+kyz\\
\text{even to odd, not diameters} & F=1-pxy,\ J=1-(k-1)pxy\\
\text{even to selector} & U,\ G=U-pxz,\ B=U-(k-1)pxz .
\end{array}                                                         \tag{2}
\]
These follow by the cosine rule in (1), or by successive chords; for example
\[
             1=\frac{X+Y+pxy}{4-k},\qquad U=\frac{X+Z+pxz}{4-k}.
\]
The mixed angles before the antipodal reversal are \(\phi,3\phi,5\phi\). All entries in (2) are realized, are positive, and are at most \(U\).

For clarity, the one-gap signs of [3154, §2][3154] still hold here without unequal turns. Since \(F\le U\), \(K\le pxy\), so
\[
      \delta\sin\phi\le\frac{x\sin(2\phi)}{c+h}y< y/2 ,
\]
giving \(0<z<y\). Also \(y=2c\sin\phi-x\cos\phi\), whence \(x\cos\phi<(c+h)\sin\phi\) and \(\delta\le pxy/(c+h)<2y\sin\phi\). It follows that
\[
 Z<M<Y,\qquad Z_2<M_2<Y_2,\qquad d<M<M_2
\]
since \(Y-M=\delta(2y\sin\phi-\delta)>0\) and scaling \(yz\) and \(Y,Z\) by \(k>1\) preserves the analogous strict comparisons. Moreover
\[
 F-G=K-px(y-z)=\delta(c+h-2x\sin(2\phi))>0,\qquad
 B<G,\quad J<F.
\]
We also use \(X<X_2<X_3\le U,\ Y<Y_2,\ Z<Z_2\), and the order of \(T,A\) when strict to compare \(X,Y\) and \(X_2,Y_2\).

## 2. The finite rank reduction

The first part of the [checker](verify.js) proves that the configuration must satisfy one of these three rows. Each row lists disjoint groups in strictly increasing order; brackets do **not** assert equality. In each row \(4d\) is strictly below every entry of the next group.
\[
\begin{array}{c|l}
7 & d,\ [X,Z,B],\ [M,J],\ Y,\ [X_2,Z_2,G],\ [M_2,F],\ [Y_2,X_3,U]\\
9A& d,\ [X,Z],\ M,\ Y,\ [B,Z_2,X_2],\ [J,M_2],\ Y_2,\ [G,X_3],\ [F,U]\\
9B& d,\ Z,\ M,\ [X,Y],\ Z_2,\ [B,M_2],\ [J,X_2,Y_2],\ G,\ [X_3,U,F].
\end{array}                                                         \tag{3}
\]
In row 7 we also have \(1.79<p<1.82\); in both other rows \(1.87<p<1.89\).

Here is the exact reduction protocol. The checker uses JavaScript BigInt arithmetic for all interval endpoints on scale \(2^{52}\). Products take all extrema, squares account for zero, reciprocals use positive denominators, and integer square roots enclose the real root with one unit added at the upper end. A lower endpoint of a nonnegative radicand may be clipped at zero. The initial box covers \(0\le T,A\le1/\sqrt7\) and \(1/400\le K\le.3\): its two angular upper endpoints are the grid floors of .378, and its scale endpoints round outwards. The half-angle cosines and sines are enclosed by monotone endpoint evaluation at the tangents. Products of the corresponding unit complex numbers give \(\phi,2\phi\); \(\cos(2\phi)>\sin(t/2)\) and \(\sin(2\phi)>0\) follow from \(4\phi+t<\pi\). The code uses
\[
          H=pxy=\frac{8TA(1-TA)}{(1+T^2)(1+A^2)},\qquad
          K\le\min(H,1-X_3,1-X_2,1-Y_2).
\]
It encloses (2) directly and tests each square against \((0,U]\).

Each measured nondiameter has global rank at most ten, in increasing order. The strict comparisons in §1 force steps of at least one. A predecessor interval with upper endpoint \(u\) strictly below a lower endpoint \(l\) forces a step of at least the least positive \(j\) with \(4^ju\ge l\), by the **global** squared-ratio bound. Starting at rank lower bound one and propagating these inequalities can only give necessary lower bounds. An impossible strict comparison or a rank exceeding ten rejects. Stopping propagation early does not reject.

A surviving box stops only when one row of (3) is certified by the interval endpoints, including its strict \(4d\) and \(p\) tests. Otherwise the widest coordinate, first on ties, is bisected at its grid midpoint rounded down, retaining both closed children. Precision, depth or work exhaustion with an unresolved box raises an error. The [transcript](replay.txt) records 5,221 boxes to depth 23, including 124 row-7 stops and 11 stops for each nonagonal row, with no unresolved box.

## 3. From the groups to regular angles

Because the first gap in every row of (3) exceeds a factor four in squares, there must be another, unmeasured rank strictly between the first and second groups. Besides that rank and the diameter, only nine ranks are available for the groups.

### Row 7

With seven groups there is room for at most two additional levels within them, counted as the sum over groups of the number of distinct values minus one. If \(X\ne Z\), both the second and fifth groups already split. Thus \(M=J,\ M_2=F,\ X_3=U\). Subtracting the first two equalities gives
\[
            \rho:=\frac{z}{x}=\frac{p(k-2)}{k-1}.
\]
The third requires \(1+\rho^2+p\rho=(4-k)(k-1)^2\). Substituting gives
\[
 0=\frac{(p^4-3p^2+3)(p^3-p^2-2p+1)(p^3+p^2-2p-1)}
             {(p^2-1)^2}.
\]
The first factor is positive by completing the square in \(p^2\), and the third is positive for \(1.79<p<1.82\) by substitution and monotonicity. But then \(\rho-1=(p^3-p^2-2p+1)/(p^2-1)=0\), a contradiction.

Hence \(X=Z\), so \(x=z>0\) and \(U/X=1/(2-p)\). With \(f_7(p)=p^3-p^2-2p+1\), direct substitution in (2) gives
\[
 \frac{(B-X,\ G-X_2,\ U-X_3)}{X}
    = \frac{f_7(p)}{2-p}\,(p-1,\ 1,\ p^2-p-1).
\]
All three coefficients are positive. If \(f_7(p)\ne0\), three different groups would split, impossible. Thus \(p=2\cos(\pi/7)\). Indeed substituting \(p=\zeta+\zeta^{-1}\), \(\zeta=\exp(\pi\mathrm i/7)\), in \(f_7\) gives zero by \((\zeta^7+1)/(\zeta+1)=0\), and the cubic is strictly increasing for \(p>(1+\sqrt5)/2\). In particular \(\phi=\pi/7\).

### Rows 9A and 9B

Here all nine groups are single-valued. In 9A we have \(x=z\) and \(G=X_3\), so
\[
  0=1/(2-p)-p-(k-1)^2=(p-1)^2(p^3-3p-1)/(2-p).
\]
In 9B we have \(x=y\), whence \(1/X=1/(2-p)\), and \(J=X_2\), so
\[
  0=1/(2-p)-p(k-1)-k=(p-1)(p^3-3p-1)/(2-p).
\]
Both give \(p=2\cos(\pi/9)\) by the triple-angle formula and strict increase for \(p>1\); thus \(\phi=\pi/9\).

## 4. The heptagonal family and its completions

Rescale now to make the even radius one. In a row with \(\phi=\pi/m\), write \(A_j=e(2\pi j/m)\) and \(\lambda=y/x,\ \eta=z/x\). Formula (1) gives the four even sites \(A_0,A_1,A_2,A_3\) and the odd and selector triples at radii \(\lambda,\eta\) respectively, each triple at indices \((m+1)/2,(m+3)/2,(m+5)/2\). In these rescaled coordinates we use \(d_*=(\lambda-\eta)^2\) for the displacement square and \(D_*=1+\lambda^2+p\lambda\) for the diameter square.

For \(m=7\), \(\eta=1\), so the even sites and selectors make up the entire inner heptagon. Set \(a=4-p^2,\ b=p^2a,\ c=2+p\), the squared chords of this heptagon, and \(w=2\cos(2\pi/7)\). The second largest square is \(c\) by (2) after the rescaling. We have \(\lambda>1\) since \(y>z\), and \(\lambda^2b\le c=w^2b\) by the outer second chord and [3157, §2][3157]. If \(\lambda=w\), (1) yields precisely the ten-site core of [3157][3157], with outer sites \(wA_4,wA_5,wA_6\) and all seven inner sites. Its Theorem 2 excludes **every** extension with at most eleven distances and all successive ratios at most two.

Assume \(1<\lambda<w\). The core now has the following nine squares, in strictly increasing order:
\[
  d_*,\ a,\ d_*+\lambda a,\ \lambda^2a,\ b,\ d_*+\lambda b,\
        \lambda^2b,\ c,\ D_*=d_*+\lambda c.                         \tag{4}
\]
Indeed these are the three inner chords, two outer chords and four mixed classes. Since \(1.246979<w<1.246980\), \(a=2-w\) and \(b=4-w^2\), we have \(4d_*<a,\ \lambda^2a<b\) and \(\lambda a>\lambda-1\); the latter gives \(d_*+\lambda a<\lambda^2a\), and likewise for \(b\).

There are at most two further squares in all of \(S\). At least one must lie strictly between \(d_*\) and \(a\), and there are at most three ratio steps there. Consequently
\[
    d_*\ge a/64,\qquad
    1.108<1+\sqrt a/8\le\lambda<w<1.247,\qquad
    \min_{P\ne Q\in S}|P-Q|^2\ge d_*/4.                             \tag{5}
\]
The last inequality uses that at most one further rank can lie below \(d_*\).

We show that the center is the only possible extra site under these conditions. Call the nine squares in (4) old. For a candidate site \(Q\) off the seven symmetry axes, the seven squares to the \(A_j\) are distinct, since their perpendicular bisectors are the axes. At least five are old; some three consecutive ones are old, since deleting at most two positions from a seven-cycle leaves a run of length at least three. Rotate so that this triple is \(A_0,A_1,A_2\). The outer triple may therefore be in **any** of the seven rotated positions; each is tested.

In general three unit-circle anchors \(P_1',P_2',P_3'\) with proposed squares \(r,s,t\) determine \(Q\) by the nonsingular linear system
\[
       2(P_2'-P_1')\cdot Q=r-s,\qquad
       2(P_3'-P_1')\cdot Q=r-t.                                   \tag{6}
\]
Use every ordered triple of distinct old labels, then test the first square. For a nonzero site on an axis rotate so \(Q=(u,0)\) with either sign. There are four different projections \(v_i=\cos(2\pi i/7)\), \(0\le i\le3\), giving four distinct squares. At least two must be old. For each \(i<j\) and distinct ordered assignment \(g,h\), use \(u=(h-g)/(2(v_i-v_j))\), testing the first square. These lists cover all candidates but the center.

The checker divides \([1.108,1.247]\) into 28 closed bins of width at most .005. Within each bin the nine entries of (4) are separately enclosed, retaining them as nine labels on the actual open range even where their **intervals** touch. Equations (5)–(6) and the axis formula are evaluated outwards. Reject a location if any candidate-to-core squared-distance interval misses \([d_*/4,D_*]\) even with relaxed endpoints, or if three pairwise disjoint candidate intervals all miss every old interval. The latter would require three new values. A disjoint subfamily is found by earliest upper endpoint first, accepting another only at strict separation. The same tests on the seven inner sites may be done first. All noncentral possibilities close. Adding only the center supplies squares \(1,\lambda^2>a\) and cannot fill the required gap. This contradicts row 7.

## 5. Nonagonal completions and a missing second rank

For \(m=9\) the outer and selector indices are \(5,6,7\). The square for a mixed pair with angular difference \(\pi-3\phi\) and radii \(1,v\) is \(1+v^2+v\). In row 9A we have \(\eta=1\) and \(F=U\), giving \(1+\lambda^2+\lambda=2+p\). In row 9B we have \(\lambda=1\) and \(F=U\), giving \(3=1+\eta^2+p\eta\). The positive radii are forced:
\[
 \begin{array}{c|cc}
        &\lambda&\eta\\ \hline
 9A &(\sqrt{5+4p}-1)/2 &1\\
 9B &1 &(\sqrt{p^2+8}-p)/2 .
 \end{array}                                                        \tag{7}
\]
In either case \(A_0,A_1,A_2,A_3,A_5,A_6,A_7\) are sites on the unit circle. Put \(a=4-p^2,\ b=p^2a\), with \(p=2\cos(\pi/9)\) here. Representatives of the nine groups in (3), followed by the diameter, give the ten increasing core squares
\[
 \begin{split}
   d_*,\ a\eta^2,\ d_*+a\lambda\eta,\ a\lambda^2,\ 
       b\eta^2,\ d_*+b\lambda\eta,\ b\lambda^2,\quad\\
          1+\eta^2+\eta,\quad 1+\eta^2+p\eta,\quad D_* .
 \end{split}                                                       \tag{8}
\]
The ten representatives exist and (3) has already forced equality within each group. Since \(a\eta^2>4d_*\), exactly one new square is allowed and necessary. It must be the global second smallest, lying in
\[
                       I=[a\eta^2/4,\ 4d_*] .                      \tag{9}
\]
In particular \(d_*\) is the global minimum square. We now rule out every possible pair that could realize (9).

Other than the center, a point has any fixed distance to at most two points on a circle, by intersection with a circle of different center. Among the five anchors \(A_0,A_1,A_2,A_3,A_5\) at least three distances to any noncentral extra point must therefore come from (8). Take every triple of these five anchors, and all \(10^3\) ordered assignments to it, **including repeated labels**. Solve (6) and test the first square. Include the center separately. The test retains an interval position only if all its intervals of squared distances to the core can meet \([d_*,D_*]\) and can meet one of the ten old intervals or (9), and two disjoint intervals missing every old interval do not already require a second new label.

The [checker](verify.js) retains 20 boxes per row, counted with repetitions. They are only possible locations. No squared distance to the core from any of these meets (9). All pairwise squared-distance enclosures of boxes are tested as well, including a box paired with itself via independent interval differences. None meets (9). Since (8) itself has no value in that interval, the required rank cannot be realized. This excludes both nonagonal rows.

For the regular polygons used in §§4–5 the checker isolates \(p\) by integer bisection on its cubic in \((1.79,1.82)\) or \((1.87,1.90)\), respectively, using strict opposite signs and monotonicity. It generates the unit-circle points by complex multiplication with cosine \((p^2-2)/2\) and the positive sine. Determinants in (6) are strictly positive in the chosen orientation and this is checked before division. All rejections are by necessary conditions only; interval overlap is never used to assert an equality or a realized point.

## 6. Sharpness and scope

This completes the contradiction at eleven distances. For sharpness take the core in [3157, §§1–2][3157] together with the extra point \((w^2-w-1)A_5\), with \(w=2\cos(2\pi/7)\) and \(m=7\). After normalizing its second largest length to one, it has the required induced path and actual selections, exactly twelve distances and maximum consecutive **squared** ratio \(1+w+w^2<4\). There are no unit chords of path separation three. This proves sharpness without any claim that this is the only extremizer among arbitrary configurations. \(\square\)

**Reproduction.** Run with Node.js supporting BigInt, without additional packages:
```
node verify.js | cmp - replay.txt
```
[Pinned statements and hashes](antecedents.tsv). This is a computer-assisted local theorem, not a proof-assistant formalization or a resolution of unrestricted planar rarity.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[3131]: https://github.com/blakestone-x/math/blob/fe91fda3145a75955ace8d71a31ff82082090cef/Erdos-132-convex-lattice/seven-four-common-selection-rank-gap-3131/theorem.md
[3154]: https://github.com/blakestone-x/math/blob/ce091ba1780f83d17a00c16d4d3d0965c00ed6be/Erdos-132-convex-lattice/induced-seven-odd-selectors-symmetry-3154/theorem.md
[3157]: https://github.com/blakestone-x/math/blob/c6a0b17a7a1eaa1a6462edcc406a5799ea1b075d/Erdos-132-convex-lattice/heptagonal-core-twelve-distance-completions-3157/theorem.md
