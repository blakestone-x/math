# Two nonstar diameter trees without cuts or selected seams, at every order

Let $\mathcal S$ be a finite set of $n$ distinct planar sites. Assume its diameter
graph, apart from isolates, consists of two trees each of graph diameter
at least three edges. Call their vertices **active**, the isolates
**inactive**. Normalize the second largest distance to one. Impose:

* **No cuts:** no two inactive sites are at distance one.
* **No selected seams:** no inactive site is at distance one from two
  distinct diameter mates of a common pivot.

Write $D>1>d$ for the three largest distinct lengths; the third exists
by §1. Write $\mu$ for unordered-pair multiplicity, and put
$$
 \sigma=D-1,\qquad p=D^2-1,\qquad \delta=1-d^2,\qquad
 \lambda=\delta/p.
$$

**Theorem.** If $\mu(1)>n$, then
$$
 \lambda\le 1/\sqrt3,\qquad
 \mu(1)+\mu(d)\le2n+1,\qquad \mu(d)\le n.
$$
In particular two different distances occur on at most $n$ pairs each.
The no-selected-seam hypothesis holds in particular at minimum
separation
$$
              m\ge w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
There is no restriction on $n$, the number of distances, the turning
angles, or the number of strict hull sites.

The proof is analytic. We use the local geometry of
[2354](../two-four-vertex-diameter-paths-no-cuts-all-orders-2354/theorem.md)
but not its finite search. The extra length of the paths is handled
by a single count at each active center, with a separate argument for
a suppressed mate in a three-spoke fan. Neither arbitrary selected
seams nor a star as one component are covered.

## 1. Diameter order, marks and actual population

Every active site is strictly exposed by a diameter disk at a mate.
Disjoint diameters cross: otherwise the two diagonals of their strict
quadrilateral would have sum greater than $2D$. Two mates of a pivot
have distance below one. In fact a diameter in the other component
crosses both spokes, putting the mates on the same side of its line.
Both mates are within one of both ends of that diameter. In coordinates
with these ends $(\pm D/2,0)$ their projections are strictly between
the ends; from the higher mate the other is strictly closer than the
farther end. This also supplies a length below one.

Use the lifted diameter order of
[1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md).
In cyclic active indices list oriented diameters $(x,y)$,
$x<y<x+a$ with $a$ the current active count, lexicographically including
all translates by $a$. The second coordinate never decreases by
crossing, and the steps are $(1,0),(0,1),(1,1)$ since every index
occurs on both coordinates. Half a period interchanges the coordinates
with the necessary shift. In our case there are two simultaneous
steps (**jumps**) in a half-period, one passage between the components
and one on returning to the flipped first component. Indeed, starting
just after a jump, the two coordinate ranges in a half-period are
disjoint, and precisely those steps start a new component; without
a jump the graph would be connected.

Suppress all strictly intermediate mates in diameter fans, keeping
the two extremes. By 1964 these $u$ vertices are distinct leaves:
an intermediate row between consecutive advances of its coordinate
cannot have another entry. Every nonleaf remains and has degree two,
so the two reduced components are paths, each on at least four
vertices since each original tree has at least two nonleaves.
Write $H$ for the reduced active polygon and $h$ for its size.
The suppression only compresses runs of equal single steps.
The two jumps are unchanged.

Each jump gives two opposite **ordinary sides** $WN,RS$ with
$WR=NS=D$; call $WS,NR$ the legs. In cyclic order the four
letters occur as $W,N,R,S$ up to reversal. In either path the
terminal edge at that jump consists of a leaf and its adjacent
pivot, called the two **terminal centers** there. The two ends of
each path give disjoint terminal pairs. Every terminal center
belongs to exactly one ordinary side. All other sides of $H$ are
**seams** between two mates of one pivot. Explicitly, in path order
$P_0,\ldots,P_{k-1}$, the seams are $P_tP_{t+2}$; the two parity
lists run along the two coordinates of the diameter word, since
successive single steps alternate in the reduced path.

