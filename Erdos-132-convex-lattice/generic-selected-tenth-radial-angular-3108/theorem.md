# An eleven-label obstruction for small selected seams, with an angular transfer (3108)

**Abstract.** A site at unit distance from two diameter mates of a common pivot constrains all other sites through two radii and a sign. An exact interval cover excludes a displacement at most one tenth of the second distance under the eleven-label conditions below. Independently, a packing of full fan angles forces displacement below this threshold in several classes of diameter forests. The two tests apply even if the selection and the longest retained path are in different components.

Let \(S\) be a finite set of \(n\) distinct planar sites. Normalize the greatest two distinct distances to \(D_0>1\) and one. The diameter graph joins pairs at \(D_0\). A **selection** consists of distinct original sites \(U,L,R,Y\) with
\[
             UL=UR=D_0,\qquad YL=YR=1,\qquad
             Y\text{ a diameter-isolate}.
\]
Put \(q=UY\) and \(x=LR\). A realized distance is **rare** if at most \(n\) unordered pairs have that distance. A **failure** has fewer than two distinct rare distances.

**Theorem A (radial obstruction).** In a failure with \(n\ge23\) and at most eleven distinct distances, every selection has \(q>1/10\).

**Theorem B (angular transfer).** Suppose the diameter graph is a forest with \(h\) edge-bearing components. Suppress only diameter mates strictly intermediate in their original fan, keeping its two extremes. The components retain paths of orders \(r_1,\ldots,r_h\), where one edge has order two. Define
\[
 s_i=r_i-2,\qquad J=h+\sum_i\lfloor s_i/3\rfloor,\qquad
 F=\{\text{some }s_i\equiv2\pmod 3\}.
\]
If \(J\ge4\), or if \(J=3\) and \(F\) holds, every selection satisfies \(q<1/10\). This statement uses no population, label count or rarity condition.

**Consequence.** For \(n\ge23\) with at most eleven actual distances, a forest with a selection and the condition in B gives two rare distances. In particular, with a selection it suffices that

* \(h\ge4\);
* \(h=3\) and at least one component is not a star; or
* \(h=2\) and the larger retained order is at least seven, or the two retained orders in decreasing order are at least five and four respectively.

Indeed a nonstar has \(r_i\ge4\), and \(s_i\ge5\) gives at least two triples or a triple and a residual pair. At \(n=23,24\) the eleven-distance restriction on these conclusions is unnecessary: in a failure [2199] gives a forest, the diameter is rare, and twelve lengths would require at least \(2+11(n+1)>\binom n2\) pairs, counting just the two marked diameters. These are implications for actual selections. In particular a single retained seven-vertex path need not meet B, and A does not exclude all selections on such a path. No existence of a selection, no conclusion for all configurations at either order and no resolution of unrestricted Erdős–Pach #132 are asserted.

## 1. A local formulation and the selected arc

In a forest \(0<x\le1\), since a diameter \(LR\) would create a triangle. The two unit circles centered at \(L,R\) give
\[
 q=\sqrt{D_0^2-x^2/4}-\sqrt{1-x^2/4},\qquad
 D_0^2=1+q^2+2q\sqrt{1-x^2/4}.                                      \tag{1}
\]
The other intersection is farther than one from \(U\), impossible for \(Y\). The radius-\(D_0\) circle about \(U\) intersects the unit disk about \(Y\) in the short closed arc from \(L\) to \(R\). Indeed the disk cuts this circle by a half-plane on the positive \(UY\) side of its center, with those two boundary points. Every diameter mate of \(U\) is on that arc. Thus the selection marks the **full** angle between the extreme mates, even with intermediate leaves.

Here is the numerical assertion used for A.

**Local lemma.** Suppose \(n\ge23\), the diameter graph is a forest and every positive distance belongs to a list of eleven increasing positive labels
\[
 \lambda_0<\cdots<\lambda_8<\lambda_9=1<\lambda_{10}=D_0,\qquad
 \lambda_8^2\ge 1-(D_0^2-1).
\]
Require consecutive ratios at most two, the first at most \(1.932\), and
\[
 \lambda_i^2\le\max\{3.7321\lambda_{i-1}^2,\,
                4\lambda_{i-1}^2-\lambda_0^2\}\quad(1\le i\le10).    \tag{2}
\]
Then there is no selection with \(0<q\le1/10\). Unused labels are allowed. There is no restriction on other contacts of isolates, the number of trees, or the position of a marked fan.

