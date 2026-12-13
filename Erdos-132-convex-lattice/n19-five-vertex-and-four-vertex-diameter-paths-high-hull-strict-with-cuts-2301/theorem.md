# A five-vertex and a four-vertex diameter path with cuts: the strict gap

**Theorem.** Let nineteen distinct planar sites have at least eleven strict hull vertices. Suppose the entire diameter graph off its isolates consists of a path on five vertices and a path on four vertices. Normalize the second-largest distinct distance to one and suppose some diameter isolates are at distance one from one another. Write $D$ for the diameter, $m$ for the minimum distance, and suppose
$$
                m<w:=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Then there are two distinct positive distances, each occurring on at most nineteen unordered pairs.

This uses the original two paths, not paths obtained by stripping leaves, and treats every positive number of cuts (unit pairs of diameter isolates). The cut already forces the hull lower bound, since its endpoints are strictly exposed by their partners' unit disks, in addition to the nine diameter endpoints. There is no assertion here at $m=w$, without cuts, or for unrestricted nineteen-site configurations.

## 1. Scale and opposed counts

Let $A$ denote the nine diameter endpoints, called active. Every two disjoint diameters cross: the active sites are strict vertices by exposure in their partners' diameter disks, and otherwise the two diagonals would have sum greater than $2D$.

Take the first and last edges of each path, a matching of size four. Of the four cyclic gaps between their directions modulo $\pi$, at least three are between edges with no extra diameter on their four endpoints. Indeed only the two end edges of the four-vertex path have such an extra diameter. For any gap $\theta$, orient the two diameter vectors at that angle. Their sum is unchanged on exchanging heads, so
$$
             2D\cos(\theta/2)\le
          \begin{cases}
            2 &\text{if there is no extra diameter},\\
            D+1 &\text{otherwise}.
          \end{cases}
$$
Consequently $6\arccos(1/D)+2\arccos((1+1/D)/2)\le\pi$. At $D=1.10$ the two angles exceed $.425,.30$ respectively by $\cos x\ge1-x^2/2$, and $6(.425)+2(.30)=3.15>\pi$. Thus
$$
           D<1.10,\qquad m<w<2\sigma/\sqrt3<.116,\qquad
           \sigma=D-1 .
$$
The bound for $w$ follows from $w^2+\sqrt3\,w=p:=D^2-1$ by substituting $2\sigma/\sqrt3$.

Assume the conclusion fails. The diameter has seven occurrences, so every other length has at least twenty. The ten inactive sites split into $C$, the endpoints of cuts, $E$, those with a unit partner but no cut, and $I$, those without a unit partner. Use $c=|C|$, $i=|I|$ and $B=C\cup E$, $b=10-i$. A **support** of a site in $B$ is any unit partner. In $E$ such partners are active, at most two by the abstract local theorem of [1030](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/second-distance-local-degree2-1030/README.md), since there is another inactive site.

Let $r$ be the number of occupied jumps in [1960](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2, that is, the pairs of opposed gaps between consecutive actives joined by cuts. For these two paths, there are two component separators, both components have multiple edges, and no fan has a strict inner mate (no two successive like single steps). Thus $r=1,2$, and $c\ge2r$ since different jumps use disjoint gaps. There are at most

* $7-2r$ active unit pairs (marks), from three path switches and two legs per unoccupied jump;
* $4r$ unit pairs between $A$ and $C$;
* $c-r$ cuts, since the cut graph is a forest with at least $r$ components.

These are precisely the slot and component bounds of 1960 with $a=9$, two nonsingleton edge blocks and straight-step defect zero. The three switches correspond to the two consecutive three-edge subpaths of the longer path and the sole three-edge subpath of the shorter. Their marks, if present, join the ends of those subpaths. We obtain
$$
       20\le(7-2r)+4r+(c-r)+2(10-c-i)=27+r-c-2i.           \tag{1}
$$
Hence $2i\le7-r\le6$.

For the opposite count, no active pair can be minimum. Indeed the active-pair comparison of [2106](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md) §1 applies at $D<5/4$: the graph is a forest and no two leaves have a common mate. Use [2221](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md), mixed theorem (a), with two components, $D<1.16$ and $m<w$.

* The $q$ minimum pairs between $A$ and $B$ form a matching, and every support of the matched inactive member is a diameter mate of its active partner. Thus no site in $C$ can be matched, giving $q\le b-c$.
* The minimum graph on $B$ has degree at most two and no cycle of length at most eleven, hence is a union of $k\ge1$ paths, counting isolated sites.
* Minimum edges from $I$ to $A\cup B$ number at most $3i-\tau$, where $\tau$ is the minimum vertex-cover size for the minimum graph on $I$. On at most three vertices its edge count minus $\tau$ is at most $[i=3]$ (the indicator).

Therefore
$$
 20\le q+b-k+3i+[i=3]\le 20+i+[i=3]-c-k .                 \tag{2}
$$
As $c\ge2$, $k\ge1$, only $i=3$ is possible. Now $b=7$. No cut can have both endpoints on one minimum path since $6m<1$. Thus $k\ge2$ and equality is forced in (1) and (2):
$$
            r=1,\quad c=2,\quad i=3,\quad k=2,\quad q=5.
$$
In particular all three path-switch marks are present. All five sites of $E$ have two supports and all five are matched. There are exactly five internal vertices of the two diameter paths. Since each matched site has two distinct supports, its active partner must be internal, with those very supports as its two mates. Every internal vertex occurs exactly once.

## 2. The five junctions

For an internal vertex $P$ let $X_P$ be its matched site, a **junction**. Its two supports have some separation $z\le1$ (no diameter triangle). On their perpendicular bisector $P$ and $X_P$ must lie on the same side, as opposite sides would give $PX_P>\sqrt3>m$. Therefore
$$
      m=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}.