An active unit pair is a **mark**. Its possible locations are the
two legs per jump and the unused corner at a switch between unlike
successive single steps, as in 1964 §2. In detail, orient the pair
so its row precedes its column in the lift. Any intervening diameter
between the last row entry and first column entry is disjoint and
noncrossing with the mark. Both exchange diagonals must be diameters
since their sum exceeds $D+1$. Monotonicity then leaves at most one
intervening entry, giving precisely the jump or switch alternatives.
The possible locations are distinct: the row end and column start
determine the passage, up to the half-period flip of the pair. A
reduced path of size $k$ has $k-3$ switch slots $P_tP_{t+3}$.
Inserting intermediate mates repeats steps without changing the
number of switches but **can change their letters**. Thus the number
of marks on the original actives is
$$
                         e=h-2-b,\qquad b\ge0,                 \tag{1}
$$
where $b$ counts unused original slots. All ordinary sides are low
(length below one): they are cross-component pairs, not the legs
at either jump. All original and reduced seam sides are low too.

Choose two disjoint diameters in each component. On the projective
circle of directions each consecutive gap $\xi$ satisfies
$2D\cos(\xi/2)\le D+1$ by adding oriented vectors and exchanging
heads, since two other diameters would give a cycle. Between
components the bound is two. At least two gaps change component, so
$$
       \arccos((1+1/D)/2)+\arccos(1/D)\le\pi/4 .
$$
As in 2354 §1 this gives $D<1.12$: at $28/25$ the cosine of the
sum is $(1325-\sqrt{159\cdot327})/1568<.7$.

Let $K$ be the intersection of the closed active unit disks. It
has interior since the active bounding box center is within
$D/\sqrt2<1$ of each active. By
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md),
suppression does not change $K$: the deleted constraints are
strict on the reduced intersection, by clipping the short fan
arc on the $D$-circle between extremes with a unit disk. Precisely
the retained centers give positive arcs, in their cyclic order
by the rotating exposing normals, with just two tight centers
at each junction. Write $J(AB)$ for the junction corresponding
to a side $AB$ of $H$.

At a seam of length $x$, take the two ends at $(\pm x/2,0)$
and its pivot at $(0,F_D(x))$, where
$$
                         F_c(x)=\sqrt{c^2-x^2/4}.
$$
The junction is $(0,F_1(x))$, the other intersection missing the
pivot disk. The pivot distance $F_D(x)-F_1(x)$ is strictly
increasing for $0<x<1$, hence below $w$. This proves the
minimum-separation sufficient condition, including equality.
Moreover the distance to this junction from any point within
one of both seam ends is strictly less than its distance to
the pivot, by the upper bound $F_1(x)$ on the ordinate.

Every inactive lies in $K$. On its boundary there are $s$ singles
(one active unit support) and $j$ actual junctions (two supports),
together called $E$. Only ordinary junctions can be selected, so
$j\le4$. The other $i$ sites, called pins, have no unit or diameter
partner. From now on assume unit richness. No cuts gives exactly
$$
 \begin{aligned}
   n&=h+u+s+j+i,&\mu(1)&=h-2-b+s+2j,\\
             3+b+u+i&\le j\le4 .                            \tag{2}
 \end{aligned}
$$
Thus at most one of $b,u,i,4-j$ is nonzero, and it is then one.
At least one jump is **full**, meaning both legs are marked and
both opposite junctions selected.

## 2. Scale and local comparisons

At a full jump write $x,y$ for the ordinary spans. The interchanged
$D,1$ distances to the ends of one base force an isosceles
trapezoid with $xy=p$ and height $F_1(x-y)$. The two inward
junctions are at distance
$$
              l=F_1(x)+F_1(y)-F_1(x-y)\le d
$$
by no cuts; outward choices miss the opposite disks. By
[2210 §4 (5)](../two-diameter-stars-one-occupied-jump-2210/theorem.md)
with both legs one and $0<x,y<1$,
$l\ge 1-p/(2\sqrt3)$. This uses only those six sites. Hence
$$
 \lambda\le1/\sqrt3,\quad D+d>2,\quad D^2<2d^2<1+d^2,\quad
                0<p<.255,\quad d>.86 .                       \tag{3}
