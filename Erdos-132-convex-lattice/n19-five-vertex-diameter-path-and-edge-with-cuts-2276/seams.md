# An occupied seam: a minimum-path obstruction

Use [the main note](theorem.md). Suppose $S\ne\varnothing$. A selected pivot $j\in S$ has a double $X_j$ on the perpendicular bisector of its mates, on the pivot side. The other intersection is farther than one from the pivot. Hence
$$
 jX_j=f(z_j),\qquad f(z)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4},
 \qquad \sigma<f(z_j)<w.                                   \tag{4}
$$
Here $z_j$ is the span of its mates. In particular $m<w$.

## 1. Local minimum counts

The following transfers use local arguments only. No bound on the number of hull vertices, and no assumption that every inactive unit partner is active, is made.

**Active separations and caps.** By [2106](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md) §1 all active separations exceed $w$: the diameter graph is a forest, no pair of leaves shares a mate, and $D<5/4$. For every diameter $UV$ and common unit point $J$ of its ends we have
$$
          JZ\ge\sigma\quad\text{for }Z\in\operatorname{conv}(B\cup I).
                                                                    \tag{5}
$$
Indeed a diameter in the other component has both ends within one of $U,V$ and within one of $Z$ by convexity. Contract both ends about $J$ by factor $1/(1+JZ)$. They stay in the two unit disks by convexity and enter the unit disk at $J$. By the three-disk cap of [2120](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md) §1, applicable since $1<D<5/4$, their new separation is at most one. This proves (5).

**Inactive boundary.** For $X\in B$ and any unit support $U$, $N_X=X-U$ satisfies
$$
       N_X\cdot (X-W)\ge |X-W|^2/2
       \qquad (W\in B\cup I).
$$
This includes cut supports. In particular $B$ is strictly convexly positioned. By the boundary argument of [2249](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md) §2 every minimum edge within $B$ is consecutive in cyclic order. Indeed two skipped vertices on opposite sides of the chord would each have angle at most $60^\circ$, forcing both arcs between the two outward normals to exceed $120^\circ$, whereas their vector difference is at most $D+m<\sqrt3$. A full boundary cycle is impossible: a cut has length one, so both routes along the cycle would need at least eight edges by $7m<1$, and $b\le12$. The minimum graph in $B$ therefore has $k\ge1$ path components, including isolates, with $b-k$ edges in all. Equivalently $k$ cyclic adjacencies of the full $B$ list are not minimum edges. Here $b\ge8$ since (1) gives $i\le4$.

**Matching and supports.** We detail why the local mixed comparisons of [2230](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/n19-h9-connected-nine-active-strict-2230/mixed.md) §§2,4 apply. First if $m<\sigma$ there is no active–inactive minimum pair, by the triangle inequality through a diameter mate. At $m\ge\sigma$ the matching estimates below hold also at equality.

1. All inactive minimum neighbors of an active $P$ have rays within strictly less than $30^\circ$ of any fixed mate ray $PU$, because
$$
             \cos\angle UPX\ \ge\ \frac{p+m^2}{2Dm}
                >\frac{\sqrt3+2m}{2D}>\sqrt3/2.
