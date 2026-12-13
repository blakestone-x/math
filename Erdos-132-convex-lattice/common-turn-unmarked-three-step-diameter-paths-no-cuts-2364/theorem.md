# An equal-chord obstruction for unmarked common-turn diameter paths

Let $N$ distinct points in the plane have largest and second-largest
distinct distances $D>1$ and one. Assume their entire diameter graph,
apart from isolated vertices, is the path $P_0,\ldots,P_{L-1}$ in
graph order, $L\ge6$. Assume also that:

* the two-step chords all have the same length $z<1$;
* **no** three-step chord has length one;
* no pair of diameter isolates is at distance one (no cuts).

**Theorem.** At least one of the unit, third-largest and minimum
distances occurs on at most $N$ unordered pairs. In particular there
are two distinct distances of multiplicity at most $N$, since the
diameter occurs $L-1$ times. There is no minimum-gap, population,
angle, scale or junction occupancy hypothesis.

This complements [2357](https://github.com/blakestone-x/math/blob/487728a63438431dd30f02553f9022941ce9320f/Erdos-132-convex-lattice/common-turn-diameter-paths-no-cuts-without-scale-caps-2357/theorem.md),
which treats the marked three-step case; its proof is not used here.
Neither claim handles unequal turns or unit cuts in general. The new
obstruction uses the geometry of the actual unit-supported layer:
a rich minimum would force almost every support arc to be tiled
by a whole number of equal chords. A third-rank count makes the
number of chords small enough to contradict this requirement.

Write $\mu$ for unordered multiplicity, $m$ for the minimum and $d$
for the third-largest distance; $d$ exists as $z<1$. Suppose all three
multiplicities in the theorem exceed $N$.

## 1. The two possible unit legs

All diameter endpoints (the active sites) are strictly exposed:
a disk of radius $D$ centered at a mate contains the set
and touches the endpoint. Disjoint diameters cross, since otherwise
the diagonal sum of the convex quadrilateral would exceed $2D$.
In a run of four successive vertices the first and last are thus
on the same side of the middle edge. Consecutive triples have the
same orientation, and the common two-step length fixes the turn.
Up to reflection and rigid motion the active sites have phases
$j(\pi-\theta)$ on the circle centered at $O=0$ of radius $\rho$,
where
$$
 \theta=2\arcsin(z/(2D))<\pi/3,\qquad \phi=\theta/2,\qquad
 Q=\pi/\theta,\qquad \rho=D/(2\cos\phi).
$$
Indeed this circle walk has the given first edge and successive
signed turns. Write $s_j$ for an active chord at index difference
$j$, so $s_j=2\rho|\sin(j\phi)|$ for even $j$ and
$s_j=2\rho|\cos(j\phi)|$ for odd $j$.

Put $e_*=2\lfloor (L-1)/2\rfloor$. We have $Q>e_*+1$. Start with
$Q>3$; for even $j=4,6,\ldots,e_*$, the preceding $Q>j-1$ gives
$j\phi<\pi/2+\phi$. As $s_j<D$ (no extra diameter edge), we
must have $j\phi<\pi/2-\phi$, as claimed. In particular $Q>5$,
so $\rho<1$ follows from $2\rho\cos(3\phi)=s_3<1$.
The positive even-step lengths increase strictly and the odd ones
decrease strictly. Thus the only possible active units are at $e_*$,
one pair when $L$ is odd, two when $L$ is even. Denote their actual
number by $e$.

The cyclic blocks are the even-index sites with arguments $-j\theta$
and the odd-index sites with arguments $\pi-j\theta$. Their successive
angular gaps are $L-2$ gaps of size $2\theta$ within the blocks
(the seams), and two ordinary gaps. For odd $L$ these last gaps
are both $\pi-(L-2)\theta$; for even $L$ they are
$\pi-(L-1)\theta$ and $\pi-(L-3)\theta$. All gaps are in $(0,\pi)$,
so $O$ is interior to the active hull.

Every isolate belongs to
$$
 K=\bigcap_j\overline B(P_j,1).
$$
Since $\rho<1$, the origin is interior to $K$. On each ray the
most restrictive active center is the one whose **antipodal**
direction is closest to the ray. At angular offset $\alpha$
from such an antipode the boundary radius is
$$
 r(\alpha)=\sqrt{1-\rho^2\sin^2\alpha}-\rho\cos\alpha.
$$
Thus each active center supports a circular boundary arc, with
exactly one possible double (two active unit contacts) at the
bisector of each successive angular gap of the antipodes. There
are no triples; all other boundary points are singles. In particular
the seam between $P_{j-1},P_{j+1}$ yields a possible double
$X_j=\gamma P_j$, $1\le j\le L-2$, where
$$
 t=\rho-r(\theta)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4},\qquad
 \gamma=r(\theta)/\rho=1-t/\rho .
