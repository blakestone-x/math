# How many distances does a common-turn diameter chain force?

Let $S$ consist of $N$ distinct planar sites with largest two
distinct distances $D>1$ and $1$. A distance is **rare** if at
most $N$ unordered pairs realize it. Suppose $P_0,\ldots,P_{L-1}$
are distinct sites, $L\ge6$, such that

* successive sites have distance $D$;
* all two-step distances have the same value $z<1$;
* at least one three-step distance is one.

At an interior index $i$ call a site $X_i\in S$ a **witness**
if both $P_{i-1}X_i$ and $P_{i+1}X_i$ have length one. The
witness need not be a minimum neighbor of $P_i$. Put
$\theta=2\arcsin(z/(2D))$.

**Short-chain theorem.** If $L=6$ or $7$, $D<28/25$, and at
least four distinct interior indices have witnesses, at least
ten distinct positive distances are below one. Thus $S$ has
two distinct rare distances whenever $N\le24$.

This sharpens the eight-distance conclusion in
[2327](https://github.com/blakestone-x/math/blob/e0cf152c311889a8a74fb19f506d1551ec5a18e1/Erdos-132-convex-lattice/n19-two-diameter-trees-four-matched-seams-strict-with-cuts-2327/theorem.md) §1, and removes its minimum-distance hypotheses.
The next theorem is independent of the number of other sites
and allows arbitrary chain length.

**Long-chain theorem.** Suppose every interior index has a witness
and
$$
           D<28/25,\qquad (L+7/2)\theta<\pi.                  \tag{1}
$$
These two inequalities are automatic if the diameter graph has
a nontrivial component other than the one containing the chain.
Set $h=\lfloor L/2\rfloor$, $Q=\pi/\theta$. The chain and its
witnesses alone realize a number $B$ of distinct positive
distances below one satisfying
$$
 \begin{array}{ll}
      B\ge 3h+1 & \text{always},\\
      B\ge 3L-14 & \text{if } Q \text{ is not an odd integer},\\
      B=\displaystyle\sum_{a=1}^3
         \min\{L-a,(Q-1)/2\}-2 & \text{if } Q \text{ is an odd integer}.
 \end{array}                                                 \tag{2}
$$
In particular $S$ has two distinct rare distances for
$N\le6h+6$, and also for $N\le6L-24$ in the non-odd-integral
case. The exact-count line of (2) can be used with $N\le2B+4$.
No regular polygon containing all diameter endpoints is assumed.
This is a sufficient condition, not a solution for arbitrary
path components, or for all $N$ at fixed $L$.

## 1. Coordinates and the radial displacement

A diameter endpoint is strictly exposed by the diameter-radius
disk at a mate. Two disjoint diameter segments must cross:
otherwise in their strictly convex quadrilateral the sum of
the diagonals would exceed the sum of those two opposite sides
by strict triangle inequalities, which is impossible. In each
run of four consecutive sites the first and third edges thus
cross. The middle edge is a quadrilateral side, so the two
successive triples have the same orientation. Reflect if
needed. The directed edges turn by $\pi-\theta$ each time,
where $0<\theta<\pi/3$.

Put $\phi=\theta/2$. The points lie on a circle of radius
$\rho=D/(2\cos\phi)$ with successive central steps $\pi-\theta$:
choose the center for that first chord and step, and the rotation
of each edge determines the next one. Thus the $j$-step chord
$s_j$ equals $2\rho|\sin(j\phi)|$ for even $j$ and
$2\rho|\cos(j\phi)|$ for odd $j$. Writing $\sigma=D-1$, we get
$$
 \begin{gathered}
  s_1=D,\quad s_2=z,\quad
  1=s_3=D(2\cos\theta-1)=D-z^2/D,\\
  z^2=D\sigma,\qquad
  \cos\theta=1-\sigma/(2D)=(1+1/D)/2 .
 \end{gathered}                                              \tag{3}
$$
Both theorems use $D<28/25$. In particular $\sigma/D<3/28$,
$\cos\theta>53/56$ and $5\phi<\pi/2$: indeed
$\cos\theta>53/56>\sqrt3/2$ gives $\theta<\pi/6$.

The midpoint of a two-step chord across $P_i$ is
$-\cos\theta\,P_i$, taking the center as origin. A witness is on
the radial line. The solution across that chord from $P_i$
would have distance
$\sqrt{D^2-z^2/4}+\sqrt{1-z^2/4}>\sqrt3>D$ from it. Thus each
witness has $X_i=\gamma P_i$ where
$$
 t=P_iX_i=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4},\qquad
 \gamma=1-2t\cos\phi/D .
