# Three disjoint diameters and no unit pair off the active polygon

Suppose a finite set of $n$ distinct planar sites has exactly three
diameter pairs with all six endpoints distinct. Call these six sites
**active**, and write $A$ for their set. Normalize the second-largest
distinct distance to one and write $D>1$ for the diameter. Suppose
there is **no cut**, i.e. no unit pair with both ends outside $A$.
Write $\mu$ for multiplicity on unordered pairs.

**Theorem.** At least two distinct distances, including $D$, have
multiplicity at most $n$.

Here is the more precise assertion proved below. Suppose $\mu(1)>n$
and that at least one site has neither a diameter nor a unit neighbor.
Then the third-largest distinct distance $d$ exists, and

* for $D+d>2$, one has $\mu(d)\le n$;
* for $D+d\le2$, one has $\mu(d)\le\max(n,13)$.

In the second alternative only $10\le n\le12$ can still need a
separate argument. We use the general small-order classification
comparison specified below; it need not give rarity of $d$ itself.
With no unsupported site the theorem follows instead from
[the supported three-edge theorem](../three-supported-diameter-edges-1922/theorem.md),
which may give a short distance. If $\mu(1)\le n$ there is nothing to
prove. Henceforth assume both extra hypotheses.

## 1. The triangle of opposite pairs

Every active site is strictly exposed by the disk about its mate.
The diameters pair opposite active vertices since any two of them
cross by strict diagonal-sum comparison. Use pair names for lengths.
At any one of the three mate pairs, called a **vertex**, write
the cyclic order
$$
                P,T,Q,P',U,V,\qquad PP'=TU=QV=D .
$$
The triangle joining the three vertices has a **jump** on each
edge: the jump to the right of $T,U$ consists of the gaps $TQ,UV$
and has legs $TV,UQ$; on the left are $PT,P'U$ with legs $TP',UP$.
All six active sides are subunit: a unit side together with the
diameter avoiding both endpoint mate pairs would give disjoint
noncrossing edges with sum $1+D$, whereas the diagonals have sum
at most two. So $d$ exists. The only possible active unit pairs
are the six legs.

Let $k$ count the legs shorter than one. If $k=0$ the
[full-cross theorem](../full-cross-matchings-third-distance-rare-1923/theorem.md)
gives $\mu(d)\le n$ without further conditions. Assume $k\ge1$.
Use $F,S,E$ for jumps with two, one, zero unit legs, respectively.

We need the strict estimate
$$
           D\le2/\sqrt3,\qquad d\ge D/2,\qquad D^2<1+d^2.       \tag{1}
$$
The outward directed diameter unit vectors are exposing normals in
cyclic order; their successive turns over a half-period sum to $\pi$.
For a turn $\theta$ adding the two diameter vectors and regrouping
gives $2D\cos(\theta/2)\le2$ by the two legs; subtracting gives
$2D\sin(\theta/2)\le2d$ by the two sides. Use respectively a turn
at most $\pi/3$ and one at least $\pi/3$. Equality in the first
bound on $D$ forces every turn to be $\pi/3$ and every leg unit,
contrary to $k\ge1$. Now $3D^2/4<1$ proves the last assertion.

### Arcs and budget

Write $K$ for the intersection of the six closed unit disks about
$A$. These local facts use no cut. As in
[2031 §2](../three-edge-matching-two-cut-pairs-2031/theorem.md),
each support circle contributes one positive connected arc $C_M$
in cyclic active order, with the unit step toward its mate strictly
inside the other disks. Indeed that step is interior on a diameter
with both ends within one of each of the other four centers, and
within one of its mate. Feasible directions intersect short arcs.
Outward normals run in order and their negatives expose the
corresponding centers. A triple junction would give an intermediate
normal in an open semicircle, blocking both local directions of a
positive arc. Thus the only common points are the six junctions
at successive supports. No active site is in $K$. The same
positive-arc argument applies with any common radius if the radial
steps are strictly inside all other disks and the centers lie
outside the intersection.

The sites outside $A$ are $s$ **singles** (one unit support),
$j$ **selected junctions** (two unit supports), and a set $I$ of
$i\ge1$ **unsupported** sites. In particular the first two kinds
are precisely the sites on $\partial K$. The absence of cuts gives
$$
   n=6+s+j+i,\qquad \mu(1)=6-k+s+2j,\qquad
   6\ge j\ge1+i+k,\qquad k\le4.                              \tag{2}