$$
Here the supporting centers have midpoint $-\cos\theta\,P_j$.
We have $0<t<w=\sqrt{D^2-1/4}-\sqrt3/2$ by $z<1$, using
the strict increase of the radical difference in the span.

## 2. Richness forces complete occupancy

Let $B$ be the isolates on $\partial K$, and count $j_0$ actual
doubles, $s$ singles and $i$ unsupported isolates in the interior.
As there are no cuts,
$$
 N=L+j_0+s+i,\qquad \mu(1)=e+2j_0+s,\qquad
 i\le j_0+e-L-1\le e-1.
$$
Hence $e>0$, $j_0\ge L-1$, and at least one seam double occurs,
so $m\le t$. The unit leg gives
$$
 1=2\rho\sin(e_*\phi)>2\rho\cos(3\phi),
 \qquad e_*+1<Q<e_*+3.
$$
In this interval $D=\cos\phi/\sin(e_*\phi)$ increases with $Q$,
so comparison with $Q=e_*+3$ gives
$$
 D<\frac1{2\cos(\pi/(e_*+3))-1}\le
 \frac1{2\cos(\pi/7)-1}<\frac54 .
$$
Indeed $8x^3-4x^2-4x+1$ vanishes at $\cos(\pi/7)$ by the angle
formulas, increases on $[\sqrt3/2,1]$, and is negative at $9/10$.

We may now apply [2106, Theorem 1](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md).
The diameter graph is a forest without sibling leaves, $D<5/4$
and $m\le t<w$. Because cuts are absent, its supported and
unsupported classes are exactly ours. Thus no two actives are
at distance $m$, each active has at most one minimum neighbor,
and $i=0$ would give $\mu(m)\le N$. Consequently
$$
 \boxed{L\ \text{even},\quad e=2,\quad i=1,\quad j_0=L,\quad
        N=2L+1+s.}                                           \tag{1}
$$
Write $U$ for the only unsupported site. Every seam double $X_j$
and both ordinary doubles $Y,Z$ are actual. Set
$$
 b=(Q-L+1)\theta/2\in(0,\theta).
$$
The ordinary half-gaps are $b$ and $b+\theta$, giving $Y,Z$
radii $r(b),r(b+\theta)$ respectively.

## 3. Count the actual third distance

For a seam double and an active site at index difference $j$ the
squared distance is $M_j^2=t^2+\gamma s_j^2$ (use $s_0=0$).
Thus $\gamma D^2=1-t^2$ since $M_1=1$. Put
$$
 F^2=t^2+\gamma,\qquad E=\gamma D.
$$
Then $1>F>E$ since $F^2=D^{-2}+t^2(1-D^{-2})$,
$F^2-E^2=(1+\gamma)t^2$. Both $P_0X_{L-2}$ and $P_{L-1}X_1$
realize $F$. So the original third rank satisfies
$$
             1>d\ge\max(F,s_3),\qquad F>1/D.
$$
The following counts do not remove a site or renumber any rank.

* Active-active: at most $L-3$, since among nonunit nondiameters
  only step three can attain $d$. In particular $s_{L-4}<s_3$
  because $Q>L-1$.
* Active-seam double: at most two, since outside the unit contacts
  one has $M_j\le F$, with equality precisely at $j=L-2$.
* Active-ordinary double: at most four. The nearest antipode
  after excluding the two supports must be one of the next two
  in the circular order (one on either side). Only these can
  realize the farthest nonunit active distance.