To deduce A from the lemma, suppose a selection with \(q\le1/10\) occurs in a failure. The original diameter graph is a forest and the third-distance deficit holds by [2199]. Every other distance has more than \(n\) pairs. Apply [1319] to the actual sorted list, using \(2+\sqrt3<3.7321\) and \(\sqrt{2+\sqrt3}<1.932\). There are at least four realized distances, since successive factors at most two could not otherwise reach one from the actual distance \(q\) below it. Pad inside the first gap if needed: this leaves the minimum and top three fixed, preserves the ratio bounds, and (2) remains valid because its right side increases with the predecessor. The local lemma contradicts this selection. No multiplicity bound on any subset is used.

## 2. Charging the original angles: proof of B

The following details justify the angular account independently of the radial enumeration. They use the fan convention of [1964], the adjacent-turn estimate of [2956], and the two-edge observation of [3093].

### Why the path blocks do not overlap

Every diameter endpoint is strictly exposed by the diameter-radius disk about a mate. Any two disjoint diameters cross in their interiors: their four endpoints are in strict convex position and opposite sides of a convex quadrilateral have sum strictly less than that of its diagonals. Thus any two diameter segments meet. Distinct diameters give distinct directions modulo \(\pi\), since they meet and no three endpoints are collinear.

At any pivot all mate rays lie on a short arc of angular width below \(\pi/3\), since every two mates have mutual distance at most one on that radius-\(D_0\) circle. To see that the pairwise bounds give one such arc, lift around any ray to \((-\pi/3,\pi/3)\); the extreme separation is below \(\pi\), so the pairwise bound applies to it. Let \(A,B\) be the extreme mates at a pivot \(V\). For any other diameter, project perpendicular to its line and take the projection of \(V\) as zero. Its line must meet **both** segments \(VA,VB\).

* If the line direction lies strictly inside the angle between these two spokes, the projections of \(A,B\) have opposite signs. The two projected intervals then meet only at zero. Such a diameter must pass through \(V\) as a segment and hence be incident to it by strict exposure.
* A strictly intermediate mate \(C\) is a true leaf. Otherwise apply the same projection to another diameter through \(C\). If the projections of \(A,B\) have opposite signs or one is zero, the line must contain \(V\) and its segment must meet \(V\), impossible. If both have the same strict sign, write \(C-V=\alpha(A-V)+\beta(B-V)\) with positive coefficients. Then \(\alpha+\beta>1\) by strict convexity of the circle. The absolute projection of \(C\) thus exceeds the smaller absolute projection of \(A,B\), also impossible.

Only leaves are suppressed. Both extreme edges survive at every vertex of degree at least two, since such a vertex cannot itself be suppressed. The retained components are therefore paths, and the short arc of projective directions between the two retained edges at any internal pivot is empty of other retained directions. These arcs are distinct gaps on the projective circle of circumference \(\pi\). In particular, along a path the gaps occur successively without reversing direction, since the next distinct edge at each step uses the other side of the preceding direction. A one-edge component contributes a singleton direction. Under the conditions of B there are at least four retained directions. The \(\sum_i s_i\) full turns along the paths leave exactly \(h\) other gaps. For \(h\ge2\) these join distinct components. If \(h=1\), the conditions of B require \(s_1\ge8\); the remaining gap joins the first and last edges of that long path.

### Costs for jumps, pairs and triples

Put
\[
 \rho=\sqrt{1-1/D_0},\quad \psi=\arccos(1/D_0)=2\arcsin(\rho/\sqrt2),
 \quad \tau=2\arcsin(\rho/2).
\]
For two edges of an induced matching orient their diameter vectors arbitrarily. Their sum and difference each have norm at most two by exchanging endpoints, since all four cross distances are at most one. If the smaller projective angle is \(v\), the larger norm is \(2D_0\cos(v/2)\). Hence both projective arcs between them have length at least \(2\psi\). This charges each of the \(h\) remaining gaps. It also charges **any three consecutive turns** by \(2\psi\): the first and fourth edges bounding the three turns form an induced matching, by acyclicity of the original forest.

