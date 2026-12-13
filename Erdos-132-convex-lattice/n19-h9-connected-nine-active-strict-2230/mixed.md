# Neighbors of occupied seams and an accounting identity for minimum paths

Use the hypotheses and conclusions of [2218](../strict-gap-connected-nonagon-single-level-2218/theorem.md) in the strict gap $m<w$. Thus we are testing a nineteen-site, nine-length counterexample with nine strict hull vertices, one nontrivial diameter component (a tree), and all other sites diameter-isolated. The diameter $D>1$ and one are the top two lengths, $p=D^2-1$, $\sigma=D-1$, $w=\sqrt{D^2-1/4}-\sqrt3/2$, and $\sigma<m<w$.

Let $A$ be the $a=8$ or $9$ diameter endpoints, $B$ the other sites with unit support, $I$ the remaining sites, and $b=|B|,\ i=|I|$. In particular $b\le11$, every inactive site (in $B\cup I$) is within one of every site, and all supports are in $A$. Let $P_1,\ldots,P_r$ be the retained path, $r\ge7$, after pruning the $u=a-r$ strictly intermediate fan leaves. A split pivot is a retained vertex with at least one such pruned leaf. Write $v$ for the number of split pivots of path index $3,\ldots,r-2$.

A minimum edge has length $m$. A site of $B$ is **attached** if it has an active minimum neighbor. Write $F$ for the number of active-to-$B$ minimum edges, $\alpha=a-F$, $\varepsilon$ for the number of minimum edges in $A$, and $E_B$ for the number within $B$. A **seam site** $X$ is a site at a junction supported by $P_{j-1},P_{j+1}$ for $2\le j\le r-1$; its pivot is $P_j$. By 2218 the seam sites are all at distance $m$ from their pivots. Let $s$ count them.

**Local conclusions.** We prove the following, independently of the high-occupancy exclusion.

* $D<1.174,\ m<.1962$. The active-inactive minimum edges form a matching, so there are exactly $F$ attached sites. Every support of such a site is a diameter mate of its attachment. The minimum graph on $B$ is a union of $k=b-E_B\ge1$ paths, counting isolates.
* If $X$ is a seam site with pivot $P$, a minimum neighbor $Y$ of $X$ in $B$ can be attached only to a **leaf** $Q$ sharing a diameter mate $U$ with $P$. There is at most one such neighbor per $(X,U)$. In particular distinct seam sites cannot be minimum neighbors.
* Let $L$ count incidences of a seam site with an attached minimum neighbor in $B$. Then
$$
                L\le2+2v,\qquad \varepsilon+v\le u,\qquad
                2s\le2k+2(b-F)+L .                         \tag{1}
$$
If $i\le2$, or if $i=3$ and $I$ includes a strict hull vertex, we also have
$$
                        \alpha+k\le2i+\varepsilon-1.          \tag{2}
$$

The [application](theorem.md) uses the high-occupancy result for the nine-active case. Nothing in the local conclusions asserts that $i\le2$.

## 1. A sharper scale for the connected tree

Write $\theta_j=\angle P_{j-1}P_jP_{j+1}$ and $z_j=2D\sin(\theta_j/2)$ at a retained pivot. These turns are in $(0,\pi/3)$ by 2218. In the projective diameter order the turns total $\pi$ including the ordinary turn, which is at least $2\arccos(1/D)$ by exchanging the ends of the two terminal diameters. Explicitly the diameter vectors strictly expose their heads and the negatives expose the tails; at a shared head the vectors are ordered by the other ends on its short fan circle. Thus the jump order advances through a half-circle on reversing the vectors. The exchanged ordinary lengths are both at most one.

Set $\tau=\arccos((1+1/D)/2)$. Two consecutive turns $x,y$ on a three-edge path satisfy $xy\ge\tau^2$. Indeed the [hinge identity](../three-components-one-hinge-2180/theorem.md) gives
$$
 p\le H(x,y):=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2)
               \le H(\sqrt{xy},\sqrt{xy}).
$$
For the product of sines use concavity of $\log\sin t$ in $\log t$ since $t\cot t$ decreases; for cosine use AM–GM. The equal-turn expression is increasing here and $H(\tau,\tau)=p$.

If $r\ge8$, pairing the first six turns gives total at least $6\tau$ before the ordinary turn. For $r=7$ restore just one pruned leaf (there is one since $a\ge8$). This splits one turn into two without changing the total. The resulting six turns come in groups of lengths $l,6-l$ on the two sides of that split, including one subturn on each side. The product bound holds for consecutive terms **within** each group, by the same three-edge path argument. A singleton is at least $m/D>\sigma/D$ since its chord joins two sites. Up to reversal the bounds for the combined sum are
$$
 (1,5):\ \sigma/D+2\sqrt6\,\tau,\qquad
 (2,4):\ 6\tau,\qquad (3,3):\ 4\sqrt2\,\tau.
