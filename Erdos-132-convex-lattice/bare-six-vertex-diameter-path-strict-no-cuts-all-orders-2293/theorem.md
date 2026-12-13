# Six active vertices on one diameter path, without unit cuts

**Theorem.** Let $S$ consist of $n\ge20$ distinct planar sites.
Suppose the diameter graph, apart from isolates, is one path
of five edges.
Normalize the second-largest distance to one. Suppose no pair of
diameter isolates is a unit pair. Put
$$
 D=\operatorname{diam}S,\quad m=\min_{P\ne Q}PQ,\quad
 \sigma=D-1,\quad p=D^2-1,\quad w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
If $m<w$, there are two different distances, each realized on
at most $n$ unordered pairs.

Here and below a length with this multiplicity property is *rare*;
otherwise it is *rich*. The proof does not require a bound on the
number of distinct lengths, a finite classification of few-distance
sets, or a hypothesis on the convex hull beyond the prescribed
diameter graph.

**Corollary.** For every $n\ge19$, two rare distances exist under
the same diameter and no-unit-cut assumptions, with no minimum-gap
restriction. The $m\ge w$ case is
[2265](../connected-diameter-trees-weak-minimum-gap-2265/theorem.md).
Use [2249](../n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md)
for nineteen sites separately. Neither that nineteen-site proof
nor its finite reductions are used for $n\ge20$.

## 1. The six centers

Assume a counterexample to the theorem. Since $D$ occurs five
times, all other lengths are rich. Write $A,B,C,D_0,E,F$ for the
six active sites in **path order**; the subscript distinguishes
the site $D_0$ from the diameter length $D$. The other sites are
called isolates. They are mutually at distances below one and
within one of every site. We write $d$ for the third-largest
length, whose existence also follows from the seam bounds below.

The geometric facts in [2265 §§1–2](../connected-diameter-trees-weak-minimum-gap-2265/theorem.md)
before its gap assumption give the following description.

* The cyclic order of the active polygon is $A,C,E,B,D_0,F$
  up to reflection. Sites on diameters are strictly exposed by
  the opposite diameter disks. Disjoint diameters must cross,
  since otherwise the two diagonals on their endpoints would
  have larger total length.
* Its sides are the four **seams**
  $AC,BD_0,CE,D_0F$ with respective pivots $B,C,D_0,E$,
  and two **ordinary** sides $AF,BE$. Every seam is
  strictly below one. The only possible active units (marks)
  are the three **switches** $AD_0,BE,CF$ and two **legs**
  $AE,BF$. Thus $BE$ is both an ordinary side and a switch:
  we allow its length to be exactly one. These lists can also
  be read off by requiring any mark noncrossing with a disjoint
  diameter to have both exchange diagonals at the diameter.
* The intersection $K$ of the six active unit disks has nonempty
  interior (take the midpoint of two isolates). Each active
  circle contributes one positive arc, in polygon order, and
  exactly two constraints are tight at each junction. See also
  [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md).
  Every unit support of an isolate is active. Thus a supported
  isolate lies on an open arc (single) or at one of the six
  junctions (double). Write
  $X=J(AF)$, $Y=J(BE)$ for the ordinary junctions and
  $S_P$ for the seam junction with pivot $P$. A junction is
  **selected** if it is a site. We also use unselected junctions
  as geometric comparison points, not as sites.

Write $e$ for the number of marks, $j$ the number of selected
junctions, $b$ the number of supported isolates, and $i$ the
number of unsupported ones. Counting unit pairs gives
$$
 n=6+b+i,\qquad n+1\le e+b+j,\qquad e+j\ge7+i.              \tag{1}
$$

Use the four consecutive path turns $\alpha,\beta,\gamma,\eta$
at $B,C,D_0,E$: each is the angle between the two mate rays at
its pivot. The successive diameter vectors oriented from the
row $A,C,E$ to the row $B,D_0,F$ rotate in one sense by these angles,
each in $(0,\pi/3)$ by the seam lengths $z_x=2D\sin(x/2)<1$.
They sweep less than $\pi$ by the crossing order; see
[2265 §3](../connected-diameter-trees-weak-minimum-gap-2265/theorem.md).
For consecutive turns $x,y$ the squared switch length is
$$
 D^2-H(x,y),\qquad H(x,y)=8D^2\sin(x/2)\sin(y/2)
                      \cos((x+y)/2)\ge p.                     \tag{2}