For adjacent turns \(a,t\), Ptolemy's inequality on the three-edge path gives
\[
 4D_0^2\sin(a/2)\sin(t/2)\ge D_0(D_0-1).
\]
Indeed the outer diameters cross; the products on the other two pairings are the span product and at most \(D_0\), since the endpoint chord is not a diameter. Thus \(at\ge\tau^2\): the function \(\log\sin(e^u/2)\) is concave here because its derivative \(v\cot v\), \(v=e^u/2\), decreases. In particular a pair costs \(2\tau\) or more.

A sharper bound applies when the selected turn \(t\), of span \(x=2D_0\sin(t/2)\), is the middle of a triple. For a neighboring turn \(a\) the squared three-edge chord is
\[
 D_0^2-8D_0^2\sin(a/2)\sin(t/2)\cos((a+t)/2)\le1.
\]
For this identity, orient successive diameter vectors with alternating signs. Their directions rotate by the two successive fan gaps in the same sense, since the alternating orientation puts the common vertex at the same end of both vectors. Expand the squared norm of first minus second plus third. The chord bound gives
\[
 \sin(a+t/2)\ge\frac{x^2+D_0^2-1}{2D_0x}.
\]
The same holds on the other side. Consequently the triple costs at least
\[
                  2\arcsin\frac{x^2+D_0^2-1}{2D_0x}.                \tag{3}
\]

### Four positions of the selected turn

Partition each path's turns from one end into disjoint triples and a remainder of zero, one or two turns. We have \(J\) charges of at least \(2\psi\) from triples and gaps and, when \(F\) holds, one chosen residual adjacent pair costing at least \(2\tau\). Suppose \(q\ge1/10\). By (1),
\[
 D_0\ge d(x):=\sqrt{1.01+.2\sqrt{1-x^2/4}} .
\]
For \(\rho\) as above, put \(G(\rho)=2.828\rho(1+\rho^2/12)\) and \(T(\rho)=\rho(1+\rho^2/24)\). The positive arcsine series gives \(2\psi\ge G(\rho)\), \(\tau\ge T(\rho)\). At \(D_0=d(1)\), \(4G(\rho)>22/7\), excluding \(J\ge4\). If \(J=3\) and \(F\) holds, \(3G(\rho)+2T(\rho)>22/7\) already at \(D_0=1.098\). Thus \(D_0<1.098\) and \(x>.4\) since \(d(.4)>1.098\).

Use the 120 closed bins \([a,b]=[k/200,(k+1)/200]\), \(80\le k<200\). For each bin let \(d\) be a lower bound on \(d(b)\), \(r\) a lower bound on \(\sqrt{1-1/d}\), \(g=G(r)\), \(u=T(r)\), and \(y=a/1.098\). We have \(t\ge x/D_0\ge y>u\). Write \(p_*=d^2-1\). For (3) use the lower bound
\[
 w=\frac{1}{2d}\min_{a\le v\le b}(v+p_*/v).
\]
Indeed the argument of (3) increases in \(D_0\) at fixed \(x\le1\). The minimum is attained at \(\sqrt{p_*}\) clipped to the bin. Use a lower square root for its value \(2\sqrt{p_*}\) in the interior case. Define \(P(w)=w+w^3/6+3w^5/40+5w^7/112+35w^9/1152\), at most \(\arcsin w\) on \([0,1)\). The four possible locations of the selected turn give the following lower bounds on the full angular cost:
\[
\begin{array}{c|l|c}
\text{location}&\text{bound}&\text{certified lower value over the bins}\\ \hline
\text{outside the charged blocks}&3g+2u+y&3.519202\\
\text{in the chosen pair}&3g+y+u^2/y&3.166243\\
\text{end of a charged triple}&2g+4u+y&3.267634\\
\text{middle of a charged triple}&2g+2u+2P(w)&3.144053
\end{array}
\]
For the second row use \(t+u^2/t\), increasing for \(t>u\); in the third use the two unmarked turns of that triple as a pair. Other residual turns are free unless the first row charges the marked one. All four bounds exceed \(22/7\), impossible on the projective circle. The exact rational comparisons are in [verify_scale.py](verify_scale.py): every lower square root is rounded down on a \(10^{-8}\) grid using integer square root. This proves B, including the boundary \(q=1/10\).

