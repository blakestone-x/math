# Three supported diameter edges: a virtual-side count at the critical gap

Let a finite set of $n$ distinct planar sites have diameter $D>1$ and second-largest distinct distance one. Assume the diameter graph consists of exactly **three pairwise disjoint edges** and isolated vertices. Write $A$ for its six endpoints, and $B$ for the other $b=n-6$ sites. Suppose **each site of $B$ has a unit neighbor**, not necessarily in $A$. Call a distance rare when it occurs on at most $n$ unordered pairs.

**Theorem.** Either the unit distance is rare, or one of the three shortest distinct distances is rare and smaller than one. In the latter alternative if fewer than three distances below one exist, the assertion means that one of those present is rare.

Consequently there are at least two rare distances including the diameter. Together with the [four-or-more-edge result](../supported-matchings-two-short-ranks-1917/theorem.md) this proves the two-rare-distances assertion for all such supported matchings with at least three edges. No condition on $n$ or common midpoints is imposed. Sites incident to neither top length are not covered.

## 1. The large-minimum endpoint

Let $m$ be the minimum and $p=D^2-1$. The [independent-diameter dichotomy](../matching-diameter-angular-minimum-dichotomy-1871/theorem.md) gives $D\le 2/\sqrt3$ by adding two directed diameter vectors making angle at most $\pi/3$ and using the two cross bounds. The convex hull of $A$ has perimeter at most $\pi D$ by integration of the widths, and all six endpoints are strictly exposed by their diameter disks. Thus $m\le\pi D/6<0.61$.

For completeness we justify that **$1/2\le m<0.61$ already makes the minimum rare**, without any finite-size classification. In this paragraph use the notation of §§1–2 of the dichotomy. We have $p\le 1/3<p_0=m^2/2+\sqrt3 m\sqrt{1-m^2/4}$ and $\phi=\arccos(m/2)>\pi/3$. The lens calculation there applies unchanged: $1-m\cos\alpha>0$ and $\phi>\pi/3$ suffice for its two monotonicities and the endpoint test. The angular bounds (5) use $m<1$ for $p>(D-1)m^2$ and the same strict $p<p_0$.

Here are the size checks for the same-side contradiction in that proof, including the two places where one cannot simply substitute $2m<1$. At a site $x$ take a farthest neighbor $t$; its distance $T$ is $D$ or one by the support condition. If two $m$-neighbors $y,z$ are on the same side of the ray to $t$, let $0\le\alpha<\beta$ be their ordered angular deviations. Then $\beta-\alpha\ge\pi/3$. In both rows of (5) one has $\cos\beta\ge-1/12$, since $(m^2-p)/(2m)\ge-1/12$ in the second. Thus
$$
       |y-z|^2\le (13/6)m^2<1.
$$
Any farthest neighbor $w$ of $y$ therefore differs from $z$ as well as from $x,y$. Write $r_0=|x-w|$ when $x\in B$.

* For $x\in A$, or for $x\in B$ with $|t-z|\le1$ and $|w-t|\le1$, the lens argument gives respectively the same contradiction or $|w-z|^2=1+p_0>D^2$. In both cases $|t-y|<1$ by angular order. For $x\in B$, $|t-z|\le1$ and $|w-t|=D$, the strict inequalities used after (6) still hold: $m+p<1$ and $r_0^2+r_0>1/3$ since $r_0\ge m$.
* In the remaining branch $x\in B$, $|t-z|=D$, the preceding angle bounds give $\alpha<\phi$ and $|t-y|<1$. In coordinates at $x$ let $\gamma$ be the signed angle of $w$ from $xt$, and $\theta=(\alpha+\beta)/2$. Now $m\le r_0\le1$ by the minimum and $|w-t|\le1$ gives $\cos\gamma\ge r_0/2\ge m/2$. Thus $|\gamma|\le\phi$. The possibility $\gamma\ge\theta$ from (6) still contradicts
$$
       \cos(\gamma-\alpha)\le (r_0^2+m^2-1)/(2r_0m)\le m/2:
$$
  if $r_0<1$ the last inequality is strict; if $r_0=1$ then $|\gamma|<\phi$. In the other direction $\omega=-\gamma$ satisfies $5\pi/6-\phi<\omega\le\phi$. In particular $5\pi/6<\phi+\omega<\pi$, so the same convex radial estimate gives the endpoint bound $2\sin(\phi+\omega)<1$, again a contradiction.

This verifies every size-dependent use of §§1–2 and restores the two-neighbor conclusion when $m\ge1/2$.

## 2. The only short lengths still at issue

Assume the unit distance and minimum are both nonrare. By the dichotomy just cited we now have $m<1/2$ and
$$
        D=\sqrt{1-m^2/4}+\sqrt3 m/2,\qquad
        p=\sqrt3 Dm-m^2,\quad D\ge1+0.84m,\quad m<0.184.       \tag{1}
$$
The numerical bounds are (1) of the [three-short-length estimate](../critical-matching-three-short-lengths-1910/theorem.md). That estimate gives at most $3n$ pairs of length at most $2m$. If three or more distinct lengths are in this interval, the three shortest cannot all be nonrare. Otherwise its final obstruction gives **exactly** the two lengths
$$
             m,\quad d=R m,\qquad R=\sqrt{2+\sqrt3}=2\cos(\pi/12).
             \tag{2}
$$
It remains to rule out a nonrare $d$ in this case. Note that $d$ here denotes the second-shortest length, not the third largest.

The polygons $A$ and $B$ are separately strictly convex. Use $t_i$ for the mate of $i\in A$, $u_i=(i-t_i)/D$, and $v_x=x-w_x$ for any $x\in B$ with a chosen unit partner $w_x$. These are strict exposing normals in the respective polygons. On $A$ the normals occur in cyclic vertex order, and mates are opposite in this order, since their normals are antipodal. On $B$ we use that every minimum pair is a side. No pair in $A$ has length $m$. Each site in $A$ has at most two minimum neighbors; if two, these form an equilateral triangle of side $m$ with it. These facts are from the dichotomy. By the [critical support theorem](../matching-diameter-critical-threshold-1894/theorem.md), for each mixed minimum pair $ix$ the **only** unit partner of $x$ is $t_i$; in particular different mixed minimum pairs use distinct points of $B$.

Let $c$ count the mixed minimum pairs. Then $b\ge c>6$, since $B$ gives at most $b$ minimum pairs. Some diameter has a minimum neighbor in $B$ at each end, since otherwise $c\le6$. Consequently
$$
          \operatorname{diam}(B)\ge D-2m>2Rm                      \tag{3}
$$
by (1). Two successive $m$-sides in $B$ make an exterior turn of $\pi/6$: their end chord has length at most $2m$ and cannot be a minimum side, so it has length $d$. The $m$-sides cannot form the entire polygon, which would be a regular dodecagon of radius $Rm$, contrary to (3).

Thus the minimum graph in $B$ consists of $k$ paths, including isolated vertices. We call the paths runs. They have $b-k$ edges altogether. An **owner** is a point of $A$ with a minimum neighbor in $B$. It belongs to one run, since two such neighbors are adjacent by their equilateral triangle. Let $a_0$ count nonowners and $V$ count owners with two minimum neighbors, called triangle owners. Then
$$
           c=6-a_0+V,\qquad V\ge k+a_0+1,                       \tag{4}
$$
since $b-k+c>6+b$.

## 3. Virtual sides of a run

**Run lemma.** Each run has at most two owners. If two, they are consecutive vertices $i,j$ of $A$, their normals differ by $\pi/3$, and with $s=1+\sqrt3$,
$$
          |ij|=s m,\qquad |t_i t_j|=D-s m.                     \tag{5}
$$

For any side $xy$ of length $m$ in $B$, its outward normal $n_{xy}$ satisfies
$$
             v_x\cdot n_{xy},\ v_y\cdot n_{xy}>m/2.           \tag{6}