$$
Rationalizing gives $0<t<2\sigma/\sqrt3$, as the sum of
radicals is greater than $\sqrt3(D+1)/2$. Hence
$1>\gamma>1-3/(7\sqrt3)>3/4$. In particular all such witnesses
are distinct from one another and from the chain.

For any available index separation $j$, the mixed distance
from a witness to a chain vertex and the distance between two
witnesses are respectively
$$
   M_j=\sqrt{t^2+\gamma s_j^2},\qquad C_j=\gamma s_j.            \tag{4}
$$
For the first formula expand the squared distance on the two
concentric circles. Thus $M_0=t$ and $M_1=1$ give
$\gamma D^2=1-t^2$. For every $s_j\ge z$ one has
$$
                t<C_j<M_j<s_j.                               \tag{5}
$$
Indeed $t^2<4\sigma^2/3<\gamma^2 D\sigma$ since
$\sigma/D<3/28$ and $\gamma>3/4$. The middle inequality is
immediate from (4), and
$(1-\gamma)z^2=2t\sigma\cos\phi>t^2$ gives the last one.
The formulas can be compared as numbers even at separations
where a particular pair does not occur; below we count only
realized separations.

## 2. Ten low distances on six or seven vertices

Using (3) and the angle addition formulas,
$$
 s_4=2z\cos\theta,\qquad
 s_5=D(4\cos^2\theta-2\cos\theta-1)
      =1-2\sigma+\sigma^2/D .
$$
Consequently
$$
 s_4<3/4<19/25<s_5<\gamma ,
 \qquad \gamma-s_5=(2\sigma^2+\sigma^3-t^2)/D^2>0.             \tag{6}
$$
Here $4z^2<4(28/25)(3/25)<9/16$, and $s_5>1-2\sigma$.
Also $M_4^2>\gamma(2z\cos\theta)^2>z^2$, while
$M_3^2-(\gamma D)^2=(1+\gamma)t^2>0$ and
$1-M_3^2=\gamma(D^2-1)>0$. We obtain
$$
  t<C_2<M_2<z<M_4<s_4<s_5<C_3<C_1<M_3<1 .                    \tag{7}
$$

At $L=6$ all four interior indices occur, so a witness at
index 1 gives $M_2,M_3,M_4$ via vertices 3, 4, 5; $s_5$
comes from vertices 0 and 5, not from a mixed pair. Witness
indices $1,2,3,4$ give separations 1, 2 and 3. At $L=7$ at
most one of $1,\ldots,5$ is missing. Either 1 or 5 gives the
same three mixed separations by looking along the longer side.
For witness pairs at each of separations 1, 2, 3 at least
one of two disjoint pairs survives: take respectively
$(1,2),(3,4)$; $(1,3),(2,4)$; $(1,4),(2,5)$.
This proves realization of every entry of (7).

## 3. Automatic angle range from an independent diameter

For the long-chain theorem we first justify the sufficient
condition for (1). Suppose a diameter in another component
exists and take its direction as zero modulo $\pi$. Let
$\alpha=\arccos(1/D)$. If the smaller angle between this
direction and any chain edge is $x$, orient them at that
angle. Their vector sum has norm $2D\cos(x/2)$, but exchanging
their heads writes this as the norm of the sum of two vectors
of lengths at most one: no cross-component pair is a diameter.
Hence $x\ge2\alpha$. All chain-edge directions modulo $\pi$
lie in $[2\alpha,\pi-2\alpha]$.

By (3), $\theta<\alpha$, and consecutive directions change by
$-\theta$ modulo $\pi$. They cannot wrap past the omitted gap
of width $4\alpha$, so the $L-1$ edges span $(L-2)\theta$ and
$$
                    (L-2)\theta+4\alpha\le\pi .               \tag{8}
$$
In particular $\alpha+\theta\le\pi/4$. Both angles increase
with $D$. At $D=28/25$ the cosine of their sum is
$(1325-\sqrt{159\cdot327})/1568<7/10<1/\sqrt2$, so $D<28/25$.
Also $\sin(\alpha/2)=\sqrt2\sin(\theta/2)$ by (3).
Strict decrease of $\sin x/x$ on $(0,\pi/2)$ gives
$\alpha>\sqrt2\,\theta$. Now (8) proves (1) as $4\sqrt2>11/2$.

