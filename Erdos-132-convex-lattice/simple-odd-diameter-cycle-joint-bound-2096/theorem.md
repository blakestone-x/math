# A sharp joint bound for the second and third lengths on a simple odd diameter cycle

Let a set of $n$ distinct planar sites have diameter graph consisting
of one simple cycle of odd length $h=2m+1\ge7$ and isolated vertices.
There are **no pendant edges**. Scale the three largest distinct lengths
to $D>1>d$, and let $\mu$ count unordered pairs.

**Theorem.** If $\mu(1)>n$, then
$$
                       2\mu(1)+3\mu(d)\le6n.                 \tag{J}
$$
Equality holds precisely, up to similarity, for the
[aligned polygons of 2089](../top-three-rank-obstruction-2089/theorem.md):
take the classical regular odd two-ring construction of Vesztergombi
and any $0\le t<h$ vertices of the specified aligned inner polygon.
Here $n=2h+t$ and $(\mu(1),\mu(d))=(3h,2h+2t)$.

Thus always $\min(\mu(1),\mu(d))<6n/5$ in this diameter class,
and the constant $6/5$ cannot be reduced, even asymptotically.
This is a joint extremal result, not a rarity theorem: the
extremal examples with $1\le t<h$ have **both** multiplicities
greater than $n$. We also give an explicit defect estimate below.

## 1. Setup

Use the structure and local notation of
[2095](../simple-odd-diameter-cycle-structure-2095/theorem.md).
For clarity the active polygon is $A_0,\ldots,A_{h-1}$, and
$T=A_0$ has consecutive neighbors $P=A_{-1}$ and $Q=A_1$,
mates $U=A_m,V=A_{m+1}$ at $D$, and legs to
$W=A_{m-1},Z=A_{m+2}$. Indices are modulo $h$; shift and
reflect this naming freely. Put $A=\{A_i\}$ and let $F$ be the
isolates. Each lies in $K_1=\bigcap_{T\in A}\overline B(T,1)$.
The following are the exact inputs from 2095:

* $D<5/4,\ d>2-D>3/4$; in particular $D^2<1+d^2$.
  The diameter of $K_1$ is strictly less than $d$.
* On the unit circle at $T$, the arc $C_T$ in $K_1$ runs
  strictly between the mate rays $TU,TV$, from $X_U$ to $X_V$
  in their order. Here $X_R$ is the junction with the two mates
  of $R$ tight. It is strictly closer than $R$ to any active
  vertex other than $R$ and those mates.
* Each $B\in F$ is an actual junction (one of the $j$ selected
  $X_R$), a single in the relative interior of exactly one $C_T$
  ($s$ singles), or unsupported, with no unit contacts ($i$ sites).
  Every unsupported site has at most two $d$-neighbors. If two,
  they are consecutive active vertices, and the site is the unique
  junction at their two circles in $K_d$. No other pair type
  inside $F$ contributes to either $\mu(1)$ or $\mu(d)$.
* Let $k$ count the subunit legs, among $h$ undirected legs.
  Then
  $$
           n=h+j+s+i,\qquad \mu(1)=h-k+2j+s.                \tag{1}
  $$

We now count the $d$-pairs, paying for a two-step active chord
from two different directions.

## 2. A directed slot at each end of each arc

Give each $T$ the two slots $T\to P,T\to Q$. Charge a pair at
distance $d$ from a point $B\in C_T\cap F$ to $P$ to the slot
$T\to P$, with cost one, and similarly for $Q$.

**Exhaustion of mixed contacts.** This assigns every $d$-pair
between a unit-supported $B\in F$ and an active vertex exactly
once. Indeed each active site is visible at scale one: take the
junction having it as one of the tight centers; its distance to
every site of $F$ is less than $d$ by the diameter of $K_1$.
Use the [pinned scan](../exposed-targets-pinned-distance-degree-1899/theorem.md)
from $B$ at $BT=1$. A $d$-neighbor is in the acute sector by
$D^2<1+d^2$. The rays $BP,BQ$ are also acute to $BT$ since
$TP,TQ\le d$, and on opposite sides of $BT$ by the strict mate
wedge.