$$
This is the squared alternating sum of three consecutive
vectors. Equality in the hinge inequality is a marked switch.
The function $H$ increases strictly in either variable, by
the positivity of $\cos(x+y/2)$ and its reflection.

If $e=5$, the purely geometric rotating-row calculation of
2265 §3 applies: (2) gives alternating turns, and the two equal
legs give equal row radii. The even-path calculation there
gives common turn $\pi/7$, so the six active vertices are a
regular heptagon minus one. This case has two rare lengths by
[2224](../regular-path-fourth-distance-rarity-2224/theorem.md)
for arbitrary isolates. Thus $e\le4$ and $i\le3$.

For scale, let $\tau=\arccos((D+1)/(2D))$ and
$\psi=\arccos(1/D)$. Add the first and third of three successive
oriented vectors, exchanging their heads: the norm is at most
$D+1$, so $x+y\ge2\tau$. Similarly the angle from the fifth
vector to the negative first is at least $2\psi$: the exchanged
lengths are the two legs. Hence
$$
 4\tau+2\psi\le\pi,\quad D<1.2605,\quad w<.292,\qquad
 p=w^2+\sqrt3 w,\quad \sigma<w<2\sigma/\sqrt3.               \tag{3}
$$
Indeed $2\tau+\psi\le\pi/2$ implies
$1+2D-D^2\ge 2D\sqrt p$, already false at $1.2605$;
both angles increase. The small margin in (3) will allow a
single estimate for the ordinary quadrilateral.

## 2. Minimum pairs restrict the markings

No two active sites have distance at most $w$. We give the local
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
comparison at the slightly larger scale (3). If two
nondiametral actives $U,V$ have no common mate, take their
diameter mates $U',V'$. The exchanged lengths are at most one,
so Ptolemy gives $D^2\le 1+UV\cdot D$ and $UV\ge p/D>w$.
If they have a common mate they form a seam of span $z$.
It belongs to a hinge with next seam $z'$. By (2),
$$
 p\le 2zz'\cos((x+y)/2)<2z\sqrt{1-1/(4D^2)}
                <z(\sqrt{D^2-1/4}+\sqrt3/2).
$$
Here $z'\sqrt{1-(z')^2/(4D^2)}$ increases up to $z'=1$,
and $(2-D)\sqrt{1-1/(4D^2)}$ decreases from $\sqrt3/2$.

For an active site $U$ with mate $V$, any isolate $T$ at
distance $r\le w$ has
$$
 \cos\angle VUT\ge\frac{p+r^2}{2Dr}
 \ge\frac{p+w^2}{2Dw}=\sqrt{1-1/(4D^2)}>\sqrt3/2 .
$$
Thus each active site has at most one minimum neighbor.

Each supported isolate $T$ has a unit normal $N_T=T-U$
from a support $U$. For every other isolate $Z$,
$$
                  N_T\cdot(T-Z)\ge TZ^2/2 .
$$
It follows that the supported isolates are in strictly convex
position and have at most $b$ minimum pairs among themselves.
For the latter, if a supported isolate $T$ had three supported
minimum neighbors, their rays in its inward semicircle would
have angular lifts $0,\xi,\ell$ with both gaps at least $60^\circ$.
The middle normal is between $\xi/2$ and $(\xi+\ell)/2$
because it strictly prefers its own ray. The opposite of $N_T$
is between $\ell-90^\circ$ and $90^\circ$. These intervals put
the two directions within $60^\circ$, impossible since the
middle normal differs from $N_T$ by at most $D+m<\sqrt3$.
This is the local normal argument, independent of hull size.
In particular if $i=0$, the minimum is rare. Thus
$$
                    i\ge1,\quad e\ge2,\quad j\ge4.            \tag{4}