$$
Indeed $(D+1)/\sqrt3<3-D$. If the two junctions tie (are at
distance $d$), then also
$$
                          \lambda>.48.                       \tag{4}
$$
For $F_1$ all nonconstant even coefficients are negative, and
$x^{2t}+y^{2t}\ge(x-y)^{2t}$ for integers $t\ge1$. Keeping
the quadratic term gives $l\le1-p/4$, proving (4) since
$1-l^2\ge p/2-p^2/16$.

We record the local rules used below.

* From a point of $K$ on or beyond a side line of $H$, on the
  closed exterior side, the distances to both ends are strictly
  below the side length. At a seam use the pivot disk: an
  ordinate $\le0$ in the seam frame gives squared norm
  $\le1-D^2+x^2/4<x^2/4$. For an ordinary side use
  [1963 comparison (1)](../matching-junction-locality-1963/theorem.md):
  the two opposite ends are on the inner side, diametral to
  the respective ends and within one of each other, the other
  end and the tested point. The same comparisons hold before
  suppression.
* Thus at a center $W$ its unit rays in $K$ lie inside the
  polygon angle. Order unit neighbors from the successor ray
  toward the predecessor. The list is: earlier active extension,
  predecessor junction, singles, successor junction, later
  active extension, omitting absent entries. The extensions
  are the marks immediately bracketing the diameter mates in
  cyclic order, at most one on either side by the switch/jump
  description. The earlier extension sees the predecessor at
  $D$, the later sees the successor at $D$, by the corresponding
  diameter cell. Distance to the predecessor strictly decreases
  in this list and to the successor strictly increases. These
  monotonicities put the entries in the stated order, including
  virtual junctions when bounding an arc. In particular the
  high active partners form a block: the contiguous mate block
  with at most its two immediate extensions. Use the original
  polygon for original marks and $H$ for retained marks; only
  the latter list is used to locate all the boundary arcs.
* A seam junction is controlled by its pivot as in §1. An
  ordinary junction is controlled by the two opposite ends:
  for a site distinct from and within one of both supporting
  centers, distance to the junction is **strictly less** than
  the larger distance to those controllers. This is 2210 §3 (3),
  using the two crossing diameters, one marked leg, the other
  at most one, and the inward order just proved. Every jump
  here has at least one marked leg by (2).
* Every retained active is visible at scale one: it belongs to
  a seam, and the unit disk centered at that junction contains
  all actives by membership in $K$ and all inactives by the
  pivot comparison. At an active or an $E$ site, a retained
  active target at $d$ must immediately flank the block of
  retained active high partners (diameter or unit). Indeed
  apply the acute scan of
  [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md)
  from a diameter or a unit support, respectively, using (3).
  An intervening low visible ray would force the later distance
  strictly smaller. A forward-ray target is excluded by strict
  exposure. The order is the polygon order: for an exterior
  site, adjoining it preserves exposure of every active, so
  only the side where it inserts interrupts the far chain;
  both ends there are strictly too close by the first rule.
  Use the same comparison on a side line. For active-active
  pairs **before** suppression the scan still applies on the
  entire polygon, since every active is visible at scale $D$.
* On a unit arc at any center, two entries within $d$ of a
  partner put all intermediate entries strictly within $d$:
  its $d$-disk clips the circle by a short arc. This is used
  for virtual as well as actual bounds.

Pins cost at most $2i$ ties. In fact $i>0$ implies $i=1$,
$u=b=0,j=4$. All junctions, even virtual, are strictly within
$d$ of that pin by control, and so are the intervening singles.
There are at most two active ties by the local proof of
[2169](../no-active-third-distance-mark-2169/theorem.md)
through the three-disk cap: (3) gives its numerical hypotheses.
A middle active tie would force a diameter $UX$ and a site $Z$
with $UZ=1,XZ\ge1$, the common unit disks of $U,X,Z$ having
intersection of diameter at most one. If $Z$ is not in the
other component, a diameter of that component lies in the cap.
Otherwise $Z$ has two cross-component marks, impossible since
the four leg positions form a matching. This replaces the
third-component argument at the end of that proof.