On the $P$ side, $BP$ is the first active ray after $BT$.
Indeed a point on a strictly intervening ray in the closed
half-plane of $B$ bounded by $TP$ would be in the triangle
$BTP$, impossible for another active site, which is strictly
exposed. All other active sites lie in this half-plane, since
$TP$ is a polygon side and $TB$ is in the mate wedge. Ties
on $BT$ or $BP$ in the forward direction cannot add another
active site: closer would contradict strict exposure of that
site, farther would contradict exposure of $T$ or $P$.

If $BP<1$, a later active site in the acute sector is strictly
closer than $BP\le d$ by the scan. If $BP=1$, use instead
the support $P$ and continue on the side of $BP$ away from
$BT$: any later $d$-ray under consideration is also acute
to $BP$, and the first active site on that side is the other
polygon neighbor of $P$ by the same argument. Its distance
is subunit since there is no third tight center. Again no
later ray can give $d$. Reflect for $Q$. In particular at
a junction the only possible targets are the two **outside**
neighbors of its two consecutive active supports; these
are distinct, each adjacent to only one support. This proves
the claimed assignment.

For $T\to P$ there is at most one such pair. Indeed at $T$
the directions to $Q,U,V,P$ occur in this order in an open
semicircle, and $BP$ strictly decreases along $C_T$ from
$X_U$ to $X_V$. If the arc has no single, a pair must come
from $X_V$ (as $PX_U=1$). Then $d=PX_V<PV$, forcing
the leg $PV$ to be unit.

**Active pairs.** Besides subunit legs at $d$, the only possible
active $d$-pairs are chords at cyclic offset $m-2$. This follows
from the strict scan away from the mates on each side, as in
2095 §1. For such a chord, both preceding legs, one seen at
each end, must be unit. In local labels the chord is $PZ$,
requiring $PV=TZ=1$. Charge half to $T\to P$ and half to
$V\to Z$. Each slot sees only this one candidate chord: the
rule uses all cyclic shifts of the displayed naming, giving
$h$ different chords and the $2h$ slots exactly once. It works
also for $m=3$, when these chords are polygon sides.

If $PZ=d$, its half-charge cannot coexist with a mixed
charge at $T\to P$. Since $TZ=1$ and the ray $TZ$ lies
strictly between $TV$ and $TP$, every $B\in C_T$ satisfies
$BP>PZ$ by the angular comparison at $T$. The other end is
the reflected situation. Every slot therefore has load at
most one.

## 3. Summing with a quantitative defect

For the slot $T\to P$ set
$$
 u=\mathbf 1_{\{PV=1\}},\qquad x=\mathbf 1_{\{X_V\in F\}},
 \qquad b=\frac23+\frac{x}{3}-\frac{1-u}{6}.
$$
Define $u,x,b$ at $T\to Q$ by reflection. Over the $2h$
slots each leg and each possible junction is tested twice.
Thus $\sum b=(4h+2j-k)/3$.

On an arc without any single the loads have the following
upper bounds, by §2:
$$
\begin{array}{c|cccc}
 (u,x)&(0,0)&(0,1)&(1,0)&(1,1)\\ \hline
 \text{load}&0&0&1/2&1\\
 b&1/2&5/6&2/3&1
\end{array}
$$
So the excess of $b$ over load is at least
$((1-u)+(1-x))/15$. For an arc with $s_T\ge1$ singles,
add $4s_T/3$ to its two baselines together. Their sum before
adding is at least one; the total load is at most two.
The excess is at least
$$
 \frac{4s_T}3-1\ \ge\ \frac{4+s_T}{15}
 \ \ge\ \frac{s_T+\sum_{\text{two slots}}(2-u-x)}{15}.