$$

If $m\le w/\sqrt2$, then $m<\sigma$, so no active site has a
minimum neighbor by the triangle inequality using a mate.
At any unsupported site there are at most three supported
minimum neighbors. Indeed their normals have pairwise differences
at most $D+2m<\sqrt3$. Their angles therefore fit an open arc
shorter than $120^\circ$: lift around any member, so the two
extremes are less than $240^\circ$ apart and cannot use the
long way around. Each normal lies strictly in its own nearest-ray
cell. Four rays, separated by at least $60^\circ$, would require
the normal arc to cross two whole cells each of width at least
$60^\circ$. Thus if $i\le2$ the minimum count is at most
$b+3i+\binom i2\le n$. By (1) this small-minimum branch forces
$$
                       i=3,\qquad e=4,\qquad j=6.             \tag{5}
$$

Otherwise $m>w/\sqrt2$. All isolate pairs of length at most $w$
form a straight-line planar graph: a crossing quadrilateral
has some angle at least $\pi/2$, so an opposite diagonal at
least $\sqrt2m$. No edge can pass through another site.
Since the $b$ supported isolates are exposed, triangulation
gives at most $3(b+i)-3-b$ such edges (the collinear case is
immediate). Each active site has at most two isolate neighbors
within $w$, since three would put two rays at most $\pi/6$
apart and give squared separation at most
$(w-m)^2+4w^2\sin^2(\pi/12)<m^2$. Thus all pairs within $w$
number at most
$$
                 2b+3i-3+12=2n-3+i\le2n .
$$
Every such length is rich, so there is only one. A selected seam
junction is on the pivot side of its chord, the opposite unit
intersection being too far from the pivot. At span $z$ its
distance to the pivot is
$$
 u(z)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}\in(\sigma,w).
$$
This strictly increasing function forces all selected turns to
be equal, since their offsets must all be $m$.

We finish the marking reduction in this branch.

* For $e=4$ three equal turns are impossible. If every switch
  is marked, alternation from (2) would then make all turns
  equal, so the legs too have equal length. Otherwise both
  legs are marked. Reflection across the perpendicular bisector
  of $AF$ exchanges $A,F$ and $B,E$, by their interchanged
  distances and common side of $AF$. Let $v_1,\ldots,v_5$ be
  the oriented vectors above. Then $F-A$ is perpendicular to
  $v_1-v_5$ by this reflection. Expanding
  $F-A=v_1-v_2+v_3-v_4+v_5$ and projecting perpendicular to
  the mean direction of $v_1,v_5$ gives
  $$
    \sin((\alpha+\beta-\gamma-\eta)/2)
    =2\sin((\alpha-\eta)/2)\cos((\beta+\gamma)/2).
  $$
  If only an inner turn differs the right side vanishes;
  if only an outer turn differs the nonzero sine on the left
  is multiplied by a factor greater than one on the right.
  If none differ, all switches have the same length. These
  possibilities all contradict $e=4$ with three equal turns.
  Thus $j=4,i=1$, and both ordinary junctions are selected.
* For $e=2$ we have $j=6,i=1$ by (1). For $e=3$ we have
  $j\ge5,i\le2$. If neither leg is marked, all switches are,
  so at least three selected equal turns imply all four
  turns equal by alternation. Conversely if an ordinary
  junction is missing then $j=5,i=1$ and all four seams are
  selected. With all turns equal the switches have a common
  length and the legs have a common length. Thus in this
  $e=3$ case all switches are marked and neither leg is.

Together with (5), either **both ordinary junctions are
selected**, or exactly one is selected and
$$
           (e,j,i)=(3,5,1),\qquad
           \text{all seams selected and no leg marked}.       \tag{6}
$$

## 3. A scale for third-length contacts

We prove throughout the remaining cases that
$$
                        D+d>2,\qquad D/d<\varphi=(1+\sqrt5)/2 .
                                                                    \tag{7}
$$