## 4. Separation of chord bands

Assume (1). Put
$$
 x_j=\begin{cases}j\phi&j\ \text{even},\\
                  \pi/2-j\phi&j\ \text{odd}.
     \end{cases}
$$
For $2\le j\le L-1$ we have $2\phi\le x_j\le\pi/2-3\phi$
and $s_j=2\rho\sin x_j$. Indeed the even angles are strictly
below $\pi/2-(9/2)\phi$ and the odd ones strictly above
$(9/2)\phi$. Only $s_3$ equals one among these chords.
In particular (5) applies throughout.

At separation $j$ the three values $C_j,M_j,s_j$ are in the
band $[\gamma s_j,s_j]$. Two bands are strictly disjoint
if their angles differ by at least $2\phi$. In fact for
$x<y$ in this range with $y-x\ge2\phi$,
$$
  \frac{\sin x}{\sin y}\le
  \frac{\sin(y-2\phi)}{\sin y}\le
  \frac{\cos(5\phi)}{\cos(3\phi)}=s_5<\gamma .                 \tag{9}
$$
The middle ratio increases with $y$, by the addition formula.
Thus indices of the same parity give disjoint bands. Opposite
parities $e$ even and $o$ odd can overlap only when
$|e+o-Q|<2$, because $x_e-x_o=(e+o-Q)\phi$.

Two additional low distances never collide with these entries.
One is $t$, below every band by (5). The other is $C_1=\gamma D$,
strictly between $C_3$ and $M_3$ by (7); it exceeds every $s_j$
in this range except $s_3$. For odd $j\ge5$ this follows from
$s_j\le s_5<\gamma$. For even $j$ use
$$
   \frac{s_j}{D} <
   \frac{\cos(9\phi/2)}{\cos\phi}
       < \frac{\cos(5\phi)}{\cos(3\phi)}=s_5<\gamma .
$$
To verify the second inequality, (1) gives $3\phi<\pi/6$,
so $\cos(5\phi)=s_5\cos(3\phi)>19\sqrt3/50>5/8$.
Integrating $\sin u<5\phi$ from $9\phi/2$ to $5\phi$ shows
$\cos(9\phi/2)/\cos(5\phi)-1<4\phi^2$.
In the other direction, integrating
$\sin u>u\cos(3\phi)$ from $\phi$ to $3\phi$ gives
$\cos\phi/\cos(3\phi)-1>4\phi^2$.

For $L\ge7$ take the $h$ indices $2,\ldots,h+1$.
Here $h+1\le L-3$, so **all three** entries of each band
occur: use $P_0,P_j$; $X_1,P_{1+j}$; $X_1,X_{1+j}$.
Any opposite-parity sum is at most $2h+1\le L+1<Q-2$,
so (9) separates these bands. Removing $s_3=1$ and adding
$t,C_1$ gives $B\ge3h+1$. For $L=6$ this is (7), proving
the first line of (2) at all sizes.

## 5. Counting every possible cross-band identification

With full witness occupancy the complete lists for
$j\ge2$ on the chain and witnesses are
$$
 s_j:\ 2\le j\le L-1,\qquad
 M_j:\ 2\le j\le L-2,\qquad
 C_j:\ 2\le j\le L-3.
$$
Their endpoints follow by taking the leftmost allowed chain
vertex or witness and the rightmost allowed one. Removing
$s_3=1$ and adding $t,C_1$ accounts for every positive length
below one on these sites by (4), since $s_1=D,\ M_1=1$.
Before identifications the count is $3L-8$.

If $Q$ is an odd integer, $|e+o-Q|<2$ requires $e+o=Q$.
In that event the angles coincide, and by (5) entries agree
only within the same list. For a list ending at $J$ its
distinct entries thus number $\min(J,(Q-1)/2)-1$: each index
above $(Q-1)/2$ has a unique partner $Q-j$ below it and at
least 2, using $Q>L+7/2,\ J\le L-1$. This gives the exact
count in (2).