## 3. A shared slot for active and supported contacts

For now count only ties among $H$ and $E$, always at the
**original** $d$. Write $b'$ for the number of unused slots on
the reduced active polygon, so $b'=b$ when $u=0$. For $u=1$
we will check $b'$ and the additional ties in §6.

First consider a tied active pair $YX$. The following argument
works on either the original or reduced polygon. Test the flanks
at both endpoints. If the immediately adjacent high partner on
the way toward the mate block is a diameter at both ends, this
is an unused mark slot: orient the two blocks as in §1. The
last row and first column then differ by one in each coordinate,
so the passage is simultaneous or via the one other corner.
If not, suppose $XW=1$ with $Y,W$ consecutive, reflecting so
$Y$ precedes $W$. Here $X$ is the **later** extension at $W$,
since the earlier one has distance $D$ to $Y$. Hence for
**every** mate $T$ of $W$ the four sites occur as
$Y,W,T,X$ in cyclic order. The strict diagonal sum gives
$$
                    YT+WX>YX+WT=d+D>2.
$$
Since $WX=1$, this forces $YT=D$. Thus every mate of $W$
is also a mate of $Y$, and $W$ is a leaf: two common mates
would make a cycle. The reflected reading gives the same
conclusion.

On the reduced polygon $W$ must therefore be a terminal
leaf, $WY$ its seam, and $X$ its leg partner across the jump.
In the unit list at $W$, any $W$-single or the selected
junction on the ordinary side comes before $X$ and sees $Y$
within $d$ (no selected seam). By strict monotonicity
$YX<d$ if any such entry exists. Thus this fallback active
pair can count only with the list of singles empty and the
ordinary junction absent. There is at most one such pair
per center. If a pair has two possible charges choose one.

Assign each tie from a single to an active to its supporting
center. The only targets are that center's two neighbors in
$H$, at most once each by monotonicity. A tie from an actual
ordinary junction to an active must be to the outside neighbor
at one of its ends, by the same flank rule. Charge that end.
Again it must have an empty list of singles: any single
there is farther from the outside neighbor than the junction
and within $d$ of that neighbor. There is at most one such
charge at a center, and it requires the junction present,
opposite to the fallback active pair.

Consequently besides at most $b'$ unused marks, a center
with $s_W$ singles costs at most $1+s_W$: one if empty, two
otherwise. If nonempty it attains this allowance only with
exactly one single tying both neighbors, called **tight**.
We now identify two reasons to save a unit of the allowance.

## 4. Debits at terminal pivots

Read a path from either end as $A,B,C,F,\ldots$ and let
the ordinary side at $B$ be $BS$, opposite $AN$, so $AB=NS=D$.
The neighbors of $B$ are $F,S$. The terminal mark for this
reading is $AF$. It is the same mark at both ends of a
four-vertex path.

We claim:

1. If $AF$ is absent the slot at $B$ saves at least one.
2. On a four-vertex path, if there is a single at each of
   its two pivots, at least one of their slots saves one.

We give the tightness calculation, adapting 2354 §5 so it
does not require that $C$ or $F$ end the path. Put $a=BF$,
$y=BS$, $l_a=AF$, $l_y=AS$; the two readings are indexed
separately even if the lengths coincide. For $z=a,y$ define
$$
       b_z=\arcsin\frac{z^2+\delta}{2z},\qquad
       c_z=\arcsin\frac{z^2+D^2-l_z^2}{2Dz}.
$$
If $B$ is tight, split its polygon angle at the single ray
and at $BA$ in turn. The cosine law gives
$$
                       (b_a-c_a)+(b_y-c_y)=0.                \tag{5}
$$
Here the inverse sines are used only under tightness, so
both arguments are in $[0,1]$. When $l_z\le d$,
$$
 c_z-b_z\ge\sin c_z-\sin b_z
   \ge \frac{p-\sigma(z^2+\delta)}{2Dz}
   \ge\frac{\sigma}{2d}.
$$
In either reading since $l_z\le1$,
$$
 \sin b_z-\sin c_z\le
       \frac{\sigma}{2D}(z-c/z),\qquad
       c=(D+1)(1-D\lambda)>.748 .