$$
Indeed $|v_x-v_y|\le D+m<1.339$, so the shorter normal turn has cosine $>1-1.339^2/2>0.092$. The connecting chain in this turn must be just $xy$: the other chain would have at least six sides in a sector narrower than $\pi/2$, giving length above $m$ by projection. The side normal lies between the two chosen normals, proving (6).

Write a nontrivial run as $x_0,\ldots,x_l$. Its consecutive sides turn consistently by $\pi/6$, so it is a segment of a regular dodecagon of side $m$, whose center $O$ is taken on the polygon's inward side even for $l=1$. We have $l\le7$: otherwise the internal vertices $x_1,x_7$ have opposite radial directions, with their exposing normals each deviating by at most $\pi/12$ because both incident sides are given. Thus $|v_{x_1}-v_{x_7}|\ge2\sin(5\pi/12)=R$, whereas $D+2Rm<R$ by (1).

Triangle owners occupy actual sides. Their apices must be on the outward side: the common unit partner, their mate, is on the opposite side of that edge from the apex by the unit and diameter lengths, and its position must be inward by (6). More explicitly, relative to the midpoint the two possible partner heights are $\pm\sqrt{1-m^2/4}$ and the apex height has magnitude $\sqrt3m/2$; achieving $D$ requires the opposite signs.

An owner with just one minimum neighbor in the run can use only an end vertex. Otherwise the two adjacent vertices must both have distance $d$ from the owner, by (2) and uniqueness of its minimum neighbor. At the common vertex their rays would each make angle $5\pi/6$ with the ray to the owner and hence differ by $\pi/3$, impossible for the interior angle $5\pi/6$.

Consider such a single neighbor $x_0=(0,0)$, orienting $x_1=(m,0)$ and taking the outward side upward. Since $ix_0=m$, $ix_1=d$ in length, the owner is
$$
          i=m(-\sqrt3/2,\pm1/2).
$$
The mate condition $|t_i x_0|=1$ gives $\angle t_i i x_0=\pi/6$. For the plus sign the normal $u_i$ is at angle $2\pi/3$ or $\pi$; for the minus sign it is at $4\pi/3$ or $\pi$. Since $v_{x_0}=D u_i-i$ has vertical component strictly above $m/2$ by (6), the only option is the plus sign with angle $2\pi/3$. This is exactly the outward equilateral apex on the **virtual preceding side** $x_{-1}x_0$ of the same regular dodecagon. The other end is treated by reversal.