First suppose there is no marked leg. We have just seen that
all turns equal some $\lambda$ and all switches are marked.
The active sites lie on a circle of radius
$R=D/(2\cos(\lambda/2))$: the successive forward steps turn
by $\pi+\lambda$ up to reflection. At least one terminal seam
is selected, say $S_B$ by reversal. It is the radial projection
of $B$ inward by $m$ by symmetry of its mates about the radius.
Indeed the seam midpoint is on the inward ray and $m<w<R$.
For $t=1-m/R$, the distance from $S_B$ to an active site at
distance $q$ from $B$ has square $m^2+tq^2$. Taking $q=D$
and then $q=BE=1$ gives
$$
      t=(1-m^2)/D^2,\qquad
      1/D^2<(S_B E)^2=m^2+t<1 .
$$
Thus $d>1/D>2-D$, and $D/d<D^2<\varphi$.

With a marked leg, both ordinary junctions are selected.
Take $AE=1$ by reversal. We use the quadrilateral calculation
of [2228 §3](../two-components-double-star-star-no-cuts-2228/theorem.md)
with a weaker bound sufficient also when both legs are unit
or when a base is unit. Write $x=AF,y=EB$, both at most one.
Set $A=(0,0),E=(1,0)$ with $F,B$ above the axis,
$\theta=\angle FAE,\ \rho=\angle BEA$. Then
$$
 \cos\theta=(x^2-p)/(2x),\quad
 \cos\rho=(y^2-p)/(2y),\quad
 BF^2=1+2p+2xy\cos(\theta+\rho)\le1.
$$
Hence $xy\ge p$ and $\cos\theta+\cos\rho\ge0$, so
$\theta+\rho\le\pi$. Both angles are strictly between
$\pi/3$ and $2\pi/3$.

We record the side convention used here and below. A point
of $K$ on or beyond ordinary side $AF$, in the closed exterior
half-plane, is strictly closer to each end than $AF$.
This is the local exterior comparison (1) of
[1963](../matching-junction-locality-1963/theorem.md) with
witnesses $B,E$ on the interior side: $AB=FE=D$ while
$AE,BF,BE\le1$. Likewise for $BE$. For a seam of length $z$
with midpoint as origin and pivot at height $H$ above it,
a point of $K$ at nonpositive height has squared norm at most
$1-H^2<z^2/4$ by the pivot disk, giving the same conclusion.
In particular the junction at each side lies on the polygon
side of its line, and an isolate with a given support lies
strictly in the polygon angle there. These comparisons do not
require selected junctions to be interior to the polygon.

Now put $\theta_0=\arccos(x/2),\ \rho_0=\arccos(y/2)$,
$a=\theta-\theta_0,\ c=\rho-\rho_0$ and
$u=(\theta+\theta_0)/2,\ v=(\rho+\rho_0)/2$.
The ordinary junctions are $X=(\cos a,\sin a)$ and
$Y=(1-\cos c,\sin c)$ by the side convention. Thus
$$
 p=4x\sin(a/2)\sin u=4y\sin(c/2)\sin v,
$$
and since they are actual isolates,
$$
 1-d^2\le1-XY^2=8\sin(a/2)\sin(c/2)\cos((a+c)/2)
       \le\frac{p^2}{2xy\sin u\sin v}\le\frac{2p}{3}.
$$
Here $u,v\in[\pi/3,2\pi/3]$. Consequently
$$
 d^2\ge(5-2D^2)/3>(2-D)^2,\qquad
 D^2/d^2\le\frac{3D^2}{5-2D^2}<1.618^2
$$
by (3), proving (7).

## 4. Active pairs and mixed pairs

Write *contact* for a pair at distance $d$. There are at most
$5-e$ contacts among active sites: they must be unmarked
candidates. Indeed $AC,D_0F,AF$ cannot be contacts by strict
diagonal sum against $EF,AB,CD_0$ respectively: both exchange
diagonals are at most one and (7) applies. If $CE=d$, strict
diagonal sum against $AB$ gives $AE>d$, hence $AE=1$. Thus
$X$ is selected. On the unit circle at $A$ the ray to $E$
is farther in angle from $AF$ than the ray to $X$, since
$EF=D>XF=1$. Both rays are inside the polygon angle between
$AF$ and $AC$ by the side convention. Therefore $CE<CX\le d$,
a contradiction: $X$ has just $A,F$ as supports. Reverse the
path to exclude $BD_0$.