$$
The last bound follows from (3) at $D=1.12$, since
$(D+1)(1-D/\sqrt3)$ is decreasing. A positive difference
requires $z^2>c>\delta$, so $\sin b_z\le1/(2d)$ and
$\cos b_z>.8$. Its angular difference is thus at most
$\sigma(1-.748)/(1.6D)<\sigma/(2d)$. This precludes (5)
if either leg reading is below one. In addition, neither
span can be at most $.70$: its negative difference would
dominate any positive one since
$.70-.748/.70+(1-.748)/.8<0$.

If $AF$ is absent this excludes tightness at $B$.
When $B$ has no singles, a fallback active pair there
is impossible since $B$ is not a leaf. Nor can $F$ tie
$J(BS)$: it is within one of $B,S$ and low to both
controllers $A,N$. Indeed $FN$ is not a leg since the
two terminal pairs in each path are disjoint. This proves
the first claim.

If both pivots of a four-vertex path were tight, $AF=1$
and $AC,BF>.70$. But with $\alpha=\angle ABC$,
$\beta=\angle BCF$,
$$
         p=D^2-AF^2=2(AC)(BF)\cos((\alpha+\beta)/2)>.49.
$$
Both angles are $<\pi/3$ by the seam lengths. The identity
follows by putting $B=(0,0),C=(D,0)$,
$A=D(\cos\alpha,\sin\alpha)$ and
$F=D(1-\cos\beta,\sin\beta)$; they are on the same side
of $BC$ by crossing of $AB,CF$. This contradicts (3)
and gives the second claim.

## 5. Internal ties of the supported sites

First, junctions at **adjacent pivots** of a path are
strictly within $d$ of each other, whether selected or not.
Use the same frame $A,B,C,F$ for any consecutive four
vertices. With $x=AC,y=BF$, put $t_z=F_D(z)-F_1(z)$.
The two junctions are displaced from $B,C$ by $t_x,t_y$
toward each other at angles $\alpha/2,\beta/2$ on the
same side of $BC$. Each horizontal displacement is at least
$\sigma$, since
$$
     t_z F_D(z)/D=\frac{p F_D(z)}{D(F_D(z)+F_1(z))}\ge\sigma
$$
by $F_D(z)\ge D F_1(z)$. Each displacement has length
$<2\sigma/\sqrt3$ by rationalization (or differentiate
$F_D(z)$ in $D$). Thus the horizontal order stays strict
and each transverse part belongs to $[0,\sigma/\sqrt3)$
since $\sin(\alpha/2)=x/(2D)$ and likewise at $y$.
The squared junction separation is below
$$
       (1-\sigma)^2+\sigma^2/3<1-p/\sqrt3\le d^2             \tag{6}
$$
using $0<\sigma<.12$.

For a single to tie an $E$ partner, one bound of its arc
must be farther than $d$ from that partner by short-arc
clipping. A selected junction cannot be such a bound.
An unselected junction can serve only when one of its
controllers supports the partner. Moreover, on either
side a farther actual unit extension can be used instead
of that bounding junction to prevent the tie if the
extension sees the partner within $d$.

**Two singles.** At each end one may use a protected
bound on any incident ordinary side. If unselected,
$j=3$, so all legs are marked. Its active extension is
within $d$ of the other single unless that single is
supported at the extension itself. In that latter case
the other single is at the opposite ordinary side, which
is selected, and its seam pivot belongs to the other
path from the first support. Thus the other single has
both bounds within $d$ of the first, ruling out a tie.

It follows that each support must be the pivot of a seam
at the other support; in particular they are adjacent
nonleaves in one path. If one support $U$ is not a
terminal center, its arc is bounded by two seam junctions
at the two mates of $U$. Both are strictly within $d$
of the junction with pivot $U$ by (6). Thus the $U$-single
is strictly within $d$ of that junction, ruling out the
required far seam bound for the other single. The two
supports must therefore be terminal pivots adjacent in
their path, possible only for a four-vertex path.
There is at most one such pair per path: at each pivot
the ordinary bound (or unit extension) is within $d$ of
the other single, so only the extreme single toward the
seam can tie, by clipping.