$$
Thus there is at most one. In the other direction, an inactive point cannot have two active minimum neighbors. The local short-pair proof [2218](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/strict-gap-connected-nonagon-single-level-2218/theorem.md) §5 applies to all seven actives: a common mate forces their separation at most $w$, already excluded. With distinct mate sets and no common mate, diameter-linked chosen mates are impossible by the near-cap comparison there using (5); otherwise Ptolemy forces separation at least $p$ and the incompatible angle bounds of that section apply. The only scale conditions used there are $D<1.20$, $\sigma\le m<w$, and the active separation in the common-mate case.
2. If $PX=m$ and $RX=1$, take $PU=D$. If $PR\le1$, then $UR=D$ by the support-angle argument of 2249 §3: $h=UX\in[D-m,1]$, $\angle UXP>150^\circ$ since $\cos\angle UXP\le(m^2-p)/(2m)$. If $UR\le1$, then $\angle UXR\le\arccos(h/2)\le\pi/3+.08m$ using $m-\sigma<.134m$. This contradicts $\angle PXR\le\arccos(m/2)\le\pi/2-m/2$. But $UR=D$ is itself impossible: $X$ is within $[D-w,1]$ of both ends, contrary to (5) and the same near-cap comparison of 2218 §5. Thus **every support of $X$ is a diameter mate of $P$**. No member of $C$ can attach at $m$, and neither can an ordinary double since its two supports have no common mate.
3. The contact bound in 2230 §4 gives at most three minimum neighbors in $A\cup B$ for each site of $I$, with the sites attaining three independent in the minimum graph of $I$. To be explicit about the transfer, for a site with no active neighbor the three-contact argument and independence for two such sites are also those of 2249 §2: normals for sites at mutual distances at most $3m$ differ by at most $D+3m<\sqrt3$, so lie in a common arc shorter than $120^\circ$, and cannot traverse two whole angular cells. In the mixed argument an active neighbor is unique by part 1. Its normal $P-U$ uses a fixed diameter mate. The estimates of 2230 §4 use only $UW\le1$ for inactive $W$, the displayed normal inequality, support separations bounded by $D$, and the scale $D<1.174,\ m<.1962,\ m<2\sigma/\sqrt3$ (all strict here). In particular the estimate for two active normals uses $m/D<2(1-1/D)/\sqrt3$, not $m>\sigma$. The proof does not use that a support chosen for a $B$ normal is active. Hence the mixed and pure/mixed saturation exclusions both apply even with cuts. No mixed comparison is needed at $m<\sigma$.

Let $F$ count the active–$B$ minimum edges; their $B$ sites are called **attached**. Put $\alpha=7-F$. By the matching and support statements
$$
                          F\le b-c-|O|.                       \tag{6}
$$
When $i\le3$, minimum pairs touching $I$ total at most $3i+[i=3]$: nonsaturated sites cover the internal edges, and the edge count minus the cover size is at most zero for at most two vertices, and at most one on three. Thus
$$
 20\le F+b-k+3i+[i=3],\qquad
                  \alpha+k\le 2i-1+[i=3]\quad(i\le3).       \tag{7}
$$
In particular $i=0$ is impossible, and $m<\sigma$ is impossible for $i\le3$ since it gives $\alpha=7$.

**A short path cannot carry the attachments at $i=1$.** Then $\alpha=0,k=1$. The eleven $B$ sites form a minimum path. Choose the three disjoint active diameters $12,45,67$ and take the corresponding pairs of attached sites. Each such pair spans at least seven path steps by $D-2m>6m$. Two ends of any cut, distinct from all those sites, span at least eight. But four disjoint pairs on path indices $0,\ldots,10$ have sum of spans at most $(10+9+8+7)-(0+1+2+3)=28$, less than $3\cdot7+8$. Hence $i\ge2$.

## 2. The six-letter test and one short level

If $q=1$, (1) gives $j\ge1+i$. At $i=3,4$ this implies $c\le b-j\le5$. At $i=2$, (7) gives $F\ge5$ and (6) again gives $c\le5$. The cut graph is bipartite on its two lists; omitting the smaller list removes all cuts at cost at most two sites. Thus at least ten mutually low inactive sites are available for the main note's 1838 test, including **all** of $E$. When applying the test we keep its three specified doubles and extend arbitrarily to ten from the remaining available sites.

Since $i\ge2$, (1) gives $e_A+j\ge7$. Enumerate all subsets of $14,25,46,57$ for marks and of $13,24,35,56,47$ for doubles. In each six-letter cyclic reading or reverse with the required diameters, test the specified three doubles against both forbidden marks. The six readings and contact pairs are in [replay.txt](replay.txt). Every $E$ double has just its stated active contacts. The six surviving masks are
$$
\begin{array}{c|c|c}
 M & S & O\\ \hline
 14,25,46,57 & 2,3,4 & -\\
 14,25,46,57 & 2,3   & 56\\
 14,25,46,57 & 2,4   & 56\\
 14,46,57    & 2,3,4 & 56\\
 14,25,46,57 & 2,4   & 47\\
 14,25,46,57 & 2     & 56,47