## 3. Radial records for the local lemma

Assume a selection in the excluded range \(0<q\le1/10\). Adapt the radial constructions of [2695], [2715] and [3054]. Scale lengths by \(1/q\), writing
\[
 M=1/q\ge10,\quad D=D_0/q,\quad X=x/q,\quad \ell_i=\lambda_i/q,\quad
 f=\sqrt{M^2-X^2/4},\quad H=f+1,\quad p=D^2-M^2=2f+1 .
\]
By \(X\le M\), \(f\ge\sqrt3 M/2\), so \(.86<D-M<1\) using \(D\ge M+f/M\) and \(f<M\). In the frame
\[
 U=(0,0),\qquad Y=(1,0),\qquad L=(H,X/2),\qquad R=(H,-X/2)
\]
write a site other than \(U,Y\) as \(Z=(a,\pm z)\) with \(z\ge0\), let \(r=UZ,\ s=YZ\), and let \(l\le g\) be its distances to the two supports \(L,R\). Then
\[
\begin{aligned}
 0<r-s&\le1,\qquad 2a=1+(r-s)(r+s),\\
 4z^2&=((r+s)^2-1)(1-(r-s)^2),\\
 l^2,g^2&=D^2+r^2-2Ha\mp Xz.                                         \tag{4}
\end{aligned}
\]
The equalities follow from the coordinates. The supports cannot both be at \(D\), because the other radius-\(D\) intersection is at distance \(2H>D\) from \(U\). If \(g\le M\), then \(a\ge1+(r^2-1+Xz)/(2H)\), ruling out \(r<1\) since that would force \(a>r\); equality \(r=1\) would give \(Z=Y\). Thus \(r>1,\ a\ge1\). If \(g=D\), then \(2Xr\ge2Xz\ge p\), hence \(r>\sqrt3/2\). In either case
\[
                2a-1\ge(r^2-1/2)/H>0,
\]
using \(2Ha=r^2+Xz\) in the diameter case. Thus \(r>s\); the remaining bound in (4) is the triangle inequality.

A record \((i,j)\) means \((r,s)=(\ell_i,\ell_j)\). Write
\[
 e_i=\min\{k:\ell_k\ge\ell_i-1\},\qquad
 \ell_\nu=1,\quad \ell_\xi=X.
\]
Here \(0\le\nu\le8,\ 0\le\xi\le9\), with **no** required order between these two indices. The word \(e\) is weakly increasing with \(e_0=0,\ e_i\le\min(i,9)\), the last bound using \(D-M<1\). We need \(e_i\le j<i\). There are at least 21 sites besides \(U,Y\); (4) allows at most two per record. Therefore \(\sum_i(i-e_i)\ge11\).

### High-label count

For \(r\ge.8D\) we have
\[
 r-s\ge (r^2-1/2)/(2Hr)\ge .4-1/(3.2D^2)>.39
\]
using \(H\le D,\ D>10.86\). A record realized twice has \(2z\le D\), so also
\[
 r-s\ge a/r-1/(2r)\ge\sqrt{39}/8-1/(1.6D)>.71.
\]
On any \(k\) labels at least \(.8D\), at most \(\lfloor k^2/2\rfloor\) sites have both radii in the block. To see this, give edges between ranks weight one or two according to the number of sites in that record, zero if absent. In an occupied triangle a double can only be the longest gap: otherwise the two short gaps sum to more than one. Hence for each doubled edge the sum of weights from its endpoints to any third rank is at most two. Delete the two endpoints at a cost of at most \(2+2(k-2)\), and induct. If there is no double, use the simple graph count. In particular records with both ranks in \(e_{10},\ldots,9\) are impossible: these labels lie in \([D-1,M]\), above \(.8D\) and with spread less than \(.14\).

