# Eleven distances with cuts: how many single edges are needed?

Consider $n\ge23$ distinct planar sites realizing **exactly eleven** distances. Normalize the largest two to $D>1$ and one. A **cut** is a unit pair of diameter isolates. Assume that a cut exists, that the diameter graph has $h\ge3$ nontrivial components, and that the minimum separation satisfies
$$
                       m\ge w=\sqrt{D^2-1/4}-\sqrt3/2.
$$
Write $\mu(t)$ for the number of unordered pairs at distance $t$. A distance is rare if it occurs on at most $n$ pairs. Count original, not pruned, components and sites:

* $f$ is the number of single-edge components.
* $i$ counts isolates without a unit partner.
* $N_5$ counts trees on exactly five vertices and $N_6$ trees on at least six vertices.

**Necessary condition.** If two distinct rare distances do not exist, the diameter graph is a forest, at least one component is neither a star nor a four-vertex path, and
$$
        \mu(1)-n+i+\tfrac12 N_5+N_6\le f.                          \tag{1}
$$
In particular $i+\lceil N_5/2\rceil+N_6\le f-1$. We give a refinement distinguishing the order-five overlap in §4.

**One-edge corollary.** If $f=1$ there are two distinct rare distances. Indeed the component outside the two listed types has at least five vertices, whereas (1) forbids it. This corollary also holds with **at most** eleven distances by [2367](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/ten-label-weak-cuts-one-edge-and-multiedge-trees-2367/theorem.md) for the smaller palettes. At orders 23 and 24 no palette bound is needed for it. In a counterexample the diameter is rare by the forest property, all other distances occur at least $n+1$ times, and there are at most $\binom n2-3<11(n+1)$ nondiameter pairs.

The new ingredients are an eight-site charge at a single edge and a seven-site test for a marked four-edge path at an end of any tree. We use the sharp gap above a rich **shortest** distance, not the same factor at every rank. We make no assertion for two components, no cuts, the strict smaller-minimum regime, or unrestricted numbers of distances.

## 1. Original positions and signs

Assume failure of the two-rare conclusion. By [1960](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) the diameter graph is a forest. For $h\ge4$, [2157](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md) excludes any mixture of stars and four-vertex paths, with a single edge allowed as a star. At $h=3$ use the all-deficit corollary of [2183](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md) for stars alone, [2180](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md) for one four-vertex path and two stars, and [2172](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/three-components-two-hinges-2172/theorem.md) for the other mixtures. Thus a nonstar is present, and the all-order bound of [2334](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md) §1 gives
$$
                  p=D^2-1<.159 .
$$

There are nine distinct **low** distances below one. Write them in increasing order, so
$$
  m=\lambda_1<\lambda_2<\cdots<\lambda_9=d<\lambda_{10}=1<\lambda_{11}=D .
$$
All nondiameter distances are rich. By [1319](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md)
$$
 \lambda_2^2\le(2+\sqrt3)\lambda_1^2<3.733\lambda_1^2,\qquad
 \lambda_{j+1}^2\le4\lambda_j^2\quad(2\le j\le9).
                                                                    \tag{2}
$$
In particular $m\ge1/512$. Also $d^2>1-p$ by [2199](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md). There are **no padded ranks** in these comparisons.

### The count

