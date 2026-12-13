# Local minimum contacts allowing inactive supports

Use the notation and the bounds through (2) of
[the theorem](theorem.md). In particular
$$
             r\ge7,\quad 3\le b\le9,\quad D<1.14,\quad m<w<.16 .
$$
These arguments adapt the local comparisons of
[2218 §§2,5](../strict-gap-connected-nonagon-single-level-2218/theorem.md)
and [2230 §§2–4](../n19-h9-connected-nine-active-strict-2230/mixed.md).
We use neither a nonagon assumption nor an assertion that every
support is active. Angles are in degrees except in §1 (radians).

## 1. Active contacts

If $P$ is active and $X$ inactive with $PX=m$, any diameter
mate $U$ of $P$ satisfies $D-m\le UX\le1$. Thus $m\ge\sigma$;
when $m<\sigma$ there are simply no such pairs. In what follows
allow $m=\sigma$. Write $\eta=m-\sigma\in[0,.134m)$ since
$m<w<2\sigma/\sqrt3$. Increasing $UX$ to one in the cosine law
gives
$$
      \cos\angle UXP\le(m^2-p)/(2m)<-\sqrt3/2 .                \tag{3}
$$

If $X$ belongs to a cut $XR$, we have $PR,UR\le1$, so
$$
 \angle UXR\le\arccos(UX/2)
    \le\pi/3+\eta/\sqrt3<\pi/3+.08m .
$$
This forces $\angle PXR>\pi/2-.08m$ by (3), whereas
$PR\le1$ gives $\angle PXR\le\arccos(m/2)\le\pi/2-m/2$.
Hence **no cut participant** can be incident with a mixed
active-inactive minimum edge.

Suppose $P,Q$ are distinct active minimum neighbors of an
inactive $X$. If they have a common diameter mate $U$, the
cosines at $U$ between $UX$ and either mate ray are at least
$(D^2+1-m^2)/(2D)$: the expression decreases up to $UX=1$
since $D^2-m^2>1$. The squared separation is then at most
$$
 4D^2-(D^2+1-m^2)^2=4m^2-(p-m^2)^2<m^2 ,
$$
impossible.

Otherwise take $PU=QV=D$, so the four sites are distinct and
$PV,QU\le1$. We first exclude $UV=D$. Every diameter has
a witness diameter with both ends within one of both endpoints
of the first. In fact delete its endpoints on the retained path
and their retained neighbors, at most four consecutive vertices
(three for an edge at an omitted leaf). At least three remain
in at most two intervals, giving the required path edge. Thus
if $UV=D$ and $JU=JV=1$, every inactive $X$ has
$JX\ge\sigma$. Contract the witness toward $J$ by the factor
$1/(1+JX)$. Its endpoints remain in the unit disks about $U,V$
and enter the unit disk about $J$, since both were within one
of $X$. By the three-disk bound of
[2120 §1](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md)
their new separation is at most one, proving the claim.

But $UX,VX\in[1-\eta,1]$. If $UV=D$, put
$U,V=(\mp D/2,0),\ X=(x,y)$ with $y\ge0$, and
$J=(0,H),\ H=\sqrt{1-D^2/4}>.8$. Squared distance differences
give $|x|\le\eta$ and the average gives
$H^2-2\eta\le y^2\le H^2$. Hence $y>.75$ and
$H-y\le1.3\eta$, giving $JX\le1.65\eta<\sigma$, impossible.

For $UV\le1$ Ptolemy gives $D^2\le PQ\cdot UV+PV\cdot QU\le PQ+1$.
Thus
$$
   \angle PXQ\ge2\arcsin(p/(2m))>2\pi/3+2m ,
$$
since $p>m^2+\sqrt3m$ and the derivative of arcsine is at least
two from $\sqrt3/2$ onward. An argument above one already gives
a contradiction. Yet
$$
       \angle UXV\le2\arcsin(1/(2(1-\eta)))\le\pi/3+.2m .
$$
For the first inequality write $UV^2=(UX-VX)^2+
4UX\cdot VX\sin^2(\angle UXV/2)$. For the second use
$1-\eta>.97$ and the arcsine derivative bound $1.18$ up to
$.517$. As $XP,XQ$ are within $\pi/6$ of the reversed rays
$XU,XV$ by (3), this is impossible. This proves assertion 1.

## 2. The supported boundary

For any $X\in B$ choose **any** support $U_X$, and write
$N_X=X-U_X$, of norm one. For every other inactive $W$ we have
$$
      N_X\cdot(X-W)\ge |X-W|^2/2                              \tag{4}
$$
by $U_XW\le1$, including when $W=U_X$. Thus every $X$ is
strictly exposed within the inactive set. Support separations
are at most $D$ whether or not the supports are active.