$$
For three terms the outside two sum to at least twice $\tau^2$ divided by the middle. For five, the product of the odd-index sum and the even-index sum has four terms at least $\tau^2$ each and the two remaining terms have product at least $\tau^4$, proving the bound.

All alternatives plus the ordinary lower bound exceed $\pi$ at $D=1.174$ (there $\tau>.387$ and $\arccos(1/D)>.551$), and increase with $D$. Hence $D<1.174$ and $m<w<.1962$. A [rational checker](verify.py) records the numerical margins used in this note.

## 2. Matching and support transfer

For an active $P$, all inactive minimum neighbors are within $\pi/6$ of any fixed diameter mate ray $PU$ since
$$
 \cos\angle UPX\ge\frac{p+m^2}{2Dm}>
             \frac{\sqrt3+2m}{2D}>\frac{\sqrt3}2
$$
using $m>\sigma$. Thus there is at most one. For two active minimum neighbors of an inactive site with no common mate the argument of 2218 §5 excludes even two neighbors within $w$: this no-common-mate argument uses no retained status. With a common mate $U$ use the same calculation there with $m$ replacing $w$ in the circle angle at $U$. The squared separation is then at most $4m^2-(p-m^2)^2<m^2$, impossible.

If $PX=m$, $P$ active, and $RX=1$, let $PU=D$ and suppose $PR\le1$. Put $h=UX\in[D-m,1]$ and $\eta=m-\sigma<.134m$. We cannot have $UR=D$: the near-cap test in 2218 §5 excludes an inactive site within $[D-w,1]$ of both ends of a diameter. Thus $UR\le1$, so
$$
 \angle UXR\le\arccos(h/2)\le\pi/3+\eta/\sqrt3<\pi/3+.08m .
$$
But $\cos\angle UXP\le(m^2-p)/(2m)<-\sqrt3/2$ by increasing $h$ to one. This forces $\angle RXP>\pi/2-.08m$ whereas $PR\le1$ requires it at most $\arccos(m/2)\le\pi/2-m/2$. This proves the support transfer.

We need a one-step cap test. If $X,Y\in B$ satisfy $XY=m$, no respective supports $U,V$ have $UV=D$. Otherwise put $U,V=(\mp D/2,0)$ and use $UX=VY=1$, $VX,UY\le1$ to write $X=(x,y_1),Y=(-x',y_2)$ with $x,x'\ge0,\ x+x'\le m$. Both heights have absolute value above $.6$ and the same sign; reflect to make them positive. At the point of $XY$ with horizontal coordinate zero the height $y_0$ satisfies, with $h_0=\sqrt{1-D^2/4}>.8$,
$$
 h_0^2-y_0^2=\frac{2Dxx'}{x+x'}+
             \frac{xx'}{(x+x')^2}m^2
       \le Dm/2+m^2/4<\sigma(2h_0-\sigma).
$$
This is the weighted square identity, and the last bound uses $m<2\sigma/\sqrt3$. If $x+x'=0$ the sites would coincide. The point of the segment is therefore closer than $\sigma$ to $(0,h_0)$, contrary to the convex-hull cap obstruction (1) of 2218.

## 3. Short boundary components

At each $X\in B$ choose any one support $U$ and normal $N_X=X-U$. For every other inactive $W$,
$$
                  N_X\cdot (X-W)\ge |X-W|^2/2.              \tag{3}
$$
Thus $X$ is strictly exposed within the inactive set. We use degrees in this section and §4.

No $X$ has three $B$ minimum neighbors. Their rays would be in an open semicircle by (3), with lifts $0,\xi,\ell$ and both gaps at least $60^\circ$. Then $-N_X$ lies between $\ell-90^\circ$ and $90^\circ$, and the middle normal is between $\xi/2$ and $(\xi+\ell)/2$ by (3) at that neighbor. This puts them within $60^\circ$, impossible since two neighboring normals differ by at most $D+m<1.371$.

A minimum cycle in $B$ would follow the convex order: its edges cannot cross by the strict diagonal-sum inequality, and a diagonal leaves vertices on both sides. List the normals on this cycle in order. They occur in the same order inside the outward cones. Every interior angle is at least $60^\circ$, so successive normal turns are less than $240^\circ$. By the one-step cap, consecutive normal vectors have difference at most $1+m$, so the successive turns $\beta_j$ are actually less than $1.283$ **radians**. The opposite normals strictly expose the chosen supports amongst the active letters, since $X$ is within one of them all. Hence the supports are in weak cyclic order too: each can repeat only in a contiguous block of directions, allowing the wrap.