* Active-$U$: at most two when $U\ne O$, by intersecting the
  circle about $U$ with the active circle about $O$. If $U=O$,
  there are instead none: $\rho<1/D<d$ by $D<5/4$ and
  $2\cos\phi>2\cos(\pi/10)>25/16$.
* Active-single: at most $2L$, as shown next, even if the
  number of singles has no a priori bound.
* Isolate-isolate: at most five, as shown below.

For the single count fix its support, and let $\beta,\eta$ be the
left and right half-gaps at the corresponding antipode. Either
both equal $\theta$ or one equals $\theta$ and the other is $b$ or
$b+\theta$. In particular
$$
 \beta+\eta\le b+2\theta<\pi/2
$$
since $b+2\theta=(\pi-(L-5)\theta)/2$. The signed offset
$\alpha$ ranges over $(-\beta,\eta)$. The only possible active
$d$-neighbors are the two adjacent centers: after the support
is omitted they are the first antipodes encountered in the
two directions, and all nonsupport distances are at most $d$.
The squared distance to the left one is
$$
       1-4\rho r(\alpha)\sin\beta\sin(\beta+\alpha).
$$
It strictly decreases throughout the arc. Indeed
$r'/r=\rho\sin\alpha/\sqrt{1-\rho^2\sin^2\alpha}$.
For $\alpha\ge0$ the product $r(\alpha)\sin(\beta+\alpha)$
has positive derivative. For $\alpha<0$ the derivative divided
by $r(\alpha)$ is greater than
$\cos(\beta+\alpha)+\tan\alpha\sin(\beta+\alpha)
=\cos\beta/\cos\alpha>0$.
The right distance strictly increases by reflection. This gives
one possible point per side per support, counting both incidences
if a single realizes both.

For the isolate count, all mutual distances of isolates are at most
$d$ by no cuts. On a circle of radius one the intersection with a
closed disk of radius $d<1$ is empty, a point or a short arc of
angle less than $\pi$. Hence if two distinct points of the circle
belong to the disk, the open minor arc between them lies strictly
inside it. Each support arc of $\partial K$ is such a minor arc:
its points at distance one from a given center lie also in
the unit disk about any other active center, cutting off an arc
of angle strictly less than $\pi$. Both endpoints are occupied
by (1). Applying the disk observation about any isolate shows
that every single is strictly within $d$ of every isolate.

For $2\le j\le L-3$ the same strict conclusion holds for $X_j$.
For any isolate $T$, averaging $|T-P_k|^2\le1$ with a convex
combination of the actives having barycenter $O$ gives
$$
      |T|^2\le1-\rho^2<1-D^2/4\le1/D^2<d^2 .
$$
If $TP_j<1$, then $TP_j\le d$ and $X_j$ lies strictly between
$O$ and $P_j$, giving $TX_j<d$. If $TP_j=1$, then $T$ belongs
to the support arc of $P_j$ with endpoints $X_{j-1},X_{j+1}$.
Both are at distance $E<d$ from $X_j$, so again $TX_j<d$.

Thus the only candidates for isolate-isolate $d$-pairs lie among
$X_1,X_{L-2},Y,Z,U$. At most five such pairs exist by the
planar diameter bound. To recall its short proof, diameter
endpoints are strictly exposed and disjoint diameters cross.
Number those endpoints cyclically with period $h$. Order all
oriented diameter pairs $(i,j)$, $i<j<i+h$, lexicographically,
including all translates. The second coordinate cannot decrease:
a decrease between distinct first indices would nest disjoint
chords. Over a period the sum of the coordinates advances $2h$,
at least one per oriented pair, so there are at most $h$
unoriented pairs.

Combining all six disjoint categories gives
$$
       2L+1+s=N<\mu(d)\le3L+10,\qquad s\le L+8.              \tag{2}
$$

## 4. Rich minima and the two possible defects