A minimum pair $X,Y$ within $B$ must be consecutive in its
strictly convex order. Indeed put $X=(0,0),Y=(m,0)$. By (4)
the normals have arguments $\theta\in(90,270)$ and
$\psi\in(-90,90)$ respectively. For any member $Z$ of $B$
above the line, put $\alpha=\angle ZXY,\ \beta=\angle XYZ$.
Since $XY$ is shortest in the triangle,
$\alpha+\beta\ge120$. Strict exposure gives
$\theta>90+\alpha$ and $\psi<90-\beta$, hence
$\theta-\psi>120$. A member below would similarly imply
$360-(\theta-\psi)>120$. Both are impossible together since
$|N_X-N_Y|\le D+m<\sqrt3$.

So a cycle would use the entire boundary of $B$. The ends of
any cut are then joined by at most $\lfloor b/2\rfloor\le4$
minimum steps, impossible since $4m<1$. This proves assertion 2.

## 3. The unsupported sites

Consider $Y\in I$. All minimum neighbor rays make pairwise
angles of at least $60$. For each neighbor $X\in B$, (4) puts
its normal strictly in the angular cell of its ray among any
chosen inactive minimum neighbors (the directions nearest that
ray), and within strictly less than $90$ of $YX$ by taking
$W=Y$. These normals fit in one arc shorter than $120$ since
their pairwise distances are at most $D+2m<\sqrt3$.
Indeed lift about one member to the interval $(-120,120)$;
a spread below $240$ cannot be a long-way separation with
minor angle below $120$. Thus four such neighbors are impossible:
the arc would traverse two whole cells each of width at least $60$.

If $Y$ has an active minimum neighbor $P$ (unique by §1),
write $N=P-U$ for any diameter mate $U$ and use its direction
as zero. For any inactive minimum neighbor $W$ of $Y$,
$$
   \frac{N\cdot(W-Y)}{Dm}\le1-\frac{p+m^2}{2Dm}
            <1-\sqrt3/2<\cos80^\circ .
$$
Indeed $N\cdot(P-W)\ge(p+m^2)/2$ by $UW\le1,\ PW\ge m$,
and the last projection bound uses
$(p+m^2)/(2Dm)>(\sqrt3+2m)/(2D)>\sqrt3/2$ since $m\ge\sigma$.
For a neighbor $X\in B$, $|N-N_X|\le D+2m$, so
$$
        \cos\angle(N,N_X)\ge(1-4Dm-4m^2)/(2D)>0 .
$$
Hence $YX$ has argument of absolute value between $80$ and $180$
strictly. A positive such ray cannot occur beyond any other
positive inactive minimum ray: it would lie at least $60$
farther out, with their bisector beyond $110$, but its normal
lies below $90$. Indeed its normal must be positive in that
case since it lies within $90$ of the ray. This contradicts
the cell test. Reflect for the negative side. Thus there is at
most one $B$ ray on either side, proving the degree assertion.

Call $Y$ saturated when it has three minimum neighbors in
$A\cup B$. If $Z\in I$ has $YZ=m$, we have these alternatives:

* In the mixed case (one active, two in $B$), the direction of
  $YZ$ differs from $N$ by **more than $140$**. The two $B$
  rays lie on opposite sides; on either side the ray to $Z$
  must be farther out by at least $60$, or be antipodal.
* In the pure case (three in $B$) take their angular cells
  together with the cell of $YZ$. The short arc of the three
  normals cannot traverse two whole cells. So the three $B$
  rays occur consecutively in that arc's cell order: an
  intervening cell of $YZ$ would require traversing both
  that cell and the middle $B$ cell. Write the three $B$ rays
  as $0,\xi,\ell$ in this lift. The extreme normals are below
  $\xi/2$ and above $(\xi+\ell)/2$, so straddle the direction
  $q=\ell/2$ by **more than $30$** on both sides. The ray to
  $Z$ lies in the outside gap at least $60$ from either end,
  hence differs from $q$ by at least $120$.

Two saturated sites cannot be minimum neighbors. In the following
comparisons a normal chosen at one site and a normal chosen at the
other differ as vectors by at most $D+3m$: each is a neighbor
minus a support or a diameter mate, the neighbors being within
three minimum steps of each other.

1. For two mixed sites the two active normals have angular
   distance below $100$ since $(D+3m)/D<1.48<2\sin50^\circ$.
   But each is within $40$ of the reverse edge direction at
   its site, impossible.
2. For a mixed and a pure site the active normal makes angle
   less than $105$ with each pure normal, since the cosine is
   at least $(1-6Dm-9m^2)/(2D)>-.25>\cos105^\circ$. Unwrap
   around that active normal; the pure arc cannot wrap as
   $210<360-120$. Straddling puts $q$ within $75$ of the
   active normal. The edge from pure to mixed lies within $40$
   of this normal, contradicting its separation of at least
   $120$ from $q$.
3. For two pure sites all six chosen normals fit in one arc
   shorter than $120$ by $D+3m<\sqrt3$ and the same lifting
   argument as before. Its midpoint is within $30$ of each
   $q$ by straddling. Both opposite directions of the edge
   would be obtuse with this same midpoint direction, impossible.

This proves assertion 3. $\square$
