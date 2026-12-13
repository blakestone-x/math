# Common-turn diameter paths: no seam occupancy required

Let $N$ distinct planar points have largest and second-largest
distinct distances $D>1$ and one. Let the entire diameter graph,
apart from its isolates, be a path $P_0,\ldots,P_{L-1}$ in graph
order with $L\ge6$. Assume:

* every two-step path chord has the same length $z<1$, and at
  least one three-step chord has length one;
* no pair of diameter isolates has length one;
* with $\theta=2\arcsin(z/(2D))$ and $Q=\pi/\theta$,
  $D<28/25$ and $Q>L+7/2$.

**Theorem.** Two different positive distances each occur on at
most $N$ unordered pairs. There is **no** restriction on which
unit junctions are occupied, on the minimum distance, or on the
population relative to the path length.

As in [2347](https://github.com/blakestone-x/math/blob/3b490196b131baea917787ae852711db0ec807ad/Erdos-132-convex-lattice/common-turn-diameter-path-all-seams-no-cuts-all-orders-2347/theorem.md), the scale and angle inequalities are
hypotheses. This extends that full-seam theorem, not to
arbitrary paths or unit cuts. The new issue is that a missing
junction can expose a previously shielded unit arc and remove
several lower lengths at the same time. We compare these costs
with the loss in the possible population, always using the
third distance of the original set.

## 1. Model, endpoints and unit budget

Write $\mu$ for multiplicities, $d$ for the third-largest
distance (it exists since $z<1$), and $A$ for the path sites.
The diameter is rare, with $\mu(D)=L-1$. We may take
$\mu(1)>N$ and seek a second rare distance.

By [2333](https://github.com/blakestone-x/math/blob/30f22a5fd706a619ae85b01a107706c01e355b64/Erdos-132-convex-lattice/common-turn-diameter-chain-distance-amplification-2333/theorem.md) §§1, 2 and 4, write $\phi=\theta/2$,
$\rho=D/(2\cos\phi)$, $R=\rho^2=D^3/(3D+1)$, with the
origin at the circumcenter and phases $j(\pi-\theta)$.
Then
$$
 z^2=D(D-1),\qquad \cos\theta=(1+1/D)/2,\qquad
 1/4<R<1/2.
$$
For $1\le j\le L-2$ define the **potential** unit junction
$$
 X_j=\gamma P_j,\qquad
 t=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4},\qquad
 \gamma=1-t/\rho,\qquad B=\sqrt{t^2+\gamma}.
$$
The **full model** consists only of $A$ and all these $X_j$,
not the other original sites. Its chord lengths at index
separation $j$ are $s_j$ (active-active), $M_j$ (mixed) and
$C_j$ (junction-junction), with
$$
 M_j^2=t^2+\gamma s_j^2,\quad C_j=\gamma s_j,\quad
 M_0=t,\quad M_1=1,\quad M_3=B,\quad C_1=E=\gamma D .
$$
The comparisons in 2333 are formulas for this model:
$s_1=D$, $s_3=1$, the other positive active chords are
strictly below $E$, and $E<B<1$. The mixed lengths below
one are at most $B$, with equality exactly at separation
three; the junction-junction lengths are at most $E$.
In particular $\gamma D^2=1-t^2$ and $B^2=D^{-2}+t^2(1-D^{-2})$.
These statements do not put any missing site into the
original set.

Let $K_v$ be the intersection of radius-$v$ closed disks about
$A$. For $v>\rho$ the farthest active centers of a nonzero
point are those nearest its antipodal direction in angle.
Hence $K_v$ has a positive arc at each center, with just
one junction per intervening angular gap. There are never
three tight centers, and each arc is shorter than a semicircle
by the constraint of any other center. The $L-2$ gaps of
width $2\theta$ between $P_{j-1},P_{j+1}$ are called seams;
their junctions for $K_1$ are precisely the $X_j$. The two
exceptional gaps join pairs among the four terminal centers
$P_0,P_1,P_{L-2},P_{L-1}$. In units of $\theta$, their
widths are
$$
 \begin{cases}
 Q-L+1,\ Q-L+3 & (L\ \mathrm{even}),\\
 Q-L+2,\ Q-L+2 & (L\ \mathrm{odd}).
 \end{cases}
$$
These follow by listing the even and odd phases: with these representatives,
the even run extends from $-2\lfloor(L-1)/2\rfloor\theta$
to zero and the odd run from $\pi-(2\lfloor L/2\rfloor-1)\theta$
to $\pi-\theta$. All half-widths
$b$ of exceptional gaps satisfy
$9\theta/4<b\le\pi/2-3\theta/2$.

In fact **at most one exceptional junction of $K_1$ is
occupied**. Its radius at half-width $b$ is
$$
 r(b)=\sqrt{1-R\sin^2 b}-\rho\cos b,
$$
strictly increasing for $0<b<\pi/2$. When $L$ is even the
two junction directions are opposite (their antipodes are the
midpoints of the two angular gaps). The larger half-width
is greater than $13\theta/4$, and $r(3\theta)=\rho$ since
$2\rho\cos(3\theta/2)=s_3=1$. The other radius is greater
than $r(0)=1-\rho$, so their distance exceeds one. When $L$
is odd the directions differ by $\pi-\theta$ and the two
radii are equal. Here $b>11\theta/4$ and
$$
 r(b)>\rho/D\quad\Longleftrightarrow\quad
 \frac{\sin^2(b/2)}{\sin^2\phi}>D+3+D^{-1}.
$$
Indeed substitute radius $\rho/D$ in
$r^2+2\rho r\cos b+R=1$, using $\sin^2\phi=(D-1)/(4D)$.
The left side of the ratio comparison is greater than
$(11\sqrt3/8)^2$: use $\phi<\pi/19$,
$11\phi/4<\pi/6$ and $\sin x>x\cos x$ there.
This exceeds $28/25+3+1$, so the distance $2r(b)\cos\phi$
again exceeds one.

Let $T\subseteq\{1,\ldots,L-2\}$ consist of the occupied seam
indices, $a=|T|$, $r=L-2-a$, and let $h\le1$ count actual
exceptional unit doubles. Let $s$ be the number of isolates
with exactly one active unit support (singles), and $i$ those
with none (pins). All isolates lie in $K_1$. No cuts and
unit richness give the original-site counts
$$
 N=L+a+h+s+i,\quad \mu(1)=L-3+2(a+h)+s,\quad i\le a+h-4.       \tag{1}
$$
Thus $a\ge3$. Each occupied seam index has an active index
three steps away in at least one direction, even for $L=6$.
It follows that $d\ge B>1/D>\rho$ in the **original** set.

For later use put
$$
 \begin{aligned}
 p&=|T\cap\{1,2,L-3,L-2\}|,\\
 r_0&=2-|T\cap\{1,L-2\}|,\qquad
 \Delta=4-p+r_0\le\min(6,r+2,2r).
 \end{aligned}                                               \tag{2}
$$
The number of original mixed pairs $P_jX_\ell$ at $B$ is
$2a-p$: the four indicated indices each lose one direction
of a separation-three shift, and no other index loses one.

## 2. Which isolates can meet at the third distance?

We give the relevant local geometry explicitly to separate the
virtual and actual uses of 2347 §§2–5. The origin lies strictly
inside the first active triangle, whose central gaps are
$\pi-\theta,\pi-\theta,2\theta$. Averaging the disk inequalities
with weights averaging these centers to zero gives
$|Z|^2\le1-R<d^2$ for every isolate $Z$; the strict comparison
uses $R>1/4$ and $d>25/28$.

For the seam junction $Y_j=\eta P_j$ of $K_d$, one has
$0<\eta<1$ and $d^2=f(\eta)$ where
$f(x)=xD^2+(1-x)^2R$ is increasing on $[0,1]$.
In particular $x_0=(1-2R)/(D^2-2R)$ is in $(0,1)$ and
$$
 D^{-2}-f(x_0)=(D-1)^2(1+D-D^2)/D^2>0,\qquad \eta>x_0 .
$$
For $0<c<1$ squared interpolation gives
$$
 |cP_j-Z|^2
 \le c+(1-c)(1-R)-c(1-c)R=1-(1-c^2)R.                        \tag{3}
$$
For $c=\eta$ this is strictly below $d^2$, since the difference
$d^2-1+(1-\eta^2)R=2R-1+\eta(D^2-2R)$ is positive. Thus
**every** $Y_j$, actual or virtual, is strictly within $d$
of every isolate.

We will also use short-arc clipping. If both ends of a short
radius-$v$ arc lie in a radius-$d$ disk, $v\ge d$, all points
strictly between them lie in its open disk, provided the centers
differ. Indeed the disk imposes a strictly positive dot-product
threshold on the radius-$v$ circle, giving an arc shorter
than a semicircle. Throughout, the no-cut hypothesis puts
every pair of actual isolates within $d$ of each other.

For $2\le j\le L-3$ **even the virtual $X_j$ is strictly
within $d$ of every isolate**. If $P_jZ<1$, then $P_jZ\le d$;
interpolate between $P_j$ and the origin. If $P_jZ=1$,
the unit arc at $P_j$ is bounded by $X_{j-1},X_{j+1}$.
Both ends have distance $E<B$ to $X_j$, so clipping with
the disk about $X_j$ gives the assertion. The argument uses
no occupancy of the three junctions.

The only unit arc ends not known to be within $d$ of every
isolate are therefore the $2-h$ unoccupied exceptional
junctions and the $r_0$ unoccupied outer seam junctions.
Each exposes at most one single on each of its two incident
arcs: only the nearest actual single to that end can need
it as a missing bracket. Indeed any other single has a
bracketing point from that direction, either an actual
single or an end known to be within $d$. If both ends are
missing, only the two extreme singles survive, and a lone
single need only be counted once. Hence at most
$$
              4-2h+2r_0+h+(2-r_0)=6-h+r_0                     \tag{4}
$$
nonpins among the isolates can participate in an isolate pair
at $d$, including exceptional doubles and actual outer $X_j$.

Let $k$ count actual pins at seams of $K_d$. All pins lie
in $K_d$ and at most two other pins are double contacts
there, at exceptional gaps. Thus active-pin pairs at $d$
number at most $i+k+2$. Of the pins at most $i-k$ can
participate in isolate pairs at $d$, by (3). Such pairs
are diameters of the participating isolates and number
at most the number of participants, by the planar diameter
bound of 2333 §6 (collinear sets have at most one such
pair). Consequently, with $F$ the combined count of
active-pin and isolate-isolate pairs at $d$,
$$
                         F\le 2i+8-h+r_0.                     \tag{5}
$$

For another bound, let $y$ count the exceptional double
pins of $K_d$ and $i_0$ pins having no active contact at
$d$. Active-pin pairs number $i-i_0+k+y$. By (3) both
ends of any nonterminal arc of $K_d$ are strictly within
$d$ of all isolates. Short-arc clipping now applies with
equal radii but distinct centers. Thus the only pins with
one active contact at $d$ that can participate in isolate
pairs at $d$ are extreme pins toward unoccupied exceptional
ends, at most $4-2y$. Including the exceptional double
pins, $i_0$ and (4), we obtain
$$
 F\le i-i_0+k+y+(4-2y)+y+i_0+6-h+r_0
       =i+k+10-h+r_0.                                        \tag{6}
$$

## 3. Terminal arcs and the strict branch

For a single at a terminal support, let $\beta$ be its
antipodal angular offset from this center toward the exceptional
gap. Then $-\theta<\beta<b$ and its radius is $r(\beta)$
as above. The squared distance to the neighboring center
across the seam is
$$
              1-4\rho r(\beta)\sin\theta\sin(\theta+\beta).    \tag{7}
$$
At $\beta=\theta$ it equals $B^2$ (radius $\gamma\rho$,
offset $3\theta$ from the neighbor). For larger $\beta$
it is strictly smaller since $\theta+b<\pi/2$.

Only the two neighbors of the support can give active
contacts at $d$: among the active distances other than the
unique unit support all are at most $d$, and the closest
remaining antipodal directions are among the two neighbors.
Their offsets are $2\theta+\beta$ and $2b-\beta$, both
below $\pi$. A tie at a terminal support needs
$\beta=b-\theta>\theta$, impossible at $d$ by (7).
The same comparison at $\beta=b$ from each end of the
exceptional gap excludes every active $d$-contact of an
exceptional unit double. At a nonterminal support both gaps
are $2\theta$, so two active contacts at $d$ force offset
zero, possible for only one single per such center.

Suppose $d>B$. Active-active and active-$X_j$ pairs then
contribute nothing at $d$. If no single has two active
contacts there, (1) and (5) give
$$
 \mu(d)-N\le 2i+8-h+r_0+s-N
        \le 4-h+r_0-L\le0 .
$$
Otherwise some nonterminal single at offset zero has radius
$1-\rho$, and
$$
            d^2=1-4\rho(1-\rho)\sin^2\theta
                    >1-(1-\gamma^2)R.                        \tag{8}
$$
For the strict comparison use
$4\sin^2\theta=(D-1)(3D+1)/D^2$ and
$1-\gamma=(D^2-1+t^2)/D^2$. It suffices that
$(D+1)(1+\gamma)>(1/\rho-1)(3D+1)$. Indeed $t<2(D-1)/\sqrt3$
by 2333 §1, so $\gamma>1-7(D-1)/(3D)$ using $\rho\ge D/2$.
The difference after these lower and upper estimates, multiplied
by $D$, is $(D-1)(8D-1)/3>0$.

Thus (3) at $c=\gamma$ clears **every** $X_j$ strictly,
including both outer ones. Only $4-2h$ singles and $h$
exceptional doubles remain in (4), so (5) improves to
$F\le2i+6-h$. At most $L-4$ singles can have two active
contacts at $d$. This time
$$
 \mu(d)-N\le2i+6-h+s+L-4-N\le-2-h .
$$
This proves rarity at $d$ whenever $d>B$ and one is rich.

## 4. Population at equality

Now take $d=B$ and $\mu(d)>N$. There are no singles on
nonterminal unit arcs: for offset of absolute value
$0\le\beta<\theta$ the nearer neighbor gives squared distance
$1-4\rho r(\beta)\sin\theta\sin(\theta-\beta)$, strictly
between $B^2$ and one by (7) and $r(\beta)\le r(\theta)$.
On a terminal arc, (7) similarly forces $\beta\ge\theta$,
and equals $B^2$ only at $\theta$. The squared distance
across the exceptional gap is
$$
                 1-4\rho r(\beta)\sin b\sin(b-\beta).
$$
It increases strictly on $[\theta,b)$ since
$r'(\beta)/r(\beta)=\rho\sin\beta/\sqrt{1-R\sin^2\beta}
<\tan\beta<\cot(b-\beta)$. Thus at most eight active-single
pairs in total can have length $d$, regardless of $s$.

The active-active and active-exceptional-double counts at
$d$ are zero. With (2) and (5) we have
$$
 \begin{aligned}
 N+1&\le 2a-p+8+2i+8-h+r_0,\\
 N&\le 4L-5+h-4r+\Delta\le4L-2-3r,
 \end{aligned}                                               \tag{9}
$$
using (1), $\Delta\le r+2$ and $h\le1$. Using (6) instead,
$$
 L+a+h+s+i+1\le 2a-p+8+i+k+10-h+r_0,\qquad
                  s\le k+11-2h-r+\Delta .                    \tag{10}
$$
Neither inequality replaces the original population by
the size of a compressed set.

## 5. How many labels can the missing seams cost?

Let $b_0$ be the number of distinct positive lengths below
one in the full model from §1. The original set has at least
$$
                b_0-\delta,\qquad \delta=r+\lfloor r/2\rfloor  \tag{11}
$$
such lengths. Here is a slot-by-slot proof using only $A$ and
the occupied $X_j$.

* Every active slot $s_j$, $2\le j\le L-1$, $j\ne3$,
  survives via $P_0,P_j$. The slot $M_0=t$ survives via
  $X_\ell,P_\ell$ for any $\ell\in T$.
* The other mixed slots are $M_j$ for $2\le j\le L-2$.
  Put $u=\min T-1$, $v=L-2-\max T$. Then $u+v\le r$.
  Choose $\ell=\min T$ if $u\le v$, otherwise $\ell=\max T$.
  The path extends from this occupied index, toward the
  farther endpoint, at least $L-2-\min(u,v)$ steps. Pair
  $X_\ell$ with the active site $j$ steps in that direction
  for every $j$ from 2 through this bound, inclusive.
  Thus at most $\lfloor r/2\rfloor$ mixed slots are lost.
* The junction slots $C_j$ run from 1 through $L-3$,
  **including $C_1$**. Pair $X_{\min T}$ with each other
  occupied junction. The $a-1$ positive differences are
  distinct indices, so at most $L-3-(a-1)=r$ slots are
  lost.

This exhausts the full list, since $s_1=D$ and $M_1=s_3=1$.
The argument counts retained **indices** before any numerical
identifications. For each distinct numerical value lost,
choose one full slot that formerly supplied it. That slot
must be lost and cannot be chosen for another value.
This injection proves (11) even for overlapping bands and
odd resonances.

By 2333 §6 a lower bound $b$ on the number of distinct lows
suffices if $N\le2b+4$: indeed failure of a second rare
distance requires at least $(b+1)(N+1)+(L-1)$ unordered
pairs, more than $\binom N2$ in this range. Thus whenever
$b_0\ge2L-3$, (9) and $2\delta\le3r$ give the result.

For $L=6,7,8,9,10$, the full-model bounds in 2347 §6 are
respectively $10,11,13,16,17$, all at least $2L-3$.
They concern only the path and its full radial copies.
For $L\ge11$ and $Q$ not an odd integer, 2333 §5 gives
$b_0\ge3L-14\ge2L-3$. For odd integral $Q$, put
$J=(Q-1)/2$. By the same section
$$
               b_0=\sum_{j=1}^3 \min(L-j,J)-2.
$$
This again suffices for $J\ge L-3$.

## 6. Odd resonance and an actual inner double

It remains that $L\ge11$, $Q$ is odd integral and $J<L-3$,
so $2b_0+4=3(Q-1)$. Write $g=Q-L\ge4$. If (11) does not
already suffice, then $N>3(Q-1)-2\delta$. By (1)
$$
 s\ge 3g+6+2r-2\delta-2h.
$$
Together with (10) this forces
$$
 k\ge 3g-5+3r-2\delta-\Delta
   =3g-5+(r\bmod 2)-\Delta\ge1,                              \tag{12}
$$
using $\Delta\le6$. This deduction counts **actual** pin
doubles, without assuming any extra labels from them.

Choose such a $Y_\ell=\eta P_\ell$, $1\le\ell\le L-2$.
For every $4\le j\le\lfloor L/2\rfloor$ the farther path end
from $\ell$ supplies an active site $j$ steps away, including
if $\ell$ is an outer seam index. Write $u=(1-\eta)\rho$.
By 2347 §7, using only $d=B$, this $Y_\ell$ and the active
chords, each corresponding actual distance $T_j$ satisfies
$$
                 C_j<T_j=\sqrt{u^2+\eta s_j^2}<M_j.           \tag{13}
$$
For clarity, the radial formula gives
$u=\sqrt{D^2-z^2/4}-\sqrt{d^2-z^2/4}$ and
$t<u<4(D-1)/\sqrt3$. The difference $T_j^2-C_j^2$ is affine
in $s_j^2$ and positive at both $0,D^2$ (at the latter
it is $B^2-E^2$). Also
$T_j^2-M_j^2=(u-t)(u+t-s_j^2/\rho)<0$ because in this
range $s_j\ge s_4$ and
$s_4^2/\rho=8(D-1)\cos^2\theta\cos\phi>2\sqrt3(D-1)>u+t$.

For odd integral $Q$, bands $[C_j,s_j]$ are disjoint unless
their sine angles agree, in which case all three formal
entries coincide slotwise (2333 §§4–5). The indices in
(13) are pairwise below $Q/2$ and none is in the band of
index three. The exceptional values $t,C_1$ are outside
these bands. Thus (13) gives $\lfloor L/2\rfloor-3$ new
low values even compared to the **full** model, hence
additional to the retained ones in (11). The sufficient
population threshold is now at least
$$
 3(Q-1)-2\delta+2\lfloor L/2\rfloor-6
   \ge4L+3g-10-3r>4L-2-3r .
$$
This covers (9). Since both one and $d$ were rich in this
branch, the second rare length is strictly below $d$.
This completes the proof. $\square$

The proof is analytic. The [optional diagnostic](verify.py)
checks the scalar comparisons, endpoint costs, actual slot
survival for finite masks, and the arithmetic of (9)–(13).
Run `python3 -IB verify.py | cmp - replay.txt` with assertions to
compare the [replay](replay.txt).