Thus each owner occupies a slot in $-1,0,\ldots,l$, with slot $k'$ denoting side $x_{k'}x_{k'+1}$ of the dodecagon. Each slot has at most one owner; consecutive occupied slots would share an actual minimum neighbor, impossible. For each owner $i$ the normal $u_i$ is the outward side normal of its slot, and
$$
             i=O+s m u_i,\qquad t_i=O-(D-s m)u_i,             \tag{7}
$$
by adding the apothem $m\cot(\pi/12)/2$ to $\sqrt3 m/2$. Also $2sm<D$ by (1), so no two owners in this run are mates.

The difference in slot indices is at most eight. Differences from four to eight give normal separation at least $2\pi/3$, hence mate distance at least $\sqrt3(D-s m)>1$, impossible. Difference three gives normal separation $\pi/2$ and active separation $\sqrt2\,s m<4m$. Such a pair must be consecutive by the short-chord lemma of the three-short-length estimate. The two remaining normal turns in its active half-period sum to $\pi/2$, yet each is at least $2\arccos(1/D)$ by the cross-vector bound. This gives $D\le\sec(\pi/8)$, hence $m<0.1$ by $p\ge\sqrt3 m$, so the mate separation $\sqrt2(D-s m)$ again exceeds one. The only possible slot difference is two. Formula (7) now gives (5), and consecutiveness follows by the same short-chord lemma. Three distinct slot indices cannot have all differences two. A run of one vertex has at most one owner by uniqueness at a mixed pair. This proves the lemma.

## 4. A double run blocks an active transition

Let $P$ count runs with two owners. By the lemma,
$$
           6-a_0\le k+P,\qquad 6-a_0\le 2k.                 \tag{8}
$$

For a double run its two occupied slots differ by two. The side between them is actual, even if one or both occupied slots are virtual. Orienting it horizontally with the exterior upward, its ends are $(\pm m/2,0)$, and the two active owners are
$$
        i,j=(\mp g/2,m/2),\qquad
        t_i,t_j=(\pm G/2,m/2-\sqrt3 D/2),
        \quad g=sm,\quad G=D-g.
$$
The notation puts $i$ on the left and $t_i$ on the right. The two cross lengths square to $D^2-gG$. They cannot exceed one. In particular
$$
          gG-p=m\bigl(D-(3+2\sqrt3)m\bigr)\ge0.              \tag{9}
$$
Distinct double runs use disjoint owners. They also use different opposite-side pairs: the opposite side has length $G>g$ by $2g<D$.

Consider the intersection $K$ of closed unit disks at $A$. All of $B$ lies in $K$. Every active center contributes a positive arc: the point one unit from a center toward its mate lies strictly in the other active disks. Indeed it is the interpolation $(1-z)t_i+zi$ with $z=(D-1)/D$; for another center $Q$ the squared distance to $Q$ is at most $1-z+z^2D^2<1$ since $D(D-1)<1$. Each circle cuts the others in short arcs, so its contributing part is connected. The positive arcs occur in active order: at a contact on the circle about $i$, the negative outward normal strictly exposes $i$ among the centers by expanding the other disk constraints. Hence there are six transitions, one per adjacent center pair. Three tight circles at a point of $K$ are impossible since distinct circles meet transversely and all contribute positive arcs, which would all have to terminate there.

For the double run the disks at $t_i,t_j$ confine $K$ below the line through $i,j$, strictly, since
$$
        3D^2/4+G^2/4
         =1+p-Dg/2+g^2/4>1
$$
by (1) and $g=sm$. Thus this active side has no intervening strict hull vertex of the full set. Moreover the transition for centers $t_i,t_j$ is unoccupied. It must be the upper intersection
$$
            (0,\ m/2-\sqrt3 D/2+\sqrt{1-G^2/4}),
$$
since the lower one has distance greater than one from $i$. Its height is strictly between $0$ and $m/2$: the upper bound was just proved, and the midpoint of the actual intervening $m$-side lies strictly inside both disks. Its distance to each end of that side is therefore below $m$, precluding selection as a site.

### The nonresonant budget

Suppose first that (9) is strict. We specialize the [jump deficit](../second-distance-occupancy-defect-1867/theorem.md) to three disjoint diameters. All three jumps are simultaneous, each carrying one opposite pair of active sides. Write $Q$ for the number of jumps with a unit pair of inactive hull vertices across the two corresponding open gaps, and call these jumps occupied. Write $e$ for the number of active-active unit pairs, and $J$ for the number of sites of $B$ with two active unit partners which are either nonvertices or strict hull vertices in gaps of unoccupied jumps. In the notation of the deficit $J=j+p_{\rm gap}$; the zero-contact nonvertex count vanishes by support. Its mark rule and inequality (2) give, with $N$ the unit count,
$$
       \rho=6-2Q-e\ge0,\qquad N-n\le J+Q-\rho.
$$
Specifically all possible active marks are the two cross legs of each jump; an occupied jump permits neither. No double-run jump is occupied, since its short side has no intervening strict hull vertex. It lacks both cross marks by strict (9), so $\rho\ge2P$.

Each occupied jump rules out both of its center transitions for sites counted by $J$. Indeed choose an inactive unit chord across its two gaps. Neither endpoint is counted by $J$. All sites are inside the unit lens at the two ends; any two other sites on the same closed side of its line have distance strictly below one, as in the jump deficit. A site counted by $J$ must therefore have both supporting centers on the same side of that line. The centers bracketing either of the two gaps are strictly separated by the line, by strict hull order. This excludes $2Q$ distinct transitions. Each double run excludes one additional transition on its own unoccupied jump, by the preceding calculation at $t_i,t_j$. Consequently $J\le6-2Q-P$ and
$$
                     0<N-n\le6-Q-3P.
$$
Thus $P\le1$.

### The exact resonance

Suppose (9) is an equality and $P\ge2$. The six active normals come in antipodal pairs, and two distinct gaps of their half-period equal $\pi/3$. All six gaps are therefore $\pi/3$. Two chosen double-run sides are disjoint and not opposite, so after relabeling they have indices $0,2$, writing $T_i$ for the cyclic vertices, $u_i$ now for their normals and side $i$ for $T_i T_{i+1}$.

For the chosen sides, $T_{i+1}-T_i=g(u_{i+1}-u_i)$ by (7). Since $T_3-T_0=-D u_0$ and $(u_1-u_0)+(u_3-u_2)=-u_0=u_2-u_1$, the intervening side has vector $G(u_2-u_1)$. Passing to the opposite vertices by subtracting $D u_i$ gives alternating sides of lengths $g,G$, each parallel to the corresponding normal difference. At resonance $G=(2+\sqrt3)m$.

The endpoints of a long side cannot both be triangle owners. In the frame with long side horizontal, interior below and endpoints ordered left to right, the outward normals are $(-1/2,\sqrt3/2)$ and $(1/2,\sqrt3/2)$. The mixed minimum rays of a triangle owner are tilted by $\pm\pi/6$ about its inward ray. If both endpoints are triangle owners, the two facing mixed neighbors are displaced from them by $m(\sqrt3/2,-1/2)$ and $m(-\sqrt3/2,-1/2)$, respectively. Their separation is $G-\sqrt3 m=2m$, contrary to (2). The three long sides are disjoint, so $V\le3$. This gives $k\le2-a_0$ by (4), contradicting $6-a_0\le2k$. Thus also at resonance $P\le1$.

## 5. The last count

From (8) and $P\le1$ we have $k\ge5-a_0$. But (4) and $V\le6-a_0$ give $k\le5-2a_0$. Consequently $a_0=0$, $k=5$, $V=6$ and $P=1$. All active vertices are triangle owners.

If $i$ is a triangle owner, any site at distance $d$ from $i$ must be an $m$-neighbor of one of its two mixed minimum neighbors. Indeed its ray at $i$ is within $\arccos((p+d^2)/(2Dd))<5\pi/12$ of the inward ray by the unit disk at $t_i$, since $(p+d^2)/(2Dd)\ge\sqrt3/(2R)$. One of the two triangle rays is therefore within $\pi/4$ of that ray. The separation from that triangle neighbor is strictly less than $d$ by the cosine law, so equals $m$. The site cannot be active, since the mixed minimum neighbor already has owner $i$. Thus there are no active-active pairs at $d$.

Within $B$, the short neighbors (distances $m,d$) of $i$ therefore consist only of the two ends of its marked side and their immediate $m$-extensions in the same run. Two owners can share a short neighbor only in the one double run. Their marked sides there are two slots apart, so their extended vertex lists overlap in at most two vertices. Hence there are at most $b+2$ mixed short pairs.

Finally the short pairs within $B$ are sides or two-step chords by the same short-chain bound as in the three-short-length estimate. Such a chord uses two $m$-sides: their sector has cosine greater than $-1/5$, and if one length were at least $d$, the squared chord would be at least $d^2+m^2-2dm/5>d^2$, minimizing the convex quadratic in the two lengths over $[d,\infty)\times[m,\infty)$. Each skip thus uses a distinct exterior turn of $\pi/6$; fewer than twelve are available since the $m$-graph is not the entire polygon. The total short count is at most
$$
                      (b+11)+(b+2)=2n+1.
$$
Since the minimum is nonrare, $d$ is rare. This proves the theorem.

## Reproduction and scope

Run `python3 -B verify.py` and compare with [replay.txt](replay.txt). These exact arithmetic, slot and incidence checks are diagnostics; the proof is analytic. No classification of smaller cardinalities is invoked. No priority, external peer review or formal verification is claimed.
