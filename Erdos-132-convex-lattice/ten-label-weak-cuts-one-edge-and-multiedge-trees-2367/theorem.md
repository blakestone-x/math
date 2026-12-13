# Ten distances with cuts: one single edge beside multiedge diameter trees

Let $S$ be $n\ge21$ distinct planar sites. Normalize the two greatest distinct lengths to $D>1$ and one. Suppose the diameter graph is a forest with exactly **one** single-edge component, at least **two** trees with at least two edges each, and arbitrary isolates. Assume there is a unit pair of diameter isolates (a **cut**), and the minimum distance $m$ satisfies
$$
             m\ge w:=\sqrt{D^2-1/4}-\sqrt3/2 .
$$

**Theorem.** If at most ten distinct positive distances occur, then two different distances occur on at most $n$ unordered pairs each. For $n=21,22$ the same conclusion holds without assuming a bound on the number of distinct distances.

The key new local exclusion concerns a marked four-edge run at an occupied jump. It has **no auxiliary low-contact requirement**. We state and prove it before applying the original cut count. The theorem does not cover a forest with just two nontrivial components, multiple single edges, absence of cuts, or the strict opposite minimum regime.

## 1. Local obstruction at a four-edge end

Put $p=D^2-1$. Call distances below one low. In this section and §2 suppose $0<p\le1/4$, $m\ge w$, and all distances belong to the palette
$$
    0<\lambda_1<\cdots<\lambda_8<\lambda_9=1<D,\qquad
                    \lambda_{j+1}\le2\lambda_j\quad(1\le j\le8).       \tag{1}
$$
The list may contain unused lengths.

**Local lemma.** Among $n\ge21$ sites there cannot be seven sites in strictly convex order $W,N,V,R,S,U,Z$ up to reversal with
$$
 WR=RZ=ZV=VU=D,\qquad WS=RN=NS=WV=RU=1,                               \tag{2}
$$
all twelve remaining pairs low. The other sites are restricted only by diameter, palette and minimum separation.

Orient the order counterclockwise by reflection, put $W=(0,0),R=(D,0)$ and denote the positive quarter-turn by $J$. Use parameters
$$
 x=WN,\qquad z=WZ,\qquad p=D^2-1,\qquad
 a=p/x,\quad \beta=p/z,\quad F(t)=\sqrt{1-t^2/4}.
$$

**The cut pair.** Write
$$
 f=F(x),\quad g=F(x-a),\qquad e=\left(\frac{x+a}{2D},-\frac gD\right),\quad N=xe .
$$
Indeed $RN=1$ fixes the projection, $N$ lies below $WR$, and
$D^2-(x+a)^2/4=1-(x-a)^2/4$. In the orthonormal frame $e,Je$ the vector $R$ has coordinates $((x+a)/2,g)$, whereas $S$ has $(x/2,f)$ by $WS=NS=1$ and the positive order $W,N,S$. Hence
$$
 C:=S-R=a(-e/2+cJe),\qquad c=\frac{a-2x}{4(f+g)}.
$$
This follows by rationalizing $f-g$. Thus $RS^2=a^2(1/4+c^2)$, and $RS<1$ implies $a<2$.

**The path.** Similarly set
$$
 G=\sqrt{D^2-z^2/4},\qquad H=F(z-\beta),\qquad r=\left(\frac{z}{2D},\frac GD\right),\quad Z=zr .
$$
Here $RZ=D$ and $Z$ is above $WR$. In the frame $r,Jr$, $R$ has coordinates $(z/2,-G)$ and $V$ has $((z-\beta)/2,-H)$: subtract $WV^2=1$ from $VZ^2=D^2$ and use the positive order $W,V,Z$. Since $G^2-H^2=\beta(2z+\beta)/4$, put
$$
 A=\frac{2z+\beta}{4(G+H)},\quad K=r/2-AJr,\quad M=1/4+A^2,\qquad
 E:=R-V=\beta K .
$$
Then $VR^2=\beta^2 M$ and $VR<1$ gives $\beta<2$.