Set $r_0=1-\rho$. Since $\phi<\pi/10$ and $D<5/4$, we have
$\rho<2/3$, so $r_0>1/3>m$ (indeed $m<w<.28$).
The disk about $O$ of radius $r_0$ is contained in $K$. For
each $X\in B$ choose **either** actual support $P$ if there
are two and set $u_X=X-P$. This unit vector is a strict
outward normal: for $T\ne X$ in $K$, $u_X\cdot(T-X)<0$,
and $u_X\cdot(X-O)\ge r_0$. In particular all $B$ are
strict vertices of their convex polygon.

**At most four $B$ sites can be at distance $m$ from $U$.**
Let there be $q$ such sites, and suppose $q\ge5$.
Their rays from $U$ have successive separations at least $\pi/3$
by minimality. The corresponding $u_X$ all lie in an open
semicircle since $u_X\cdot(U-O)\ge r_0-m>0$.
Each normal strictly maximizes its projection on its own ray
among these equal-length rays, hence lies inside that ray's
angular nearest-direction cell. The cells have the same cyclic
order as the rays. Lift the normals in their common semicircle
from first to last and lift the corresponding ray angles
$\xi_1<\cdots<\xi_q$ in the same cyclic order. The angular
span of the normals is strictly greater than
$$
 \frac{\xi_{q-1}+\xi_q-\xi_1-\xi_2}{2}
 \ \ge\ (q-2)\pi/3\ \ge\ \pi,
$$
by the cell boundaries between the first two and last two
rays. This is impossible.

**Every minimum pair within $B$ is a polygon side.**
Write such a pair as $X=(0,0)$, $Y=(m,0)$ in local coordinates.
The normals have strictly negative and strictly positive
horizontal components respectively. Both have positive dot
product with $X-O$ by $r_0>m$, so $O$ is not on the line.
Take $O$ below it by reflection if needed. If some $V\in B$
were above it, let $a,c$ be the triangle angles at $X,Y$.
Then $a+c\ge2\pi/3$ since the side $XY$ is shortest.
Lift the normal angles as
$\lambda_X\in(\pi/2,3\pi/2)$, $\lambda_Y\in(-\pi/2,\pi/2)$.
Both are within $\pi/2$ of the upward-pointing angle of $X-O$,
so $\lambda_X-\lambda_Y<\pi$. Strict support against $V$
gives $\lambda_X>\pi/2+a$ and $\lambda_Y<\pi/2-c$. Therefore
$$
     \sqrt3<|u_X-u_Y|\le D+m<5/4+.28<\sqrt3,
$$
a contradiction. No third $B$ is collinear with $X,Y$, since
the vertices are strict. This proves the assertion.

Now $\mu(m)>L+|B|+1$ while active incidences contribute at
most $L$ and $U$-$B$ at most four. Thus there are at least
$|B|-2$ minimum sides in the $B$ polygon. In addition
$$
                           m=t.                              \tag{3}
$$
Indeed for each $1\le j\le L-2$, every isolate lies within
$\sqrt{1-z^2/4}$ of the midpoint of $P_{j-1}P_{j+1}$ by
averaging its two squared distances. The distance of $P_j$
from that midpoint is $\sqrt{D^2-z^2/4}$. If $m<t$ only
the two active ends could contribute, giving
$\mu(m)\le2+|B|+4\le N$ since $L\ge6$.

## 5. Whole support arcs and the large orders

The cyclic boundary order on $K$ induces the polygon order on
$B$, by strict convexity. All $L$ doubles occur, so the polygon
sides split without duplication into the chains along the $L$
support arcs between successive doubles. At most two sides
are longer than $t$ by §4. Consequently at least $L-2$ arcs
are complete: every side of their chain has length $t$.
A complete arc is a minor arc of a unit circle, so each step
advances through $\delta=2\arcsin(t/2)$ along that circle
in the same direction. If there are $n$ steps its squared
endpoint chord is $2-2\cos(n\delta)$, with $n-1$ interior
singles and $1\le n\le s+1\le L+9$. Neither endpoint is
charged as a single.

There are three types of arcs, according to the unordered
pair of incident half-gaps:
$$
 \begin{array}{c|c|c}
 \text{type}&\text{half-gaps}&\text{multiplicity}\\ \hline
 0&\theta,\theta& L-4\\
 1&\theta,b& 2\\
 2&\theta,b+\theta& 2
 \end{array}