\end{array}
$$
Every row has $e_A+j=7$. Therefore $i=2,\ g=1,\ f_0=0$ by (1). For $q=2$, (1) gives $i\le3$ directly. We now have $2\le i\le3$ and $m\ge\sigma$ throughout.

There is a single length at most $w$. Indeed $w<2m/\sqrt3$, so inactive pairs of length at most $w$ form a straight-line planar graph: a crossing quadrilateral would have an angle at least $90^\circ$ and hence a diagonal of length at least $\sqrt2m$; such an edge cannot contain a third site either. Since every $B$ site is strictly exposed among the inactive sites, triangulation gives at most $3\cdot12-b-3=21+i$ such pairs. For an active $P$, the cone in part 1 above remains strictly narrower than $60^\circ$ for all inactive neighbors of distances $h\le w$ since $(p+h^2)/(2Dh)$ is decreasing there and $(p+w^2)/(2Dw)>\sqrt3/2$. Three neighbors would give two rays separated by at most $30^\circ$, with squared separation at most $(w-m)^2+4w^2\sin^2(15^\circ)<m^2$. Thus there are at most fourteen mixed short edges and no active short edges, totaling at most 38. Two such lengths require forty pairs.

By (4), every selected seam is at $m$ from its pivot, so $m>\sigma$, disposing of equality. The selected turns have one common value $x$ by strict increase of $f$, and
$$
             p+m^2=2Dm\cos(x/2).                             \tag{8}
$$
At a pivot with an inactive minimum neighbor the two mate rays must each be within $x/2$ of that neighbor's ray. At turn $x$ equality forces both mates to be unit supports, hence selection since a cut endpoint cannot attach. Thus any unselected pivot having a minimum neighbor has turn strictly less than $x$.

## 3. Three occupied seams

If all three seams are occupied, at least one hinge is marked. For $q=1$ this follows from the table; for $q=2$ use $e_A+j\ge2+i$ and $i\ge2$. The common turn must be $x=\tau$ by (2), so both hinges are marked. Write
$$
 z=2D\sin(\tau/2)=\sqrt{D\sigma},\quad
 r=\cos\tau,\quad t=1-2m\cos(\tau/2)/D=(1-m^2)/D^2 .
$$
The path is a circular orbit of radius $D/(2\cos(\tau/2))$, because successive directed edges turn through $\pi+\tau$ up to reflection. Its seam projections are radial images at factor $t$; the last identity uses (8). The following seven low values are realized:
$$
 m,\qquad tz,\qquad \sqrt{m^2+t z^2},\qquad z,\qquad
             2rz,\qquad tD,\qquad L=\sqrt{1-tp}.
$$
Indeed use respectively $2X_2,X_2X_4,X_2\,4,24,15,X_2X_3,X_2\,5$. When just one endpoint of an original chord of length $l$ is projected, the new squared length is $m^2+t l^2$; subtract at original lengths $1,D$ to get $L^2=1-tp$.

For later use,
$$
 \frac{z}{f(z)}
   \ \ge\ \sqrt{\frac D\sigma(1-D\sigma/4)}>3
                           \qquad (z=\sqrt{D\sigma}).        \tag{9}
$$
In fact $f(z)\le\sigma/\sqrt{1-z^2/4}$ by differentiating $\sqrt{u^2-z^2/4}$ on $[1,D]$, and (3) gives the last strict bound. Now $t>.79$, so $tz>2m$. The mixed radical is strictly above $tz$ and below $z$, the latter equivalent to $m^2<p\sigma$ by $z^2=D\sigma$ and the formula for $t$. This holds since $m^2<4\sigma^2/3$. Also $z<2rz<.714<.88<tD$, and $L^2-t^2D^2=(1+t)m^2>0$, with $L<1$. These therefore exhaust the low palette in order, contradicting the factor-two bound after $m$.

