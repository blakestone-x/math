# A cut-arm obstruction and the number of multiedge diameter components

**Theorem.** Consider nineteen distinct planar sites. Normalize the largest two distinct distances to $D>1$ and one, respectively, and let $m$ be the minimum. Suppose the diameter graph is a forest with $f\ge1$ single-edge components and $\beta\ge3$ other nontrivial components, each with at least two edges. Suppose at least one pair of diameter isolates is at distance one (a **cut**) and
$$
              m\ge w_*:=\sqrt{D^2-1/4}-\sqrt3/2.
$$
Then two distinct positive lengths each occur on at most nineteen unordered pairs.

There is no restriction on the number of cuts or which jumps they occupy. We also give an all-order scale lemma and, at nineteen points with $f=1,\ \beta\ge2$, a necessary structural condition on a counterexample. We do not prove rarity in every $\beta=2$ case, nor address two-component forests here.

## 1. An all-order bound from a cut

**Lemma.** For any finite planar set with the two top distances normalized as above, at least three nontrivial diameter components, a nonstar tree among them, and a cut,
$$
                         p:=D^2-1<159/1000.                   \tag{1}
$$
There is no minimum condition in this lemma.

Take two vertex-disjoint diameter edges in the nonstar tree and one diameter in each of two other components. Their directions and that of the cut give five distinct directions modulo $\pi$. Indeed disjoint diameters cross by strict convexity of the diameter endpoints and the diagonal-sum inequality, and the cut crosses every diameter properly by [1960](https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §1. Also $D\le2$ since a cut endpoint is within one of every site.

For each consecutive projective gap $\theta$ orient the two vectors to have this angle, reversing a vector at the wrap as needed. Exchanging heads expresses their sum as the sum of the two cross vectors. Put
$$
 \psi=\arccos(1/D),\qquad
 \tau=\arccos((1+1/D)/2),\qquad
 \chi=\arccos((3-D^2)/(2D)).
$$
Both gaps incident to the cut have $\theta\ge\chi$, since the squared norm of the sum is $D^2+1+2D\cos\theta$ and both exchanged distances are at most one. Of the other three gaps at least two join different components: there is just one pair of chosen diameters in the same component and it can be consecutive at most once. A gap between components has $2D\cos(\theta/2)\le2$, giving $\theta\ge2\psi$. The remaining gap has this bound or the weaker $2D\cos(\theta/2)\le D+1$, since two more diameters on the four endpoints would produce a cycle in the tree. Thus $\theta\ge2\tau$ there and
$$
                         \chi+2\psi+\tau\le\pi/2 .             \tag{2}
$$

All three angles increase with $D$. At $p_0=.159$, $D_0=\sqrt{1+p_0}$ lies in $(1.0765,1.0766)$, $\sqrt{p_0}>.3987$, and the angles $\chi+\tau,\ \pi/2-2\psi$ lie in $[0,\pi]$. At this value
$$
 4D_0^2\cos(\chi+\tau)
    =(2-p_0)(1+D_0)-\sqrt{p_0(8-p_0)(3D_0+1)(D_0-1)}
    <3.8231-.635
    <8\sqrt{p_0}
    =4D_0^2\sin(2\psi).
$$
For the radical use the lower endpoint for $D_0$ and square; all signs are positive. These rational checks are in [verify.py](verify.py). The strict comparison violates (2), proving (1).

## 2. A local obstruction at an arm pair

Call lengths below one low. In this section take nineteen distinct planar sites, with $D>1$, $p\le.159$, $m\ge w_*$, and all distances in a palette
$$
          0<\lambda_1<\cdots<\lambda_7<\lambda_8=1<D,
          \qquad \lambda_{j+1}\le2\lambda_j\quad(1\le j\le7).
$$
Take six sites in strictly convex order $W,N,T,R,S,Z$ up to reflection and a seventh site $X$. Prescribe
$$
   WR=NS=D,\quad WS=NR=1,\quad ZT=RZ=WT=1,
$$
and either $XW=XN=1$ or $XR=XS=1$. Require every other pair among the seven to be low. No distances to or among the other twelve sites are restricted beyond the global conditions.

**Cut-F lemma.** Neither choice is possible.

Here $ZT$ is a **unit**, not another diameter. The two choices are exchanged by replacing $(W,N,T,R,S,Z)$ by $(R,S,Z,W,N,T)$, a cyclic shift preserving all the other prescribed statuses. It therefore suffices to take $XW=XN=1$.

### Coordinates

Write $x=WN,\ y=RS,\ z=WZ$, $F(a)=\sqrt{1-a^2/4}$ and $\mathcal J$ for a positive quarter-turn. Orient the displayed cyclic order positively. Subtraction of the swapped distance equations for $W,N$ forces reflection of $R,S$ in their perpendicular bisector. The order gives the signs
$$
 \begin{gathered}
 W=(0,0),\quad N=(x,0),\quad
 R=((x+y)/2,H),\quad S=((x-y)/2,H),\\
 H=F(x-y),\qquad p=xy,\qquad X=(x/2,F(x)).
 \end{gathered}
$$
The other choice for $X$ misses both opposite unit disks since $H,F(x)\ge\sqrt3/2$.

Let $v=p/z$. We have $v\le z+\sqrt3$ because $z\ge m\ge w_*$ and $w_*^2+\sqrt3w_*=p$. In contrast with a neighboring full diameter trapezoid, no bound $v\le1$ is assumed. Write $E$ for the unit direction of $WZ$. Since $RZ=1$, the dot product $R\cdot E=(z+v)/2$. The ordered triple $W,R,Z$ gives the positive perpendicular coefficient, of magnitude $F(z-v)$ in the scalar product with $\mathcal JR$. Thus
$$
  E=\frac{(z+v)R/2+F(z-v)\mathcal JR}{D^2},\qquad Z=zE.
$$
Both $WT$ and $ZT$ are one. The order $W,T,Z$ puts $T$ on the negative side of the direction $E$, so
$$
 T=Z/2-F(z)\mathcal JE,\qquad
 RT^2=v^2/4+\big(F(z)-F(z-v)\big)^2 .
$$
The last identity is subtraction in the basis $E,\mathcal JE$ where $R$ has coordinates $((z+v)/2,-F(z-v))$. For sharper enclosures we also use
$$
 D^2 Z=(z^2+p)R/2+\sqrt{z^2-(z^2-p)^2/4}\,\mathcal JR .
$$

The twelve low slots are exactly
$$
          WN,\ RS,\ WZ,\ RT,\ XR,\ XS,\ ZN,\ ZS,\ ZX,\ TN,\ TS,\ TX .
$$
The last six are evaluated by both direct subtraction and the expanded dot product. The anchors for testing additional points are $Z,T,X$, with $W,N,R,S$ the other measured sites.

### Complete interval check

[arms.cpp](arms.cpp) uses the ordered-rank and circle-capacity method of [2309](https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/three-diameter-one-selected-full-jump-obstruction-2309/theorem.md) and [2322](https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/n19-weak-no-cut-diameter-forests-three-or-more-components-2322/theorem.md), with the coordinates, bounds and slots just proved. Start at $[1/128,1]^3$ for $x,y,z$, since all lows are at least $1/128$. Reject if $xy>.159$ is forced. Use the upper bound for $v$ and $-\sqrt3\le z-v\le1$. Reject a slot forced below $w_*^2$ in squared length, and intersect each squared low interval with $[1/16384,1]$.

Sort the remaining intervals by right endpoint. Strict disjointness in increasing order forces at least one rank step. For a lower interval ending at $l$ and higher one starting at $h$, at least the smallest positive $j$ with $4^jl\ge h$ steps are needed. Propagate these lower bounds by longest paths, including the required final step or steps to the unit rank. More than seven steps is impossible. Greedily take successive strictly disjoint intervals by earliest finish. In a realization they enclose distinct actual low values. Eight are impossible.

With seven identified lows, beginning at depth eight, append the unit square and $D^2$. For every choice of squared distances from a further point to $Z,T$ in this list, the two circles give at most two positions. Test both signs, keeping any position box whose distances to all seven measured sites could belong to the list.

With six identified lows, beginning at depth ten, append both upper ranks again. There can be one more low value. For any further point either:

1. the distances to $Z,T$ are known, and the two-circle test applies allowing the missing value at other sites;
2. two anchor distances are known but not those first two, so use the other cyclic pairs and require the remaining anchor distance to be the missing one;
3. just one anchor distance is known, so intersect its circle with the perpendicular bisector of the other two anchors;
4. all three distances are missing, allowing at most the circumcenter, for which one place is reserved.

In particular, for two centers $P,Q$ separated by $d_0$ the projection along the unit vector from $P$ to $Q$ is $(r+d_0^2-s)/(2d_0)$ from $P$ for squared radii $r,s$. In the one-known case project the third center onto the bisector instead. Use both signed square roots whenever possible. All distances forced missing for that point, whether by its role or by disjointness from all known intervals, must admit the **same** low square. Other ambiguous distances are allowed to count as known. Unsafe small denominators defer the test.

For fixed actual values, each circle choice and sign has capacity at most one. Clipping both coordinates to $[-3/2,3/2]$ is valid since $W=0$ and $D<3/2$. Two boxes may be replaced by their enclosing rectangle if its diagonal is strictly less than $1/128$, by minimum separation. Duplicate unmerged positions can only overestimate capacity. Fewer than twelve places for the remaining sites rejects the box. No capacity restriction is used with fewer than six identified lows.

The program uses integer intervals in units of $2^{-36}$. Products round outwards with signed 128-bit intermediates; positive reciprocals round down and up by integer division. Square roots have integer-corrected floor bounds, with an extra grid unit for the upper endpoint. All tested intersections are necessary; subdivision into eight closed children retains the shared faces. The cap is depth seventeen. Across 1,238,145 visited boxes the greatest depth reached is fifteen, with zero unresolved boxes. This proves the Cut-F lemma.

## 3. Occupancy at nineteen sites

For the remainder suppose $f\ge1,\ \beta\ge2$, at least one cut, and the weak minimum inequality. Assume failure of the two-rare-length conclusion. The diameter is rare by acyclicity. Every other distance occurs at least twenty times. Nine nondiameter lengths would demand at least 180 of the 171 pairs, so there are at most seven lows. By [1319](https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md) the next length from each rich low is at most twice it. Prepend halvings if needed; the palette of §2 applies. If all components are stars, including edges, use [2183](https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md) for three or [2157](https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md) for four or more. Hence a nonstar is available and (1) holds.

### Definitions and original ledger

Write $h=\beta+f$, let $A$ consist of the $a$ active sites (diameter endpoints), and let $C$ consist of the $c$ cut endpoints. The remaining sites with unit partners form $E$; $i$ others have no unit partners. The geometry and unit identity used here are [1960](https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2. Each cut crosses every diameter and disjoint unit pair. The vertices in $A\cup C$ are strictly exposed. With a cut at the wrap, the diameter pairs are coordinatewise ordered cells on the two forward chains of actives. A jump advances both coordinates, including the wrap when coordinates are exchanged. The $h$ blocks of cells between jumps are the components. An occupied jump has cuts joining its two opposite gaps; let $r$ be the number of occupied jumps and $g$ the number of components of the cut graph on $C$. Then $g\ge r\ge1$ and $c\ge2r$.

For the $\beta$ multiedge components write $t_s\ge2$ for graph diameter in edges and put $L=\sum_s(t_s-2)$. Let $u$ count single steps repeating the preceding single-step type. Each such step corresponds to an intermediate mate in a fan. They are leaves, and suppressing them keeps both extremes at each nonleaf, leaving a longest path of $t_s$ edges: the nonleaf spine stays connected with both terminal leaves. Thus the original active count is $a=2f+3\beta+L+u$. Write $b$ for the number of missing internal marks at changes of single-step type. The opportunities are on the actual letters, not the suppressed path.

At a jump $(U,V)\to(W,R)$ the ordinary sides are $UW,VR$, and the crossed legs are $UR,VW$. A vacant jump $s$ has $b_s$ missing crossed marks (unit legs), with $B=\sum b_s$ over vacant jumps. On an occupied jump such marks are unavailable. Its cuts form coordinatewise ordered cells on the forward lists in the two opposite gaps. The four arm slots join the first entry on each shore to the starting active of the opposite gap and the last to its ending active. Let $k_C$ be the total missing arms, including the singleton-shore convention.

A site of $E$ has one or two active unit partners, called supports. Indeed the intersection of the active unit disks has interior by the midpoint of a cut. By [2255](https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2 there are no triple contacts and each nonempty tight arc is positive and connected, with centers exactly the retained active sites. Their cyclic order is that of the centers since a reversed outward normal strictly exposes its center. Each double, a site of $E$ with two supports, therefore selects a gap between consecutive retained centers at most once per gap. The jump sides are unchanged on suppressing the intermediate mates. Every other retained gap is a seam between mates of one pivot. Its ends are low since both are opposite the pivot across a cut. For their span $x<1$ the admissible unit junction is at distance
$$
               \sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w_*
$$
from that pivot by strict increase, while the opposite intersection misses its disk. No seam can be selected, including at $m=w_*$. The ends on a side of an occupied jump straddle a cut through its gaps; both supports of a double in $E$ must instead be on one side. Thus only vacant sides are selected.

Write $j_s$ for the number of selected sides of vacant jump $s$ and $J=\sum j_s$. Count active marks, cuts, arms and pairs at $E$ on the original set:
$$
 \begin{aligned}
  20&\le(a-\beta-u-b-2r-B)+(c-g)+(4r-k_C)+(19-a-c-i+J),\\
  J-B&\ge \beta+1-r+u+b+i+(g-r)+k_C .                          \tag{3}
 \end{aligned}
$$
Combining with $a+c+i+J\le19$ gives the space constraint
$$
 4\beta+2f+L+2u+2i+r+b+B+(g-r)+k_C+(c-2r)\le18.              \tag{4}
$$
In particular $\beta\ge4$ is already impossible for $f\ge1$.

## 4. A structural lemma for exactly one single-edge component

**Lemma.** Under the assumptions of §3 with $f=1$, a counterexample would have all the following properties:

1. $u=b=i=k_C=0$, $g=r$, and the unit multiplicity is twenty. All original multiedge components are bare paths.
2. Every vacant jump is of type $F_1$ (both legs marked and one side selected) or $A_2$ (one leg marked and both sides selected).
3. A vacant jump touching a path of at least three edges is $A_2$.
4. At the single edge at least one neighboring jump is occupied. If just one is occupied, the other is $A_2$.

The last item is a claim about the actual neighboring jumps, including the wrap. For $\beta=2$ it is a restriction, not a solution of the remaining case.

### Saturation

Each vacancy is incident to at least one multiedge block. It cannot have both marks and both selections. To see this, orient the chains toward the vacancy with such a block on the left, exchanging rows so that the last three cells in the reading are
$$
                         (Z,R),\ (W,R),\ (N,S).
$$
The first two are from the same block. These are original letters; $Z$ could be a leaf internal to a fan. The order is $W,N,R,S,Z$ up to reflection. The three cells give diameters and fullness gives $WS=NR=1$. The within-chain pairs $WN,RS,WZ$ are low and $ZN,ZS\le1$ across components. The two doubles have exactly their stated contacts and are mutually low, since they belong to $E$. This is precisely [2302](https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md) Theorem 1, allowing all twelve other sites the whole palette.

Thus $j_s-b_s\le1$ at each vacancy, with equality only in states $F_1,A_2$. There are $h-r=\beta+1-r$ vacancies. Equality is forced in (3), including all its nonnegative error terms. This proves items 1–2.

For item 3 let the incident path have at least three edges. If a jump is $F_1$, read toward it, exchanging rows as needed:
$$
                    (Z,V),\ (Z,R),\ (W,R),\ (N,S).
$$
All these cells are actual since the path has no insertions. The order is $W,N,V,R,S,Z$ up to reflection. The switch $WV$ and both legs $WS,NR$ are unit. The six pairs $WN,RS,WZ,VR,ZN,VS$ are low within chains of a cut at the occupied wrap. Also $ZS,VN$ are low by
$$
                WR+ZS<WS+RZ,\qquad WR+VN<WV+NR
$$
in the ordered quadrilaterals $W,R,S,Z$ and $W,N,V,R$. The actual selected double has exactly its two supports. This contradicts the local seven-site test of [2309](https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/three-diameter-one-selected-full-jump-obstruction-2309/theorem.md) §1, in either selection mode.

### Why two vacant neighbors of the single edge are impossible

Read the three terminal, single and terminal cells as $(Z,T),(W,R),(N,S)$ with the ordinary sides $ZW,TR,WN,RS$. These sites have cyclic order $Z,W,N,T,R,S$ up to reflection and induce exactly those three diameters. Here the ordinary sides are low in the two chains of an occupied wrap. The four pairs across the outer components are low as well: for $h>3$ these two are nonadjacent and for $h=3$ the only other jump is occupied, so neither of its legs is available.

If either vacancy is $A_2$, then at least three sides are selected in all. Use [2291](https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md) Theorem 1 on the three actual doubles. When $ZW,TR,WN$ are selected, its six roles $B,P,K,F,Q,O$ are $Z,W,N,T,R,S$; for $ZW,TR,RS$ start at $T$ instead. These readings forbid both $ZR,TW$. If the right vacancy is $A_2$, reverse the order, starting at $N$ or $S$ according to the other selection, forbidding $NR,SW$. The three doubles are mutually low with only the stated unit contacts. Of ten remaining sites, at most two are additional diameter mates of the six: one further mate per outer terminal edge, since $u=0$. Every other site is within one of all six and low to all three doubles. This includes any cut endpoints: a unit partner among the isolates would put the double itself on a cut. The required six auxiliaries exist and their mutual distances may be diameters. Thus an $A_2$ would in fact have neither mark, impossible.

For two $F_1$ jumps use **only** the local TWO chart of [2322](https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/n19-weak-no-cut-diameter-forests-three-or-more-components-2322/theorem.md) §3. It needs the order $W,N,T,R,S,Z$, the three induced diameters, all four crossed legs marked, the low ordinary sides and outer pairs just proved, and one selection on each jump. Exchange the rows to put the right selection on $WN$. The left selection on $ZW$ or $TR$ gives mode 1 or 2. Each double is low to the other and to every letter except its two supports. Hence the fifteen slots of TWO are low. The cap there is $p\le.255$, weaker than (1); the FF angular bound is not used. The eight measured sites leave eleven others, all allowed both upper ranks in that chart. Auxiliary pairs need not avoid unit distances. Thus the TWO exclusion applies despite cuts elsewhere.

### An occupied neighbor and a full selected neighbor

It remains to rule out one occupied neighbor and one $F_1$ at the single edge. Orient from the occupied jump to the vacancy so the actual cells are
$$
                       (U,V),\ (W,R),\ (N,S).
$$
In the two gaps $U$ to $W$ and $V$ to $R$ take their **last** cut sites $Z,T$, respectively. The cells of the cuts in these gaps are coordinatewise ordered because disjoint cuts cross. Every index on both lists occurs, so the last cell is last-last and $ZT=1$. All arms are present by item 1, giving $RZ=WT=1$. This uses neither singleton shores nor a single cut. Reading the other orientation uses the original first-first cell and the corresponding two first arms.

The cyclic order on these six sites is $W,N,T,R,S,Z$, by the chain order and insertion into the two gaps. The only possible active unit partners for $Z$ are $V,R$ and for $T$ are $U,W$, by the arm rule of 1960. In particular
$$
                     WZ,\ RT,\ ZN,\ ZS,\ TN,\ TS
$$
are all low: $N,S$ belong to a third distinct component. The vacant ordinary sides $WN,RS$ are low and its marked legs are $WS,NR$. Its selected double $X$ has precisely two supports and is low to $Z,T$ as a noncut isolate. These are exactly the hypotheses of Cut-F, with the remaining twelve sites unrestricted apart from the palette and global bounds. The contradiction proves item 4 and the lemma.

## 5. The case of at least three multiedge components

It remains to consider $\beta=3$. From (4), $f\le2$. If every component is a star or an unadorned four-vertex path, use [2157](https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md). Otherwise $L+2u\ge2$: a tree of graph diameter at least four contributes at least two to $L$, and a tree of graph diameter three that is not the bare path contributes one to $L$ and at least one to $u$. This rules out $f=2$ in (4), since $12+4+2+1>18$.

Thus $f=1$, and the structural lemma applies. All three larger blocks are paths and at least one path has $t\ge4$ edges. Now
$$
                      L+B+r+(c-2r)\le4 .                      \tag{5}
$$
At both ends of this path the jump is either occupied or $A_2$ by item 3. The two distinct jumps cost at least two in $B+r$. It follows from (5) that $L=2$, the path has exactly four edges, and the other two have two edges each. Moreover **only** its two incident jumps can be occupied or $A_2$. Every other jump is $F_1$.

The single edge must be next to an occupied jump by item 4. It can meet the four-edge path only once in the four-block cycle, so its other jump is $F_1$, also forbidden by item 4. This proves the theorem. $\square$

## Reproduction and limits

Run GCC C++20 with assertions and Python 3 without optimization:

```sh
g++ -O3 -std=c++20 arms.cpp -o arms
./arms | diff -u replay.txt -
python3 -IB verify.py | diff -u ledger.txt -
```

The [interval replay](replay.txt) is the certificate for §2. The [discrete check](ledger.txt) verifies the scalar signs and enumerates the last ordered block-state masks with the single edge at position zero. It sees nine masks after (5) and item 3, excluded by the two-vacancy tests or Cut-F. This check is supplementary to the argument, not a formalization of the geometry. No rarity conclusion for all two-multiedge-block or all nineteen-site configurations follows.