The perimeter through these supports is at most $\pi D$, even with repetitions: the absolute projections of the edges in any direction sum to at most twice the width, at most $2D$. Integrate over directions of angle zero to $\pi$, each edge contributing twice its length. But a cycle of at most eleven sites gives perimeter at least
$$
    \sum_j \big(2\sin(\beta_j/2)-m\big)
          > .932\,(2\pi)-11(.1962)>\pi(1.174).
$$
Here $\sum_j\beta_j=2\pi$ in radians and the sine ratio decreases. Thus the minimum graph on $B$ is a union of paths with $k=b-E_B\ge1$, since at least one center exists.

## 4. At most three contacts, with a loss next door

Consider $Y\in I$. Suppose several inactive neighbors lie on the minimum circle about $Y$. Their rays are separated by at least $60^\circ$. For each such neighbor of type $B$, (3) implies its normal is in its own ray's angular cell (the directions nearer to that ray than to any other chosen ray), with margin at least $\gamma=\arcsin(m/2)$ at either bisector. Indeed division by the distance between two neighbors gives a projection onto the unit normal to their bisector line of at least $m/2$. Further, by (3) against $Y$ its normal is within $90^\circ-\gamma$ of its own ray.

The normals of the $B$ neighbors fit in one arc shorter than $104^\circ$, by the difference bound $D+2m<2\sin52^\circ$. Pairwise angular distances below $104^\circ$ give this common arc by unwrapping around any one of the directions. Four such neighbors are impossible: the normal arc would have to traverse two whole cells of width at least $60^\circ$ each.

Suppose also that $Y$ has an active minimum neighbor $P$, necessarily unique. Use $N=P-U$ for any mate $U$ of $P$ and set its direction to zero. For any other inactive minimum neighbor $W$,
$$
      \frac{N\cdot(W-Y)}{Dm}\le 1-\frac{p+m^2}{2Dm}
                   <1-\sqrt3/2<\cos80^\circ.
$$
This follows from $UW\le1$ and $PW\ge m$ by expanding $N\cdot(P-W)$. Thus all those rays have absolute angle $>80^\circ$. A $B$ neighbor's normal is within $90^\circ+\gamma$ of zero, strictly, since
$$
 \cos\angle(N,N_X)\ge (1-4Dm-4m^2)/(2D)>-m/2 .
$$
The latter inequality uses $3Dm+4m^2<1$. Therefore a $B$ ray has absolute angle strictly below $180^\circ$, and its ordinary lifted difference from its normal is at most $90^\circ-\gamma$: the difference is strictly below $270^\circ+\gamma$ before using (3), so cannot wrap.

A $B$ ray on the positive side cannot lie beyond any other positive inactive ray: its angle would be at least $60^\circ$ farther, with bisector above $110^\circ$, but its normal is below $90^\circ+\gamma<96^\circ$. In that lift the normal would prefer the earlier ray, contrary to (3). Reflect for the other side. Hence the two sides accommodate at most one $B$ ray each, and $Y$ has at most three minimum neighbors in $A\cup B$ in all cases.

Call $Y$ saturated at three. If $Z\in I$ is at minimum distance from a saturated $Y$, there are two possibilities.

* In the mixed case (one $P$ and two $B$ neighbors) the direction of $YZ$ differs from $N$ by more than $140^\circ$: the two $B$ rays occupy opposite sides, and the ray to $Z$ must be farther out by at least $60^\circ$ on its side, or be antipodal.
* In the pure case (three $B$ neighbors), use angular cells of these three rays **and the ray to $Z$**. The short arc of the three chosen normals cannot traverse two full cells. Thus in their cell order it sees the three $B$ rays consecutively: an intervening cell of $Z$ would require traversing both it and the middle $B$ cell. Write the $B$ rays as $0,\xi,\ell$ in this lift. The first and last normals lie respectively below or at $\xi/2-\gamma$ and above or at $(\xi+\ell)/2+\gamma$. They therefore straddle $q=\ell/2$ by at least $30^\circ+\gamma$ on each side. The ray to $Z$ is in the outside gap and stays at least $60^\circ$ from its ends, hence differs from $q$ by at least $120^\circ$.

Two saturated $I$ sites cannot be minimum neighbors, by the following three comparisons.

