# Simple odd diameter cycles: contraction below the third distance

Let a finite planar set of $n$ distinct sites have **whole diameter
graph** consisting of a simple odd cycle of length $h=2m+1\ge7$ and
isolated vertices. There are no leaves attached to the cycle. Write
$A$ for the active sites (the $h$ vertices), $F$ for the other sites,
and $\mu$ for multiplicity on unordered pairs. Normalize the three
largest distinct distances as $D>1>d$ (existence below), put
$p=D^2-1$, $\delta=1-d^2$, $\sigma=D-1$, and set
$$
 K_r=\bigcap_{T\in A}\overline B(T,r).
$$
A member of $F$ with no unit contact is called unsupported.

**Theorem.** Suppose $\mu(1)>n$.

1. $D<5/4$ and $d>2-D>3/4$. In particular $\delta<p/D$.
   The whole body $K_1$ has diameter **strictly below** $d$.
2. For every $d\le r\le1$ each disk of $K_r$ contributes a positive
   boundary arc, and a point of $K_r$ lies on at most two of the
   defining circles. In particular all $d$-pairs touch $A$, and
   every unsupported site has at most two $d$-neighbors. If there
   are two, they are consecutive in active polygon order.
3. For the smallest distance $\rho$, no active-active pair is at
   $\rho$ and each active vertex has at most one $\rho$-neighbor.
   On the **unit-supported** sites of $F$ alone the graph of
   $\rho$-pairs has maximum degree two. If every site of $F$ is
   supported, then $\mu(\rho)\le n$, so that the diameter and
   another distance are rare.

Here and throughout, cyclic order on $A$ means **polygon** order,
not traversal of its diameter graph. These statements do not yet
give a second rare distance for arbitrary unsupported sites.

## 1. Angles and legs

Every diameter endpoint is a strict hull vertex by the enclosing
diameter disk at its mate. Disjoint diameters cross, since otherwise
the two crossing diagonals would have sum strictly larger than $2D$.
Deleting the two ends of a diameter from the cycle leaves a path of
$2m-1$ vertices, alternating on the two sides of that diameter.
Thus on labeling the polygon $A_0,\ldots,A_{h-1}$, the two mates
of each vertex are at offsets $m,m+1$. Use the local notation
$$
 P=A_{-1},\quad T=A_0,\quad Q=A_1,\qquad
 W=A_{m-1},\quad U=A_m,\quad V=A_{m+1},\quad Z=A_{m+2}.
$$
At $T$ the mates are $U,V$. The two *legs* are $TW,TZ$,
and likewise at all other vertices; there are $h$ distinct legs.
By the [pinned scan](../exposed-targets-pinned-distance-degree-1899/theorem.md)
at diameter scale, only the legs can be active unit contacts.
Indeed all active rays are acute to either mate ray, all active
targets are visible at scale $D$, and moving away from the two
mates on either side, every step after the first nonmate strictly
decreases distance. This also gives existence of three lengths
since $m\ge3$, and all active sides are at most $d$.

There are no unit pairs in $F$. Otherwise the ends of every
diameter belong to the unit lens at such a pair. Each closed
half-lens cut by the pair's line has diameter at most one: in
coordinates with centers $(\pm1/2,0)$, the upper of two points
in the upper half is no farther from the lower point than from
the farther center, by the horizontal range and vertical order.
Reflect in the lower half. Consequently every diameter joins
strictly opposite sides, impossible for an odd cycle. This is
also the cut obstruction of
[1960](../unit-cut-diameter-component-ledger-1960/theorem.md).
In particular $F\subseteq K_1$.

Write $\theta_T=\angle UTV$ and $z_T=UV=2D\sin(\theta_T/2)$.
The angles lie in $(0,\pi/3)$ and
$$
                         \sum_T\theta_T=\pi.
$$
Indeed the two directed diameter vectors starting at each active
vertex are inward supporting normals there, strictly inside the
inward normal cone by strict exposure. At $A_i$ the ray to $A_{i+m}$
precedes the ray to $A_{i+m+1}$ in counterclockwise order when
the polygon is counterclockwise. The turn between them is
$\theta_{A_i}$. The turn from the second to the first at $A_{i+1}$
equals $\theta_{A_{i+m+1}}$ by reversing both rays at their common
end. The consecutive normal cones run once around the circle, so
the total of these two sets of turns is $2\pi$.

Set $b=PT=z_U$ and $z=z_T$. In coordinates $T=(0,0)$,
$U=(D,0)$ we may take
$P=D(1-\cos\theta_U,\sin\theta_U)$,
$V=D(\cos\theta_T,\sin\theta_T)$: $P,V$ are on the same side
of $TU$ by the quadrilateral order. Thus
$$
 p\le D^2-PV^2
   =2 b z\cos((\theta_U+\theta_T)/2).                       \tag{1}
