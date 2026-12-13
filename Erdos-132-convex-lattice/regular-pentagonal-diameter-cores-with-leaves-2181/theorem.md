# Rare distances for a regular pentagonal diameter core with arbitrary leaves

Let $S$ be a finite set of $n$ distinct points in the plane containing the five vertices of a regular pentagon **whose diagonals realize the diameter of $S$**. Write $\mu$ for unordered multiplicity, $q$ for the second-largest distinct length and $m$ for the smallest.

**Theorem.** Two distinct distances each occur on at most $n$ pairs. More specifically, if there is a diameter endpoint outside the pentagon and $\mu(q)>n$, then:

* There are at most four diameter endpoints outside the pentagon, each a leaf, and at most one site without a diameter or $q$-partner.
* The minimum is rare: $\mu(m)\le n$.

The first conclusion about two distances in the absence of such leaves is [2168](../regular-five-diameter-cycle-rarity-2168/theorem.md). Below we prove the leaf case without any restrictions on the number or placement of diameter isolates. We use the farthest-site geometry of [1443](../regular-odd-diameter-cycle-exact-maximum-1443/theorem.md) and adapt the supported minimum argument of [2095 §5](../simple-odd-diameter-cycle-structure-2095/theorem.md); neither result is invoked outside its scope. This is not a theorem for a nonregular pentagonal core or for unrestricted planar sets.

## 1. The diameter graph and the five bridges

Scale the diameter to one. Index the five core vertices $T_i$ in **diameter traversal**, with all subscripts cyclic modulo five. Write
$$
 \theta=\pi/5,\qquad a=\sin(\theta/2)=(\sqrt5-1)/4,\qquad
 H=\cos(\theta/2),\qquad R=1/(2H).
$$
The angle between the two diameter rays at a core vertex is $\theta$, the core side is $2a$, and $R$ is its circumradius.

Every diameter endpoint is strictly exposed by a unit disk at its mate. Disjoint diameter edges cross in their relative interiors, since otherwise the two diagonals of the strictly convex quadrilateral would have sum exceeding two. A diameter avoiding the core would have to cross all five cycle edges, which would two-color the cycle by the two sides of a line. Thus every other diameter has an endpoint in the core.

Suppose a noncore site $X$ is a diameter mate of $T_i$. The chord $T_iX$ crosses each of the three edges of the cycle path remaining after deleting $T_i$. Its four vertices alternate on opposite sides, two per side. In cyclic convex order this places $X$ in the gap between $T_{i-1},T_{i+1}$ opposite $T_i$. In particular $X$ lies on the **open short unit arc** at $T_i$ between these two mates.

For any $Y\in S$ other than $T_i$, the vectors to the two mates from $T_i$ have strictly positive dot product with $Y-T_i$, since each mate is within one of $Y$. The intermediate direction to $X$ therefore gives
$$
         XY<\max(YT_{i-1},YT_{i+1}).                       \tag{1}
$$
Indeed the absolute angular deviation inside this open semicircle is strictly less than its maximum at the two endpoints. Thus $X$ is a leaf with unique mate $T_i$. Let $L_i$ be the set of such leaves, and $L=\sum_i |L_i|$. The diameter occurs $5+L\le n$ times. Assume $L>0$ for the rest of the proof.

Call the $5+L$ diameter endpoints active and the other sites isolates. By (1) no leaf has an isolate at $q$, since all distances from the isolate are at most $q$. But (1) **does not exclude leaf-leaf pairs at $q$**: the other endpoint of any $q$-pair at a leaf of $T_i$ must be a diameter mate of $T_{i-1}$ or $T_{i+1}$. Besides $T_i$ itself, which gives a diameter, these are $T_{i-2},T_{i+2}$ and the leaves at the two adjacent pivots.

For each cycle edge $T_iT_{i+1}$ take its bridge of possible pairs between the two lists
$$
                 L_i\cup\{T_{i-1}\},\qquad
                 L_{i+1}\cup\{T_{i+2}\}.
$$
At $T_i$ measure the offset $x$ from the ray toward $T_{i+1}$ into the short arc, and similarly at $T_{i+1}$ measure $y$ from the ray toward $T_i$. The added core endpoints have offset $\theta$, and every offset lies in $(0,\theta]$. The two other core mates are on the same side of the bridge line, as are both arcs. Coordinates $(\cos x,\sin x)$ and $(1-\cos y,\sin y)$ give squared distance
$$
  1-F(x,y),\qquad F(x,y)=8\sin(x/2)\sin(y/2)\cos((x+y)/2).    \tag{2}
$$
This $F$ increases strictly in each variable: for the first the sign is that of $\cos(x+y/2)>0$. Every bridge pair is therefore below the diameter, and at most one pair per bridge can be at $q$, namely the pair of the two smallest offsets. Each list has distinct offsets, even if the two minima on different lists have the same numerical value. A single leaf can minimize on both adjacent bridges; the resulting pairs are distinct. In fact a leaf-leaf pair determines its two adjacent pivots, and a leaf-core pair uses one specified other vertex $T_{i-2}$ or $T_{i+2}$, determining the bridge as well.