The perpendicular bisector of $VR$ fixes $Z$. Reflection across that line interchanges $R,V$ and maps $W$ to $U$: the two distances $WR=D,WV=1$ become $UV=D,UR=1$, and $W,U$ lie on the same side of $VR$ by the given cyclic order. That side determines the circle intersection uniquely, since the reflection preserves the two half-planes of $VR$ individually. Thus
$$
              U=\frac{p}{|E|^2}E=\frac zM K,\qquad
              WU^2=z^2/M,\qquad UZ=z .
$$
For the first formula use $(R+V)\cdot E=|R|^2-|V|^2=p$. All these formulas are necessary; possible extra solutions of an interval relaxation are harmless.

The low pairs are represented by eleven squared slots:
$$
\begin{array}{c|l}
 WN,RS,WZ=UZ,VR,WU & x^2,\ a^2(1/4+c^2),\ z^2,\ \beta^2 M,\ z^2/M\\
 VN,VS &1-p+2E\cdot N,\quad |E+C|^2\\
 ZN,ZS & |Z-N|^2,\quad 1-2C\cdot Z\\
 UN,US & |U-N|^2,\quad 1-p-2C\cdot U .
\end{array}
$$
The expansions use $RN=WS=WV=RU=1$, $RZ=D$ and the definitions of $C,E$. Intersect the three expanded dot-product slots with the enclosures obtained by direct coordinate subtraction.

## 2. Exact interval certificate for the local lemma