$$
This holds at every diameter by reversing or shifting the labels.
Some diameter has angle sum at most $2\pi/h$. Put $s$ equal to
half its sum. With the product of sines maximized at equal angles,
$$
 \frac{p}{D^2}\le8\sin^2(s/2)\cos s=4(1-\cos s)\cos s.
$$
This last expression increases for $0<s<\pi/3$, hence
$D\le1/(2\cos(\pi/h)-1)<5/4$. For the last strict bound one
can use $\cos(\pi/7)>.9$: it is a root of
$8x^3-4x^2-4x+1$ by the multiple-angle identity, lies above
$\sqrt3/2$, and the polynomial is strictly increasing there
and negative at $.9$.

## 2. The unit junctions and the deficit

For the local apex $T$ place $U,V=(\mp z/2,0)$ and write
$$
 T=(0,H),\quad H=\sqrt{D^2-z^2/4},\quad
 X_T=(0,a),\quad a=\sqrt{1-z^2/4},\quad
 w_T=H-a=\frac p{H+a}.
$$
In particular $\sigma<w_T\le w_*=\sqrt{D^2-1/4}-\sqrt3/2<.28$.

The point $X_T$ is strictly closer than $T$ to every point of
$K_1$, and also to every active site except $T,U,V$. Indeed
any point within distance one of both $U,V$ has height at most $a$,
which suffices. The only additional cases are $P,Q$, since
$UP=VQ=D$. For $P=(x,y)$ we have
$$
 x=(D^2-PV^2)/(2z)\ge p/(2z)>w_T/2,\qquad
 y^2=H^2-zx-x^2<H^2-p/2-w_T^2/4=(H+a)^2/4.
$$
The other case reflects. Thus $X_T$ belongs to $K_1$ with
exactly $U,V$ tight. These two circles meet transversely there.
Each consecutive pair of active centers occurs this way.

For completeness, each circle cuts the common body in one
short closed arc, since each other disk imposes a short arc.
All arcs are positive by the transverse junctions just shown.
The common body has interior, and the arcs occur in polygon
order: at any tight center the negative outward normal strictly
exposes that center among the centers, by expansion of the
squared distances. No point can have three tight centers:
their normals would lie in an open semicircle by interiority,
and an intermediate normal would lose both adjacent arc
directions, contradicting connectedness and positive length.
Thus the only junctions are precisely the $X_T$, and the
arc at $T$ has endpoints $X_U,X_V$.

In the coordinates of (1), this latter arc runs **strictly
between** the mate rays $TU,TV$, from $X_U$ to $X_V$ as the
angle increases. Indeed $X_U$ is in the triangle $UTP$, strictly
on the $P$ side of $TU$, and $X_V$ is in $VTQ$, strictly on the
$Q$ side of $TV$. At $T$ the directions to $Q,U,V,P$ occur in
that order in an open semicircle. As $PX_U=1>PX_V$ and the two
points are unit from $T$, the direction to $X_U$ precedes that
to $X_V$. The arc is short, proving the assertion.

Let $j$ count actual sites $X_T$, $s_1$ the other supported
sites of $F$, $i$ the unsupported sites, and $k$ the number
of subunit legs. Then
$$
 n=h+j+s_1+i,\quad \mu(1)=h-k+2j+s_1,\qquad j\ge k+i+1.       \tag{2}
$$
There is a selected $X_T$ with at least one leg at $T$ unit:
otherwise the $2j$ incidences would be covered by the $2k$
ends of missing legs. Take $TW=1$ by reflection. As $W$ is
active and different from $U,V$, we have $WX_T\le d$.
The ray $TW$ is strictly outside the two mate rays at $T$,
so that its angle to $TX_T$ strictly exceeds $\theta_T/2$.
Writing $w=w_T$ gives
$$
 \delta\le1-WX_T^2<2wH/D-w^2
        =\frac{p-\sigma w^2}{D}
        <\frac{p-\sigma^3}{D}=1-(2-D)^2.                    \tag{3}
$$
In particular $d>2-D$ and $\delta<p/D$.

## 3. Strict contraction of the whole body

It suffices to compare distinct junctions. Indeed for any fixed
point in $K_1$ the distance to an intermediate position of any
arc is strictly below the larger endpoint distance: from the
arc center all those directions are acute to a common diameter
ray, by the unit bounds to its mate and $D>1$. Apply this to
each end of a maximizing segment.

