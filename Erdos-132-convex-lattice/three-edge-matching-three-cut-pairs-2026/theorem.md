# Three disjoint diameters: all three cut-gap pairs occupied

Let $n$ distinct planar sites have exactly three diameter pairs, with all six endpoints distinct. Scale the second-largest distinct distance to one, write $D>1$ for the diameter and $\mu$ for unordered multiplicity. Let $A$ be the six active diameter endpoints and $F$ the other sites. A **cut** is a unit pair inside $F$. An **unsupported** site has no diameter or unit neighbor.

**Theorem.** Suppose all three opposite pairs of active gaps are occupied by cuts, and there is at least one unsupported site. If $\mu(1)>n$, the third-largest distinct length $d$ occurs at most $n$ times.

Thus two distinct realized distances, including the diameter, occur at most $n$ times each. For this last assertion we can omit the unsupported-site hypothesis: in its absence use the [three supported diameters theorem](https://github.com/blakestone-x/math/blob/68b646ba507ee2d5f2d37de1ee5059d396e2426b/Erdos-132-convex-lattice/three-supported-diameter-edges-1922/theorem.md), which can instead supply a short rare distance. No lower bound on $n$ or small-order classification is used here. Fewer occupied pairs of gaps are a separate question.

## 1. Three strips

Assume $\mu(1)>n$ and there is an unsupported site. Use the [unit-cut component ledger](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md). Denote the cut endpoints by $C$ and $|C|$ by $c$. The strictly convex polygon $H=A\cup C$ has cyclic order
$$
             A_0,\mathcal X_0,A_1,\mathcal X_1,\ldots,A_5,\mathcal X_5 ,
             \qquad A_r A_{r+3}=D,
$$
with indices modulo six and pair names denoting lengths. Indeed disjoint diameters cross and therefore pair opposite active indices. Each $\mathcal X_r$ is a nonempty cut list. We call the two lists indexed by $r,r+3$ a strip. There are three strips, indexed modulo three.

In a strip write the two portions of polygon order as
$$
           P,X_1,\ldots,X_s,Q;\qquad
           U,Y_1,\ldots,Y_t,V,\qquad PU=QV=D .
$$
The cut cells $(u,v)$ with $X_uY_v=1$ increase from $(1,1)$ to $(s,t)$ by one in either or both indices. A simultaneous advance separates cut components. The only other available unit pairs in $H$ are the four arms in each strip:
$$
                    UX_1,\quad VX_s,\quad PY_1,\quad QY_t.    \tag{1}
$$
In particular no active-active unit pair occurs. The sides of $H$ are subunit, so $d$ exists. The four sides of $PQUV$ are at most $d$, and their squared sum is at least the squared diagonal sum by the midpoint identity. Hence
$$
       D^2\le 2d^2<1+d^2,\qquad d>1/\sqrt2.                  \tag{2}
$$

The ledger gives no active double supports outside $H$: $j\le6-2\cdot3=0$. Thus outside $H$ there are $b$ singles (each with one active unit partner) and $i\ge1$ unsupported sites. If $g$ is the number of components of the cut graph on $C$ and $k$ counts missing arms in (1), then
$$
 n=6+c+b+i,\quad
 \mu(1)=c-g+12-k+b,\quad
 g\ge3,\quad g+i+k\le5.
                                                               \tag{3}
$$
Thus $i+k\le2$ and $k\le1$. In particular every active site has at least one actual unit witness in $C$.

## 2. Arc rows and unsupported contacts

For each of the three pairs of mates $P,U$, use $X,Y$ for the two polygon neighbors of $P$, preceding and following it respectively. Let $Z,W$ likewise precede and follow $U$. These four letters now denote **single vertices** rather than entire lists. By the initial or final cell of the adjacent strips,
$$
                   XZ=YW=1 .
$$
The four relevant arm positions are $UX,UY,PZ,PW$. The row of $P$ consists of its singles, with the retained unit endpoints $Z,W$. At $P$ the rays to $Y,Z,U,W,X$ are in polygon order. They and the site rays all lie in the open semicircle about $PU$ by the enclosing diameter disk. At a cut pin the corresponding statement holds about any of its cut rays by the unit disk at the cut partner. Throughout, the distance from a fixed site other than the pin to an intermediate unit point is strictly less than the larger endpoint distance when these rays are in the indicated semicircle.

Every $P$-single lies strictly between $PZ,PW$ in angle. Indeed $XZ=YW=1$ and a single is strictly within one of both $X,Y$. Thus extending the unit arc past an intact endpoint violates the corresponding neighbor constraint. If $PW=e<1$, put $z=PY$. For a $P$-single $B$,
$$
    \cos\angle YPB> z/2 > (z^2+e^2-1)/(2ze)=\cos\angle YPW .
$$
Thus $B$ still lies strictly on the $Y$ side of $W$ in angular order. Reverse for the other missing arm. In particular, in the order from $Z$ to $W$ the distance to $Y$ strictly increases and that to $X$ strictly decreases on this row, including any retained endpoints.

Two singles are never at $d$. On an intact row both endpoints are in $C$ and are within $d$ of any single; use strict intermediate comparison. Two singles on the same shortened row are strictly closer to each other than the larger of their distances to the retained endpoint. There cannot be two shortened rows.

An unsupported site $B'$ is also strictly within $d$ of every single. Only a shortened row needs explanation. Say $PW<1$, hence $UY=YW=1$. At $Y$ take the short unit arc from $U$ to $W$; the distance to $P$ runs strictly from $D$ down to $PW$ by polygon order. The unique intermediate point $W^*$ at distance one from $P$ satisfies
$$
                     B'W^*<\max(B'U,B'W)\le d .
$$
This point need not be a site. It lies on the polygon side of $PY$ and $\cos\angle YPW^*=z/2$. Thus every $P$-single is strictly between $Z,W^*$ on the unit circle at $P$. The semicircle comparison still applies since $UW^*<UW\le1$ and hence ray $PW^*$ is acute to $PU$. This proves the assertion.

Each unsupported $B'$ has at most **two** contacts into $H$ at $d$. All directions to such contacts are in an arc of width at most $\pi/2$ by (2): unwrap about one direction and compare the extremes again. If there are three or more, translate $B'$ to the origin and take an intermediate contact $B$ and two extremes $E,G$. Vertex $B$ has a unit witness $T$ in $C$ whose disk contains all sites. Thus $T\cdot B\le\min(T\cdot E,T\cdot G)$. The direction of $-T$ lies between the two internal bisectors of the subintervals cut by $B$ and hence strictly inside the arc. Therefore $T\cdot E,T\cdot G<0$, even at width $\pi/2$. Both extremes are farther than $d$ from $T$, so at one. This would give three intersections of circles of different radii.

If $i=2$, the two unsupported sites are strictly closer than $d$. Indeed (3) forces $g=3,k=0$. Consider the intersection of the closed unit disks about $H$. For any point of its boundary take a tight center $M\in H$. At an active center the directions are bounded by its row endpoints as above, now allowing equality. At a cut center they are bounded by its first and last **cut partners**, not the active arms. In fact the preceding neighbor shares the first contact and the following neighbor shares the last, since each strip has only single-index advances and all arms are present. In angular order at $M$ the following neighbor comes before the first and the preceding neighbor after the last. Extending beyond either contact would exceed one to the corresponding neighbor. This comparison includes equal first and last contacts: rays to points of the disk intersection from $M$ are in the same open semicircle as the site rays, by its cut partner disk (mate disk for an active center).

The boundary therefore lies in the closed $d$-disk of either unsupported site. To see this, the bounding unit points are sites within $d$ of it, and their minor arc is also within $d$ by the angle comparison. This does not require the bounding sites to lie in the disk intersection themselves. By convexity the entire intersection lies in that $d$-disk, and the second unsupported site is interior. In all, pairs incident to unsupported sites cost at most $2i$ at $d$.

## 3. Polygon and row inventory

At any pin in $H$, a candidate $d$-neighbor in $H$ must immediately flank the block of longer entries in polygon order. At an active vertex this block is its mate with the retained row endpoints; at a cut vertex it is the opposite cut interval extended by its retained arms. Start the [acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md) at the mate or a cut partner respectively. All site directions are acute to this starting ray, and an intervening subunit vertex would be within $d$ and visible at unit scale by its witness in $C$, forcing a strict decrease. Apply the test at both ends.

Likewise a single at $P$ can meet only $X,Y$ in $H$ at $d$. Here is the exterior check for this assertion. On any side whose outer closed half-plane contains the single, both side vertices are strictly nearer than the side length. Use comparison (1) of [junction locality](../matching-junction-locality-1963/theorem.md): two inner witnesses at respective distances at least one with cross distances and witness separation at most one suffice, since the single lies in both witness disks of radius one. For a common witness at equal radius at least one, the same conclusion follows in coordinates with side endpoints $(\pm l/2,0)$: an exterior point within one of the witness lies at most $l/2$ from the origin, giving strict inequalities except at the endpoints. On consecutive cut vertices use their partners in the opposite list. In strip notation, for $PX_1$ take witnesses $U,Y_1$, and reverse the lists or exchange them on the other three such sides. This works even with the missing arm.

Consequently the relevant polygon vertices follow the far chain in angular order. From outside, the far points on rays through the polygon trace the inner-facing sides, with both ends of any tangent side excluded. From a point on an edge use the inward semicircle; inside use cyclic order. By (2) a $d$-ray is acute to the unit support ray, and a nearer point on that ray could not be a strictly exposed polygon vertex. The same acute scan excludes any intervening polygon vertex.

### Within the strips

Deleting an arm from a block end replaces the affected flank by the absent arm itself. Allow $k$ positions for the missing arms. In the full inventory, for one strip with $c_0=s+t$ sites:

* A cross-list vacancy must border the cut interval in both its row and column. The two bordering cells differ by $(1,1)$, giving one position at a turn, or at most two at a simultaneous advance. No same-list pairs pass the test.
* At the start at most one of $PY_2,UX_2$ is possible according to the first single-coordinate step (neither for a simultaneous advance), and similarly at the end at most one of $QY_{t-1},VX_{s-1}$. Ignore missing indices. A single cell $s=t=1$ allows $PV,QU$ in place of the two end positions.
* For one component with $l\ge2$ cells count at most $l-2$ turns and two end charges, at most $c_0-1$ altogether. With $g_0>1$ components each contributes at most $l-1$ turns and outside end positions combined since even an end component has at most one such outside end and a one-cell component cannot claim it. Summing over $c_0-g_0$ cells and adding $2(g_0-1)$ bridge vacancies gives at most $c_0-2$.

Call a strip **saturated** if $s=t=1$ and $PV=QU=d$. It then has all four arms: $PV$ requires $PY_1,VX_1$, and $QU$ requires the other two by the flank tests. Let $\sigma$ count such strips. The total within-strip allowance besides the $k$ missing arms is at most
$$
                         c-3+\sigma .                         \tag{4}
$$

### Between strips

The only remaining polygon positions are, in the notation of §2,
$$
                           XW,\quad YZ                        \tag{5}
$$
at each mate pair $P,U$. Indeed, at a cut-list endpoint where an arm extends its cut interval, the extra flank beyond the active vertex is the end of the neighboring list. It requires the corresponding arm at both tested ends. In particular $XW$ needs $UX,PW$ and $YZ$ needs $UY,PZ$.

Use two slots per active row toward its two neighbors, including the two possible endpoint pairs. For instance $XW$ occupies both the $P$ slot toward $X$ and the $U$ slot toward $W$. Each slot holds at most one contact by §2. For a mate pair $P,U$, if $l$ of the two shared positions occur, there are at most $\min(4-2l,2b_{PU})$ other contacts, where $b_{PU}$ is the number of singles at the two centers. Thus the contribution is at most
$$
                      l+\min(4-2l,2b_{PU})\le2+b_{PU}.
$$
All three mate pairs together cost at most $6+b$.

## 4. Adjacent saturated strips

The apparent overrun in (4) is suppressed by a local metric constraint. Put $p=D^2-1,\ \delta=1-d^2$ and $\rho=13/25$.

### Single-strip identity

In the notation of §1 take a saturated strip and write $X=X_1,Y=Y_1$ for this paragraph. Set $x=PQ,\ y=UV$. The equal diagonal and cross distances put $U,V$ in reflected positions on the same side of $PQ$. Thus in suitable coordinates
$$
       P,Q=(\mp x/2,0),\quad U,V=(\pm y/2,h_0),\qquad h_0>0 .
$$
Write $x=2\sin\alpha,\ y=2\sin\beta$, with $0<\alpha,\beta<\pi/6$. The four arms are present, so $Y=(0,\cos\alpha)$ and $X=(0,h_0-\cos\beta)$, on opposite outer sides of the bases by polygon order. Thus $XY=1$ gives $h_0=\cos\alpha+\cos\beta-1$. If
$$
                a=PX=QX,\qquad b'=UY=VY ,
$$
then
$$
 \begin{gathered}
      a=2\sin(\alpha/2),\qquad b'=2\sin(\beta/2),\qquad
          0<a,b'<\sqrt{2-\sqrt3}<\rho,\\
      p=2ab'\cos((\alpha-\beta)/2),\quad
      \delta=2ab'\cos((\alpha+\beta)/2),\qquad
      p-\delta=a^2(b')^2 .                                    \tag{6}
 \end{gathered}
$$
These follow by expanding $D^2=h_0^2+(x+y)^2/4$ and $d^2=h_0^2+(x-y)^2/4$. Both $p,\delta$ exceed $\sqrt3\,ab'$. Hence
$$
       (D-1)\delta=\frac{p\delta}{D+1}>a^2(b')^2=p-\delta,
            \qquad \delta>p/D,                               \tag{7}
$$
using $D+1<3$.

### Shared mate pair

If $\sigma\ge2$, choose any two saturated strips. Two different strips among the three meet at exactly one mate pair $P,U$, since consecutive gaps meet and opposite gaps form a single strip. Return to the neighbor notation $X,P,Y$ and $Z,U,W$ of §2. All four arms $UX,UY,PZ,PW$ are present.

Neither $P$ nor $U$ has a single. Indeed put $R=P+(U-P)/D$. For either $N=X,Y$, interpolation gives
$$
       RN^2=(1-1/D)PN^2+1/D-(D-1)\ge 1-p/D>d^2
$$
by (7). At $P$ the rays $PX,PY$ straddle $PU$ in the mate semicircle. Any $P$-single on the unit circle is at least as far as $R$ from one of $X,Y$, impossible since no single is on a cut. Exchange $P,U$ for the other assertion.

We next prove that both positions in (5) are strictly shorter than $d$. Put $P=(0,0),U=(D,0)$, and take $X,W$ on the same upper side of $PU$ by cyclic order. Let $a=PX,\ b'=UW$; these lengths are now from **different** saturated strips. Write $X=(u,v)$ and $W=(w,z)$, with $v,z>0$. Since $UX=PW=1$,
$$
          u=\frac{p+a^2}{2D},\qquad D-w=\frac{p+(b')^2}{2D},
           \qquad 1-w\le\frac{(b')^2}{2D}.                  \tag{8}
$$
The following bounds use (6) separately in the two strips. If $a$ is paired there with $r$, then $r<\rho$ and $p\le2ar,\ p>\sqrt3\,ar$. Hence
$$
      \frac{u^2}{a^2}\le\frac{(a+2r)^2}{4(1+\sqrt3\,ar)}<\frac49.
$$
Indeed $a^2+4r^2+(4-16\sqrt3/9)ar<6\rho^2<16/9$. The same reasoning for $b'$ gives $(D-w)^2/(b')^2<4/9$. In particular $2vz>(10/9)ab'$.

Also
$$
 \begin{split}
 \delta-p/D &= p^2/(D(D+1))-a^2 r^2\le a^2 r^2,\\
 \delta-p/D &\le \rho^2\min(a^2,(b')^2)\le \rho^2 ab',\\
 a^2(D-1)/D &\le a^2 p/2\le a^2 b'\rho\le \rho^2 ab',\\
 (p+a^2)(1-w)/D &\le(2a\rho+a^2)(b')^2/2\le(3/2)\rho^2 ab'.
 \end{split}                                                 \tag{9}
$$
The second line uses the first in each strip, and the third uses $p\le 2b'\rho$. Now
$$
      1-XW^2=2uw+2vz-a^2
         =p/D+2vz-a^2(D-1)/D-(p+a^2)(1-w)/D
         >\delta
$$
since $(7/2)\rho^2<10/9$. Thus $XW<d$; replacing $X,W$ by $Y,Z$ on the other side proves $YZ<d$ as well.

Consequently the **entire** mate-pair contribution at $P,U$ is zero. This saves two in the $6+b$ bound. The two suppressed positions are distinct, since they use endpoints of four different lists. For $\sigma=3$ we still use just one shared mate pair and deduct two only once.

## 5. Conclusion

Combining the preceding bounds yields
$$
     \mu(d)\le c-3+\sigma+k+6+b-2\mathbf1_{\{\sigma\ge2\}}+2i.
$$
Here $\sigma-2\mathbf1_{\{\sigma\ge2\}}\le1$ for $0\le\sigma\le3$, and $i+k\le2$ by (3), so the right side is at most $n$. This proves the theorem.

Run **python3 -B verify.py** and compare with **replay.txt** for finite cyclic inventories, integer accounts and exact checks of the signed arithmetic. These are diagnostics rather than an exhaustive proof of geometry. No formal verification, external refereeing or priority claim is asserted.