### Coarse prefix cover

For a proposed lower bound \(M\ge R_0\), with \(R_0=26\) or \(10\), compute upper bounds on the scaled labels from
\[
 A_0=1,\quad A_i=\min(c_i A_{i-1},\,1+A_{e_i}),\quad
 c_1=1.932,\quad c_i=2\ (i>1),
\]
omitting the second term if \(e_i=i\). The first bound uses the actual distance \(UY=1\) in this scale. Seed lower bounds \(C_i\) with zero up to rank seven, then \(R_0-1.12,\ R_0,\ R_0+.86\). Indeed \(D_0<1+q\) gives \(\lambda_8^2\ge 1-(D_0^2-1)>1-2q-q^2\), so \(\lambda_8>.888\) and \((1-\lambda_8)/q<(2+.1)/(1+.888)<1.12\). Work down from \(i=10\) to 1, raising \(C_{i-1}\) to at least \(C_i/2\) and, if \(e_i<i\), \(C_{e_i}\) to at least \(C_i-1\); then take prefix maxima. Reject any \(C_i>A_i\). One also has \(C_i/R_0\le\lambda_i\) for \(i\le9\). For the top step, halving cannot raise \(C_9\), while \(\lambda_{e_{10}}\ge D_0-q>1-.14q\); all later backward steps in original units halve or subtract at most \(1/R_0\). Thus \(5C_j\ge4(R_0+1)\) certifies \(\ell_j\ge .8D\).

Compute upper bounds on counts of sites other than \(U,Y\) with \(U\)-rank at most \(i\), starting at zero for the empty prefix. Take the least applicable bound:

1. Add two per possible incoming record at rank \(i\) to the preceding prefix. Disallow the records entirely in \(e_{10},\ldots,9\) here and in the crossing counts.
2. For any high terminal block \(j,\ldots,i\) of size \(k\ge2\), take the prefix before \(j\), add two per possible record crossing from the block to a rank below \(j\), and add \(\lfloor k^2/2\rfloor\) internally.
3. If \(A_i<.85R_0\), the prefix lies on the same strict side of the line \(LR\) as \(U,Y\) since \(H\ge1+\sqrt3 M/2\). Ordered distances to \(L,R\) are injective on that side. Count the labels with \(A_k+A_i\ge R_0+.86\); if there are \(K'\) such labels then the count is at most \((K')^2-2\). The triangle inequality gives this label restriction. The two ordered pairs \((D,D),(M,M)\) are already reserved for \(U,Y\) and are included in the overcount because \(A_i\ge1\) and \(D-M<1\).

The coarse grid is \(1/1{,}024{,}000\), with exact upper factor and lower halvings rounded down. The code enumerates 41,990 words, of which 37,514 pass the sum test. No word can supply 21 sites for \(R_0=26\); 2,156 survive for \(R_0=10\). Thus we may cover the closed range \(10\le M\le26,\ D\le27\). Clipping output envelopes to 27 does not enter the prefix counts excluding \(M\ge26\).

## 4. Necessary tests in a box

We detail [verify.cpp](verify.cpp). All masks are sets of rank indices, represented by bits. A mask for a squared length contains every permitted rank whose squared-label interval intersects the calculated squared-length interval. Retaining alternatives that cannot be jointly realized only weakens the exclusions.

### Contraction and support masks

Four passes propagate weak order, the consecutive ratios and
\(\ell_i\le\ell_{e_i}+1\) and, if \(e_i>0\), \(\ell_i>\ell_{e_i-1}+1\). Bound \(X\le M\), use \(f\ge.866M\), the identities for \(f,H,p,D\), \(.86<D-M<1\), the eighth-index floor \(\ell_8^2\ge M^2-p\), and (2). For (2) use the larger upper bound forward and the smaller of the two necessary alternative lower bounds backward. Strict bounds may be relaxed to weak bounds. Restore order and require each lower endpoint to be strictly below the following upper endpoint.