Otherwise the open interval $(Q-2,Q+2)$ contains at most two
odd integers. Fix one such sum $q=e+o$. The angular separation
$d=|q-Q|\phi$ is strictly between zero and $2\phi$, and the
parity of the larger angle is fixed by the sign of $q-Q$.
Write $x,x+d$ for the smaller and larger angle. Each possible
$x$ determines the two indices uniquely.

After squaring and dividing by $4\rho^2$ the entries in
decreasing order at angle $x$ are
$$
  F_0(x)=\sin^2x,\qquad
  F_1(x)=t^2/(4\rho^2)+\gamma\sin^2x,\qquad
  F_2(x)=\gamma^2\sin^2x .
$$
All three increase strictly. Thus a collision must take the
form $F_i(x+d)=F_j(x)$ with $(i,j)$ one of $(1,0),(2,0),(2,1)$.
A necessary condition is $\gamma\sin(x+d)\le\sin x$. It holds
on an interval (possibly empty), since $\sin x/\sin(x+d)$
increases strictly. On that interval
$$
 \frac{F_i'(x+d)}{F_j'(x)}
   =\gamma^{i-j}\frac{\sin(x+d)\cos(x+d)}{\sin x\cos x}
   \le \frac{\cos(x+d)}{\cos x}<1 .
$$
Consequently each of the three equations has at most one
solution. This accounts even for a coincidence involving
several equal entries: the number lost from the list count
is no larger than the number of colliding pairs. At most six
are lost, proving the second line of (2).

One should not drop these possibilities solely because exact
collisions are uncommon in samples. For example, let $L=14$
and $D=10000/(10000-k)$. Consider the three differences
$M_x-s_y,C_x-s_y,C_x-M_y$, where $s_x>s_y$.
For $(x,y)=(10,11)$ all three are negative at $k=224$
and positive at $k=240$; for $(x,y)=(11,10)$ they are
negative at $k=223$ and positive at $k=203$. These endpoint
sign tests are included in the diagnostic using exact squared
lengths. Condition (1) holds throughout both intervals by
monotonicity, and $10\phi$ increases while $\pi/2-11\phi$
decreases with $k$, preserving the indicated ordering on
each interval. By continuity each kind of collision can occur
in either orientation, not necessarily at a common parameter.
These illustrations are not needed for (2).

## 6. Rarity and scope

The diameter is rare. For completeness, rotate an oriented
projection axis. At most $2N$ directions have a nonunique
maximum or minimum, from outward normals to the edges of
the convex hull and their negatives. The hull is two-dimensional
by the first three chain sites. On each remaining open interval
the ordered extremes are constant. Every oriented diameter
gives a direction with those endpoints as its unique extremes:
any tie would give a longer length to the other endpoint.
So the number of oriented diameters is at most $2N$.

If at least $b$ positive distances are below one, failure of a
second rare distance requires
$$
                \binom{N}{2}\ge (b+1)(N+1)+(L-1),             \tag{10}
$$
counting the unit too, and using the $L-1$ distinct diameter
pairs in the chain. For $1\le N\le2b+4$ the difference
$\binom{N}{2}-(b+1)(N+1)$ is at most one by convexity and the
two endpoint evaluations. This contradicts (10). In the short
case $b=10$ and $N=24$, even the five diameter pairs of the
shortest chain require $11\cdot25+5=280>276$. Applying the
same count to (2) gives all stated conclusions.

These conditions are realizable for unbounded $L$. For fixed
$L$ choose sufficiently small $\theta>0$, put
$D=1/(2\cos\theta-1)$, and use the central steps and radial
images of §1. The angles in §4 give distinct chain sites
(all positive nontrivial chord lengths), and the two radii
are distinct. Formulas (3)–(5) show that $D$ and one really
are the top two lengths. Even a diameter in another component
can be added: with $P_0$ on the positive horizontal axis,
take $(0,\pm D/2)$. As $\theta$ tends to zero all chain and
witness sites approach $(\pm1/2,0)$, so these cross lengths
tend to $1/\sqrt2<1$. Further distinct points sufficiently
near the origin preserve the top two ranks. This example
does not claim optimality of the bounds.

The proof is analytic. An [optional diagnostic](verify.py)
checks finite witness choices, exact sample chord and radial
arithmetic, and the index enumeration. It is not an angular
discretization used in the proof. Run
`python3 -IB verify.py | cmp - replay.txt` with assertions
to compare the [replay](replay.txt).
