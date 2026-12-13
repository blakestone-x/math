# Two rare distances for a common-turn diameter path with every seam witnessed

**Setting.** Let the entire active graph (all diameter pairs) of
$N$ distinct planar sites be the path $P_0,\ldots,P_{L-1}$ in
path order, $L\ge6$. All other sites are diameter isolates.
Write the three largest distinct distances $D>1>d$ in this scaling and let
$\mu$ count unordered pairs. No two isolates are at distance
one. Each two-step chord has the same length $z<1$ and at least
one three-step chord has length one. At **every** interior
index $j$ there is an actual witness $X_j$ at unit distance
from both $P_{j-1}$ and $P_{j+1}$. Put
$$
 \theta=2\arcsin(z/(2D)),\quad\phi=\theta/2,\quad Q=\pi/\theta,
 \qquad D<28/25,\quad Q>L+7/2 .
$$
No upper bound on $N$ in terms of $L$ is assumed. The
last two inequalities are **assumptions**, not deductions
from the existence of a path. Use the notation
$$
 \rho=D/(2\cos\phi),\quad R=\rho^2,\quad
 t=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4},\quad
 \gamma=1-t/\rho,\quad B=\sqrt{t^2+\gamma}.
$$

Here $B$ denotes the length called $M_3$ in [2333](https://github.com/blakestone-x/math/blob/30f22a5fd706a619ae85b01a107706c01e355b64/Erdos-132-convex-lattice/common-turn-diameter-chain-distance-amplification-2333/theorem.md),
not that note's count of low distances.

**Theorem.** Two distinct distances each occur on at most $N$
unordered pairs. We separate the following two statements.

**I. Third-distance obstruction.** We necessarily have $d\ge B$.
If $\mu(1)>N$ and $d>B$, then $\mu(d)\le N-h$, where $h$
counts the unit doubles on the two exceptional gaps defined
below. In particular this branch has two rare lengths, without
an order bound or a minimum-distance assumption.

**II. The equality case.** At $d=B$, if both one and $d$ occur
more than $N$ times, some value *strictly below* $d$ occurs
at most $N$ times. No particular fourth-rank claim is made.

These imply the theorem since $D$ has multiplicity $L-1$.
This is not a statement for arbitrary paths, missing witnesses
or unit cuts. The idea in II is to use a further forced radial
point, rather than to require rarity of one of the first three
distances.

## 1. Geometry and original counts

Use the common-turn chain calculations of 2333 §§1–4. In brief the direction
turns by the same signed $\pi-\theta$ at each vertex, by
crossing of the first and third diameters in each four-term
run. With the circumcenter as origin the active sites have
radius $\rho$ and phases $j(\pi-\theta)$. Thus
$$
 z^2=D(D-1),\qquad \cos\theta=(1+1/D)/2,\qquad
 R=D^3/(3D+1)<1/2.
$$
The witnesses are $X_j=\gamma P_j$, $3/4<\gamma<1$;
$\gamma D^2=1-t^2$. In particular $B^2=1/D^2+t^2(1-1/D^2)>1/D^2$.
The distance $X_1P_4=B$ is realized. Among active pairs only
successive path sites are at $D$ and three-step chords at
one; the remaining nontrivial chords are below
$E=\gamma D<B$. Mixed active-witness distances below one
are at most $B$, with equality precisely at index separation three;
witness-witness distances are at most $E$. The symbols $s_j,M_j,C_j$ below denote the
$j$-step active, mixed and witness-witness distances, respectively,
so $M_j^2=t^2+\gamma s_j^2$ and $C_j=\gamma s_j$.
These strict comparisons use the angle range above. In
particular no witnesses are active. The origin lies strictly
inside the triangle of the first three actives, since the
central gaps are $\pi-\theta,\pi-\theta,2\theta$.

In circular order each parity of indices gives a run of
seams of width $2\theta$, one for each $P_{j-1},P_{j+1}$.
The two remaining (exceptional) gaps connect the four terminal
centers of indices $0,1,L-2,L-1$. Call the other $L-4$ centers
**interior supports**, distinguishing them from the $L-2$
interior *indices* of the path. The exceptional gap widths are
$\pi-(L-1)\theta,\ \pi-(L-3)\theta$ for even $L$ and both
$\pi-(L-2)\theta$ for odd $L$, by the phases. Their half-widths
$b$ satisfy $9\theta/4<b\le\pi/2-3\theta/2$.

For $v=1$ or $d$, let $K_v$ be the intersection of radius-$v$
disks centered at the active sites. Since $v>\rho$, each ray
from the origin has a unique endpoint there. A nonzero point
has its farthest active centers precisely at the nearest angular
directions to its antipodal direction. Thus each active center
has a single positive supporting arc. Its bounding junctions
correspond to the two neighboring gap midpoints. All contacts
are single or double and each gap has a unique double point.
The arcs are short, since one other equal-radius disk clips
each circle to angular width below $\pi$. No site at the origin
is at one or $d$ from an active site. The seam doubles of
$K_1$ are exactly the actual $X_j$.

Write $s$ for the total number of singles (isolates with
one active unit support), $h\in\{0,1,2\}$ for the number of
occupied exceptional junctions of $K_1$, and $i$ for the
number of isolates without a unit support, called pins.
Thus
$$
 N=2L-2+s+h+i,\quad \mu(1)=L-3+2(L-2+h)+s,\quad
                i\le L-6+h                                 \tag{1}
$$
where the last inequality uses unit richness. All counts
refer to the original set.

## 2. A strict barrier for the inner seam junctions

For every isolate $T$, $|T|^2\le1-R$: average the squared
unit-disk inequalities with any convex coefficients averaging
the active centers to zero. The seam junction of $K_d$
opposite $P_{j-1},P_{j+1}$ is $Y_j=\eta P_j$, with $0<\eta<1$
and
$$
 d^2=f(\eta),\qquad f(x)=xD^2+(1-x)^2R .
$$
The upper bound follows since $f(1)=D^2>d^2$ and $f$ increases
for $x\ge0$ as $D^2>2R$. In particular for
$x_0=(1-2R)/(D^2-2R)\in(0,1)$ one has
$1-x_0=(D-1)(3D+1)/D^2$ and substitution gives
$$
  D^{-2}-f(x_0)=\frac{(D-1)^2(1+D-D^2)}{D^2}>0 .
$$
Hence $\eta>x_0$. For **every** isolate $T$, even if a unit
support of $P_j$, squared interpolation gives
$$
 |Y_j-T|^2
 =\eta |P_j-T|^2+(1-\eta)|T|^2-\eta(1-\eta)R
 \le 1-(1-\eta^2)R<d^2 .
$$
The last strict difference is
$d^2-1+(1-\eta^2)R=2R-1+\eta(D^2-2R)>0$.
Thus a pin with two active $d$-partners on a seam has
**no** isolate $d$-partner. This argument works also at $d=B$.

## 3. Active contacts at the terminal gaps

At an exceptional gap of half-width $b$ let $P$ be one end.
A point of its unit arc has antipodal angular offset $\beta$
from $P$ toward that gap, $-\theta\le\beta\le b$. Its radius is
$$
 r(\beta)=\sqrt{1-R\sin^2\beta}-\rho\cos\beta ,
$$
strictly increasing with $|\beta|$ on this range by
rationalization. Its squared distance to the seam neighbor of
$P$ is
$$
             1-4\rho r(\beta)\sin\theta\sin(\theta+\beta).  \tag{2}
$$
At $\beta=\theta$ this is $B^2$, by $r(\theta)=\gamma\rho$
and the offset $3\theta$ from that neighbor. It is strictly
smaller for $\theta<\beta\le b$, since $\theta+b<\pi/2$.

For a single, any active partner at $d$ must be one of the two
neighbors of its support: all other active distances except
that support are at most $d$, and a nearest remaining angular
direction is one of these neighbors. Both neighbors can be
equally near only at the angular midpoint of their gap through
the support. Indeed their angular offsets are $2\theta+\beta$ and
$2b-\beta$ on opposite sides, each below $\pi$ since
$b\le\pi/2-3\theta/2$ and $\theta<\pi/6$. Thus a tie at a terminal
support requires $\beta=b-\theta>\theta$, impossible for
distance $d$ by (2). At an interior support the two gaps
both have width $2\theta$, so a tie requires offset zero,
possible at only one site per center. Finally an exceptional
double has both its nearest non-supports at the next seam
neighbors, and (2) at $\beta=b$ makes their distances below
$B$. Hence it contributes no active $d$-pair.

## 4. Counting pairs and proving I

By the no-cut assumption all isolate pairs have distance at most
$d$. Along any supporting unit arc,
if two actual isolate points of the arc are within $d$ of an isolate,
every intervening point of the arc is strictly within $d$ of it:
the smaller disk cuts the unit circle in a short arc, by its
strictly positive dot-product threshold. This applies even if
the isolate is one of the bounding points. Thus an interior
single never has an isolate partner at $d$, since its arc is
bounded by two actual witnesses. At a terminal support the seam
end is occupied. If the exceptional end is also occupied, no
single there can have such a partner; otherwise at most the
last single toward the exceptional end can. This leaves at
most $4-2h$ singles and $h$ exceptional doubles as candidates
for isolate pairs at $d$.

An actual witness $X_j$ in such a pair with isolate $T$ must
have $P_jT=1$: otherwise $|P_j-T|\le d$ and
$|T|^2\le1-R<d^2$ (as $R>1/4,\ d>1/D>25/28$), so interpolation
to $X_j$ gives strict inequality. For $2\le j\le L-3$ the
only such $T$ are the bounding witnesses or singles in the
open arc at $P_j$. The former are at distance at most $E$
from $X_j$, and the latter just excluded. This leaves at most
$X_1,X_{L-2}$.

Let $k$ count actual seam doubles of $K_d$ among the pins.
At most two other pins have two active $d$-partners, since only
the exceptional gaps remain. Active-pin $d$-pairs therefore
number at most $i+k+2$. Isolate-isolate $d$-pairs have at most
$$
                   (i-k)+(4-2h)+h+2=i-k+6-h
$$
possible participating sites, the $k$ inner seam doubles
excluded by the strict barrier. On any set of pairwise
distances at most $d$, the number of distance-$d$ pairs does
not exceed the number of sites, by the planar diameter bound
(2333 §6; for collinear sites there is at most one such pair).
Thus these two classes contribute at most $2i+8-h$ in total.

For $d>B$ the active pairs and active-witness pairs contribute
zero. The terminal-gap argument gives at most $s+L-4$
active-single pairs and no active-exceptional-double pairs.
By (1)
$$
       \mu(d)\le 2i+8-h+s+L-4
              = N+i-L+6-2h\le N-h.
$$
This proves I. The bound $2i+8-h$ still applies in case II.

## 5. At equality, two bounds on the original population

Suppose $d=B$ and $\mu(1),\mu(d)>N$. A single on an interior
support arc is impossible. In fact its offset toward one of the
two seam neighbors is $0\le\beta<\theta$. The squared distance
to that neighbor is $1-4\rho r(\beta)\sin\theta\sin(\theta-\beta)$,
strictly between $B^2$ and one by (2) at $\theta$ and
$r(\beta)\le r(\theta)$. This contradicts the definition of $d$.

At a terminal support, (2) forces $\beta\ge\theta$ for a single:
on $-\theta<\beta<\theta$ the distance is again strictly between
$B$ and one. It equals $B$ at $\theta$ only. The distance to
the neighbor across the exceptional gap has square
$$
                    1-4\rho r(\beta)\sin b\sin(b-\beta).
$$
This increases strictly on $[\theta,b)$, since by differentiation
$$
 \frac{r'(\beta)}{r(\beta)}
    =\frac{\rho\sin\beta}{\sqrt{1-R\sin^2\beta}}
    <\tan\beta<\cot(b-\beta).
$$
Hence each of four terminal supports contributes at most two
active-single $d$-pairs, irrespective of the number of singles.
There are $2(L-4)$ active-witness $d$-pairs: for each sign
there are $L-4$ shifts from an interior index by three staying
on the path. There are no active-active or active-exceptional-
double $d$-pairs by §§1 and 3. Using §4,
$$
 N+1\le\mu(d)\le 2(L-4)+8+2i+8-h,
 \qquad N\le 4L-5+h\le4L-3,                                  \tag{3}
$$
where (1) gives the second inequality on $N$.

For a second count, let $i_0$ count pins with no active
$d$-partner and $y$ count pin doubles on exceptional gaps of
$K_d$. There are $i-i_0+k+y$ active-pin pairs at $d$.
On the arcs of $K_d$ the seam junctions $Y_j$ need not
be actual, but by §2 they are strictly within $d$ of every
isolate. If two points of such an arc are within $d$ of
an isolate $T$, all intervening points are strictly within
$d$ of $T$: the disk about $T$ now has the same radius as
the arc, but $T$ differs from its active center, so it
still cuts the circle by an arc of width below $\pi$.

Thus of the pins with a single active $d$ contact, none
supported at an interior arc can participate in any isolate
$d$-pair. On a terminal arc at most the last such pin toward
an exceptional end can do so, and none if that end is itself
occupied by a pin. There are at most $4-2y$ candidates of this
type. Including exceptional pin doubles, pins without active
contacts, and the nonpin candidates of §4, isolate $d$-pairs
number at most
$$
                     (4-2y)+y+i_0+(6-h).
$$
Now the total of active-pin and isolate-isolate $d$-pairs is
at most $i+k+10-h$. Consequently
$$
 2L-2+s+h+i+1=N+1\le 2(L-4)+8+i+k+10-h,\qquad
                         s\le k+11-2h .                       \tag{4}
$$
Both counts refer to the original $d$ throughout, with every
site retained in $N$.

## 6. How many lower distances suffice?

Let $b_0$ denote any proved integer lower bound on the number of
distinct positive distances below one in the full set. By
2333 §6, $N\le2b_0+4$ suffices: if every length except
$D$ were rich, the $b_0$ lower lengths and the unit would account
for at least $(b_0+1)(N+1)$ pairs, leaving at most one pair
for the $L-1$ diameters. As the unit and $d$ are rich in case II, any
new rare distance is strictly below $d$.

We first check $6\le L\le10$. From 2333 §§2 and 4 the
bands $[C_j,s_j]$ with $2\le j\le\lfloor L/2\rfloor+1$
give, together with $t,C_1$ and discarding $s_3=1$, at least
$3\lfloor L/2\rfloor+1$ low values (for $L=6$ use the
ten-value chain there). For $L=6,8$ the bounds 10, 13
already suffice by (3). For $L=7$ the chord $s_5$ adds a
value between $s_4$ and $C_3$, giving at least 11, again enough.

For $L=9$ include also the full band with $j=6$:
all three entries $C_6,M_6,s_6$ exist. By the angle test of
2333 §4, only band 5 could overlap this band, since
$Q>12.5$ and other opposite-parity sums are at most 9.
But
$$
 \frac{s_6}{s_5}=\frac{\sin(6\phi)}{\cos(5\phi)}
    < \frac{\cos(13\phi/2)}{\cos(5\phi)}
    < \frac{\cos(5\phi)}{\cos(3\phi)}=s_5<\gamma .
$$
For the first comparison use $\pi/2=Q\phi$. For the second,
integrate $\tan u$ on $[5\phi,13\phi/2]$ and on $[3\phi,5\phi]$.
The former integral is larger: $\tan u/u$ increases on
$(0,\pi/2)$ by differentiation, and
$(13/2)^2-5^2>5^2-3^2$. Thus $s_6<C_5$ and at least 16 lows
occur. For $L=10$ band 7 is full and only band 6 can overlap it
since $Q>13.5$. Not all three entries can coincide with those
of band 6: their maxima $s_7$ and $s_6$ differ as $Q\ne13$.
Since $t,C_1$ are separate from these bands by 2333 §4, this
gives at least 17 lows. These bounds give $2b_0+4\ge4L-3$
in both cases.

For $L\ge11$, if $Q$ is not an odd integer, the count
$b_0=3L-14$ of 2333 §5 suffices since $6L-24\ge4L-3$.
It remains to handle odd integral $Q$.

## 7. Resolving the repeated bands by one more radial point

Put $g=Q-L\ge4$ and $J=(Q-1)/2$. On the actives and
witnesses 2333 §5 gives exactly
$$
                b_0=\sum_{a=1}^3\min(L-a,J)-2
$$
low values. For $J\ge L-3$, $2b_0+4\ge6(L-3)\ge4L-3$.
Otherwise $2b_0+4=3(Q-1)$. Suppose therefore that
$N>3(Q-1)$. By (1) and integrality
$$
            s=N-2L+2-h-i\ge 3g+6-2h .
$$
In combination with (4) this gives $k\ge3g-5\ge7$.
Here $k$ counts only junctions actually occupied by pins of the
original set. Virtual junctions were used to restrict contacts
in (4), not to supply any of these $k$ points. Choose one such
pin $Y_\ell=\eta P_\ell$ at an interior index $\ell$.

Write $u=(1-\eta)\rho$. By (3) of 2333 and the perpendicular
bisector formula at that seam,
$$
 u=\sqrt{D^2-z^2/4}-\sqrt{d^2-z^2/4}>t .
$$
Indeed the radial line to $P_\ell$ crosses the support chord
on the opposite side of the origin. Since $z<3/8<d$ and
$d>1/D$, rationalizing yields
$$
  u<2(D-d)/\sqrt3<4(D-1)/\sqrt3,
  \qquad t<2(D-1)/\sqrt3 .
$$
For $j=4,\ldots,\lfloor L/2\rfloor$ there is an active site
$j$ steps from $\ell$ on at least one side, since the farther
end is $\max(\ell,L-1-\ell)\ge\lfloor L/2\rfloor$ steps away,
including when $\ell=1$ or $L-2$. Its distance
$T_j$ from $Y_\ell$ satisfies
$$
    T_j^2=u^2+\eta s_j^2,\qquad C_j<T_j<M_j.                   \tag{5}
$$
To prove the first strict inequality, $T_j^2-C_j^2$ is affine
as a function of $s_j^2$ and positive at both endpoints
$0,D^2$: the respective values are $u^2$ and $d^2-E^2$.
For the second, subtracting the mixed square gives
$$
         T_j^2-M_j^2=(u-t)(u+t-s_j^2/\rho).
$$
In this range $s_j\ge s_4$: the sine angle of 2333 §4 is at
least $4\phi$ both for even $j$ and for odd $j$ because
$Q-j>4$. Therefore
$$
 s_j^2/\rho\ \ge\ 8(D-1)\cos^2\theta\cos\phi
             > 2\sqrt3(D-1)>u+t
$$
using $\cos\theta>53/56,\ \cos\phi>\sqrt3/2$. This proves (5).

For odd integral $Q$, two different bands either coincide at
the same sine angle (indices summing to $Q$) or are strictly
disjoint by 2333 §4. The indices in (5) are pairwise below
$Q/2$. None of their bands is band 3, and $t,C_1$ do not
lie inside them. When another index has the same angle,
its three possible entries are the same $C_j,M_j,s_j$,
not a new value between them. Thus (5) gives at least
$\lfloor L/2\rfloor-3$ distinct **additional** values below
one. With these added to $b_0$, the sufficient order bound
becomes
$$
   3(Q-1)+2\lfloor L/2\rfloor-6\ge4L+3g-10>4L-3 .
$$
This covers (3), proving II and the theorem. $\square$

## 8. Why equality matters

Both lower ranks really can be rich at once. Fix $L\ge13$,
choose sufficiently small $\theta>0$ and put
$D=1/(2\cos\theta-1)$. Construct the chain and its $L-2$
witnesses as in 2333 §6; their top lengths are $D,1,B$ by §1,
and they have no unit pair between isolates. Add **seven**
different seam junctions of $K_B$. They are distinct from the
existing sites since their radius is $\eta\rho<\gamma\rho$ by
$f(\eta)=B^2<1=f(\gamma)$, where $f$ is as in §2. Each has
exactly two active contacts at $B$ and all other active
distances smaller. Each new junction is in $K_1$; the
barrier in §2 uses only membership of $T$ in $K_1$ and gives
strictly smaller distances to all witnesses and all other
new junctions. The active graph and every unit pair are
therefore unchanged. We obtain
$$
 N=2L+5,\qquad
 \mu(D)=L-1,\qquad
 \mu(1)=3L-7>N,\qquad
 \mu(B)=2(L-4)+14=N+1 .
$$
This illustrates the need for a later witness, not a claim
of a new type of top-three obstruction. Compare the analogous
regular-polygon construction in [2224](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/regular-path-fourth-distance-rarity-2224/theorem.md) §5 and its
attribution to Vesztergombi. Arbitrarily many
distinct sites near the origin may also be added without
changing the hypotheses, though of course they change $N$.

The proof is analytic. The [optional diagnostic](verify.py)
checks the deflection identity, original count inequalities,
small-order bounds and resonant slot bookkeeping over finite
ranges. Run `python3 -IB verify.py | cmp - replay.txt` with assertions
to compare the [replay](replay.txt).