**Single and ordinary junction.** Write the junction as
$J(RS)$ with opposite side $WN$. The single must be at
$W$ or $N$ by control. Take $W$ with $WR=D$, interchanging
as needed. If the ordinary bound $J(WN)$ is present,
its other bound must be a seam with pivot $R$. This
requires that $W$ be the terminal leaf: if $W$ is the
pivot, the opposing leaf $R$ is not a seam pivot.
In the path reading $W,R,C,F,\ldots$, a mark $WF$
would give a unit extension on the seam side, with
$F$ within $d$ of $J(RS)$ since $F\notin\{R,S\}$.
Thus the terminal mark must be absent. Only one single
can tie for this reading, the extreme toward the seam.

If $J(WN)$ is absent then $j=3$ and all terminal marks
are present. The seam side is still protected, either by
the terminal mark for a leaf or by its seam controller
for a pivot. This permits at most one single at each of
$W,N$, toward the missing junction.

**Two ordinary junctions.** They must be opposite by
control, since distinct ordinary sides are disjoint.
Let $q$ count these pairs at $d$; then $q\le j-2$.
If $q=2$, no single can tie any of the junctions.
Indeed if $J(RS)$ ties $J(WN)$ and a $W$-single,
the two targets on the unit circle at $W$ are symmetric
about the ray to $J(RS)$. Both target rays and this
ray are acute to $WR$ by the diameter bound, so it is
the inner bisector. The intermediate unit point belongs
to $K$ by clipping. The junction $J(RS)$ lies strictly
between $W$ and that point, since it is low to $W$.
Both ends are within one of $S$ (the leg $WS\le1$),
contradicting $SJ(RS)=1$ by strict convexity.

**Adding the accounts.** Let $v$ count path-end readings
with missing terminal mark; it counts two for a
four-vertex path with that mark missing. Let $t$ count
such four-vertex paths, and $r$ count four-vertex paths
with their mark present and a tie between pivot singles.
By §§3–4, active-active and active-$E$ ties in the
retained set cost at most
$$
                     h+s+b'-v-r.
$$
These debits are disjoint: the two pivots of each path
are distinct, and the $r$ debits are on paths not counted
by $v$. Inside $E$ the respective counts above give
$$
                  (r+t)+(v+2[\,j=3\,])+q.
$$
For $q=2$ replace the middle summand by zero. Thus the
total retained count on $H\cup E$ is at most
$$
 H_d\le h+s+b'+t+q+2[\,j=3\,]-v[\,q=2\,].                   \tag{7}
$$
When $u=0$, $b'=b$, $t\le b\le1$, and $t=0$ if $j=3$.
Since $q\le j-2$, adding $2i$ pin ties gives
$\mu(d)\le h+s+3+b+2i$, as needed by (2).

## 6. A three-spoke fan: restoring the actual site

Suppose $u=1$. By (2), $j=4$, $b=i=0$. Write $M$ for
the suppressed mate, at pivot $O=P_o$ of its reduced
path $P_0,\ldots,P_{k-1}$, and write $L=P_{o-1}$,
$R=P_{o+1}$. Thus $L,M,R$ are consecutive in the
original polygon up to reversal, $M$ is a leaf, and
$1\le o\le k-2$. Do not apply a pendant-only pruning
estimate here: $L,R$ need not be leaves.

Inserting $M$ changes the advance $L\to R$ at fixed $O$
to $L\to M\to R$. All original switch and jump slots
are marked. The only absent reduced marks are
$$
       P_{o-2}R\quad(o\ge2),\qquad
       LP_{o+2}\quad(o\le k-3),                               \tag{8}
$$
since their original slots instead use $M$ in place of
$R,L$ respectively. Here $b'=[o\ge2]+[o\le k-3]$,
and $b'+t\le2$ (when $k=4$, $b'=1$ and $t=1$).
In particular $M$ need not have been free of active units.

