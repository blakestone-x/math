# A six-vertex diameter path forces a second rare distance at nineteen points

Let $S$ be nineteen distinct points in the Euclidean plane. A **rare** length is a realized positive distance with at most nineteen unordered pairs.

**Theorem.** Suppose the entire diameter graph, apart from isolated vertices, is one path $P_1,\ldots,P_6$ with five edges. Then $S$ has two distinct rare lengths.

**Corollary.** The same conclusion holds whenever at most six sites are endpoints of diameter pairs. Indeed [2244](https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md) gives the assertion up to five endpoints and reduces the six-endpoint case exactly to this path.

There is no hull-size restriction. We do not prove the assertion for arbitrary nineteen-point sets. The proof uses the previously established nine-length and two-cut reductions. The remaining argument is geometric; a [short rational check](verify.py) certifies the convenient scalar margins, not a search over configurations.

## 1. Cuts, hinged chords and occupied junctions

Suppose the theorem fails. The diameter has multiplicity five, so every other length has multiplicity at least twenty. By [1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md) there are exactly nine distinct distances. Normalize the second-largest to one, write $D>1$ for the diameter, $m$ for the minimum, and put
$$
 p=D^2-1,\qquad \sigma=D-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad w^2+\sqrt3 w=p.
$$
There are only **seven** distinct lengths strictly below one.

The six path vertices are **active**. All other sites are **inactive**, each within one of every site. A **cut** is a unit pair of inactive sites. There are at least two cuts by the any-hull theorem [1690](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/n19-six-diameter-endpoints-two-inactive-pairs-1690/theorem.md). Partition the inactive sites as follows.

* $C$ consists of the cut endpoints.
* $E$ consists of the other inactive sites with a unit partner.
* $I$ consists of the remaining sites. Write $i=|I|$, $B=C\cup E$, $b=|B|=13-i$. A support of a site in $B$ is any of its unit partners.