At each active pin there are at most two supported isolate
contacts by the [middle-target theorem 1908](../golden-ratio-middle-contact-1908/theorem.md)
and (7). If there were three, a unit support of the middle
target in angular order would have to be a diameter mate of
one of the other two, impossible for an isolate. Conversely
at any unsupported isolate there are at most two contacts
with active sites having an isolate unit witness, by the same
test. When $j\ge5$ every active site has such a witness;
when $j=4$ at most one lacks it, as both incident junctions
would have to be absent. Thus the mixed count is at most
$$
                         12+2i+i\mathbf{1}_{\{j=4\}} .           \tag{8}
$$

## 5. The isolate contact graph

Every isolate pair has length at most $d$. We will show that
there is at most one contact among isolates when both ordinary
junctions are selected, and at most four in (6).

Here are the local geometric details, adapting
[2219, vacancy (15)–(16)](../connected-four-edge-backbone-with-leaves-2219/vacancy.md).
A disk of radius $d<1$ cuts any unit circle in a short arc
if there are at least two points of intersection with the disk.
In particular a short unit-circle arc with both ends in such
a disk has its open part strictly inside. Also a seam junction
$S_P$ is strictly closer to any point of $K$ than its pivot $P$:
in the unit lens of its two supports all heights towards $P$
are at most the junction height.

Neighboring pivots $P,Q$ along the path have
$$
                          S_P S_Q<2-D<d .                     \tag{9}
$$
This is geometric, even at unselected junctions. To check it
let $x,y$ be the turns, $r=\sin(x/2),s=\sin(y/2)$,
$u=u(z_x),v=u(z_y)$ the offsets. The two inward bisectors
point to the same side of $PQ$ by crossing of the other two
diameters. Expanding the distance and using
$2Du\cos(x/2)=p+u^2$ and its analogue gives
$$
  (S_PS_Q)^2=1-p+2uv\cos((x+y)/2).
$$
Now
$$
  \cos(x/2)-\sigma/u
  =\frac{\sigma r^2}{\cos(x/2)+\sqrt{1-D^2r^2}}
  \le\frac{\sigma r^2}{\sqrt3},
  \qquad
  \frac{\sigma(r^2+s^2)}{rs}\le\sigma(2/p+1)<\sqrt3 .
$$
For the latter use $rs\ge p/(8D^2)$ from (2) and
$\max(r,s)\le1/(2D)$. Subtracting products gives
$\cos(x/2)\cos(y/2)-\sigma^2/(uv)<rs$, proving (9)
since $1-p+2\sigma^2=(2-D)^2$.

In particular $S_C,S_{D_0}$ are strictly within $d$ of
every isolate. Indeed for $S_C$ only isolates supported by
$C$ require a check, by the seam comparison. They lie on
the closed $C$ arc bounded by $S_B,S_{D_0}$, both within
$d$ of $S_C$ by (9). The reverse argument applies to $S_{D_0}$.

### The two terminal seams

Put $AB$ horizontal with $A$ to the left, $C,E$ above the
line and $D_0,F$ below it. Then $X$ lies strictly above $AB$
and $Y$ strictly below it, whether selected or not. For
instance if $AX$ were directed on the $F$ side or along $AB$,
its angle from $AF$ would be at most the greater of the
deviations of $AF,AX$ from $AB$ on that side. The cosines
of both deviations exceed $AF/2$: for the first use
$BF\le1$ and $p>\sigma\cdot AF^2$, and for the second
$BX\le1$ gives cosine at least $D/2$. This contradicts
$FX=1$. From $B$ with $E$ in place of $F$ the same proof
puts $Y$ below.

