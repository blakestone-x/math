# Two multiedge diameter trees and one edge: a cut on a 19-point set

**Theorem.** Let a set of nineteen distinct planar points have diameter graph consisting of two trees with at least two edges each, one single-edge component and arbitrary isolates. Normalize the two largest distinct lengths to $D>1$ and one. Suppose at least one pair of diameter isolates is a unit apart (a **cut**), and that the minimum $m$ satisfies
$$
             m\ge w_*=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Then two distinct positive lengths each occur on at most nineteen unordered pairs.

We prove two cut-neighborhood obstructions separately. One uses two actual sites at unit junctions; the other uses a singleton shore, and eventually the true diameter mate of an extra active site. We require no bound on the number of hull vertices. There is no claim about two-component forests.

## 1. The alternatives at the edge

Call lengths below one low. Suppose the conclusion fails. The diameter is rare by acyclicity, so every other length occurs at least twenty times. The 171 available pairs allow at most eight nondiameter lengths. By [1319](https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md) a rich low and its next larger length have ratio at most two. Padding below the smallest by halvings, all actual distances therefore belong to a palette
$$
       0<\lambda_1<\cdots<\lambda_7<\lambda_8=1<D,
             \qquad \lambda_{j+1}\le2\lambda_j\quad (j=1,\ldots,7).
                                                               \tag{1}
$$
In particular $m\ge1/128$. Write $p=D^2-1$; the weak condition gives $p\le m^2+\sqrt3m$.