1. For two mixed sites the two active normals differ by at most $D+3m$ in vector norm, so their angular distance is below $100^\circ$ since $(D+3m)/D<1+2\sqrt3(1-1/D)<2\sin50^\circ$. Each would be within $40^\circ$ of the respective reverse edge direction, impossible.
2. For a mixed and a pure site, the mixed normal's angle from any of the three pure normals is less than $109^\circ$ since its cosine is at least $(1-6Dm-9m^2)/(2D)>\cos109^\circ$. Unwrap about the mixed normal; the pure arc cannot wrap since $2(109^\circ)<360^\circ-104^\circ$. The straddling property puts $q$ within $79^\circ$ of the mixed normal. The edge directed from the pure site to the mixed one would be within $40^\circ$ of that same normal, contradicting its angle of at least $120^\circ$ from $q$.
3. For two pure sites the two normal clusters fit together in an arc shorter than both $124^\circ$ and $120^\circ+2\gamma$. Indeed the bound on all cross differences is
$$
         D+3m<2\sin62^\circ,\qquad
         D+3m<\sqrt3\sqrt{1-m^2/4}+m/2=2\sin(60^\circ+\gamma).
$$
Unwrap about a member of the first cluster. The second lies in $(-124^\circ,124^\circ)$, so cannot wrap its own arc since $248^\circ<256^\circ$. Cross differences are below $124^\circ+104^\circ<360^\circ-124^\circ$ in that lift, so these also cannot wrap. The midpoint of the common arc is therefore within strictly less than $30^\circ$ of each corresponding $q$, by the straddling margins. Both directions of the edge would be obtuse with that same midpoint direction, impossible.

Let $E_I$ count minimum pairs in $I$ and let $M$ be $3i$ minus the number from $I$ to $A\cup B$. Nonsaturated vertices cover the edges in $I$ and each loses at least one contact. For $i\le2$ this gives $E_I\le M$. For $i=3$ with a strict hull vertex in $I$, this vertex has total minimum degree at most three by the open semicircle of rays, so its loss pays for all incident edges within $I$; apply the preceding argument to the two remaining sites. Now
$$
 20\le\mu(m)=\varepsilon+F+b-k+3i-M+E_I
      \le19+\varepsilon+2i-\alpha-k,
$$
which proves (2).

## 5. The only possible attachment next to a seam

Return to radians. Let $X$ be a seam site with pivot $P$, and $Y$ an attached $B$ neighbor of $X$ at distance $m$, attached to $Q\ne P$. Put
$$
 u_0=(P-X)/m,\quad v_0=(Q-Y)/m,\quad
 c=\frac{p-m^2}{2m}=\cos\zeta,\qquad 0<\zeta<\pi/6 .
$$
Indeed $m>\sigma$ gives $c<1$ and $m<w$ gives $c>\sqrt3/2$. Put $s_0=\sin\zeta$. The two normals $X-U$ for the two supports of $X$ are precisely the rotations of $u_0$ by $\pm\zeta$: both supports are mates of $P$ and expansion of $PU^2=D^2$ gives the dot product $c$. In particular the occupied seam chord is $z=2s_0$. If $V$ is any unit support of $Y$, then $V$ is a mate of $Q$, so $Y-V$ is likewise one rotation of $v_0$ by $\pm\zeta$.

### 5.1. A common mate is necessary

Assume $P,Q$ have no common mate. Denote the two $X$ normals by $N,N'$ with $N$ using the same signed rotation as $M'=Y-V$, and let $U,U'$ be their supports. We have $UV,U'V\le1$ by §2. Ptolemy for the two diameter pairs using either support gives
$$
                 PQ\cdot UV\ge p,\qquad PQ\cdot U'V\ge p,
$$
since the other cross lengths are at most one. The four points in either application are distinct, as $PQ\le3m<D$.

Let $2\delta$ be the angle between $u_0,v_0$ and $\beta=\arcsin((1+m)/2)<.65$. The equal signed rotations and the triangle inequality give
$$
   m+2c=p/m\le PQ/m\le1+2\sin\delta,\qquad
               2\sin\delta=|N-M'|\le1+m.
$$
Thus $\delta\le\beta$. The remaining normal difference is either $2\sin(\delta+\zeta)$ or $2|\sin(\delta-\zeta)|$.

In the first case $\delta+\zeta\le\beta$ since $\delta+\zeta<\pi/2$ and $|N'-M'|\le1+m$. But
$$
       1+2\sin(\beta-\zeta)-(m+2c)
           =(1-m)(1-c)-2\cos\beta\,s_0<0,
$$
using $(1-c)/s_0=\tan(\zeta/2)<.27$.