A leaf's two offsets from the ends of its own arc sum to $\theta$. Testing against the other core endpoint on the bridge of its smaller offset gives
$$
 q\ge q_0=\sqrt{1-F(\theta,\theta/2)} > 2a .                \tag{3}
$$
Equality forces **every** leaf to be an arc midpoint, at most one per pivot, with no adjacent occupied pivots: two adjacent midpoints give $F(\theta/2,\theta/2)<F(\theta,\theta/2)$ and a larger distance. Conversely, a pivot with just one leaf and both adjacent pivots empty, with both its bridges attaining $q$, forces $q=q_0$ by strict increase. Thus all active $q$-pairs are accounted for by bridges with an occupied pivot; no core-core pair is at $q$.

## 2. The isolate budget

We record useful bounds, with finite decimals interpreted as rationals:
$$
 \begin{gathered}
 .30901<a<.30902,\qquad .95105<H<.95106,\qquad .525<R<.526,\\
 .809<q_0<.810,\qquad
 .202<w_0=H-\sqrt{q_0^2-a^2}<.204 .
 \end{gathered}                                             \tag{4}
$$
For example, squaring gives the first three bounds, then
$\sin^2(\theta/4)=(1-H)/2$ and $\cos^2(3\theta/4)=(1+2aH)/2$
give $.1564<\sin(\theta/4)<.1565$ and $.8909<\cos(3\theta/4)<.8912$. Substitution in (3) gives the remaining bounds by squaring.

There is no $q$-pair between isolates. Otherwise the core would be in the intersection of the two closed $q$-disks at the pair. Each closed half of that lens cut by the line of centers has diameter at most $q$: scale $q$ to one, put the ends at $(\pm1/2,0)$ and compare $(x,y),(u,v)$ with $y\ge v\ge0$ using $(x-u)^2+(y-v)^2\le(|x|+1/2)^2+y^2\le1$. Every diameter would switch sides, impossible on the odd cycle.

Put
$$
 p=1-q^2,\qquad w=H-\sqrt{q^2-a^2},\qquad
 0<w\le w_0,\quad p=2Hw-w^2.
$$
Every isolate is in the intersection of the five closed $q$-disks at the core. It has radius at most $R-w$ about the pentagon center. Indeed at radius $r$ some outer distance squared is at least $R^2+r^2+2Rr\cos\theta$ by choosing the vertex nearest the antipodal ray; this increases up to $q^2$ at $r=R-w$, using $H=R(1+\cos\theta)$ and $a=R\sin\theta$. At the center all five distances are $R<q$. Elsewhere the farthest core vertex is unique except on the five positive vertex rays, where two tie. Consequently the only possible double $q$-contacts are the five radial junctions of radius $R-w$, each at distance $w$ from its own core vertex.

Write $B$ for isolates having a $q$-partner, $b=|B|$, $j$ for the number of selected junctions and $i$ for the number of remaining isolates (unsupported). Every partner of a site in $B$ at $q$ is a core vertex. Let $e$ count active $q$-pairs. Assume $\mu(q)>n$, as otherwise we are done. Then
$$
 n=5+L+b+i,\qquad \mu(q)=e+b+j,\qquad
                  e+j>5+L+i,\quad e,j\le5.                \tag{5}
$$
Thus $L\le4$, $j>0$ and $m\le w$.

Let $g$ count the occupied pivots and $r$ their number of runs in the cyclic five-word. Since $1\le g\le L\le4$, we have $1\le r\le2$. There are $g-r$ internal occupied edges and $2r$ boundary edges, counted across the seam as well, so $e\le g+r$. Hence
$$
                         i+(L-g)<r\le2.                   \tag{6}
$$
If either $i=1$ or $L-g=1$, necessarily $r=2$, $j=5$ and $e=g+2$: every available bridge is tight. The two runs have sizes $(1,1)$ or $(2,1)$ up to order, since there is an empty pivot between them in both directions.

* If $i=1$, there are no duplicate leaves at a pivot. The singleton run forces $q=q_0$ by (3), so the runs are $(1,1)$ and $L=2$.
* If $L-g=1$, there is a duplicate at one pivot. Now $q>q_0$ and no singleton run can have just one leaf. Hence the runs are $(2,1)$, with the duplicate at the singleton run and one leaf at each of the two adjacent occupied pivots. Here $i=0$.

## 3. Active minimum edges

No core-core pair is minimal. The same holds for core-leaf pairs: for either offset $x$ of a leaf, its distance to the corresponding arc endpoint is $u=2\sin(x/2)$ and
$$
 p\le F(x,\theta)\le 4aHu,\qquad p/w=2H-w>4aH .