The [C++20 checker](verify.cpp) adapts the arithmetic and population tests of [2341](https://github.com/blakestone-x/math/blob/beab8072fbdff39f633471fe032699f9dfc0826c/Erdos-132-convex-lattice/ten-label-full-diameter-jump-obstruction-2341/theorem.md) to (2). In the code $V$ is called T, $S$ is S0, and $C$ is DS. The initial closed box for $(x,z,p)$ is $[1/256,1]^2\times[0,1/4]$: (1) gives $\lambda_1\ge1/256$. Intersect the enclosures for $a,\beta$ with $[0,2]$ as justified above. A valid configuration has positive denominators; $f,G\ge\sqrt3/2$ and $M\ge1/4$. Let $\eta$ be the larger of $1/65536$ and the lower endpoint of the enclosure of $w^2$. Every actual squared separation is at least $\eta$. Clip the low slots to $[\eta,1]$; an empty intersection rejects.

### Low-label test

For the eleven slots and subsequently for extensions, use squared intervals clipped to $[1/65536,1]$, rejecting an empty one. Sort by upper endpoint and keep the latest stab $b$, initially zero. If $b$ reaches the next interval's lower endpoint, it already covers that interval. Otherwise take its upper endpoint $t$ for a first stab, or $\min(4b,t)$ for each next one, repeating as necessary to reach the interval. Reject more than eight stabs or $4^{9-j}b<1$ after $j$ stabs.

The $j$-th stab dominates $\lambda_j^2$. For if an interval still needs a stab, no one of the previous true ranks can meet it, by induction. The next true squared rank is therefore at most its upper endpoint and at most four times the last stab, if any. This works also at intermediate bridging stabs. The final test allows all unused low slots and the step to one. Sorting before upper clipping preserves the required order. Equality at an endpoint is not rejected.

### Fourteen-site capacity

At primary depth at least four take a disjoint sublist of $k$ primary low intervals in earliest-finishing order, insisting on strict separation from the previous interval. They must contain distinct low ranks, so $k>8$ rejects.

* If $k=8$, these intervals with $1,D^2$ enclose the ten ranks. Try **all** ordered pairs of ranks $l,r_0$ (squared) for distances of an auxiliary from $W,R$. The coordinates obey
  $$
           \xi=(l-r_0+D^2)/(2D),\qquad \upsilon^2=l-\xi^2.
  $$
  Discard a strictly negative upper bound for $\upsilon^2$, otherwise retain both signs, even at tangency. Require the remaining five squared contacts to meet rank intervals. For a fixed true palette each ordered pair and sign permits at most one actual site. Fewer than fourteen survivors rejects.
* For $k<8$, use a spatial cover from depth six if $k\ge6$, from depth eight otherwise. Begin with $[-2,2]^2$, sufficient since $W$ is the origin. Check all seven squared contacts on each square for intersection with $[\eta,D^2]$ using outward endpoints. Whenever **neither** one nor the diameter square can occur, add that slot to the eleven low intervals and repeat the low-label test. No auxiliary contact is forced low merely from the name of a site.
* A surviving square of diagonal strictly less than $\sqrt\eta$ may merge with an existing rectangle only if their enclosing rectangle still has diagonal strictly less than $\sqrt\eta$. Otherwise start a new rectangle if the side is strictly below $\sqrt\eta/16$. Bisect in both coordinates when no such action is possible. Reaching fourteen rectangles or exceeding 50,000 visits is inconclusive and returns to primary subdivision. A completed cover of fewer than fourteen rectangles rejects: it covers every feasible location with capacity at most one true site per rectangle, even if rectangles overlap. There are at least fourteen actual sites outside the seven anchors.

### Coverage and replay

Unresolved primary boxes split in all three coordinates with endpoints shared, to depth sixteen, where an undecided box is counted open. Interval endpoints are multiples of $2^{-34}$. The primary integer widths are $255\cdot2^{26}$ and $2^{32}$, sufficient for the exact splits. Spatial bisections are checked and a side below $1/4096$ suffices to start a rectangle. Endpoint sums are exact with magnitude guards below $2^{61}$; products take all four extrema in signed 128-bit arithmetic with floor and ceiling shifts. Positive reciprocals use integer division with one extra unit above. Square roots use a floating seed corrected in both directions by integer squares, again enlarging above by one unit. Negative lower bounds are clipped at zero for squared quantities and for square-root arguments; true radicands are nonnegative. The diagonal tests use 128-bit integer squares. Run with assertions enabled:

    g++ -O3 -std=c++20 verify.cpp -o verify
    ./verify | diff -u replay.txt -

The [replay](replay.txt) has 35,629 bounds leaves, 269,568 low-stabbing exclusions and 65,132 population exclusions, with **zero open**. Its auxiliary counters include internal nodes. This proves the local lemma.

## 3. A single-edge component forces equality

Assume the theorem fails. Since the diameter graph is a forest, its diameter is rare. Every nondiameter distance occurs at least $n+1$ times. For $n=21,22$ there are at most nine such distances: at most $210-2<220$ and $231-2<230$ pairs respectively are nondiametral since there are at least two diameter edges. Thus in every case there are at most eight low distances. By [1319](https://github.com/blakestone-x/math/blob/beab8072fbdff39f633471fe032699f9dfc0826c/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md) each rich distance and the next larger length have ratio less than two. Prepending halvings below the minimum if necessary gives (1), with $m$ still the true minimum.

Let $h\ge3$ be the number of nontrivial components. Use [1960](https://github.com/blakestone-x/math/blob/beab8072fbdff39f633471fe032699f9dfc0826c/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2 on the **original set**. Both the $a_0$ active sites (diameter endpoints) and $c_0$ cut endpoints are strictly exposed. Each cut crosses every diameter and every disjoint unit pair. In particular each pair within one forward chain at a cut is low.

**Scale.** Take a cut and one diameter in each of three components. All four chords cross pairwise, so their directions are distinct modulo $\pi$. In a consecutive projective gap of size $\theta$ orient the two vectors at angle $\theta$. Swapping heads leaves the sum unchanged and both exchanged lengths are at most one, since either they join different diameter components or both touch isolates. The two gaps at the cut therefore have $D^2+1+2D\cos\theta\le4$; each of the other two has $2D\cos(\theta/2)\le2$. Hence
$$
  \chi+2\psi\le\pi/2,\qquad
  \chi=\arccos((3-D^2)/(2D)),\qquad \psi=\arccos(1/D).
$$
Here $D\le2$ through any cut endpoint. Both angles increase with $D$. At $p=1/4$, $D=\sqrt5/2$, we have $2\psi<\pi/2$ and
$\cos\chi=7/(4\sqrt5)<4/5=\sin(2\psi)$. This contradicts the gap sum, so $p<1/4$.

**Slots.** In the lifted cyclic order the diameter cells on the two forward active chains from a cut advance one coordinate at a time inside each component block. A simultaneous advance, a jump, separates blocks and includes the exchange of coordinates at the wrap. For a jump $(W,R)\to(N,S)$ its sides are $WN,RS$ and its crossed legs are $WS,NR$. Each cut joins opposite gaps at one jump. Let $q\ge1$ be the number of occupied jumps and $g\ge q$ the number of connected components in the cut graph on its endpoints.

There are no active unit legs at an occupied jump. Its four arm slots join the first cut endpoint in either gap to the opposite starting active, and the last to the opposite ending active. Only these active contacts are possible at cut endpoints. First-first and last-last are actual cuts by coordinatewise order, including for singleton shores. Write $\ell$ for the total number of missing arms. At a vacant jump $J$ write $b_J$ for the number of missing crossed legs. Within blocks write $u$ for the number of single steps repeating the preceding single type, and $k$ for the unused active unit slots at switches between unlike singles. There are $a_0-2h$ single steps and exactly $h-1$ blocks with at least one such step. Thus the active unit count is
$$
      e=a_0-(h-1)-u-k-2q-\sum_{J\ {\rm vacant}} b_J .
$$

**Supports.** A noncut diameter isolate has at most two active unit supports by [2255](https://github.com/blakestone-x/math/blob/beab8072fbdff39f633471fe032699f9dfc0826c/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2: the midpoint of the ends of a cut gives interior to the active unit-disk intersection. The positive arcs are connected and ordered cyclically by their centers (the reversed normals expose those centers). They correspond to the actives after setting aside strict intermediate mates in diameter fans. Such mates are leaves; shortening each run of like single steps to one leaves both sides of every jump unchanged, as in [1964](https://github.com/blakestone-x/math/blob/beab8072fbdff39f633471fe032699f9dfc0826c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md) §§1–3. At least three arcs remain. Hence a double support selects one successive gap, at most once per gap.

Other than the jump sides, gaps between retained centers join two mates of a common pivot. Their span $r$ is below one since both lie in the chain opposite the pivot at a cut. Of their two unit-circle intersections one is farther than one from the pivot. The other has pivot distance
$$
             \sqrt{D^2-r^2/4}-\sqrt{1-r^2/4}<w
$$
by strict increase up to $r=1$. This rules out selection even at $m=w$. Neither side of an occupied jump can be selected because its ends straddle a cut that both support edges would have to cross.

Write $j_J\le2$ for actual selections on a vacant jump and $i$ for the number of diameter isolates without a unit partner. Every selection has low distance to every other site except its two supports: a unit pair between isolates would make it a cut endpoint. The original unit count is therefore
$$
\begin{aligned}
 \mu(1)&= e+(c_0-g)+(4q-\ell)+n-a_0-c_0-i+\sum_{J\ {\rm vacant}}j_J,\\
 \mu(1)-n&=1-(g-q)-u-k-\ell-i
                  -\sum_{J\ {\rm vacant}}(1-j_J+b_J).                  \tag{3}
\end{aligned}
$$

**Full jumps.** Every vacancy has a multiedge block on at least one side because there is only one single edge. Read toward the vacancy from such a block, reversing and exchanging coordinates as needed. Open at an occupied jump. The last two original cells and the next one are $(Z,R),(W,R),(N,S)$, giving strict order $W,N,R,S,Z$ up to reflection. If both crossed legs are marked, $WR=RZ=NS=D$ and $WS=NR=1$. The distances $WN,WZ,ZN,RS$ are low within chains; $ZS<1$ by the strict diagonal-sum inequality $WR+ZS<WS+RZ$. Two selected sides would give the two additional actual sites of [2341](https://github.com/blakestone-x/math/blob/beab8072fbdff39f633471fe032699f9dfc0826c/Erdos-132-convex-lattice/ten-label-full-diameter-jump-obstruction-2341/theorem.md), low to one another and to all fourteen required further sites, including any cut endpoints. The scale, palette and minimum hypotheses hold. Thus $j_J-b_J\le1$.

It follows from (3) and $\mu(1)\ge n+1$ that
$$
 g=q,\qquad u=k=\ell=i=0,\qquad j_J-b_J=1
          \quad\text{for every vacancy}.                               \tag{4}
$$
In particular every block is a bare path: there are no intermediate fan mates and the single steps alternate. All three-edge subpaths have their end-to-end unit mark. Every vacancy is of type $F_1$ (two unit legs, one selection) or $A_2$ (one unit leg, two selections).

## 4. A long component is impossible

If all paths have at most three edges, then for $h\ge4$ use [2157](https://github.com/blakestone-x/math/blob/beab8072fbdff39f633471fe032699f9dfc0826c/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md). For $h=3$ use [2172](https://github.com/blakestone-x/math/blob/beab8072fbdff39f633471fe032699f9dfc0826c/Erdos-132-convex-lattice/three-components-two-hinges-2172/theorem.md) for two three-edge paths, [2180](https://github.com/blakestone-x/math/blob/beab8072fbdff39f633471fe032699f9dfc0826c/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md) for one, and the all-deficit corollary of [2183](https://github.com/blakestone-x/math/blob/beab8072fbdff39f633471fe032699f9dfc0826c/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md) for none. These results allow single edges as stars and arbitrary cuts; (4) has excluded extra pendant leaves on the three-edge paths. Thus there must be a path of at least four edges.

At one end of such a path write its first five vertices in path order as
$$
       P_0=W,\quad P_1=R,\quad P_2=Z,\quad P_3=V,\quad P_4=U .
$$
Read toward the jump at this end, exchanging rows if necessary. The original entries end in
$$
                    (U,V),\ (Z,V),\ (Z,R),\ (W,R).
$$
In particular $WV=RU=1$ by (4).

**Vacant case.** Let $(N,S)$ be the next diameter. The six original letters occur in strict cyclic order $W,N,V,R,S,Z$ up to reversal. Their only diameters are $WR,RZ,ZV,NS$. The only candidate units are $WV,WS,NR$: the same-chain pairs are low, and
$$
        WR+ZS<WS+RZ\le1+D,\qquad WR+VN<WV+NR\le2.
$$
Here $WS,NR\le1$ are cross-component.

* With $F_1$, these are exactly the six convex sites of [2352](https://github.com/blakestone-x/math/blob/beab8072fbdff39f633471fe032699f9dfc0826c/Erdos-132-convex-lattice/ten-label-one-selected-marked-run-2352/theorem.md). The actual selection at $WN$ or $RS$ gives its seventh site. Every other contact of that selection is low, so any fourteen further sites qualify for the **local** theorem, irrespective of cuts elsewhere.
* With $A_2$, use [2359](https://github.com/blakestone-x/math/blob/beab8072fbdff39f633471fe032699f9dfc0826c/Erdos-132-convex-lattice/ten-label-double-selection-order-and-shared-palette-2359/theorem.md). For $WS=1$ take $(B,P,F,Q)=(W,N,R,S)$, and for $NR=1$ take $(N,W,S,R)$. These are the two reflected readings of the four convex sites; the actual two selections supply the unit contacts to $B,P$ and $F,Q$. For unequal side lengths all fifteen required further sites can be chosen freely, being low to both selections. For equal side lengths take **$V$** as the additional site called $Z$ there. It has exactly one unit among the four, namely $VW$, and is low to $R,N,S$ and both selections. It is distinct from the four and the two selections. There remain at least fourteen sites, all low to both selections. The bound $p<1/4<.255$ verifies the scale in either case.

Thus neither vacancy is possible.

**Occupied case.** Let $(N,S)$ now be the first-first actual cut after $(W,R)$, with $N$ in the gap following $W$ and $S$ in the gap following $R$. The two arms $RN,WS$ are present by (4). All active contacts from $N,S$ other than these to the five displayed vertices are low: the other possible arms, even on singleton shores, lead to the next component, not this path. The five actives have exactly the four path diameters and the two three-step units, since internal active marks come only from switches and the jump legs concern different components. The convex order is $W,N,V,R,S,U,Z$ up to reversal, from the two forward rows $U,Z,W,N$ and $V,R,S$ in the lifted list. All seven sites are distinct, five active and two inactive.

This is precisely (2). The fourteen further sites of the local lemma may have any ranks consistent with the global bounds. Its contradiction finishes the proof. $\square$