There is no active tie involving $M$. Apply the original
active-pair argument in §3: there is no unused original
mark. The charging leaf $W$ cannot itself be an endpoint
of the tie, so if the tie involves $M$ then $W\ne M$.
Every other leaf is terminal, with its unit extension
across the jump and its ordinary junction selected.
As in §3 the junction rules out the tie by strict
monotonicity, also if the neighbor tested is $M$:
the junction is low to $M$ by strictness of the deleted
disk. The angular order here is on the original polygon.

For $Y\in E$ with $YM=d$, either $YL$ or $YR$ equals one:
if both were within $d$, the $d$-disk about $Y$ would
contain $M$ strictly, by short-arc clipping on the
$D$-circle at $O$. Both cannot be unit by the absence
of selected seams. There is at most one such $Y$ per
support $L,R$: distance to the original adjacent vertex
$M$ is strictly monotone on the unit arc. Thus restoring
$M$ adds at most two ties.

The required bound is now $\mu(d)\le h+s+5$ by (2).
Combining the last paragraph with (7), an overrun would
require simultaneously
$$
                 q=2,\quad b'+t=2,\quad v=0
$$
and equality throughout the slot counts and both
restoration charges. In particular $t=0,b'=2$, so by
(8) we have $3\le o\le k-4$; otherwise one missing
mark would be terminal. Both $L,R$ are nonterminal
centers, outside any four-vertex path. Neither has a
debit. Neither has a fallback or an ordinary junction.
To attain its slot each must therefore have exactly
one single, and that single ties both its neighbors in
the reduced polygon. Thus the two restored charges are
at actual sites $Y,Z$ with
$$
                 YL=ZR=1,\qquad YM=YR=ZM=ZL=d.               \tag{9}
$$
Indeed $L,R$ are neighbors in $H$, and each restored charge
needs the corresponding single by the preceding paragraph.

Use coordinates about $O$, with $L,M,R$ in directions
$0,2\beta,2\alpha$ on the radius-$D$ circle. We have
$0<\beta<\alpha<\pi/6$ and $2D\sin\alpha<1$ since
$LR<1$. Interchanging the two sides and the two sites
of (9) if necessary, take $\beta\le\alpha/2$.
The ray to $Y$ bisects the directions to $M,R$ internally
by equality and the acute angles from the diameter bound.
Write $\theta=\alpha+\beta<\pi/4$ and $z=OY\le1$.
Then
$$
 z^2-2Dz\cos\theta+p=0,\qquad
 z=\frac{p}{D\cos\theta+\sqrt{1-D^2\sin^2\theta}} .
$$
This is the smaller root because the polynomial is
negative at one ($2\cos\theta>D$). Subtracting $YM^2$
from $YL^2$ now gives
$$
 \lambda=\frac{4D\sin\alpha\sin\beta}
               {D\cos\theta+\sqrt{1-D^2\sin^2\theta}}
          <\frac{2\sin(\pi/12)}
                  {1/\sqrt2+\sqrt{1-1.12^2/2}}
          <.4.
$$
Both jumps are full and $q=2$, contradicting (4).
This proves $\mu(d)\le h+s+3+b+2u+2i$ in all cases.
By (2) this is exactly the claimed joint bound.
Unit richness then gives $\mu(d)\le n$; if the unit
length is rare, it suffices itself. The diameter is rare
because its graph is a forest. $\square$

## Reproduction and scope

The [diagnostic](verify.py) checks original and reduced
diameter words, the shared-slot incidence test, the fan
restoration and numerical margins. Run **python3 -IB verify.py**
with assertions and compare [replay.txt](replay.txt). The two
relative orientations for each ordered pair of path sizes 4
through 12 give 162 words; the checks include 972 restored
fans and 4,050 reduced masks. Singleton defects in either path
are included by interchanging the ordered paths.
These tests are not an order cutoff. The proof above does
not use an exhaustive search, a finite palette or the
fixed-order seven-site obstruction of
[2302](../n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md).
Linked local results are at
[3721b431](https://github.com/blakestone-x/math/tree/3721b431319795bfb872531e96dc952f964d8947/Erdos-132-convex-lattice).
No claim is made here for the general planar problem.