$$
The other two nonmate core distances are at least $\sqrt{1-F(\theta,\theta)}=2a$. Two leaves at adjacent pivots have this same lower bound. Leaves at distinct nonadjacent pivots lie in the two core gaps next to the common mate of those pivots. Viewed from that common mate, their rays enclose the core interior angle $3\pi/5$: all active sites are strictly convex and each leaf is in its designated gap. Their angular separation is therefore greater than $\pi/3$, and their distances from the common mate exceed $w$. Their mutual distance exceeds $w$ as well.

It follows that the only possible active-active minimum edge is the pair at a duplicate pivot. We show that **if this duplicate occurs then $m<w$**. In its run pattern from §2, every outer bridge to an empty pivot has
$F(x,\theta)=p$ for the same smallest offset $x$. Thus the two leaves in the length-two run each have offset $\theta-x$ on their common bridge. At the duplicate pivot the two leaves are at offset $x$ from opposite ends, with $0<x<\theta/2$. Hence
$$
          F(x,\theta)=F(\theta-x,\theta-x)=p,\qquad
          \text{duplicate separation}=2\sin(\theta/2-x).
$$
The first expression increases and the second decreases as functions of $x$. At $x_0=2\arcsin(.12)<\theta/2$ we have
$$
 .269<F(x_0,\theta)<.270,\qquad F(\theta-x_0,\theta-x_0)>.274,\qquad
                    2\sin(\theta/2-x_0)<.148 .
$$
For direct rational checks put $u=.12$, $v=\sqrt{1-u^2}\in(.99277,.99278)$, $z=av-Hu$. The expressions in order are
$8au(Hv-au)$, $8z^2(1-2z^2)$ and $2(a(1-2u^2)-2Huv)$.
Thus $x>x_0$ and $p>.269$. Since $2H(.15)-.15^2<.263$ and $2Hw-w^2$ increases for $0\le w\le w_0$, we have $w>.15$. The actual separation is below $.148$, as required.

For any active site $P$ and diameter mate $U$, the ray to an isolate $Y$ at distance $m$ from $P$ satisfies
$$
 \cos\angle UPY\ge\frac{p+m^2}{2m}\ge\frac{p+w^2}{2w}=H
$$
by $UY\le q$ and $m\le w<\sqrt p$. Thus at most one isolate can be at minimum distance from $P$, since two such rays span at most $\theta<\pi/3$. **If $m<w$**, no core site can have such a neighbor by the radial bound. So the mixed minimum pairs number at most $L$ when $m<w$, and at most $5+L$ otherwise.

## 4. The remaining minimum pairs

The minimum graph within $B$ has maximum degree at most two. Suppose $X\in B$ sees three sites of $B$ at $m$. Fix a core $q$-partner $P$ of $X$. The three rays at $X$ are acute to $XP$ since the three sites are within $q$ of $P$. Write their ordered arguments as $0,\beta,\lambda$ with $\lambda<\pi$; both gaps are at least $\pi/3$. The argument of $XP$ lies in $[\lambda-\pi/2,\pi/2]$. For the middle neighbor take a core $q$-partner $Q$. The middle ray is a nearest of the three directions to the opposite of $XQ$ because its endpoint is a farthest of the three from $Q$. The opposite direction therefore lies in $[\beta/2,(\lambda+\beta)/2]$. These two displayed intervals differ by at most $\pi/3$ for any pair of choices, using the two gap bounds. Thus $\angle PXQ\ge2\pi/3$ and
$$
 PQ^2\ge q^2+(q-m)^2+q(q-m)>1
$$
by (4), impossible. There are at most $b$ minimum edges within $B$.

If $i=0$ and $m=w$, there is no active-active minimum edge, so $\mu(m)\le5+L+b=n$. If $i=0$ and $m<w$, even allowing the one possible duplicate edge gives $\mu(m)\le L+b+1<n$.

Now $i=1$. There are no duplicate leaves, and at most six minimum edges touch the unsupported site by angular separation. If $m<w$, then $\mu(m)\le L+b+6=n$. It remains to take $m=w$, where $q=q_0$, $w=w_0$ and all five junctions are selected. In fact $B$ consists just of these five. Their radius $r=R-w_0$ lies in $(.321,.324)$. Every $B$ site has radius $\rho$ satisfying
$$
              r\cos\theta<q_0-R\le\rho\le r .
$$
It is within angular distance $\theta$ of one of the five junction rays. Its squared distance to that junction is at most $r^2+\rho^2-2r\rho\cos\theta$, increasing in this range, hence at most $(2ra)^2<w_0^2$. By minimum separation it must be the junction itself. Distinct junctions lie at least $2r\sin\theta>w_0$ apart, so no minimum edge is internal to $B$. We obtain
$$
                     \mu(m)\le (5+L)+6=n .
$$
This proves all claims. $\square$

[The diagnostic](verify.py) checks the rational guards and cyclic incidence arithmetic, not the geometric proof. Run `python3 -B verify.py` and compare with [the recorded output](replay.txt).