In the other case expansion of the squared support distances gives
$$
   UV^2-U'V^2\ \ge\
      4s_0\big(\sin(2\delta-\zeta)-m\big).
$$
Indeed the difference of squared normal differences is $4s_0\sin(2\delta-\zeta)$, and the cross term in $X-Y$ costs at most $2m|N-N'|=4ms_0$. Now $2\delta-\zeta>m+.208$ from $2\delta\ge2\sin\delta\ge m+2c-1$, and $2\delta<1.3$. Hence $\sin(2\delta-\zeta)-m>.208-(.405)^3/6>1/8>s_0/4$. This forces $U'V^2<1-s_0^2=c^2$, whereas $U'V\ge p/PQ\ge(m+2c)/(2+m)\ge c$. Thus a common mate is necessary.

### 5.2. At a common mate the second vertex must be a leaf

Let $U$ be a mate of both $P,Q$. As $U$ is not a leaf, it is one of the two retained mates of $P$, so $UX=1$. Write $z=2s_0$ as above and $\lambda$ for the occupied turn at $P$. The angle $XUP$ is
$$
 \kappa=\zeta-\lambda/2,\qquad D\sin\kappa=m s_0 .
$$
This follows from the common perpendicular bisector of the support pair and the sine rule in $UXP$. Write $h=UY\in[D-m,1]$. The angle $YUQ$ is at most $\kappa$, since $(D^2+h^2-m^2)/(2Dh)$ decreases up to $h=1$. Put $\theta=\angle PUQ$. As $XY=m$, we have
$$
  \theta/2\le\kappa+\arcsin(m/(2\sqrt h)),\qquad
  PQ/m\le 2s_0+D/\sqrt h\le 2s_0+1+m.                   \tag{3a}
$$
The first inequality uses $m^2=(1-h)^2+4h\sin^2(\angle XUY/2)$. For the last use $D^2\le(1+m)^2(D-m)$, by factoring the difference as $(1+m-D)(D-m-m^2)\ge0$.

Suppose $Q$ is not a leaf. Choose the other retained mate $R$ of $P$ and a mate $S\ne U$ of $Q$. By the tree property $RS,PS,QR\le1$, and by Ptolemy $PQ\ge p$. Thus (3a) implies $2s_0+1\ge2c$ and $s_0\ge(\sqrt7-1)/4$.

Project $R,S$ onto the line from $P$ to $Q$, measured from the midpoint. Their coordinates are $(PR^2-QR^2)/(2PQ)$ and $(PS^2-QS^2)/(2PQ)$ respectively. The first equals $z\cos((\lambda+\theta)/2)$ by the hinge identity on $R,P,U,Q$; the second is at most $-p/(2PQ)$. But
$$
 (\lambda+\theta)/2\le\zeta+\arcsin(m/(2\sqrt h))<.63
$$
by $h\ge D-m>.969$, so their projected separation is greater than
$$
     .80\,(2s_0)+\frac{m+2c}{2(2+m)}
            \ \ge\ .80\,\frac{\sqrt7-1}{2}+\frac{\sqrt3}4>1 .
$$
This contradicts $RS\le1$. Therefore $Q$ is a leaf. By §2 its only possible support for $Y$ is $U$, so $UY=1$ and (3a) sharpens to
$$
                    PQ/m\le z+D.                          \tag{4}
$$

## 6. Counting the available incidences

For fixed $X,U$ there is at most one such $Y$: the unit circle at $U$ is cut by the other support disk of $X$ in a short arc with endpoint $X$. There is at most one point of that arc at chord distance $m$ from $X$. This is one possible incidence, called a slot.

At $U=P_2$ the only possible nonleaf neighbor pivot is $P_3$, and similarly $P_{r-2}$ at $P_{r-1}$. A slot at any other $U$ requires an interior split, and that pivot has just two possible nonleaf neighbors. This proves $L\le2+2v$. No pair of seam sites can be minimum neighbors since both attach to nonleaves.

The local comparison in [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md) allows active minimum edges only between leaves with a common mate. Such pairs must be consecutive in their short fan arc. At a terminal fan with $t$ pruned leaves, there are $t+1$ leaves and at most $t$ such edges. At an interior split with $t$ pruned leaves there are just $t$ leaves and at most $t-1$ such edges. Summing proves $\varepsilon+v\le u$.

Finally among the two possible path incidences at each of the $s$ seam sites, there are at most $2k$ missing, by the degrees in a path forest. Of the present incidences at most $2(b-F)$ go to unattached sites and $L$ go to attached ones by definition. This proves (1). If equality holds in this incidence bound, every unattached site has **two distinct** seam sites as neighbors. $\square$