At $A$ take positive angles from $AB$ toward $C$. The direction
of $S_B$ is strictly between those of $B$ and $X$. Indeed
$S_B$ is on the bisector from $B$ toward the midpoint of $AC$,
strictly inside triangle $ABC$. The angle of $AX$ is at most
$\arccos(D/2)<\pi/3<\angle BAC$. Since $CX<1=CS_B$ and
$AX=AS_B=1$, $AX$ is closer in direction to $AC$ than
$AS_B$ is.

**If $X$ is selected**, $S_B$ is strictly within $d$ of
every isolate, even if $Y$ is missing. It suffices to check
an isolate $Z$ on the $B$ arc from $Y$ to $S_C$. At $A$
all directions to points of $K$ have signed angles strictly
between $-\pi/2$ and $\pi/2$ by the unit disk at $B$.
If the signed angle of $AZ$ is no larger
than that of $AS_B$, the ray order gives $S_B Z<XZ\le d$
since $X$ is actual and $BX<1$. For the remaining portion
of that arc, each component is bounded by $S_C$ if applicable
or intersections of the arc with the ray $AS_B$, since $Y$
has negative angle. At any such intersection $Z_*$ one has
$\sigma<AZ_*\le1$ by $BZ_*=1$ and strict triangle inequality.
Hence $S_B Z_*=1-AZ_*<2-D$. The bound at $S_C$ is (9).
Short-arc clipping gives the strict bound throughout.
Reversal of the path fixes the ordinary junction $X$ and
gives the same conclusion for $S_E$.

If **both** ordinary junctions are selected, all six junctions
are now within $d$ of every isolate, strictly for the four
seams. For each isolate its closed $d$-disk therefore contains
all boundary arcs of $K$, with their open parts strictly
inside. By convexity it contains $K$, with its interior
strictly inside as well. The only possible isolate contact
is $XY$.

### Exactly one ordinary junction

In (6) every seam junction is actual and there is exactly one
unsupported isolate. An open supporting arc with both ends
selected contains no contact endpoint, by clipping. On an arc
with one missing end only the single nearest that end in arc
order, if present, can be an endpoint: all other singles are
strictly between it and the selected end.

If $X$ is selected, the seams cannot contribute by the terminal
and central comparisons. Thus contact endpoints among isolates
can only be $X$, at most one single at each of $B,E$ toward
the missing $Y$, and the unsupported isolate: at most four.

If $Y$ is selected and $X$ missing, the only possible isolate
contact of $S_B$ is with $Y$. Indeed its partner would need
support $B$, and on that arc the other end $S_C$ is strictly
closer, while $Y$ is within $d$. Moreover, **if $S_B Y=d$
then there is no single at $A$**. Such a single is on the
open unit arc from $S_B$ to the virtual $X$. Its positive
angle at $A$ is larger than that of $AS_B$, whereas $AY$
has negative angle. Both deviations are acute, so this single
would be strictly farther from $Y$ than $d$. Thus between
$S_B$ and the possible single towards $X$ at $A$ there is
at most one contact endpoint. Reverse for $S_E$ and $F$.
Besides these two allowances only $Y$ and the unsupported
isolate can contribute, again at most four endpoints.

In either case at most four isolate pairs are contacts, since
they are diameter pairs on these endpoints if present. For four
points, five equal positive distances are impossible: two
equilateral triangles sharing a side have the remaining two
vertices at distance $\sqrt3$ times that side. For fewer
points the count is immediate.

## 6. Total

With both ordinary junctions selected, the active bound and (8)
give
$$
       \mu(d)\le(5-e)+12+2i+i\mathbf{1}_{\{j=4\}}+1\le20.
$$
Indeed if $j=4$ then $i=1,e=4$; otherwise $i\le e-1$
and $e\le4$. With only one ordinary junction, (6) gives
$$
                         \mu(d)\le 2+12+2+4=20 .
$$
Both contradict richness at $n\ge20$. This proves the theorem.
$\square$

**Reproduction.** Run Python 3 with assertions enabled:
`python3 -IB verify.py`. Compare with [replay.txt](replay.txt).
The [supplement](verify.py) checks the scalar margins, the
six-letter diagonal-sum screen, and the count over all abstract
mark and junction masks satisfying the proved restrictions.
The argument does not enumerate point configurations.