## 4. Both jumps

If $q=2$ then $j=|S|$ and $e_A\le2$. By (1) and §3 the only possibility is $i=j=e_A=2$, $g=2$, $f_0=0$. By (7), $\alpha+k\le3$. We have $b=10$, $c\ge4$. A single path would have to carry disjoint cuts in both jumps, each spanning at least nine steps since $8m<1$. But there is only one nine-step pair. Hence $k\ge2$, so $F\ge6$; (6) forces $c=4,\ F=6,\ k=2$.

Each cut has its ends in different paths, as each path has at most nine sites. Hence both paths have at least two cut sites and at most eight sites in total apiece. Their diameters are at most $7m<1-2m$ by (3). Replace each of the six attached actives by its image in $B$, retaining also the four cut sites. Every original high pair among these ten labels must have images on opposite paths, since displacement costs at most $2m$.

But there are two disjoint odd cycles among the seven actives and four cut sites before omitting the one unattached active. One uses the mark $14$ and the four-edge walk from 1 via the cut site supported by $1,7$, then 7, then the cut site supported by $7,4$, to 4. The other uses the mark $25$ and the analogous walk through the cut site supported by $2,6$, then 6, then the cut site supported by $6,5$. All these arms occur because each jump has one cut and $f_0=0$. At least one odd cycle survives the omission, a contradiction.

## 5. One jump: fitting sites into the minimum paths

The four remaining rows all have both hinges and both ordinary legs marked. The three turns therefore read $x,y,x$ by (2), using selection of pivot 2. If 4 is not selected, it cannot have a minimum neighbor by §2.

Here $i=2,\ b=10,\ \alpha+k\le3$. The cut cell word is connected ($g=1$), all arms are present, and the $7-\alpha$ attached active images, the $c$ cut sites and the $|O|$ ordinary doubles are mutually distinct. In one minimum path a pair of path indices at difference $h$ is separated by at most $hm$. Thus we have the following lower bounds on index differences, imposed only within a common path:

| Sites | Index span at least | Reason |
|---|---:|---|
| images of a diameter | 7 | $D-2m>6m$ |
| images of a mark | 6 | $1-2m>5m$ |
| ends of a cut | 8 | $1>7m$ |
| cut site or ordinary double and image of an active support | 7 | $1-m>6m$ |

[seams.py](seams.py) enumerates $k=1,2,3$, $0\le\alpha\le3-k$, and the unattached subset of size $\alpha$ avoiding $S$ and including 4 when unselected. Try $2\le c\le10-(7-\alpha)-|O|$, every positive split into two list sizes and every connected cut word (one-coordinate steps). Try each nonincreasing partition of ten into $k$ path orders. In a profile, inject just the displayed sites into the path positions by recursively trying all unused positions consistent with already assigned spans. No test requires that the other path sites or distances be realizable. The recursion stops at a successful placement or after all choices fail. The paths may be sorted by size without losing a placement.

Of 415 profiles, six admit placements. All six require
$$
             S=\{2,4\},\quad |O|=1,\quad k=3,\quad
                        \alpha=0,\quad c=2.                 \tag{10}
$$
We exclude them together.

## 6. The last cyclic adjacency

Every active is now attached. Name the corresponding $B$ sites $Y_1,\ldots,Y_7$, so $Y_2=X_2,Y_4=X_4$. Pivot 3 is unselected, hence $y<x$, and $x>\tau$ by (2). Put
$$
 t=(x+y)/2,\quad r=\cos t,\quad s=\sin t,\quad
 a=13=35=2D\sin(x/2),\qquad l=24=2D\sin(y/2).
$$
The alternating edge vectors give
$$
           p=2alr,\qquad 15=2ar<1,\qquad
           X_2X_4=|l-2ms|.                                 \tag{11}