$$
Both orders of a pair are included. For type zero the endpoint
chord is $2r(\theta)\sin\theta=\gamma z$. Write
$\sigma=D-1$. The definition of $t$ gives $t<2\sigma/\sqrt3$
by integrating the derivative of $\sqrt{x^2-z^2/4}$ from
$1$ to $D$. Also $s_3=D(2\cos\theta-1)<1$ gives
$\sigma/D<4\sin^2\phi$. Hence
$$
 \frac{\gamma z}{t}
 =\frac{2D\sin\phi}{t}-4\sin\phi\cos\phi
 >\frac{\sqrt3}{4\sin\phi}-4\sin\phi .
$$
For $L\ge14$, $\sin\phi<\pi/26<11/91$, so the last
expression exceeds three (use $\sqrt3>17/10$). A complete
type-zero arc therefore needs at least four steps by the
triangle inequality. At least $L-6$ such arcs are complete,
giving $s\ge3(L-6)>L+8$, contrary to (2).

## 6. Exact short-order certificate

For each even $L=6,8,10,12$ at least **two distinct types**
must have a complete arc, since no single type accounts for
$L-2$ arcs. The supplied certificate rules out this necessary
condition, without prespecifying the incomplete sides or the
positions of $U$ and the singles.

Take $v=\sin\phi\in[0,1/2]$, and write $S_j=\sin(j\phi)$,
$C_j=\cos(j\phi)$. Since $L-1<Q<L+1$, necessarily
$C_j>0$ for $1\le j\le L-1$ and $C_{L+1}<0$.
The active unit leg gives $\rho=1/(2S_{L-2})$. From
$b=\pi/2-(L-1)\phi$ we have
$$
 \cos b=S_{L-1},\quad \cos(b+\theta)=S_{L-3},\quad
 \cos(b+2\theta)=S_{L-5}.
$$
Let $x=r(\theta), y=r(b), z'=r(b+\theta)$, so $t=\rho-x$.
For the two doubles bounding a support arc, their radii are
given by its two half-gaps and their angular separation is
the sum of those half-gaps, regardless of order. The three
squared endpoint chords are therefore
$$
     (2xS_2)^2,\qquad y^2+x^2-2xyS_{L-3},\qquad
     (z')^2+x^2-2xz'S_{L-5}.                                \tag{4}
$$
For each complete type one of these must equal
$2-2\cos(n\delta)$ for some $1\le n\le L+9$.
The two types may use different integers. No sufficiency
of these tests is assumed.

Run `python3 verify.py` with assertions enabled. On each closed
subinterval of $[0,1/2]$ the checker builds $C_j,S_j$ by
the addition formulas from $\cos\phi=\sqrt{1-v^2}$,
$\sin\phi=v$. It excludes impossible signs or ranges
($\rho<1$, $t>0$), bisecting if a needed strict numerical
bound is not yet available. It encloses (4) and tries every
integer from one through $L+9$ by repeated rotation with
cosine $1-t^2/2$ and sine $t\sqrt{1-t^2/4}$. An interval is
excluded when fewer than two types still have an overlapping
squared-length interval; if two are already possible it may
bisect immediately. Endpoints are retained in both children.

All interval endpoints are integer multiples of $2^{-80}$.
Products and positive reciprocals are rounded outward by
integer floor and ceiling; square roots use integer square
root and one extra unit above. A lower root argument below
zero is clipped to zero only for quantities nonnegative
in any admissible configuration. The bisection depth guard
is an assertion, not an exclusion rule. The binary tree
starts from the full interval and terminates with these counts:

| $L$ | splits | outside | fewer than two types | max depth |
|---:|---:|---:|---:|---:|
| 6 | 197 | 9 | 189 | 17 |
| 8 | 255 | 10 | 246 | 20 |
| 10 | 419 | 13 | 407 | 18 |
| 12 | 549 | 16 | 534 | 27 |

Thus no short order admits the required two complete types.
This contradicts richness in every remaining case and proves
the theorem.