$$
Writing $k_d$ for the number of legs at $d$ and $e_I$ for
the number of pairs at $d$ touching the unsupported sites, this
gives
$$
 \mu(d)\le k_d+e_I+\frac{4h+2j-k+4s}3
               -\frac{2k+2(h-j)+s}{15}.
$$
Consequently (1) gives the stronger form of (J):
$$
 6n-2\mu(1)-3\mu(d)
 \ \ge\ 3(k-k_d)+3(2i-e_I)+\frac{2k+2(h-j)+s}{5}.          \tag{2}
$$
Each term is nonnegative.

## 4. Equality

Equality in (J) forces $k=s=0,\ j=h,\ e_I=2i$, and
every slot must be filled to load one, hence by a mixed
contact. In particular every active leg is unit.

To see the resulting rigidity, let $\theta_T$ be the angle
between the two mate rays at $T$. From 2095 §1 we have
$0<\theta_T<\pi/3$, $\sum_T\theta_T=\pi$, and with all
legs unit,
$$
 \frac{D^2-1}{8D^2}=
 \sin(\theta_T/2)\sin(\theta_U/2)
       \cos((\theta_T+\theta_U)/2).
$$
The same relation holds with $U$ replaced by $V$. At fixed
$\theta_T$ the right side strictly increases in the other angle:
the derivative of the last two factors is
$\tfrac12\cos(\theta_U+\theta_T/2)>0$. Therefore
$\theta_U=\theta_V$ for every consecutive pair $U,V$.
All angles are $\pi/h$.

In the normal order of 2095 §1 the directed vectors
$A_{j+m}-A_j$ now rotate by $2\pi/h$ at each step in
polygon order. If $R$ is this rotation, the vector
$A_{j+1}-RA_j$ is invariant under $j\mapsto j+m$,
so is constant as $\gcd(h,m)=1$. Hence $A$ is a regular
$h$-gon.

Rescale its circumradius to one. All $h$ selected $X_T$
are aligned with their active vertices, each at the positive
radius $r$ in [2089](../top-three-rank-obstruction-2089/theorem.md):
the two mates are its farthest active sites, at the outer
offset-$m-1$ chord length $L$. Indeed at the two possible
circle intersections the positive radial solution lies in
$K_1$ (in the old units) by the offset comparisons in 2089
and is its unique junction for this pair. The mixed contact
of each slot now has rescaled length $B$ of 2089: for instance
$P$ and the direction of $X_V$ have cyclic offset $m-1$.
Thus $d$ rescales to $B$.

Every unsupported site has two active neighbors at $d$.
These neighbors are consecutive and specify a unique
junction of $K_d$ by 2095. By the very same offset
comparisons this is the aligned inner site of 2089 with radius
$q$: it is at rescaled distance $B$ from the consecutive
mates, and closer to all other active sites. Hence the
unsupported sites are precisely some subset of this inner
polygon; (1) forces $t=i<h$. Conversely 2089, including its
two-layer calculation at $t=0$, gives exactly the stated
multiplicities and hence equality in (J).

For the final assertion, if $\mu(1)\le n$ there is nothing
to show. Otherwise the weighted mean in (J) bounds the
smaller multiplicity by $6n/5$, and a tie at that value
would force equality in (J) with $3h=2h+2t$, impossible
for odd $h$. Taking $t=(h-1)/2$ as $h$ increases shows the
constant is sharp. $\square$

The [diagnostic](verify.py) checks the local charge inequalities,
the cyclic slot indices including $h=7$, and the equality-family
arithmetic on finite ranges. The proof is analytic. For the
underlying two-layer construction see K. Vesztergombi,
[*On large distances in planar sets*](https://doi.org/10.1016/0012-365X%2887%2990027-6),
Discrete Mathematics 67 (1987), 191–198, pp. 197–198.