$$
For detail set site 1 at zero and site 2 at $D$ in the complex plane. The next three path vectors are $-D e^{\mathrm{i}x},D e^{\mathrm{i}(x+y)},-D e^{\mathrm{i}(2x+y)}$ up to reflection, where $\mathrm{i}^2=-1$. The two odd chords differ by a rotation $2t$. The displacements from 2 and 4 to the seam sites are $-m e^{\mathrm{i}x/2},-m e^{\mathrm{i}(3x/2+y)}$; their difference subtracts $2ms$ along the vector from 2 to 4. The active pair $15$ is low by the mark list.

We have $a>3m$. Indeed $m=f(a)$ and $a>\sqrt{D\sigma}$; the ratio $a/f(a)$ increases on $(0,1)$ since rationalization gives the sum of $a\sqrt{u^2-a^2/4}$ for $u=D,1$, divided by $p$. Apply (9). Also $15>a$ since $r>1/2$. Further, $X_2X_4>m$. To see this, $s\le (a+l)/(2D)$ and $a+l<1/(2r)+p$ by $l\le a<1/(2r)$ and (11). Starting with $r>1/2$ and $p<.241$, this gives $r>.78$, and reinsertion gives $s<.442,\ r>.89,\ a<.562$. Therefore
$$
 \frac{l}{m}=
 \frac{\sqrt{D^2-a^2/4}+\sqrt{1-a^2/4}}{2ar}
           >\sqrt{4-a^2}>1+2s ,
$$
as required.

Write $X,Y$ for the unique cut ends in the first and second gap lists, so their active support pairs are $71,62$ respectively. Write $T$ for the single occupied ordinary junction. In the following cyclic order insert $T$ in exactly one bracket according to its two supports:
$$
       X_2,\ X_4,\ [T_{56}],\ Y_7,\ Y,\ Y_1,\ Y_3,\ Y_5,\
                      [T_{47}],\ Y_6,\ X .                 \tag{12}
$$
Indeed every $B$ site is now supported by an active site. Thus the order of $B$ follows the boundary of $K$ and its active-center order $1356247$. The seven attached sites use only mates as supports. Hence $Y_1,Y_5,Y_6,Y_7$ are singles at $2,4,7,6$ respectively, and $Y_3$ is a single at 2 or 4. At a shared support the two singles are ordered as their attached mates: the true mate rays at that support are separated by $2\arcsin(a/(2D))$ and the errors of the two image rays are each at most $\arcsin(m/D)$ by the sine rule (the angles are acute). Since $a>3m$ their order cannot reverse, and the perturbed gap stays below $\pi$ (the original gap is below $\pi/3$, each error below $\pi/6$). The arc order is the ray order on that support circle, and the mate order follows from the convex active polygon. This proves (12), including the wrap.

The adjacencies $Y_1Y_3,Y_3Y_5$ cannot be minimum since each original pair has length $a>3m$. We already excluded $X_2X_4$. Since $k=3$, **every other adjacency in (12) has length $m$**.

The two legs $46,57$ are unit. The perpendicular-bisector lines of $56$ and $47$ agree: reflection across the bisector of $56$ exchanges 4 and 7, since their distances to 5 and 6 are interchanged and they lie on the same side of $56$. Put $u=56,\ v=47$. In particular $4T_{56}\ge v/2$ and $5T_{47}\ge u/2$. Ptolemy on the two diameters $54,67$ gives $uv\ge p$.

* If $T=T_{56}$, then $X_4T=m$ and $Y_5Y_6=m$. Thus $4T\le2m$ and $u\le3m$, giving $v\le4m$.
* If $T=T_{47}$, then $Y_5T=m$ and $X_4Y_7=m$. Thus $5T\le2m$ and $v\le3m$, giving $u\le4m$.

Either way $p\le uv\le12m^2$. But $m<.130$ gives $11m<\sqrt3$, so $12m^2<m^2+\sqrt3m<p$ by $m<w$. This final contradiction excludes (10). $\square$