$$

Write
$$
    X_1=J(P,T),\quad X_0=J(T,Q),\quad
    Z_1=J(P',U),\quad Z_0=J(U,V)
$$
for geometric junctions named by supports. On $C_T$ measure
signed tilt from $TU$, positive on the $Q$ side; on $C_U$ from
$UT$, positive on that same side. All relevant rays at either
center lie in the open mate semicircle, by the disk at its mate.
The order of increasing tilt is
$$
 \begin{array}{c|ccccc}
    T & V&X_0&U&X_1&P'\\
    U & P&Z_1&T&Z_0&Q .
 \end{array}                                                  \tag{3}
$$
The unit step toward a nonmate active is outside $K$ since that
active violates its own mate disk; the endpoints are then
identified by the neighboring centers' constraints. At each
center use the list of its singles with its selected endpoints.
Opposite endpoints $X_0,Z_0$ belong to the same jump, as do
$X_1,Z_1$. They are called **opposite junctions**. We call a
pair at $d$ a **tie**.

## 2. Exhaustive inventory outside $I$

For clarity we justify the local transfers used at three vertices.
These are not uses of general four-or-more-edge conclusions.

1. An intermediate point of a unit arc is strictly closer to any
   fixed site other than its center than the larger of the two
   endpoint distances, by cosine order in the mate semicircle.
   In particular for any $B\in K$ and a right jump with at least
   one unit leg,
   $$
       BX_0<\max(BU,BV),\qquad BZ_0<\max(BT,BQ).               \tag{4}
   $$
   For $TV=1$ compare at $T,V$ between the leg and the radial
   unit step: extending the step to the mate increases distance
   from $B$ since it lies within one of the center. Use $Q,U$
   if $UQ=1$. The reflected inequalities hold on the left.
2. Across a leg, e.g. on $C_T\times C_V$, the separation strictly
   decreases with each angular deviation from the leg, even
   when that leg is shorter than one. Both arcs are on the same
   side by (3) and cyclic order. For leg length $z$ the deviations
   $\alpha,\beta$ lie in $(0,\phi)$ with $\phi=\arccos(z/2)$
   by the two disks and nonadjacency of their supports. The squared
   separation is
   $$
      2+z^2+2\cos(\alpha+\beta)-2z(\cos\alpha+\cos\beta).
   $$
   Its strict decrease follows from
   $\sin(\alpha+\beta)/\sin\alpha>
     \cos\beta+\cot\phi\sin\beta\ge z$ by concavity, and symmetry.
   The nearest positions to the leg are $X_0,Z_0$ respectively.
   All actual list members on different arcs in this product are
   distinct and their distances at most $d$, so a tie requires
   the nearest actual position on each list.
3. Use the angular scan and junction locality of
   [1963, Theorem 1](../matching-junction-locality-1963/theorem.md).
   Here are the precise checks for the shorter polygon. The
   exterior comparison (1) there uses mates as witnesses on each
   active side, and the stated mixed unit/diameter witnesses on
   edges after inserting an exterior junction; it needs only
   active sides $\le d$ and all cross distances $\le1$.
   Disjoint unit-support edges at an exterior junction cross
   the competing diameters by strict diagonal sums, so it inserts
   across the side opposite the supports also on retaining just
   those two diameter pairs. Radial unit witnesses still see
   the pin and any inserted junction within one by convexity.
   The scan starts at a unit contact, and the required acute
   deviation for a $d$-ray follows from (1).
   In the interior-deletion step there, when a support of the
   tested junction is deleted, the removed triangle or quadrilateral
   lies in that support's **unit** disk: its vertices are at most
   two steps from that support, not necessarily within $d$.
   This suffices: the junction is not an active vertex, so would
   be strictly within one, impossible. Otherwise the two
   complete diameter pairs used in the exterior test survive,
   just as there. This verifies the locality proof at six active
   vertices without a subunit two-step assumption.

Consequently a single or junction can tie into $A$ only immediately
outside its unit-support block. A single on $C_T$ can tie a junction
only on $C_U$, or another single only on $C_U,C_V,C_{P'}$.
Junctions can tie only at offsets $2,3,4$ in the six-junction
cycle. This yields the following complete account.

* At most $k$ ties use a missing leg. At vertex $T,U$ count
  the active sides $P'Q,VP$ (called next chords), and flanks
  from the $T$-list into $P,Q$, and from the $U$-list into $P',V$.
  Each active side occurs once; each possible junction flank is
  counted at its appropriate support only.
* Count all cross-list ties at that vertex, writing $r$ for their
  number. Opposite junction ties occur at both ends of a jump
  and need be counted only once. All junction ties at offset
  two or four are covered at the common vertex of their jumps.
* The remaining boundary pairs are **specials**, between two
  singles on supports joined by a leg. By the product comparison
  a special requires neither junction of that jump selected.
  There is at most one special per jump: each product gives at
  most one, and the two products together would give disjoint
  noncrossing pairs on the strictly convex boundary with both
  diagonals at most $d$, impossible. There is no special on a
  full jump by the [full-jump lemma of 1939](../separated-missing-cross-legs-1939/theorem.md).
  Its local proof uses only the four active sites of the jump:
  equal diagonals $D$, unit legs, sides $x,y\le d$ with
  $xy=D^2-1$, the product comparison above and each single
  within $d$ of the adjacent non-support. All apply here.

The **vertex cost** below counts the first two bullets locally,
excluding missing legs, and initially counts opposite junction
ties twice globally.

## 3. Local controls and the case $D+d\le2$

There are at most two flank ties per list, one per flank by strict
monotonicity. A tie $P'Q=d$ requires $TP'=UQ=1$ by the acute
scan at both endpoints, leaving at most $X_0$ on the $T$-list
and $Z_1$ on the $U$-list. Indeed a unit step at $T$ strictly
past $TP'$ toward $V$ is farther from $Q$ than $P'$ is, so
only the endpoint supported at $Q$ can remain; reverse at $U$.
The other chord $VP$ reverses the exceptions. Thus when either
list is empty the vertex cost is at most two, since each chord
excludes the associated flank of the other list.

With both lists populated, no junction can tie a flank. We
spell out the comparison, allowing $PQ=1$. Suppose $X_0P=d$.
At $U$ write $w=UX_0\le d$, $u=UP$, $z=UQ$,
$\gamma=\angle TUX_0$, $\theta=\angle TUP$. The rays to
$X_0,P$ have negative tilt. We claim $\gamma>\theta$. For
$u=1$,
$$
 \cos\angle QUX_0=(z^2+w^2-1)/(2zw)<z/2
                    \le\cos\angle QUP
$$
by $PQ\le1$. If $u\le d$ and $\gamma\le\theta$, then
$\theta-\gamma\ge\pi/3$ since $PX_0=d\ge\max(u,w)$. This gives
$$
 TP^2-PX_0^2
   =D^2-w^2-2u[D\cos\theta-w\cos(\theta-\gamma)]
   >(D-w)(D+w-u)>0
$$
using $\gamma>0$, impossible. Now the entire $U$-list lies
above $UP$ in tilt. The unit step on $UP$ is at least $d$
from $X_0$ by convexity on this ray since $UX_0\le d$.
Every list member is then farther than $d$, impossible.
The other comparisons follow by reversal or exchanging mates.
In particular when both lists are populated and a next chord
occurs the cost is at most two: only that chord and one
cross-list tie can remain.

Every cross-list tie uses an extreme on each list by angular
comparison. Thus $r\le3$, since four ties would include
disjoint noncrossing pairs. A junction participates in at most
one such tie: for $X_0$ use the product $C_Q\times C_U$,
and similarly at the other three endpoints.

Call center $T$ good when $UP=UQ=1$ and bad otherwise;
likewise $U$ is good when $TP'=TV=1$. For a good center,
its singles cannot tie anything on the opposite list. For
example each $U$-position is strictly between $UP,UQ$ on the
unit circle there, both endpoints within $d$ of a $T$-single.

### The large deficit

Now let $D+d\le2$. In coordinates $T=(0,0)$, $U=(D,0)$,
take the two unit steps
$(\cos\alpha,\sin\alpha),(D-\cos\beta,\sin\beta)$.
For opposite weak tilt signs, their squared separation minus
$(2-D)^2$ is
$$
 2D(2-\cos\alpha-\cos\beta)-2(1-\cos(\alpha+\beta))
 \ \ge\ 2(D-1)(2-\cos\alpha-\cos\beta).
$$
Thus separation at most $d$ requires the same strict sign,
except possibly with both tilts zero. This exception cannot
arise in the following tests.

No opposite junctions can both be selected by (3); hence
$j\le3$. By (2) and $i,k\ge1$,
$$
            j=3,\quad i=k=1,\quad n=10+s.
$$
Exactly one junction per jump is selected, eliminating all
specials. At the sole unsupported pin, all junctions even as
geometric positions are strictly within $d$ by (4), so all
boundary sites are, by angular comparison. At most five active
sites can tie the pin: rename the missing leg $UQ$. If all six
lie on the circle of radius $d$ about the pin, $T,P',V$ form
a unit equilateral triangle, forcing $d=1/\sqrt3$. Then the
two distinct sites $U,Q$ each at unit distance from $P$ on
that circle are exactly its two equilateral companions, so
$UQ=1$, a contradiction.

A good center has no single since the two unit flank rays at
the mate have opposite signs and both flanks are within $d$ of
the single. Only $T,V$ are bad. A $T$-single must have
negative tilt by comparison with the unit ray $UP$, hence
forbids $Z_0$ and forces $X_0$. Similarly a $V$-single forces
$Z_0$. Thus at most one list has singles. Each vertex without
singles has cost at most two by the preceding controls: in the
two-list case each has one junction. At the remaining possible
vertex the cost is at most three: with both lists populated
one consists only of a single junction, so $r\le1$, and
junction flanks are excluded. Adding the missing leg gives
$$
                       \mu(d)\le 2+2+3+1+5=13.                \tag{5}
$$

For $n\ge13$ this suffices. For $n=10,11,12$ use only the
general spectra in [1937, “Orders through 13”](../no-unit-cut-third-rank-1937/finite.md),
not its four-endpoint conclusion. If only $D$ were rare,
there would be at most $1+\lfloor(\binom n2-3)/(n+1)\rfloor$
distinct distances, respectively $4,5,5$. The ten-site case
contradicts Erdős–Fishburn Theorem 1. At eleven and twelve
sites the extremal types of Amit–Claude v3 Theorem 28, as
listed and counted there, have respectively the regular
eleven-gon spectrum or one of
$(21,13,10,9,2),(20,12,10,10,3),(18,12,10,12,3)$,
and $(24,15,12,12,3)$ for twelve. Each gives at least two
rare distances. These classification inputs are used as in
that note, not independently re-proved here.

## 4. The case $D+d>2$: vertex bounds

We now have
$$
        d>2-D\ge2-2/\sqrt3>D/\sqrt2 .
$$
For any pin its tied targets therefore lie in a sector of width
less than $\pi/2$: each pair has angular separation less than
$\pi/2$, and one may unwrap about any one of the rays.
As in [2048, (10)](https://github.com/blakestone-x/math/blob/832f5351cac39e2f00109845ec79bfc93ca6d16c/Erdos-132-convex-lattice/three-diameter-edges-one-cut-2048/theorem.md),
if $B$ is intermediate between extreme tied targets $A_0,A_1$,
then
$$
      W\ne\text{pin},\quad WB\ge\max(WA_0,WA_1)
                 \quad\Longrightarrow\quad WA_0,WA_1>d .      \tag{6}
$$
Indeed with the pin at the origin the two inequalities place
$-W$ between the two internal angular bisectors, strictly
inside the sector. Thus $W\cdot A_i<0$. A unit witness for
$B$ seeing both extreme targets within one is impossible:
all three would be on two distinct common circles.

Assume both lists populated, with no next chord tied. Write $m$
for the combined number of singles on the two lists.

### Bad singles

A bad single cannot tie both its active flanks. We verify this
where a two-step chord can be unit. Suppose $B$ is a $T$-single
and $z=UQ\le d$. The radial unit step at $T$ toward $U$ is
strictly within $d$ of $Q$ by $TQ,UQ\le d$ and strict convexity.
Thus $BQ=d$ requires negative tilt, since the $T$-arc lies
strictly below $TQ$ in tilt. If $UP\le d$ the reverse is
needed for $BP=d$, so suppose $UP=1$.

Let $v=UB\le d$ and suppose $BP=BQ=d$. If $PQ\le d$, then
$$
 \cos\angle BUQ=\frac{v^2+z^2-d^2}{2vz}
   <\frac{1+z^2-d^2}{2z}\le\cos\angle PUQ .
$$
Here the first fraction increases strictly with $v$ since
$z\le d$. If instead $PQ=1$, choose coordinates
$$
 U=(0,0),\quad Q=(z,0),\quad P=(z/2,h),\qquad
      h=\sqrt{1-z^2/4}.
$$
The two candidates for $B$ are
$$
        (3z/4,h/2)\ \pm\ \sqrt{d^2-1/4}\,(h,z/2).
$$
The plus choice has squared norm
$d^2+z^2/2+2zh\sqrt{d^2-1/4}>d^2$.
For the minus choice
$$
   \det(P,B)=(1-z^2/2)\sqrt{d^2-1/4}-zh/2>0
$$
because after squaring this is $d(2-z^2)>1$, which follows
from $z\le d$ and $(\sqrt5-1)/2<d<1$. Thus in both cases
the ray $UB$ is strictly beyond $UP$ away from $UQ$ (all
three rays are in the same mate semicircle and $B,P$ are on
the same side of $UT$). Every $U$-position is then farther
from $B$ than $P$ is. This contradicts population of that list,
including if its only member is a junction.

### A full opposite tie

A tie $X_0Z_0=d$ on a full jump prevents a single on a good
row from tying both flanks. Here are the details of the local
trapezoid comparison of 2048 §4. Write $p=D^2-1,\delta=1-d^2$.
The isosceles trapezoid with bases $x=TQ,\ y=UV$, unit
legs and equal diagonals gives $xy=p$ and
$$
 d=\sqrt{1-x^2/4}+\sqrt{1-y^2/4}-\sqrt{1-(x-y)^2/4}
$$
by the two perpendicular bisectors. For
$f(z)=1-\sqrt{1-z^2/4}$ on $[0,1]$ use $f'(z)\le z/(2\sqrt3)$:
if $x\ge y$ integrate on $[x-y,x]$ and $[0,y]$, obtaining
$1-d\le xy/(2\sqrt3)$, and reverse otherwise. Hence
$\delta<p/\sqrt3$. But a good double-flank single at $T$
internally bisects the angle at $U$ of the two unit rays to
$P,Q$ by equal distances and the mate semicircle. Even
$PQ\le1$ gives a half-angle at most $\pi/6$ and thus, for
its distance $v$ from $U$,
$$
            \delta\ge v(\sqrt3-v)>p/\sqrt3,
$$
since $D-1\le v\le1$ and both endpoints suffice by concavity
and (1). This proves the assertion, also on the other row or
jump.

### The vertex ledger

We claim a cost of at most $2+m$ except for a possible excess
of one at a vertex between two $S$ jumps. Such an excess
requires exactly one good center and both its endpoint
junctions selected and tying across. The empty-list and
next-chord cases are already covered by §3.

* **Both bad.** Flanks cost at most $m$. If $r=3$, each
  list has a position used twice. These are singles since a
  junction participates at most once. A repeated $T$-single
  cannot tie even one flank: use (6) on the two $U$-positions
  and that flank, say $P$. An intermediate $U$-position is
  excluded by witness $U$, which sees the other two within one.
  If $P$ is intermediate, its mate $P'$ must see both positions
  beyond $d$, hence at unit distance, impossible as only
  $J(P',U)$ is common to these two supports. This saves at
  least one unit of $m$.
* **Both good.** Only junctions participate in opposite-list
  ties. Two such ties must be the opposite junction pairs:
  disjoint ties must cross. Any full opposite tie excludes
  double flanks by the preceding paragraph, and $r\le2$.
  If $r=0$ each row can have at most one excess flank over
  its single count. For $r=1$ not opposite, say $X_0Z_1$,
  one list consists of just the tied junction. In fact both
  tilts are negative. If the magnitude of the $T$ tilt is no
  larger than that of the $U$ tilt $\beta$, the ray $TZ_1$
  has magnitude of tilt strictly larger than $|\beta|$
  since $TZ_1<1$ (equivalently $2\cos\beta>D$).
  Every other $T$-position would be farther than $d$ from
  $Z_1$ by (3). Interchange the rows for the other ordering.
  Thus at most one excess flank is possible.
* **One good**, say $T$. Its participants are junctions,
  so $r\le2$. Only $r=2$ with a good double flank can exceed
  budget. Both $T$ junctions are then selected and tie across.
  If the right jump is full, the tie from $X_0$ must be
  to $Z_0$: for any other $U$-partner $W$, both $WV\le d$
  and $WX_1\le d$, yet $X_0$ lies strictly between $V,X_1$
  on the $T$ unit circle. This is impossible. Such a full
  opposite tie excludes the double flank. The same holds
  on the left, and a good center cannot be incident to $E$.
  This proves the claimed exception.

Opposite junction ties counted twice in this ledger will each
supply one credit, not two. In particular if a row participating
in the exceptional case has its opposite endpoint selected at
a jump as well, the corresponding tie must be the opposite
pair by the leg product in §2.

## 5. Unsupported sites and the last charges

A site of $I$ sees **at most two active sites** at $d$ in this
regime. Indeed the intersection of the $d$-disks about $A$
has all its supporting arcs positive. Check the radial step of
length $d$ on $TU$. For another center $W$, other than $T,U$,
one of $TW,UW$ is an active side and at most $d$, the other
at most one. Since $d>D/2$, squared distance from the step
to $W$ is at most
$$
  1-(1-d/D)(1-d^2)-d(D-d)<d^2.
$$
The strict comparison is $d(D-d)<D^2-1$, which follows from
$d>2-D>D/2$ and $2(2-D)(D-1)<D^2-1$. Distance to $U$ is
also strictly below $d$. Now use the positive-arc observation
of §1, ruling out triple junctions. All sites of $I$ belong
to this intersection.

For each pin in $I$ mark its intermediate tied targets in
angular order; by (6) the cost to targets outside $I$ is at
most $2i$ plus the marks on such targets. Count ties internal
to $I$ separately. A given target cannot be marked by two
distinct pins: use the other pin as $W$ in (6). An active
target having a unit neighbor off $A$ cannot be marked, by
the same comparison with that neighbor (which sees all
sites within one). A marked active target requires both
extremes to be unit neighbors of its mate by (6), since
that mate has only one diameter neighbor. Both extremes
cannot be active by the two-contact bound. A marked single
at $T$ needs $U$ as one extreme: its unit witness $T$ must
see both extremes beyond $d$, and they cannot both be unit
from $T$.

For a fixed pin $B\in I$, (4) puts every junction of every
non-$E$ jump strictly inside the $d$-disk about $B$. If both
endpoints of an arc are within $d$, then its entire interior
is strictly within $d$ by angular comparison. In particular:

* If there is no $E$, all of $\partial K$ is strictly within
  $d$ and so is $K$ by convexity. There are neither boundary
  ties at $B$ nor internal $I$ ties. The active contact bound
  gives the full $2i$ allowance.
* If a jump is $E$ and both its junctions are selected, they
  too are strictly within $d$ of $B$. More generally a single
  on the half of $C_T$ from the radial step toward $X_0$
  cannot tie $B$ if $Z_0$ is selected. Here is the argument
  for both assertions. A tied site $L$, either $X_0$ or
  such a single, is strictly exposed by the enclosing $d$-disk
  about $B$, so it inserts in active order between $U,V$.
  Indeed $TL=1$ crosses the two disjoint diameters $PP',QV$
  by diagonal sums, putting $L$ on one of the two sides
  adjacent to $U$, and its negative tilt chooses $UV$.
  A radial step itself is strictly within $d$ by strict
  convexity on $TU$. The exterior comparison of §2 puts
  the perpendicular projection of $L$ strictly inside $UV$.
  The farthest point from $L$ of the lens of the two $d$-disks
  at $U,V$ is the corner on the polygon side of $UV$:
  an antipodal smooth-arc maximum would point away from
  the other center. That corner is strictly nearer to $L$
  than the unit corner $Z_0$ on the same side. But $B$
  belongs to the lens, so $LZ_0>LB=d$, impossible.
  Apply this also after exchanging supports and mates.
  On the other hand a single toward $X_0$ also cannot tie
  if $X_0$ itself is selected, by comparison with the radial
  step. Thus a single tie requires both junctions of that
  jump absent.

We now total the costs. The baseline for $\mu(d)$ is
$$
                         6+s+k+2i\le n-1                       \tag{7}
$$
by (2), before specials, any exceptional vertex excesses,
additional unsupported charges and duplicate credits.
In particular one extra unit is always available.

### No $E$

There are $k=1,2$ or $3$ single-leg jumps. Since $j\ge3$
at most one jump can lack both junctions. For $k=1$ there
is no exceptional vertex, so a possible special fits (7).
For $k=2$ the sole possible exceptional vertex needs a
selected junction on **both** its single-leg jumps, ruling
out any special in that event. For $k=3$ we have $j\ge5$,
so no special. Each exceptional vertex has at least one
incident jump with both junctions selected; by §4 it uses
a duplicated opposite-junction tie. If there are $b$ such
vertices this gives at least $\lceil b/2\rceil$ distinct
duplicate credits. The net excess is at most one since
$b\le3$.

### With $E$

Here $k\ge2$ and $j\ge4$. If every $E$ has both junctions
selected, the strict boundary argument gives the same $2i$
allowance as without $E$. A special would then need another
jump of type $S$ with both junctions absent, impossible since
$k\ge3$ would give $j\ge5$. At most one vertex can be between
two $S$ jumps, and (7) suffices.

Suppose some $E$ lacks a junction. Then $4\le j\le5$ and
$k\le3$, hence there is exactly one $E$ and no vertex
between two $S$ jumps. The following useful saving applies
at an end of $E$ whenever the other incident jump is full
with both junctions selected. Both rows are populated;
both are bad; neither next chord is possible. The two
selected full endpoints can tie across only to each other
by the product test. Assign that possible opposite tie
solely to the *other* end of the full jump. Each list has
at most one further extreme available, so at this end
$r\le1$ after the assignment. The vertex therefore costs
at most $m+1$, saving a unit. When both ends of $E$ have
this property the two full jumps used are distinct.

* **$j=5$.** There is no special or active mark (every
  list has an endpoint). No single can tie an unsupported
  pin. Only the one selected $E$ junction can be marked,
  at most once. If $i=1$ this suffices. If $i=2$, necessarily
  $k=2$ and the other jumps are both full with both junctions
  selected; the saving just proved more than covers the
  one possible internal $I$ tie. These exhaust $i$ by (2).
* **$j=4$, one junction of $E$ selected.** Here $k=2,i=1$,
  the other jumps are full, and there is no special or
  single tie to the unsupported pin. Suppose $Z_0$ is
  selected on the right-hand $E$ and $X_0$ is absent.
  The only possible active mark is at a center with both
  incident junctions absent; there is at most one, and
  it must be $T$ or $Q$, the supports of $X_0$. If $T$
  is marked, one extreme is inactive and unit from $U$.
  This forces $Z_0$ itself, since no single or full-jump
  junction can tie the pin. Likewise if $Q$ is marked,
  using $V$. Thus the only possible junction mark and
  the only possible active mark cannot coexist: the same
  target at the sole pin cannot be both extreme and
  intermediate. One extra unit suffices.
* **$j=4$, neither junction of $E$ selected.** Again
  $k=2,i=1$. Every row has a full-jump endpoint and all
  four of these junctions are strictly inside the marking
  disk, excluding active and junction marks. There are at
  most two marked singles: at most one on each row, since
  the full endpoint is strictly inside and the $d$-disk
  cuts the unit circle in a short arc, and each marked
  row needs its distinct mate among the two extremes.
  A possible special costs one more. The two full-jump
  savings together with (7) cover all three.

This proves $\mu(d)\le n$ when $D+d>2$. Combined with (5)
and the initial reductions it proves the theorem. No
classification beyond the separately identified orders
$10,11,12$ is used in the new no-cut estimates. The attached
checker is an arithmetic and inventory diagnostic, not a
substitute for the geometry or for the imported classifications.