First, for consecutive active sites $T,R$ the strict comparisons
of §2 give $X_TX_R<TX_R<TR\le d$. For a pair neither consecutive
nor at diameter, $T$ sees $R$ and both mates of $R$ within one.
We use a squared-distance interpolation. With the symbols
$H,a,w$ at $T$, any $B$ within distance one of both $U,V$ satisfies
$$
 1-BX_T^2\ge \frac aH(1-BT^2)+f_T,\qquad
 f_T=w\left(a+\frac{1-a^2}{H}\right)
     =\frac{w(1+aw)}H\ge w>\sigma.                           \tag{4}
$$
Indeed its squared distance to the midpoint of $U,V$ is at most
$a^2$; use the convex combination expressing $X_T$ between $T$
and the midpoint. The inequality for $f_T$ is
$1+aw-H=(1-a)(1-w)>0$. Apply (4) first at $R$ with $B=T$ and
then at $T$ with $B=X_R$. This yields
$$
 1-X_TX_R^2 \ge f_T+(a/H)f_R
     > w+(a/H)\sigma=\sigma+w(1-\sigma/H)\ge p/D.
$$
For the last comparison use $w=p/(H+a)$ and
$D(D+1)(H-\sigma)-H(H+1)=(D-H)(H-p)>0$,
since $a\le1$, $H>\sqrt3/2>p$. This proves strictness by (3).

Finally take a diameter $TU$. Set
$\alpha=\theta_T/2$, $\beta=\theta_U/2$, $u=\sin\alpha$,
$v=\sin\beta$. In the coordinates of (1),
$$
 X_T=w_T(\cos\alpha,\sin\alpha),\qquad
 X_U=(D-w_U\cos\beta,w_U\sin\beta).
$$
Expansion using $2Dw_T\cos\alpha=p+w_T^2$ and its analogue gives
$$
 X_TX_U^2=1-p+2w_Tw_U\cos(\alpha+\beta).
$$
In (1), $uv\ge p/(8D^2)$ and $u,v\le1/(2D)$. Thus
$$
 \frac{\sigma(u^2+v^2)}{uv}
 \le \sigma(2/p+1)=2/(D+1)+\sigma<5/4.
$$
On the other hand
$$
 \cos\alpha-\frac{\sigma}{w_T}
   =\frac{\sigma u^2}{\cos\alpha+\sqrt{1-D^2u^2}}
   \le\frac{\sigma u^2}{\sqrt3}
$$
and likewise at $U$. Comparing the products, their difference
$\cos\alpha\cos\beta-\sigma^2/(w_Tw_U)$ is therefore strictly
less than $uv$. This proves
$$
           X_TX_U^2<1-p+2\sigma^2=(2-D)^2<d^2.
$$
All pairs in the common body are strictly shorter than $d$.

## 4. No triple contact at any intermediate radius

Let $Y\in K_r$ with $d\le r\le1$ and suppose that three active
sites $L,T,R$ lie at distance $r$ from $Y$, ordered with $T$
in the middle of the short arc. This ordering exists:
$D/r<5/3<\sqrt3$, so pairwise smaller angular distances are
strictly below $2\pi/3$, forcing a common arc of that width
(if no gap is larger than $\pi$, the three gaps sum to less
than $2\pi$). The chords $LT,TR$ are strictly shorter than
$LR$, hence at most one, so both angle gaps adjacent to $T$
are strictly below $\pi/2$ as $r>3/4$.

We show that for either mate $U$ of $T$, both $UL,UR>r$.
The direction opposite $YU$ is at least as close angularly
to $YT$ as to $YL,YR$, since $UT=D$; $U\ne Y$ because
$D>r$. Thus taking the angular coordinates of $L,T,R$ as
$-s,0,t$, this direction lies in $[-s/2,t/2]$. Its angle
$\psi$ to either outer ray is at most
$(s+t+\max(s,t))/2$. For $D\le\sqrt2 r$ this is below
$\pi/2$. In the remaining case
$$
 \psi<\arcsin(5/6)+\pi/4,\qquad
 \cos\psi>(\sqrt{11}-5)/(6\sqrt2)>(1-\sqrt2)/2>-YU/(2r),
$$
using $YU\ge D-r$ and $\sqrt{11}+1>3\sqrt2$. In either
case the squared distance from $U$ to that contact is
$r^2+YU^2+2r\cdot YU\cos\psi>r^2$.

The sets of active sites at distance $>d$ from $U$ and
$V$ can intersect only in $P,T,Q$, by their mates and
possible unit legs in §1. Thus $L,R$ must be $P,Q$,
and $PV=QU=1$. This is where a shared mate needs a
different check than in a matching.