Use the lifted order of [1960](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2. The actives (diameter endpoints) and the cut endpoints are strictly exposed. Opening at a cut gives two forward active chains; all same-chain pairs are low because a cut crosses each diameter and each disjoint unit pair. The ordered diameter cells advance by single steps in one coordinate within each block and by a **jump** in both coordinates between blocks, with coordinates exchanged at the wrap. The blocks are the nontrivial trees. A tree on $l$ vertices has $s=l-2$ single steps; in particular a single edge has none. The jumps are cyclically ordered, and a jump is **occupied** when cuts join its two gaps. Any occupied jump may be used as the wrap, so every vacant jump is internal. Both reversal and simultaneous exchange of the rows are allowed.

Each adjacent pair of single steps in a block gives an internal position. It is defective if the two steps have the same type (a repeat), or if their types differ and the fourth corner of the three-cell square is not a unit pair (missing switch mark). Let $b$ be the total number of defective internal positions.

At a vacant jump $(W,R)\to(N,S)$ the crossed marks are $WS,NR$ when unit. Let $b_J$ count those missing. All cross-component active units arise at these slots. A selection is a diameter isolate outside the cuts with two active unit partners. Its other contacts are **all low**. All selections use vacant sides ($WN$ or $RS$), at most one per side. This is the local disk argument of [2385](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/eleven-label-weak-cuts-three-or-more-multiedge-trees-2385/theorem.md) §2: the cut midpoint supplies interior, deleting intermediate mates leaves the same jump sides and shortens runs of single steps, and every double is a transition of consecutive retained arcs. A one-edge block has two retained centers with no intervening seam and causes no change in this argument. At a seam the sibling span $x$ is below one; the nearer unit junction has pivot distance $\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w$ and the farther is infeasible. A double across an occupied side would need both its edges to cross a separating cut. This also excludes seams at $m=w$.

Let $j_J$ be the number of selections at a vacant jump. At an occupied jump, write $\ell_J$ for missing first/last arms and $g_J\ge1$ for the number of cut components there on their endpoints. Define costs
$$
 D_J=
 \begin{cases}
       1-j_J+b_J &\text{vacant},\\
       \ell_J+g_J-1 &\text{occupied}.
 \end{cases}
$$
Only a **full double** (two marks and two selections) has negative cost, namely $-1$. Write $L$ for their number and $P$ for the sum of the positive costs. With $r=\mu(1)-n$,
$$
                         r=f-b-i+L-P>0 .                           \tag{3}
$$
Indeed, for $q$ occupied jumps, [1960](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) gives
$\mu(1)-n=\sum j_J+2q-\sum g_J-i-(h-f)-b-\sum b_J-\sum\ell_J$.
It uses the $h-f$ blocks having at least one single step, not $h$. This count retains all cut endpoints and all missing arms.

### The two sites supplied at a nonpositive jump

Face a terminal diameter $(W,R)$ toward the next block. Use the first cut pair at an occupied jump of cost zero. Or, at a vacancy of nonpositive cost, take one selection and one remote active. In either case these give sites $N,S$ satisfying
$$
      RN=WS=NS=1,\qquad WN,RS<1,                                \tag{4}
$$
and low to every other active **of the block of $W,R$**.

In detail, the two cut lists are coordinatewise ordered, so first-first is an actual pair. All arms are present and the only possible other arms go to the next component, including on singleton shores. In the vacant case write the next diameter as $(A,B)$. Either both marks are present with a selection, or both sides are selected with at least one mark. Thus we can take $N=A$ and $S$ the selection on $WA$ if $RA=1$ and that side is selected, or take $S=B$ and $N$ the selection on $RB$ if $WB=1$ and that side is selected. A cross-component mark to this block could involve only $W$ or $R$, since the two components share no other jump for $h\ge3$. This proves all the stated pair conditions. These are measured pairs only: a substituted pair is not used in cut counts, crossing assertions or hull order as if both were actual hull sites.

Take $W=(0,0), R=(D,0)$ with the next first-row end below $WR$ and second-row end above. Then $N$ is below $WR$ and $S$ above. At least one sign follows from its actual hull role; either sign forces the other by the calculation of [2385](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/eleven-label-weak-cuts-three-or-more-multiedge-trees-2385/theorem.md) §1, which we recall. Write $x=WN$, $a=p/x$, $F(t)=\sqrt{1-t^2/4}$. In the positive orthonormal frame starting along $WN$, if $N$ is below $WR$, we have
$$
       R=((x+a)/2,F(x-a)),\qquad S=(x/2,F(x)).
$$
The negative second coordinate for $S$ would give $RS^2=2-x^2/2+xa/2+2F(x)F(x-a)>1$. The determinant of $R,S$ is positive since
$(x+a)^2 F(x)^2-x^2F(x-a)^2=a(2x+a-x^3)>0$. Exchange $W,R$ and $N,S$ simultaneously for the converse. Thus $a<2$ by $RS<1$ and the first coordinates. At a preceding jump use the reflected signs and last-last pair.

## 2. Two local exclusions

Both tests below use the actual palette (2), $d^2>1-p$, $m\ge w$ and $n\ge23$. They need **no additional restriction** on any of the auxiliary contacts. The certificate in §3 proves both.

### S: a full double and an opposite pair

For $p\le.159$ exclude eight distinct sites $W,R,N,S,X,Y,Z,T$ with
$$
       WR=NS=D,\quad RN=WS=WX=NX=RY=SY=RZ=WT=ZT=1,               \tag{5}
$$
all other contacts low. The order $W,N,R,S$ is strictly convex, taken positive, and $Z$ lies on the opposite side of $WR$ from $N$. This resembles mode 1 of [2375](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/eleven-label-two-diameter-components-weak-no-cuts-2375/theorem.md) but uses $p/z$ up to **two**, where $z=WZ$; we do not impose the earlier bound $z\ge p$ here.

Take $W=(0,0)$, $R=(D,0)$; let $J$ denote positive quarter-turn. Set $x=WN,y=RS$. From the swapped $D,1$ lengths, $p=xy$ as in the full trapezoid of [2385](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/eleven-label-weak-cuts-three-or-more-multiedge-trees-2385/theorem.md) §1. Put
$$
 \begin{aligned}
       H&=F(x-y),\quad e=((x+y)/2,-H)/D,\quad N=xe,\quad C=S-R=-ye,\\
       B&=X-R=y\left(-e/2+\frac{y-2x}{4(F(x)+H)}Je\right),\\
       Y&=(x/2)e+\frac{x(2y-x)}{4(H+F(y))}Je.
 \end{aligned}
$$
Indeed in the frame $e,Je$ we have $R=((x+y)/2,H)$, $S=((x-y)/2,H)$, $X=(x/2,F(x))$ and $Y=(x/2,H-F(y))$. The other unit intersections would miss the opposite disks. For the preceding pair take
$$
  v=p/z,\quad r_0=((z+v)/2,F(z-v))/D,\quad Z=zr_0,\qquad
  E=T-R=v\left(-r_0/2-\frac{v-2z}{4(F(z)+F(z-v))}Jr_0\right).
$$
This is the reflected formula of (4); in particular $v<2$.

The seventeen low pairs give fifteen squared slots using $RX=SX$ and $WY=NY$:
$$
\begin{array}{c|ccc}
   WN,RS,WZ & x^2&y^2&z^2\\
   RX=SX,WY=NY,XY & |B|^2&|Y|^2&1-p-2B\cdot Y\\
   ZN,ZS,ZX & |Z-N|^2&1-p-2C\cdot Z&1-p-2B\cdot Z\\
   ZY,TN,TS & |Y-Z|^2&1-p-2E\cdot N&|C-E|^2\\
   TX,TY,TR & |B-E|^2&1-p-2Y\cdot E&|E|^2
\end{array}
$$
They follow by expanding the squared differences with (5), e.g. $|T-N|^2=|R-N|^2+2(R-N)\cdot E+|E|^2=1-p-2E\cdot N$.

### P: the last four alternating edges

For $p\le.14$ exclude seven distinct sites $W,R,N,S,Z,V,U$ with
$$
         WR=RZ=ZV=VU=D,\quad RN=WS=NS=WV=RU=1,                  \tag{6}
$$
all other pairs low. Require the strict convex order $W,V,R,U,Z$ up to reversal, chosen positive, with $N$ below $WR$ and $S$ above in the same frame. Neither $N$ nor $S$ needs to be a hull site.

We reproduce the local coordinates of [2367](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/ten-label-weak-cuts-one-edge-and-multiedge-trees-2367/theorem.md) §1 with just these signs. With $x=WN$, $a=p/x$ write
$$
 e=((x+a)/2,-F(x-a))/D,\quad N=xe,\quad
 C=S-R=a\left(-e/2+\frac{a-2x}{4(F(x)+F(x-a))}Je\right)
$$
from (4). Put $z=WZ,\ \beta=p/z$ and
$$
 G=\sqrt{D^2-z^2/4},\quad H=F(z-\beta),\quad r_0=(z/2,G)/D,
 \quad Z=zr_0 .
$$
In the $r_0,Jr_0$ frame, $R=(z/2,-G)$, $V=((z-\beta)/2,-H)$ by the two lengths to $W,Z$ and the positive order $W,V,Z$. Hence
$$
 \begin{aligned}
 A&=(2z+\beta)/(4(G+H)),\quad K=r_0/2-AJr_0,\quad M=1/4+A^2,\\
 E&=R-V=\beta K,\qquad U=(z/M)K,\quad UZ=z.
 \end{aligned}
$$
Indeed $G^2-H^2=\beta(2z+\beta)/4$, and $\beta<2$ since $VR<1$. Reflection in the perpendicular bisector of $VR$ interchanges $V,R$, fixes $Z$ and maps $W$ to $U$: the two specified distances are interchanged and $W,U$ are on the same side of $VR$. The reflected origin is $pE/|E|^2$, as claimed.

The eleven slots are
$$
 \begin{array}{c|l}
 WN,RS,WZ=UZ,VR,WU&x^2,|C|^2,z^2,\beta^2M,z^2/M\\
 VN,VS&1-p+2E\cdot N,\quad |E+C|^2\\
 ZN,ZS&|Z-N|^2,\quad 1-2C\cdot Z\\
 UN,US&|U-N|^2,\quad 1-p-2C\cdot U .
 \end{array}
$$
For $VN,ZS,US$ also intersect with the direct difference enclosures. This chart is recomputed for nine low ranks; the older ten-distance exclusion is not invoked.

## 3. Exact common certificate

The [C++20 program](verify.cpp) uses mode 0 for S and modes 1,2 for P. Put $I=[1/512,1]$ from (2).

* Mode 0 starts with $(x,y,z)\in I^3$, sets $p=xy$ and intersects $v=p/z$ with $[0,2]$. Its depth cap is 15.
* In P take $y=\max(x,z)$, $\rho=\min(x,z)/y$, $q=p/\min(x,z)$; then $y,\rho\in I$, $0<q<2$, $p=y\rho q$. In mode 1 set $(x,z)=(y\rho,y)$ and $(a,\beta)=(q,q\rho)$; in mode 2 use $(y,y\rho)$ and $(q\rho,q)$. Start with $(y,\rho,q)\in I^2\times[0,2]$ and use depth cap 16.

Reject strictly above the applicable cap on $p$. Intersect all primary squared slots with $[\eta,1]$, where $\eta$ is the larger of $1/262144$ and the lower enclosure of $w^2$. Include a slot $[1-\overline p,1]$ for $d^2$. Every unresolved box splits simultaneously at all three midpoints with shared endpoints, and any unresolved box at its cap is reported open.

**Rank test.** Sort the squared intervals by upper endpoint, clipping them to $[1/262144,1]$. Reject an empty interval. If the last stab reaches an interval, it hits it by the order. Otherwise, for the first stab take its upper endpoint. Each new stab thereafter takes the smaller of the current upper endpoint and the preceding stab times 3.733 **for the second stab only**, or four afterwards, rounding up. Repeat until the interval is reached. Each $j$-th stab dominates the actual $\lambda_j^2$: when a new stab is necessary, no earlier true rank can reach the interval, so the next true rank is bounded by its upper endpoint and by the appropriate multiplier from (2). This works for intermediate advances inside one interval. More than nine stabs is impossible; after $j$ stabs ending at $c$, reject also $4^{9-j}c<1-\overline p$ since even this relaxed multiplier cannot reach the required ninth rank.

**Auxiliary tests.** From depth eight adapt the two-circle and covering tests of [2375](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/eleven-label-two-diameter-components-weak-no-cuts-2375/theorem.md) §3. We need 15 sites outside the eight anchors of S or 16 outside the seven of P. Take a strictly separated sublist of primary slots, greedily by earliest upper endpoint. If its size is $k$, slot $j$ from zero has true rank index at most $10-k+j$, so its lower endpoint divided by $4^{9-k+j}$ is a lower bound on $m^2$. Combine these bounds, rounded down, with $\eta$ to give $m_0^2$.

* If $k=9$, the intervals enclose the nine ordered low squares. Append one and $D^2$. For every ordered pair $l,r'$ of these eleven ranks to $W,R$, test both signs of
$$
               \xi=\frac{D^2+l-r'}{2D},\qquad
               (\xi,\ \pm\sqrt{l-\xi^2}).
$$
Discard a strictly negative upper radicand and require each remaining squared contact to an anchor to meet some rank interval. Each fixed actual rank pair and sign gives at most one point, counting tangency twice if necessary. Fewer than the required number of choices rejects.
* For $k<9$, cover the square $[-2,2]^2$, enough since $W$ is the origin. Subdivide in both coordinates with shared endpoints. A box must meet $[m_0^2,D^2]$ at each squared contact. Add every contact that cannot meet one or $D^2$ to the primary slots as low and apply the rank test. A surviving box of diagonal strictly below $m_0$ may merge into a previous rectangle only if their enclosing rectangle also has diagonal strictly below $m_0$; otherwise start a new rectangle once the side is strictly below $m_0/16$, subdividing if still too large. Each final rectangle contains at most one actual point. Only a complete cover with fewer rectangles than required rejects. Reaching the required number of rectangles or exceeding 5,000 visits is inconclusive.

Endpoint arithmetic uses integer multiples of $2^{-34}$. Magnitudes are guarded below $2^{61}$ integer units, with exact additions and subtractions, four product extrema and outward shifts on signed 128-bit integers. Positive reciprocals use integer division adding one upper unit. Square-root seeds are corrected by integer squares and enlarged above by one unit. Clipping negative lower bounds of squares or roots at zero keeps all real cases. The multiplier 3.733 uses integer ceiling, and all denominators are positive by the stated domains ($F(x),F(z),G\ge\sqrt3/2$ when used, $M\ge1/4$). Initial widths contain at least $2^{25}$ as a factor in endpoint units and subdivisions are checked. Run with assertions:

    g++ -std=c++20 -O3 verify.cpp -o verify
    ./verify | diff -u replay.txt -

All three [replay](replay.txt) rows have zero open boxes. This proves the two local exclusions.

## 4. Charging both ends without reusing a defect

Give each defective internal position two credits and each positive jump $2D_J$ credits. We spend **one** at each end of each full double, as follows.

* At a nonstar block, look at the preceding two single steps toward this end. Their position must be defective. Otherwise the last three actual cells are $(Z,T),(Z,R),(W,R)$ after a possible row exchange, with $WT=1$. The literal mode 0 of [2375](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/eleven-label-two-diameter-components-weak-no-cuts-2375/theorem.md) applies exactly as in [2385](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/eleven-label-weak-cuts-three-or-more-multiedge-trees-2385/theorem.md) §3, not by the no-cut theorem. For clarity: with the next cell $(N,S)$ the order is $W,N,T,R,S,Z$; the four stated diameter pairs and $WS=RN=WT=1$ are present. $WN,RS,RT,WZ,ZN$ are low by the chains; $ZS<1$ follows from $WR+ZS<WS+RZ$. The other $TN,TS$ are at most one by distinct components. The two actual selections on $WN,RS$ are low to all $n-8\ge15$ further sites and have exactly the specified four contacts to the six actives. Here $p<.159<1/3$, $d^2>1-p$, and (2) and $m\ge w$ give the needed rank and population hypotheses. Spend one credit of the defective position.
* At a star with at least two edges the **opposite jump**, i.e. the other jump at this star, must be positive. Otherwise (4) at its first leaf and pivot gives the pair required in [2385](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/eleven-label-weak-cuts-three-or-more-multiedge-trees-2385/theorem.md) §1, using the same reading as [2385](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/eleven-label-weak-cuts-three-or-more-multiedge-trees-2385/theorem.md) §3. The two extreme leaves are distinct and all other contacts and orientations are checked below. Spend one credit at that opposite jump on the star's face.
* At a single edge the opposite jump must likewise be positive, now by test S. Spend one credit there on this edge's face.

Here are the detailed common checks for the last two cases. Write the end cell as $(W,R)$ and the full double to $(N,S)$, with selections $X,Y$. At a star orient the final single advance in the first coordinate, and let $(Z,R)$ be the first cell of the star. At a single edge the first cell is $(W,R)$ itself. Suppose the preceding jump has nonpositive cost. Its reflected pair from (4) has a unit to $R$ from its first member and a unit to $Z$ (star) or $W$ (edge) from the second. For a star, $WZ,ZN$ are low by the chains and $ZS<1$ by the same diagonal comparison as above. The helper pair has exactly the three additional units in (4) and all remaining contacts to these actives low. In particular it cannot see $N,S$ high:

* If it is an actual cut pair, its possible far arms are to the preceding block, different from the following one even at $h=3$.
* Otherwise the selected member has exactly its own supports and the remote active belongs to a block nonadjacent to that of $N,S$ when $h\ge4$. At $h=3$ the third jump must be occupied since both jumps in view are vacant and cuts exist, again preventing a mark.

In all cases the helpers are distinct from the actives of the tested blocks and from $X,Y$ by their roles and support pairs. The hull order gives the one required sign for the reflected helper pair at $(Z,R)$ or $(W,R)$, and (4) supplies the other even for substitutions. For the star the order $W,N,R,S,Z$ is positive and the helper sites in the notation $U,V$ of [2385](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/eleven-label-weak-cuts-three-or-more-multiedge-trees-2385/theorem.md) give $Z,R,U$ positive and $Z,R,V$ negative. For the edge call those helpers $Z,T$: the order $W,N,R,S$ is positive and $Z$ is above $WR$. Thus the star and edge exclusions apply. Neither comparison needs a multiedge assumption on the **neighboring** blocks.

A jump has at most two faces to spend, one per incident block. Each interior defect can serve at most the two ends of its own block. Hence the unspent credits number exactly
$$
                         2(b+P-L)=2(f-i-r).                       \tag{7}
$$

### Long blocks

A block with $s\ge3$ single steps and a zero-cost incident jump must have a defect among the two internal positions nearest that end. Otherwise, read toward the jump, the last four cells are
$$
                       (U,V),(Z,V),(Z,R),(W,R)
$$
with $RU=WV=1$; the hull order is $W,V,R,U,Z$ up to reflection. This actual path has four edges. Taking its two end edges and one diameter in each of two other components gives four disjoint diameters with **no** additional diameter among their endpoints, by acyclicity and the component distinctions. Include a cut. Orient consecutive vectors at their gaps in the direction circle modulo $\pi$, as in [2334](https://github.com/blakestone-x/math/blob/c61cc8873efc4be456a7b84f8f013dcc93785a92/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md) §1. The two gaps incident to the cut cost at least $\chi=\arccos((2-p)/(2D))$ each; the other three cost at least $2\psi=2\arccos(1/D)$ each. This follows by swapping heads: the vector sum has norm at most two in all five cases. Thus $\chi+3\psi\le\pi/2$. If $p\ge.14$, then $D>1.067$, and
$$
   \chi>.51,\qquad\psi>.355
$$
by comparing $1-t^2/2+t^4/24-t^6/720$ at those two rational arguments to $.93/1.067$ and $1/1.067$ respectively. The resulting sum exceeds $11/7$, so $p<.14$. The actual sites from (4) are low to $U,V,Z$, and the other required lows in the path are same-chain. The signs are those of (4) in the orientation $W,V,R,U,Z$. This is exactly test P, impossible.

For each nonstar block with $s\ge3$ let $c$ be its number of defective positions, $e$ the number of its ends at a full double and $t$ the number at positive jumps. It has $2c-e$ unspent internal credits. It may also reserve one unspent credit for each positive face incident to it: only a star or single edge can spend its own face at that jump. Such reservations are disjoint between blocks.

* If $e=2$, its two endpoint positions are distinct, so $c\ge2$.
* If $e=0$ and $t<2$, some end has cost zero, so $c\ge1$. For $t=2$ the faces already suffice.
* If $e=1$, then $c\ge1$. If $t=1$ this gives $2c-e+t\ge2$. If $t=0$ the opposite end sees a zero-cost jump and requires one of its nearest two positions defective. For $s\ge4$ these exclude the first endpoint position, giving $c\ge2$. For $s=3$ the two tests can use the **same** missing switch or repeat. We count only one unspent credit when $c=1$ in this case.

Thus each such block reserves at least two credits except possibly a tree of order five with $e=1,t=0,c=1$, which reserves at least one. Let $E_5$ count those exceptions. A star of order $l\ge3$ leaves all its $\max(0,l-3)$ repeat positions unspent. Consequently, with $B$ the number of nonstar blocks on at least five vertices,
$$
      r+i+B-E_5/2+\sum_{\text{star blocks }T}\max(0,|T|-3)\le f .     \tag{8}
$$
This implies (1). When $f=1$ the required nonstar outside the four-vertex paths makes the left side of (8) strictly greater than one. $\square$