Reserve \(U,Y,L,R\). Exactly \(L,R\) have record \((10,9)\), by the two circle intersections. Each other mate of \(U\) lies on the intervening short arc of §1, with \(s<M,\ z\le X/2\). Any two mates are at most \(X\) apart. Since distance from \(L\) strictly increases from zero to \(X\) along that arc, the total number of mates, including both anchors, is at most
\[
               \min\{2(10-e_{10}),\ \xi+2\},
\]
using also the two-per-record bound. These facts hold when \(X=M\).

For every other possible record compute (4) with \(0\le r-s\le1,\ r+s\ge1,\ 0\le a\le r,\ 0\le z\le s\). Discard a nonpositive upper bound for \(l^2\), since the supports themselves are reserved. Require masks for \(l,g\) with \(l\le M,\ g\le D\), capping both ranks at \(\xi\) for \(U\)-mates. For a nonmate require that \(g=D\) is possible or that \(i\ge\nu,\ a\ge1,\ g\le M\) is possible, by §3.

For each pair \(u\le v\) of possible support ranks in these masks invert (4):
\[
 a=\frac{D^2+r^2-(\ell_u^2+\ell_v^2)/2}{2H},\qquad
 z=\frac{\ell_v^2-\ell_u^2}{2X}.                                      \tag{5}
\]
Use zero in the second numerator if \(u=v\). Intersect these coordinates with the prior intervals. Require interval overlap in \(a^2+z^2=r^2,\ (a-1)^2+z^2=s^2\) and intersect again with \(\sqrt{r^2-z^2},\sqrt{r^2-a^2}\) respectively, both evaluated from the pre-root intervals. Take coordinate interval hulls and unions of the masks over survivors. Repeat this operation twice in total. Drop a record with no surviving alternatives. Give it weight one, raised to two only if \(2z\) can equal a label both before and after contraction, of rank at most \(\xi\) for mates. Indeed two sites of one record are mirror images; an uncertain tangency may be overcounted.

At least 19 additional sites are required. Test total weight, then repeat the prefix counts of §3 using the actual upper weights for incoming and crossing records, restoring \((10,9)\) with weight two and applying the total mate cap to the last incoming row. A high block now needs its least lower endpoint at least .8 times the diameter upper endpoint. For the support-pair count take a prefix of upper radius \(r_+<H_-\), where subscripts are interval endpoints. Count labels with upper endpoint at least \(D_--r_+\). The diameter is included in this list. Remove it if \(2X_+r_+<p_-\), as a diameter support would require \(2Xz\ge p\). Otherwise subtract the reserved pair \((D,D)\) from the square count. Subtract \((M,M)\) only if \(r_+\ge1\), guaranteeing inclusion by \(D-M<1\). Again require the final prefix bound at least 21.

### Signed compatibility