Write $b=PT$, $c=QT$, and
$$
 \lambda_b=\arcsin(b/(2r)),\quad
 \gamma_b=\arcsin(b/(2D)),\quad
 \lambda_c=\arcsin(c/(2r)),\quad
 \gamma_c=\arcsin(c/(2D)).
$$
Each $\lambda$ is at most $\pi/6$ since $b,c\le d$.
Take $T=(0,0),Y=(0,r)$ with
$P=(-b\cos\lambda_b,b\sin\lambda_b)$ and
$Q=(c\cos\lambda_c,c\sin\lambda_c)$. The two mates have
rays tilted respectively right and left of $TY$ by
$\lambda_b-\gamma_b$ and $\lambda_c-\gamma_c$: indeed
$U$ lies on the same side of $PT$ as $Q$, and $UP=UT=D$;
reflect at the other side. In particular
$$
 \theta_T=\lambda_b+\lambda_c-\gamma_b-\gamma_c.
$$
Use (1) on $TU,TV$ with equality in each. After division by
$4Dz_T$ and subtraction this gives
$$
 0=\sin(\gamma_b-\gamma_c)
       \cos(\theta_T/2+\gamma_b+\gamma_c).
$$
The cosine is positive since its argument is half the sum of all
four angles. Consequently $b=c$. Now
$PQ=2b\cos\lambda_b\le1$ since $P,Q$ are not mates, so
$b^2\le1/3$. Substituting
$z_T=2D\sin(\lambda_b-\gamma_b)$ in (1) gives
$$
 \frac p{D^2-r^2}
 =\frac{2b^2\cos\lambda_b}
 {r\left(\sqrt{D^2-b^2/4}+\sqrt{r^2-b^2/4}\right)}
 \le\frac{2b^2}{r(D+r)}<4/9.
$$
But $D^2-r^2\le p+\delta<2p$. This contradiction proves
the no-triple assertion.

All arcs remain positive. To see this, call a radius surviving
when each circle has a point strictly inside every other disk.
This property is relatively open by radial continuation. If it
failed, take the largest failing radius and a sequence of larger
surviving radii tending down to it. A strict witness at a failing
center has a subsequential limit on its circle in the common body,
which can meet at most one other circle there. A lone other circle
intersects transversely since $2r>D$; one side then supplies a
strict witness. Thus failure is impossible. The arc-order argument
of §2 now applies at every such radius. This gives the assertion
on unsupported pins by §3 and the definition of $K_d$.

## 5. A second rare distance in the supported case

By (2) a selected $X_T$ exists, hence $\rho\le w_*$. Every
active side $b$ is strictly longer: by (1)
$$
 p<2 b z\cos(\theta_T/2)
 \le 2b\sqrt{1-1/(4D^2)}
 < b(\sqrt{D^2-1/4}+\sqrt3/2).
$$
Here $z\sqrt{1-z^2/(4D^2)}$ increases up to one, and
$(2-D)\sqrt{1-1/(4D^2)}$ strictly decreases for $D>1$
in this range (differentiate). Thus $b>w_*$. The scan of
§1 excludes every other active pair at the minimum.

If $B\in F$ has $TB=\rho$, then $BU\le1$ gives
$$
 \cos\angle BTU\ge\frac{p+\rho^2}{2D\rho}
 \ge\frac{p+w_*^2}{2Dw_*}=\sqrt{1-1/(4D^2)}>\sqrt3/2.
$$
Here $w_*<\sqrt p$. Two such neighbors would have
separation strictly below $\rho$, so at most one exists.

Finally let $X\in F$ have a unit support $T_X$, and suppose
it has three supported neighbors at $\rho$. Their angular
span at $X$ is less than $\pi$, since all three are within
one of $T_X$. Use coordinates $0,\beta,\theta$ on this
arc. The minimum distance condition gives
$\beta,\theta-\beta\ge\pi/3$. The ray to $T_X$ has direction
in $[\theta-\pi/2,\pi/2]$. For the middle neighbor $B$
with unit support $T_B$, the ray opposite $XT_B$ has
direction in $[\beta/2,(\theta+\beta)/2]$, since $B$ is
a farthest of the three from $T_B$. These two intervals
are at angular distance **at most** $\pi/3$ for any pair
of choices. Thus $\angle T_X X T_B\ge2\pi/3$, and
$$
 T_XT_B^2\ge1+(1-\rho)^2+(1-\rho)> (5/4)^2,
$$
a contradiction since $\rho<.28$. This proves the degree
bound. If $i=0$ it gives at most $|F|$ minimum pairs in
$F$, and the active incidence bound gives at most $h$ more.
Hence $\mu(\rho)\le n$, as asserted. $\square$