Here are the exact inputs from [1960](https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2 and [2334](https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md) §§1,3–4. In the latter we use the **structural lemma** for $f=1,\ \beta=2$ and not its rarity theorem for $\beta\ge3$.

* Active sites are diameter endpoints. Actives and cut endpoints are strictly exposed. In the two forward chains of active sites from a cut, the diameters give coordinatewise ordered pairs, called cells. A jump advances both coordinates (interchanging the coordinate roles at wrap); there are three jumps, one between each two consecutive components. For a jump $(U,V)\to(W,R)$ the shores lie in the open gaps $U$ to $W$ and $V$ to $R$.
* Each cut belongs to one jump. In a jump containing cuts, called **occupied**, list the cut endpoints on each shore in forward order. The cut cells are coordinatewise ordered and every listed index occurs. In particular first-first and last-last are actual unit pairs, even for longer lists. A cut endpoint's only possible active unit partners are the opposite gap endpoints. The first on each shore has the arm to the opposite starting active and the last has the arm to the opposite ending active, **all four arms present**. A singleton supplies both its arms. There is no active unit mark across an occupied jump.
* The two larger components are bare paths. At a vacant jump the legs $UR,VW$ are both unit and one ordinary side $UW$ or $VR$ is selected (type $F_1$), or **one** leg is unit and **both** ordinary sides are selected (type $A_2$). Each selection is a distinct noncut isolate with exactly the two side endpoints as active unit partners. A vacancy incident to a path of at least three edges is $A_2$.
* At least one of the single edge's neighboring jumps is occupied. If just one is occupied the other is $A_2$.

Write $t_1\ge t_2\ge2$ for the path lengths in edges. If $t_1\le3$, the two length-three case is covered by [2172](https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/three-components-two-hinges-2172/theorem.md), the one length-three case by [2180](https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md) and the all-star case by the all-deficit corollary of [2183](https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md), including all cuts and isolates. Thus $t_1\ge4$. In particular a nonstar is present and $p<159/1000$ by [2334](https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md) §1.

Every vacancy meets either the longer path or the single edge, so **all** vacancies are $A_2$. For $r$ occupied jumps and $c$ cut endpoints there are $t_1+t_2+4$ actives and $2(3-r)$ selected noncut isolates. Hence
$$
     0\le c-2r\le 9-t_1-t_2\le 3.                            \tag{2}
$$
The pairs of path lengths surviving just this estimate, in nonincreasing order, are $(4,2),(4,3),(4,4),(5,2),(5,3),(5,4),(6,2),(6,3),(7,2)$. We need no individual search on them.

### If one neighbor is occupied

Read towards the single edge $(W,R)$ from the occupied jump. Let $Z,T$ be its last-last cut pair, $Z$ preceding $W$, $T$ preceding $R$. Let $(N,S)$ be the next diameter. Exchange chains, if necessary, so $WS=1$, and take the two selected sites $X,Y$ supported by $W,N$ and $R,S$. The cyclic order is $W,N,T,R,S,Z$ up to reflection.

These are precisely the data of **C–A₂** in §3 below. In detail, $WZ,RT$ are low by the arm rule; $ZN,ZS,TN,TS$ are low as $N,S$ belong to a third distinct component. The ordinary sides $WN,RS$ are low (same chain at the occupied wrap), and $NR$ is the missing leg. The two selected noncut sites have no other active unit contacts and are low to each other and to $Z,T$. Thus none of the required low pairs is an extra unit or diameter.

### If both neighbors are occupied

Of the **four** shores at the two jumps next to the single edge, at least one contains just one cut endpoint: otherwise $c-2r\ge4$, contrary to (2). This argument also applies when the third jump is occupied. Reverse the reading and interchange chains as needed so this singleton is on the left jump in the second coordinate. Denote its site by $T$. Write $(A,B)$ for the terminal diameter before this jump, $(W,R)$ for the single edge. The left last-last cut is $Z,T$, the right first-first cut is $N,S$. The cyclic order is
$$
                       W,N,T,R,S,A,Z
$$
up to reflection, omitting other sites (in particular $B$). The singleton gives $AT=WT=1$, not merely one arm. The other arms at the single edge give $RZ=RN=WS=1$.

The six pairs $WZ,RT,WN,RS,AZ$ and $AR$ are low: use the arm rule at each cut endpoint and absence of the occupied leg $AR$. Also $AW$ is low by the common chain at the right cut, and $AN,AS$ are low by the arm rule, since $A$ is in neither component flanking that right jump. The four pairs between $\{Z,T\}$ and $\{N,S\}$ are low: a unit would itself be a cut, but each gap belongs to just one jump. We have $AB=D$ and $B$ is within one of $W,R,Z,T,N,S$, as $W,R$ belong to another component and the other four are diameter isolates. These are the pair data of **C–C** in §4.

For this second reading we sharpen the scale to
$$
                              p<1/8.                           \tag{3}
$$
Choose the two terminal edges of the longer path, one diameter of the other path and the single edge. These four diameters are disjoint and **induced** since $t_1\ge4$. Together with the two indicated cuts they form six disjoint, pairwise properly crossing chords. Their projective direction order is the order of their first ends: for cyclic endpoints $P_i,P_j,Q_i,Q_j$ the determinant of $Q_i-P_i,Q_j-P_j$ is positive in positive hull orientation, so the directed angles after the first chord increase within one half-turn. The endpoint order repeats on the opposite ends by crossing. The two cuts flank the single diameter in this order, with no other chosen diameter between either cut and the single diameter on that side, since $Z,W,N$ and $T,R,S$ lie in those successive gaps and the edge. Thus the cuts are not consecutive even across the projective seam: the other three chosen diameters are on the complementary portion.

By the exchanged-head bounds of [2334](https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md) §1 a gap from a cut to a diameter costs at least $\chi=\arccos((2-p)/(2D))$; a gap between two of our induced diameters costs at least $2\psi=2\arccos(1/D)$. There are four of the former and two of the latter. Thus $\chi+\psi\le\pi/4$. But at $p=1/8$,
$$
         \cos(\chi+\psi)=\frac{2-p-p\sqrt{8-p}}{2(1+p)}
             < \frac{7}{10} < \frac{1}{\sqrt2}
$$
using $\sqrt{63/8}>14/5$. Both angles increase with $p$, proving (3).

## 2. Common local setting and arm coordinates

For both local obstructions assume nineteen distinct sites, top lengths $D>1$ and one, palette (1) and $m\ge w_*$. All named sites are actual distinct sites. Only the expressly specified cyclic orders have to be strictly convex; orient them positively by reflecting the plane if needed. Pairs not covered by the local prescriptions need only satisfy the global conditions.

Put $F(t)=\sqrt{1-t^2/4}$, let $\mathcal J$ rotate positively by a right angle and write $r=R-W$. We use the following common arm when $WR=D$, $ZT=RZ=WT=1$ and $W,T,R,Z$ occur in that cyclic order. Set $z=WZ<1$, $v=p/z$. Since $z\ge m$,
$$
                 0\le v\le z+\sqrt3,\qquad -\sqrt3\le z-v\le1.
$$
As in [2334](https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md) §2, the unit vector $E$ along $WZ$ and the two endpoints are
$$
 \begin{aligned}
 D^2 E&=\tfrac12(z+v)r+F(z-v)\mathcal Jr,\\
 Z&=W+zE,\qquad T=W+\tfrac12 zE-F(z)\mathcal JE,\\
 RT^2&=v^2/4+\big(F(z)-F(z-v)\big)^2 .
 \end{aligned}                                                 \tag{4}
$$
Indeed $RZ=1$ gives $r\cdot E=(z+v)/2$, and $W,R,Z$ give the positive sign for the perpendicular coefficient. $T$ is the unit intersection on the negative side of $WZ$ by the order $W,T,Z$. Subtraction in the basis $E,\mathcal JE$ gives the last equality and also
$$
  T=R-vE/2-\big(F(z)-F(z-v)\big)\mathcal JE.
$$
We may evaluate $zE$ a second way by multiplying the first line by $z$ and using
$$
                zF(z-v)=\sqrt{z^2-(z^2-p)^2/4}.
$$

## 3. C–A₂: one cut and two selections

**Local claim.** For $p\le159/1000$ the following eight-site prescription is impossible. Take the cyclic order $W,N,T,R,S,Z$ and two further sites $X,Y$:
$$
 WR=NS=D,\quad WS=ZT=RZ=WT=XW=XN=YR=YS=1 .
$$
Every other pair among the eight is low. The eleven other sites are unrestricted apart from §2.

Let $a=WN,\ b=RS,\ u=p/(ab)$. By Ptolemy on $W,N,R,S$, $D^2\le ab+WS\cdot NR<ab+1$, so $0<u<1$. In the frame $S=(0,0), W=(1,0)$ write
$$
 \begin{aligned}
 i&=(a-ub)/2,\quad j=(b-ua)/2,\quad
 g=\sqrt{1-i^2},\quad q=\sqrt{1-j^2},\\
 N&=(1-ai,ag),\qquad R=(bj,bq).
 \end{aligned}
$$
The first coordinates follow from $NS=WR=D$ and both heights are positive by order. The site $X$ is the unit intersection
$$
                 X=(1-ai/2-F(a)g,\ ag/2-F(a)i).
$$
The opposite sign would give first coordinate at least $1-1/4+3/4=3/2$ and miss the disk of $S$. By reflection in the line of first coordinate $1/2$, use the same formula with $a,b$ exchanged for $Y$ and then reflect back.

To avoid loss of precision set $s=ub/2$, $t=(i+a/2)/(g+F(a))$. Then $g-F(a)=st$ and
$$
             X_y=s(F(a)+at/2),\qquad
             2X_x=(a/2-i)^2+(g-F(a))^2=s^2(1+t^2).
$$
The eight initial low slots are $WN,RS,XY,NR,WY,SX,RX,NY$. Besides direct evaluation use
$$
 \begin{aligned}
 SX^2&=2X_x,\quad WY^2=2(1-Y_x),\\
 XY^2&=1-2X\cdot(Y-W),\\
 NR^2&=1+2p+2ab(ij-gq).
 \end{aligned}
$$
These follow by expansion using the prescribed radii. Formula (4) supplies $Z,T$. Add the ten low slots $WZ,RT$ and all eight pairs from $Z,T$ to $N,S,X,Y$.

The [C–A₂ checker](ca.cpp) starts with $I=[1/128,1]$ and $(a,b,u)\in I^2\times[0,1]$. At primary depth $d\ge6$ it tests the fourth coordinate $z\in I$ with up to $d+1$ bisections. Its population test uses $X,Y,Z$ as anchors among the eight sites. With the common rules of §5, [the replay](ca.txt) reaches depth eight of a permitted fourteen, with 82,785 primary boxes, 516,548 axis calls and none unresolved.

## 4. C–C: two cuts and a singleton arm

**Local claim.** For $p\le1/8$ the following prescription is impossible. Take the cyclic order $W,N,T,R,S,A,Z$:
$$
        WR=D,\qquad ZT=RZ=WT=NS=RN=WS=AT=1 .
$$
Every other pair among these seven sites is low. Require a further site $B$ with $AB=D$ and $BW,BR,BT,BN,BS,BZ\le1$. The eleven other sites are unrestricted apart from §2.

Set $W=(0,0), R=(D,0)$. Use (4) on the left with $z=WZ$. Use the same formulas with $x=WN$ in place of $z$ and then reflect the result in $WR$ for $N,S$, respectively: the order on $W,S,R,N$ is reversed. The first eight low slots are
$$
                  WZ,\ WN,\ RT,\ RS,\ ZN,\ ZS,\ TN,\ TS .
$$
The projection $T_x=(1+D^2-RT^2)/(2D)$ and $-1\le T_y\le0$ are also used, likewise before the reflection for $S$.

Put $\rho=AW$. Since $AB=WR=D$ and $AR,BR,BW\le1$, Ptolemy gives $1+p\le \rho+1$, so $\rho\ge p$. The three points $W,Z,A$ lie on the unit circle at $T$. The positive triples $W,T,A$ and $W,T,Z$ give
$$
    A=\tfrac12\rho^2T+\rho F(\rho)\mathcal JT,\qquad
    Z=\tfrac12z^2T+zF(z)\mathcal JT .
$$
The order $W,A,Z$ makes $\det(A,Z)>0$, so $\rho>z$ by these formulas. Hence
$$
                 AZ=\rho F(z)-zF(\rho).
$$
For example the chord angles at $T$ from $W$ have magnitudes $2\arcsin(\rho/2)$ and $2\arcsin(z/2)$ on the same side, and their difference gives the formula. The five added low slots are $AW,AZ,AR,AN,AS$, using also $AR^2=D^2+\rho^2-2DA_x$.

The extra arm $AT$ does not replace the need for a diameter mate. To test the actual mate, set $U=T-A$. The angle between $U$ and $B-A$ has cosine at least $D/2>1/2$ by $BT\le1$, $AT=1$. Its half-angle sine $y$ lies in $[0,1/2]$. Try both signs in
$$
       B=A+D\left((1-2y^2)U\ \pm\ 2y\sqrt{1-y^2}\mathcal JU\right).
$$
For each of the six distances to $W,R,T,N,S,Z$, allow one if its squared interval contains one, otherwise require a low slot. This is an independent necessary test on **one of** the remaining twelve sites; it never requires a thirteenth.

The [C–C checker](cc.cpp) starts with $(z,x,p)\in I^2\times[0,1/8]$. At $d\ge5$ it tests $\rho$ from the maximum of the two lower endpoints of $z,p$ up to one, with up to $d+1$ bisections. Use $Z,T,A$ as population anchors among the seven. On surviving terminal $\rho$ intervals at $d\ge11$ test each sign for the mate, up to $d$ bisections on $y$. With §5, [the replay](cc.txt) reaches depth twelve of a permitted sixteen, with 474,553 primary boxes and 10,489,701 axis calls (both extra coordinates combined). It invokes the mate test on 2,727 boxes and leaves none unresolved.

## 5. Common interval certificate and conclusion

The two programs share [grid.hpp](grid.hpp), using the test of [2334](https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md) §2. Here are the details for these particular checks.

* The primary boxes split into eight closed children at each level. An axis test bisects a closed interval, stopping as soon as one subinterval survives at the requested depth. A primary box can be rejected by that test only when all its axis choices fail. In C–C the same rule is applied to the nested mate variable, retaining either possible sign.
* Use integer endpoints in units of $2^{-36}$; all intersections, including those of different formulas for one coordinate, retain equality. Products use signed 128-bit intermediates with directed rounding. Squares include zero when appropriate. Reciprocals with positive lower bound are rounded by integer division. Square roots are taken on the nonnegative part; the initial floating estimate is corrected by exact integer square comparisons, adding one grid unit for the upper bound. Assertions on ranges and denominators stay enabled. Realized slots below one are tested against the closed squared range $[1/16384,1]$; reject a forced violation of the weak lower bound $w_*^2$. The test does not require strict separation from $w_*$.
* Sort low-square intervals by right endpoint. For two strictly ordered disjoint intervals ending at $l$ and starting at $h$ respectively, a realization requires at least the smallest positive integer $j$ with $4^jl\ge h$ rank steps between their values by (1). Take longest paths of these lower bounds including a mandatory final step or steps to one; more than seven steps is impossible. Greedily select strictly disjoint intervals in earliest-finish order. Their realized values must be distinct; more than seven is impossible.
* At the last bisection depth on $z$ in C–A₂ or $\rho$ in C–C, use the population bound when seven intervals were selected and $d\ge8$, or six and $d\ge10$. Append the squared unit and diameter to those known low squares. For a further site with two known distances to anchors $P,Q$ separated by $l_0$, a choice of squared radii $r,s$ gives signed projection $(r+l_0^2-s)/(2l_0)$ along $PQ$ from $P$. Use both signs of the remaining perpendicular coordinate. With seven lows it suffices to use the first two anchors.
* With six known lows there is at most one missing value. Use the first two anchors if both distances are known, and otherwise any other cyclic pair with two known distances, requiring the third distance to be missing in the latter case. If just one anchor distance is known, intersect that circle with the other anchors' perpendicular bisector, by projecting its center onto the bisector and using both signs. If all three are missing, allow one extra place for the circumcenter (there is at most one, even for collinear distinct anchors). In any candidate box all distances to measured sites disjoint from the known list and those required missing must be compatible with a **single** low square. An unsafe anchor separation defers the bound.
* For fixed actual radii and centers each signed construction holds at most one further site. Clip coordinates to $[-3/2,3/2]$, since the origin is a measured site and $D<3/2$. Boxes can be merged if the enclosing rectangle has diagonal strictly below $1/128$, by (1). Keeping unmerged duplicates only overestimates capacity. Fewer than eleven places in C–A₂ or twelve in C–C rejects the box. No pairwise restrictions on the further sites are imposed by this test.

For a cold replay with GCC C++20:

```sh
g++ -O3 -std=c++20 ca.cpp -o ca && ./ca | diff -u ca.txt -
g++ -O3 -std=c++20 cc.cpp -o cc && ./cc | diff -u cc.txt -
```

The certificates rule out the two local prescriptions. By §1 these exhaust the possible neighbors of the single-edge component, proving the theorem. $\square$

The conclusion allows the second rare distance to be a later rank. It does not assert rarity at the third rank or a result for all nineteen-point sets.