Let $g$ be the number of components of the cut graph on $C$. Let $j$ count sites of $E$ with two active supports. Apply the component ledger [1960](https://github.com/blakestone-x/math/blob/77d2aa0b4b0e0b8d2b6040609a3b7c0154a19ecb/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) with one nontrivial diameter component, one occupied jump, one component of at least two edges, and no straight-step defect (the single steps alternate along the path). The three potential active marks are the unit chords $P_lP_{l+3}$, $1\le l\le3$; let $k_A$ count how many are missing. Let $k_C\ge0$ count missing outer contacts with cut endpoints as in that ledger. Then
$$
 \mu(1)-19=j+1-g-i-k_A-k_C,\qquad
             4\ge j\ge g+i+k_A+k_C,\qquad g\ge1.             \tag{1}
$$
Here and below $\mu$ counts unordered pairs. In particular $i\le3$.

We spell out the order. By the cut ledger a cut crosses every diameter and every disjoint cut, and the active sites and cut endpoints are all strict hull vertices. The odd and even indices are on opposite sides of a cut. In cyclic order, up to reflection, the polygon of active sites and cut endpoints reads
$$
         P_1,P_3,P_5,\ [X],\ P_2,P_4,P_6,\ [Y] ,
$$
where $X,Y$ are the lists of cut endpoints, and cuts join the two lists in coordinatewise order. Indeed the diameter cells in the two chains are monotone by crossing of disjoint diameters; the path traverses these cells in path order or reverse. Its turns are
$$
 \theta_l=\angle P_{l-1}P_lP_{l+1},\qquad
 z_l=P_{l-1}P_{l+1}=2D\sin(\theta_l/2),\qquad l=2,3,4,5 .
$$
We use pair names also for lengths. Each $z_l<1$ since its ends are on the same side of the cut in the unit lens (1960 §1). Thus $0<\theta_l<\pi/3$.

The successive diameter vectors oriented from odd to even turn through $\theta_2,\ldots,\theta_5$. After these vectors insert the cuts oriented from $X$ to $Y$ in their list order, and finish at the negative of the first vector. The turns are positive and total $\pi$: for any two oriented chords before that final negative, the starts and ends occur in the same respective orders on the two chains. The determinant of the earlier and later vectors is positive by crossing, or strict convexity at a shared end. This also puts all vectors after the first in its forward open semicircle.

Set
$$
 \tau=\arccos((1+1/D)/2),\qquad
 \gamma=\arccos((3-D^2)/(2D)).
$$
Here $D\le2$ by comparison through an inactive site. The sum of two adjacent path turns is at least $2\tau$: add the first and third oriented diameter vectors of the three-edge subpath, then exchange heads to bound the norm by $D+1$. Similarly the turns between a cut and an adjacent terminal diameter are at least $\gamma$, since both exchanged lengths are at most one, also for the final reversed diameter.

Between two successive cuts the turn $\omega$ is at least $m$. For a shared endpoint use $2\sin(\omega/2)\ge m$. Otherwise rotate so the unit vectors are $(c,\pm s)$ with $c=\cos(\omega/2),s=\sin(\omega/2)$. Write $(u,v)$ for the displacement of their midpoints. Both exchanged lengths are at most one, hence $|u|\le1-c,\ |v|\le s$. The smaller squared distance between corresponding ends is $u^2+(s-|v|)^2\le2(1-c)$, giving $m\le 2\sin(\omega/4)$. Consequently
$$
 4\tau+2\gamma+m\le\pi,\qquad
 D<1.18,\qquad D<1.154\ \text{if }m\ge\sigma.                 \tag{2}
$$
Both angles increase in $D$. At $1.18$ they exceed $.39,.82$; at $1.154$ they exceed $.367,.762$, where one also uses $m\ge.154$.

Every site counted in $j$ has supports $P_{l-1},P_{l+1}$ for some $l$. To see this, take $K$ to be the intersection of the six closed active unit disks. It has interior by the midpoint of two distinct inactive sites. Every active disk at $U$ has a positive boundary arc on $K$. Indeed take a diameter mate $P$. For a leaf $P$, $P$ is within one of all other centers and outside the disk at $U$. If $P$ has another mate $V$, move $P$ a fraction $h=\sigma/D$ toward $V$. The new point lies at one from $V$ and strictly farther from $U$ by the strict triangle inequality. Its squared distance from each other center is at most
$$
 (1-h)+hD^2-h(1-h)D^2=1-h+\sigma^2<1.
$$
Join the outside witness to an interior point of $K$ to obtain a point on the circle at $U$ strict in all other disks. Each such circle contributes just one arc since the other disks cut short arcs on it. The arcs occur in cyclic center order: an outward normal $Z-U$ at contact $Z$ strictly exposes $U$ in the negative direction among the centers, by expanding the disk inequalities. Thus the two supports of a double are consecutive centers; there are exactly two by the local degree bound used in 1960. Their unit segments to the double both cross a fixed cut, so the centers lie on the same side. This leaves precisely the four pairs displayed above.

Call the corresponding pivot $l$ **selected**, and the double $X_l$. It is unique for that pair: the intersection of their unit circles opposite $P_l$ is farther than one from $P_l$. The site $X_l$ lies on the internal angle bisector, displaced from $P_l$ by
$$
 f(z_l)=\sqrt{D^2-z_l^2/4}-\sqrt{1-z_l^2/4}\in(\sigma,w).
$$
Since $j\ge1$, $m<w$. Apply Theorem 1 of [2106](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md): $D<5/4$, the graph is a forest with no two leaves sharing a mate, and $m\le w$. Thus there is no active-active minimum pair, each active site has at most one minimum neighbor, and $i=0$ would already make $m$ rare. Hence $1\le i\le3$.

For later use, two successive turns $x,y$ give the squared distance across their three-edge subpath as $D^2-F(x,y)$, where
$$
 F(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2)\ge p.           \tag{3}
$$
This follows by taking the squared norm of the alternating sum of the three oriented vectors. Equality is exactly the corresponding active mark. The function is strictly increasing in each variable in $(0,\pi/3)^2$, since the derivative in $x$ has the sign of $\cos(x+y/2)$.

## 2. Minimum pairs

We need two elementary facts about $B$. For each $Z\in B$ choose a support $R$ and write $N_Z=Z-R$. This is a unit vector and for every other inactive $W$,
$$
 N_Z\cdot(Z-W)\ge |Z-W|^2/2.                                \tag{4}
$$
In particular $B$ is in strict convex position; cut endpoints cause no exception. Also $|N_Z-N_W|\le D+|Z-W|$ for $Z,W\in B$. By (2),
$$
       m<.18,\qquad D+3m<\sqrt3 .
$$
Indeed for $m<\sigma$ use $D<1.18$. For $m\ge\sigma$ use $D<1.154$, giving $p<1/3$ and $m<w<.175$. Normals of $B$ sites at mutual distances at most $3m$ therefore fit a common open arc shorter than $120^\circ$: their pairwise smaller angles are below $120^\circ$, and lifting about any one gives extreme difference below $240^\circ$, excluding a wrap.

**Boundary edges.** A pair in $B$ of length $m$ joins consecutive vertices in its convex order. Otherwise there is a skipped vertex on each side of the chord. The angle at either skipped vertex is at most $60^\circ$, since the chord is shortest. By strict exposure the angular separation of the two endpoint normals through that side exceeds the sum of the base angles, at least $120^\circ$. Explicitly, with the chord horizontal from left to right and the vertex above, the normal at the left endpoint points past $90^\circ$ plus the left base angle, and the right normal points before $90^\circ$ minus the right base angle in their respective left and right semicircles. A skipped vertex below gives the same bound on the complementary arc, impossible.

Thus $B$ has at most $b$ minimum pairs. If there are $b$, they form the full boundary cycle. For each cut the two arcs of this cycle between its ends must each have at least six edges since $5m<1$. As $b\le12$, this requires $b=12$ and every cut joins opposite vertices in the cycle. The cuts would then form a matching with at least two components. In particular there are at most $b-1$ minimum pairs inside $B$ if $i\ge2$ or $g=1$.

**Unsupported sites.** Each member of $I$ has at most three minimum neighbors in $B$; sites attaining three are independent in the minimum graph on $I$. Here is the normal-cell argument. At $Y\in I$, the rays to distinct minimum neighbors have mutual separation at least $60^\circ$. Each $B$ neighbor's normal strictly prefers its own ray in scalar product among the rays by (4), so lies in the open angular cell bounded by the two adjacent gap bisectors. Four $B$ neighbors would require the short arc of their normals to traverse at least two whole cells, each of width at least $60^\circ$, impossible.

If adjacent $Y,Z\in I$ both attain three, take the midpoint direction $v$ of a common arc shorter than $120^\circ$ containing all their $B$-contact normals (the sites are pairwise at most $3m$ apart). At $Y$ the ray to $Z$ cannot intervene in the three cells' order along this arc: including that fourth ray would then force two whole cells to be traversed. Thus in an increasing lift, writing the three $B$ rays as $0,\alpha,\lambda$ in normal order, the ray to $Z$ is in the complementary gap. Since the normals cross both intervening bisectors,
$$
 (\alpha+\lambda)/2-60^\circ < v < \alpha/2+60^\circ .
$$
Both inner gaps are at least $60^\circ$, so $|v-\lambda/2|<30^\circ$. The ray to $Z$ is at angular distance at least $\lambda/2+60^\circ\ge120^\circ$ from $\lambda/2$, hence obtuse to $v$. Reversing $Y,Z$ gives the same conclusion for the opposite ray, a contradiction.

If $m<\sigma$, an active-inactive pair cannot be minimum by the triangle inequality through a diameter mate. For $i=1,2$ we therefore have
$$
 \mu(m)\le b+3i+\tbinom i2\le18.
$$
For $i=3$ let $e$ be the number of minimum pairs in $I$. At least $\max(0,e-1)$ of its three vertices have fewer than three $B$ contacts, since they cover the edges. This gives $\mu(m)\le 9+9-\max(0,e-1)+e\le19$ by the boundary bound. Thus assume
$$
                       \sigma\le m<w.                       \tag{5}
$$

Whenever $i=g=1$, the count now gives
$$
                 20\le\mu(m)\le 6+(12-1)+3=20.              \tag{6}
$$
Here the first term counts **all** minimum pairs meeting active sites, including any that meet $I$. Thus each of the six active sites must have a minimum neighbor in this case.

## 3. Common short level and mate restrictions

In (5) we have $w<2\sigma/\sqrt3\le2m/\sqrt3$ by comparing $w^2+\sqrt3w$ with $p$. The full set has just one length at most $w$. Indeed, the edges of length at most $w$ on the thirteen inactive sites form a straight-line planar graph. Such an edge cannot contain a third site, and if two cross properly then some angle of the convex quadrilateral is at least $90^\circ$, giving a diagonal at least $\sqrt2m>w$. There are at least $b$ strict hull vertices by (4), hence at most $3\cdot13-3-b=23+i$ such edges by triangulation.

All active separations exceed $w$ by the proof of 2106 §1. For an active $P$ with diameter mate $U$ and an inactive $Z$ with $PZ=h\le w$, the bound $UZ\le1$ gives
$$
 \cos\angle UPZ\ge (p+h^2)/(2Dh)\ge(p+w^2)/(2Dw)>\sqrt3/2.
$$
The middle inequality uses $w^2<p$ and the last uses $w>\sigma$. Thus there are at most two such $Z$: among three rays some two differ by at most $30^\circ$, and their squared separation would be at most
$(w-m)^2+4w^2\sin^2(15^\circ)<m^2$. The total is at most $23+i+12\le38$, whereas two different such lengths would require forty pairs.

It follows that each $f(z_l)$ at a selected pivot equals $m$; in particular $m>\sigma$, so equality in (5) has been disposed of. Since $f$ is strictly increasing, all selected turns have one common value $x$. The exact relation is
$$
                2Dm\cos(x/2)=p+m^2.                         \tag{7}
$$
At any pivot with an inactive minimum neighbor, its ray must lie within $x/2$ of **each** diameter mate ray by the same cosine estimate. Thus the turn is at most $x$; at equality that neighbor is at unit distance from both mates.

We record why the inactive end of a minimum pair meeting an active site cannot be a cut endpoint, and how its supports are restricted. Let $PZ=m$ with $P$ active, $Z$ inactive and $PU=D$. Put $h=UZ\in[D-m,1]$. Then
$$
 \cos\angle PZU\le (m^2-p)/(2m)<-\sqrt3/2
$$
by increasing $h$ to one and using $m<w$. Two active sites sharing a mate cannot therefore both be at distance $m$ from $Z$: their rays from $Z$ would be less than $60^\circ$ apart.

If $RZ=1$ and $PR\le1$, then $UR=D$. Otherwise $UR\le1$ gives $\angle UZR\le\arccos(h/2)$. Because $m-\sigma<(1-\sqrt3/2)m$, the derivative bound for arccosine up to $1/2$ gives $\arccos(h/2)\le\pi/3+.08m$. It follows that $\angle PZR>\pi/2-.08m$, inconsistent with $PR\le1$ which gives $\angle PZR\le\arccos(m/2)\le\pi/2-m/2$. In particular $R$ cannot be inactive, so $Z$ cannot belong to $C$. If $P$ has two mates, a support $R$ not itself a mate would need to be diametrically adjacent to both of them, making a four-cycle. Thus a supported minimum neighbor at an internal pivot is supported only by mates. Also the equality case of (7)'s cone restriction really does force a site counted by $j$, not a cut endpoint. **Every unselected pivot with a minimum neighbor has turn strictly less than $x$.**

## 4. Which four-turn words survive?

By (1), $2\le j\le4$.

* If $j=2$, then $i=g=1$, and all three hinges (3) are marked. Strict monotonicity makes the turns alternate. By (6) and §3 the two unselected turns must be strictly smaller than $x$. Reversing if necessary, the word is $(x,y,x,y)$, $0<y<x$, with pivots 2 and 4 selected.
* If $j=3$, there is at most one missing hinge. When the unselected pivot is at an end of the turn list, write the turns $(x,x,x,y)$. The first two hinges agree, so both are marked and $y\ge x$. If $y>x$ the last hinge is missing, forcing $i=g=1$ by (1), contrary to (6) and §3 at the unselected pivot. When the unselected pivot is internal, write $(x,y,x,x)$ by reversal. The first two hinges agree and are marked, so $y\le x$ by the last hinge.
* If $j=4$, all turns equal $x$. At least one hinge is marked by (1), hence all three are.

Consequently it suffices to consider
$$
  (x,y,x,y)\quad\text{or}\quad (x,y,x,x),\qquad
  0<y\le x,\qquad F(x,y)=p.                                \tag{8}
$$
We take pivots 2 and 4 selected. For four equal turns this is possible by reversal since at least three pivots are selected; then some two consecutive pivots are also selected.

## 5. A common palette for the two words

To avoid confusion with the size of $B$, use the chord symbols $a_0,b_0$. Put
$$
 t=(x+y)/2,\quad r=\cos t,\quad s=\sin t,\quad
 a_0=2D\sin(x/2),\quad b_0=2D\sin(y/2),\quad
 c=1-2ms/b_0,\quad Q(z)=\sqrt{m^2+cz^2}.
$$
The first two hinges and the first five sites give
$$
  p=2a_0b_0r,\qquad P_1P_5=2a_0r<1,\qquad
  P_2P_4=b_0\le a_0=P_1P_3.                                \tag{9}
$$
Indeed with $P_1=0,P_2=D$ in complex coordinates, reflecting as necessary, the next three path vectors are
$$
              -De^{\mathrm{i}x},\quad De^{\mathrm{i}(x+y)},\quad -De^{\mathrm{i}(2x+y)}.
$$
The chord $P_1P_5$ is low since both endpoints are on the same side of a cut. We also have
$$
 \overrightarrow{P_2P_4}=\mathrm{i} b_0 e^{\mathrm{i}(x+y/2)},\quad
 \overrightarrow{P_2X_2}=-m e^{\mathrm{i}x/2},\quad
 \overrightarrow{P_4X_4}=-m e^{\mathrm{i}(3x/2+y)} ,
$$
where $\mathrm{i}$ denotes the imaginary unit, not the unsupported count. These displacements follow from the angle bisectors. In particular
$$
                      X_2X_4=|c| b_0,\qquad X_2P_4=Q(b_0).
$$

We verify the strict inequalities used below. By the sum of turns, $4t\le\theta_2+\cdots+\theta_5<\pi$, so $r>.70$. From $a_0b_0=p/(2r)$ and $b_0\le a_0<1/(2r)$,
$$
  s\le \frac{a_0+b_0}{2D}
     < \frac{1/(2r)+p}{2\sqrt{1+p}} .
$$
Here $a_0+p/(2ra_0)$ increases for $a_0\ge\sqrt{p/(2r)}$. The right side increases with $p<1/3$. Inserting $r>.70$ gives $s<.455$, hence $r>.89$; reinserting yields $s<.39$, hence $r>.92$. Thus $a_0<.544,\ x<.56,\ t<.41$. By (9),
$$
 \frac{m}{b_0}
 = \frac{2a_0r}{D\cos(x/2)+\sqrt{1-a_0^2/4}}
 <\frac1{\sqrt{4-a_0^2}}<.53.
$$
It follows that $c>.58$ and $c b_0>m$ since $.53(1+2\cdot.39)<1$. Moreover $m<2b_0s$: substituting the displayed ratio and
$a_0r=2D\cos(x/2)s-b_0$ makes this equivalent to $ms<b_0$, using $m=D\cos(x/2)-\sqrt{1-a_0^2/4}$. Thus $Q(z)<z$ for every $z\ge b_0$, and
$$
 m<c b_0<Q(b_0)<b_0<Q(2b_0r)<2b_0r,\qquad
                   (2b_0r)^2\le2pr<2/3.                    \tag{10}
$$
The second inequality uses $0<c<1$; the fourth uses $4cr^2>1$. At this point only the first four entries need be realized in both words.

### 5.1. Last turn larger than the second: $(x,y,x,x)$ with $y<x$

Here $\overrightarrow{P_4P_6}=\mathrm{i}a_0 e^{\mathrm{i}(5x/2+y)}$, making angle $x+t$ with $\overrightarrow{P_2P_4}$. Since $x>t$ and $\cos(x+t)>\cos(.97)>.53$,
$$
 a_0+m<a_0+b_0\cos(x+t)<P_2P_6<2a_0r .
$$
The upper bound compares the squared norm with two vectors of length $a_0$ at angle $2t$. The scalar product of $\overrightarrow{P_2X_2}$ with $\overrightarrow{P_2P_6}$ is
$$
                 m[b_0s+a_0\sin(2x+y)]>m^2/2 ,
$$
using $m<2b_0s$ and $2x+y=x+2t<\pi$. Therefore $a_0<X_2P_6<P_2P_6$. We obtain eight different low lengths,
$$
          m<c b_0<Q(b_0)<b_0<a_0<X_2P_6<P_2P_6<2a_0r<1 ,
$$
a contradiction.

### 5.2. Alternating turns, including equality

For $(x,y,x,y)$ put $R=b_0/(2s)$ and $O=P_2-R e^{\mathrm{i}x/2}$. The even sites lie on the circle of center $O$ and radius $R$, with successive angle $2t$: the vector $\overrightarrow{P_4P_6}$ is $\overrightarrow{P_2P_4}$ rotated through $2t$. The sites $X_2,X_4$ are their respective images under dilation of factor $c$ about $O$. The odd sites are equidistant from $O$, since $O$ lies on the two perpendicular bisectors through $P_2,P_4$ of $P_1P_3,P_3P_5$ respectively. Hence
$$
 P_2P_6=2b_0r,\qquad X_2P_6=Q(2b_0r),\qquad
 X_2P_5=L:=\sqrt{1-cp}.
$$
For the last identity subtract $X_2P_3^2=1$: the difference is $c(P_2P_5^2-P_2P_3^2)=-cp$ since $P_2P_5$ is marked. Thus all six entries of (10) occur, and $2b_0r<L<1$ by $p<1/3$.

If $x=y$, all six sites lie on the same circle, since $R=D/(2\cos(x/2))$ and the alternating equal-turn construction gives an ordinary constant-angle orbit. Explicitly $|P_1-O|^2=D^2+R^2-2DR\cos(x/2)=R^2$. Every selected pivot is displaced radially inward by $m$ by the same angle-bisector calculation. Two adjacent selected pivots give a projected distance $cD$. Now (7) yields $cD^2=1-m^2$, so
$$
   cD=(1-m^2)/D>\sqrt{2/3},\qquad
             L^2-c^2D^2=(1+c)(1-cD^2)>0 .
$$
This inserts an eighth low length strictly between $2b_0r$ and $L$.

Finally suppose $x>y$. This is the $j=2$ case of §4, with $i=g=1$. Both unselected pivots $P_3,P_5$ have minimum neighbors by (6). Since they share the mate $P_4$, these neighbors are distinct by §3. At least one such neighbor $Z$ is supported, since $|I|=1$. Its support is a mate of its pivot, and the other mate is not a support because the pivot is unselected. The ray to $Z$ from the pivot is at angle $x/2$ to the supporting mate's ray by (7). It must turn toward the other mate, not away, since the latter is within one of $Z$. Thus the angle to the other ray is $|x/2-y|$. The distance $T$ from $Z$ to this other mate satisfies
$$
 T^2=1-4Dm\sin((x-y)/2)\sin(y/2),\qquad
 0<\frac{1-T^2}{p}
    =\frac{m\sin((x-y)/2)}{2Dr\sin(x/2)}
    <\frac{m}{2Dr}<.10<c .
$$
Thus $L<T<1$, again an eighth low length. This exhausts (8) and proves the theorem. $\square$

The argument borrows the contact-normal method of the [wider-scale mixed analysis](https://github.com/blakestone-x/math/blob/77d2aa0b4b0e0b8d2b6040609a3b7c0154a19ecb/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md) but proves the needed estimates directly, since a hypothesis of at least two nontrivial diameter components there is not satisfied here. Neither an unrestricted nineteen-point theorem nor external peer review is claimed.