$$
The right side is strictly increasing for $z>0$, by rationalization. Thus the span $z$ and the turn $2\arcsin(z/(2D))$ at every internal vertex are common.

Write the four-vertex path in order as $L,U,V,R$. Here $LU=UV=VR=D$, $LV=UR=z$ and $LR=1$ by the switch mark. Project on $UV$ with $U$ at zero and $V$ at $D$: $L,R$ have coordinates $D-z^2/(2D),z^2/(2D)$ respectively. They have equal absolute heights by the exchanged radii, and lie on the same side since $LU$ and $VR$ cross. It follows that
$$
                      1=D-z^2/D,\qquad z^2=D\sigma .
$$
In particular $z>3m$: the derivative of $\sqrt{x^2-z^2/4}$ on $[1,D]$ is at most $1/\sqrt{1-z^2/4}$, giving
$$
            \frac{z^2}{m^2}\ \ge\ \frac D\sigma (1-z^2/4)
                 > 11(1-.11/4)>9 .
$$
Two internal vertices in the same path are either neighbors at distance $D$ or the two outer internal vertices of the five-vertex path, at distance $z$ through their common mate. Both distances exceed $3m$, so two such junctions cannot be minimum neighbors by the triangle inequality.

## 3. Junctions in different components

Take internal vertices $P,Q$ in different components. For any diameter mates $U,V$ respectively, Ptolemy gives
$$
                   D^2\le PQ\cdot UV+PV\cdot QU\le PQ+1 .
$$
In particular $PQ\ge p$. Write $X=X_P$, $Y=X_Q$ and suppose $XY=m$. Put $u=(P-X)/m$, $v=(Q-Y)/m$ and $\zeta=\arcsin(z/2)\in(0,\pi/6]$. By the bisectors in §2 the two unit normals from the supports of $X$ to $X$ are rotations of $u$ by $\pm\zeta$; similarly for $v$. Also
$$
                     p/m=m+2\cos\zeta .
$$

The four normals lie in one arc of width less than $\pi/2$. Indeed within either pair the separation is $2\zeta$; across pairs the vector difference has norm at most $1+m<\sqrt2$ since cross-component supports are at most one apart. Unwrapping about one of the four puts all arguments in a range of width below $\pi$, so the extreme difference is also below $\pi/2$.

If $\psi$ is the angle between $u,v$, the two extreme normals are now separated by $\psi+2\zeta$. With $\beta=(\psi+2\zeta)/2<\pi/4$, their chord is at most $1+m$ (also true for a within-pair chord when $\psi=0$). Consequently
$$
 \begin{aligned}
 p/m &\le PQ/m \le 1+2\sin(\psi/2)\\
     &\le 1+(1+m)\cos\zeta-\sqrt2\sin\zeta
       <m+2\cos\zeta.
 \end{aligned}
$$
The second line expands $\sin(\beta-\zeta)$; the last strict sign follows from $(1-m)(1-\cos\zeta)<\sqrt2\sin\zeta$ for this positive acute angle. This contradiction excludes **all** cross-component minimum adjacencies between junctions.

The five sites of $E$ are thus independent in the minimum graph on $B$. But two paths on seven vertices have independence number four: their orders have opposite parity, and each path contributes the ceiling of half its order. This contradiction proves the theorem. $\square$

The proof needs no geometric search. For convenience [verify.py](verify.py) checks the rational margins, the two numerical ledgers and the terminal independence bound; run **python3 -IB verify.py** with assertions and compare [replay.txt](replay.txt). This is an internal mathematical argument, not formal proof-assistant verification.