Represent each remaining record by both signs of \(z\); a single site on the axis may use either sign. The two support masks exchange places between signs. For two different signed vertices form the mask of
\[
                  (a-a')^2+(\epsilon z-\epsilon' z')^2
\]
where \(\epsilon,\epsilon'\in\{-1,1\}\). Do not join opposite signs of the same record unless it can double. Cap the rank at \(\xi\) for two mates. If both sites are forced to be attached by diameter edges to the connected tree \(L,U,R\), their mutual distance cannot be a diameter, by acyclicity. Being a \(U\)-mate or having a singleton diameter mask at either support suffices for forced attachment.

Nonempty masks give edges of a simple undirected graph. All actual optional sites would form a clique of size at least 19. Simultaneously remove vertices of current degree below 18 until stable; fewer than 19 remaining vertices excludes the box. Greedily color the surviving graph in slot order with the lowest available color. A proper coloring in at most 18 colors is an exclusion. Reaching a nineteenth color merely returns the box for subdivision; it does not assert a clique. No path or distinguished component is used.

## 5. Exact finite cover and replay

The search grid is \(1/65{,}536\), rounding lower and upper endpoints outward. Products of intervals use nonnegative operands; squares crossing zero have lower bound zero. For square roots a floating estimate is corrected by integer square comparisons to the exact floor, with one grid unit added at upper endpoints. Negative lower endpoints under roots are replaced by zero. For (5) the quotient lower bound uses the upper denominator, and the upper bound uses the lower denominator. This is valid for actual nonnegative numerators: a negative computed lower endpoint is harmless, and a negative upper endpoint cannot represent a true pair. Both denominators are positive; the code checks \(X_->0\), with the positive lower bounds obtained by backward halving from \(M\ge10\).

Use LP64 with 32-bit int, C++20, assertions enabled. The coarse upper envelope is below 990 units before conversion. In the search all labels are bounded by 27, \(H<28,\ p<54,\ D^2<730\), and clipped coordinate endpoints are at most 27 in magnitude. In the product for \(4z^2\) the first factor is bounded by \(54^2\) and the second by one. Even \(10^5\cdot65{,}536^2\) is a conservative bound for raw arithmetic intermediates and below \(2^{63}\); the driver also enables signed-overflow checking. At most 54 optional records yield 108 signed vertices; there are eleven rank bits and at most nineteen color bits.

For every surviving word use the outward-rounded coarse envelopes, \(\ell_0\le1,\ 10\le M\le26,\ 10\le D\le27\). Try every \(\nu=0,\ldots,8\) whose interval contains one, fixing \(\ell_\nu=1\), and every \(\xi=0,\ldots,9\). The numbers of surviving words represented at displacement indices zero through four are 2,156, 1,210, 529, 260 and 96, respectively, with none at indices five through eight. This gives 42,510 zero-based roots. At each nonrejected box split the widest weighted interval of ranks zero through nine having width larger than one grid unit: weight three for \(M\), two for \(X\) if different from \(M\), one otherwise. Both children contain the midpoint rounded down. The diameter is enclosed by its formula and does not need a separate split. Reaching depth 100 or having no splittable label without an exclusion is an **open** leaf, not a rejection.

From a clean directory, with no old part files:

    set -o pipefail
    sha256sum -c 3108.sha256
    python3 -IB verify_scale.py | diff -u scale.txt -
    g++ -std=c++20 -O3 -Wall -Wextra -fsanitize=signed-integer-overflow -fno-sanitize-recover=all verify.cpp -o seam
    ./seam | diff -u replay.txt -

Alternatively run **python3 -IB run-ranges.py** and compare **combined.txt** with [replay.txt](replay.txt). The [driver](run-ranges.py) verifies the source digest and covers the zero-based roots by 86 adjacent half-open intervals, 85 of 500 roots and a final 10. Every interval enumerates the same words and root indices; search state is independent between roots. The optional third integer argument to the executable is a diagnostic stride only. The proof uses stride one. The driver checks the bounds, stride, word and root counts, zero unresolved leaves and the binary-tree count for each shard. Depth takes the maximum; search totals add. The column named **unused** is identically zero.

The original run used [run-ranges.py](run-ranges.py) for 85 parent ranges. After an interruption, the remaining range [34500,35000) was recovered with [resume-micro.py](resume-micro.py) for [34500,34750) as ten adjacent 25-root pieces, then [resume-mixed-single-root.py](resume-mixed-single-root.py) for [34750,35000) as 250 adjacent individual roots, giving 260 disjoint [subranges](micro-ranges.txt), using the same source, compiler options and stride. Summing all counts and taking maximum depth gives its one parent row; the subranges are **not** counted again. The clean single-executable and canonical driver replays above need no recovery files.

The [range ledger](ranges.txt) covers all 42,510 roots. The maximum depth was 57, with 476,022,858 splits and **zero open leaves**. The terminal rejection counts satisfy
\[
 48,333 + 474,000,312 + 2,016,723 = 476,065,368 = 42,510 + 476,022,858,
\]
for algebra, population (including graph) and prefix tests respectively. Every root is excluded. This proves the local lemma and hence Theorem A.

[Immutable source statements and digests](antecedents.tsv). This is a computer-assisted finite cover and an elementary angular argument, not a proof-assistant formalization. No priority or external review is claimed.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2715]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3054]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/theorem.md
[3093]: https://github.com/blakestone-x/math/blob/4ad455d4ea64d3a11ad76f967530179e99500b48/Erdos-132-convex-lattice/general-induced-matching-angular-packing-3093/theorem.md
