# Long connected diameter trees at the weak minimum gap

Let $S$ be $n$ distinct planar sites. Suppose the whole diameter graph,
apart from isolated vertices, is **one tree of graph diameter $t\ge5$**
(number of edges on a longest path). Normalize the second-largest
distinct distance to one. Put
$$
 D=\operatorname{diam}S,\qquad p=D^2-1,\qquad \sigma=D-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad m=\min_{X\ne Y\in S}XY .
$$
Here $XY$ denotes distance, and $\mu$ counts unordered pairs. Write
$d$ for the third-largest distinct distance.

**Theorem.** If $m\ge w$, then
$$
                    \mu(1)\le n \quad\text{or}\quad \mu(d)\le n.
$$
In fact $\mu(1)\le n+1$. Equality requires the active tree itself
to be a path with every candidate active unit present, both ordinary
junctions selected and no unsupported sites (definitions below).
A unit pair between diameter isolates forces $\mu(1)\le n$.

In particular there are at least two distinct lengths occurring on
at most $n$ pairs each, counting the diameter. There is no upper
bound on $n$, no prescribed hull size, no prescribed number of
distinct lengths, and no further condition on $d$. The boundary
$m=w$ is included; the proof does not cover $m<w$.

## 1. The active polygon

Call diameter endpoints active, the remaining sites inactive.
Write $a$ for the active count. All active sites are strictly exposed
by the disks of radius $D$ about their diameter mates. Disjoint
diameters cross by the strict diagonal-sum inequality. There are
$a-1$ diameters and $a\ge t+1\ge6$, so there are also nondiameters.
The strict seam bound below will give a distance less than one,
justifying the definition of $d$.

We use the order and active-unit tests of
[1964, §§1–3](../diameter-matching-support-budget-1964/theorem.md)
in the path notation of
[2101, §1](../high-deficit-forest-induced-budget-2101/theorem.md).
These tests precede any assumption on a third distance or its gap.
For clarity the precise consequences are:

* Order the oriented diameters by lifted cyclic indices
  $(x,y)$, $x<y<x+a$. Both coordinates are nondecreasing and
  each step advances one or both by one. A half-period interchanges
  the rows with a wrap, and has one simultaneous step: there are
  $a-1$ entries, with $a$ total coordinate increments. Start just
  after this step. The two rows then occupy disjoint consecutive
  blocks of the active polygon. The simultaneous step is the
  ordinary jump. Its two gaps are between the blocks.
* Omit the strictly intermediate mates in each pivot's fan,
  not the two extremes. These omitted letters are leaves. The
  remaining tree is an induced path $P_0,\ldots,P_t$ in path order:
  the nonleaves induce the same path before and after omission,
  and a longest path extends this spine by a leaf at each end.
  Write $r_0=t+1$ for the retained count. In cyclic order up to
  reflection its rows are the even indices increasing, then the
  odd indices increasing. There are $r_0-2$ **seams**
  $P_{i-1}P_{i+1}$ with common diameter mate $P_i$, and two
  **ordinary gaps** between rows.
* All active unit pairs, including those at omitted letters, are
  among the $r_0-3$ turn candidates and the two ordinary legs.
  A turn is a change in which coordinate advances; its candidate
  is the opposite diagonal of the three cells
  $(P,U),(Q,U),(Q,V)$, namely $PV$, up to row interchange.
  In the absence of omissions the turn candidates are precisely
  $P_jP_{j+3}$. The ordinary legs join the two ends of each row
  **within** that row. Thus the active unit count $e$ is at most
  $r_0-1$. No site has been removed from any multiplicity.

Each seam span $z_i=P_{i-1}P_{i+1}$ is strictly below one.
It is not a diameter, and there is a path edge disjoint from
the consecutive triple since $r_0\ge6$. This edge cannot cross
the seam, a side of the retained polygon. A unit seam would
force both diagonals against this edge to be diameters by
strict diagonal sums, making a cycle with the two incident
diameters at $P_i$.

Three disjoint diameters exist. Some two of their directions,
modulo $\pi$, are within $\pi/3$. Orient the corresponding
vectors that close and interchange heads in their sum. Both
new vectors cannot have length $D$, by acyclicity. Hence
$\sqrt3 D\le D+1$, so $D<\sqrt2$ and $D(D-1)<1$.

## 2. Supports and the exact unit count

Let $\mathcal K$ be the intersection of the closed unit disks about
the active sites. Its interior is nonempty: the center of an
axis-aligned bounding box lies within $D/\sqrt2<1$ of all sites.
Every inactive site lies in $\mathcal K$. The disks at omitted
letters hold strictly throughout the intersection of the retained
disks. Indeed the circle of radius $D$ about a pivot meets the
unit disk about any point of the retained intersection in a
short arc containing both extreme mates. The open arc between
them is strictly inside the disk. All the fan mates are on this
short arc, including its ends, by their order and diameter bound.

Every retained circle supplies a positive boundary arc. For a
retained center $Z$ choose a retained mate $P$. If $P$ has
only that retained mate, $P$ itself violates only the constraint
at $Z$. Otherwise let $R$ be the other retained mate of $P$.
With $l=1-1/D$ and $F=(1-l)P+lR$,
$$
 FR=1,\qquad FP=\sigma,\qquad FZ^2=1+lRZ^2>1,\qquad
 FV^2\le 1-l+l^2D^2<1
$$
for every other retained $V\ne P,R,Z$, using $PV\le1$ and
$RV\le D$. Moving the violating point toward a strict interior
point reaches the circle at $Z$ strict in all other disks.

These arcs are connected by intersection of short circular arcs.
There is no triple junction: the tight outward normals at such a
point would be in an open semicircle by strict feasibility, so an
intermediate normal's circle could have no local arc on either
side there. The arcs occur in center order: at an arc interior $X$
on the circle at $Z$ the reversed outward normal $Z-X$ strictly
exposes $Z$ on the retained polygon, and the normals rotate in
boundary order. Thus every gap of the retained order has a
unique junction in $\mathcal K$, and conversely. Call the active
unit neighbors of an inactive site its **supports**. It can have
zero, one or two, with two only at a junction. A selected junction
is one actually in $S$.

At a seam of span $z_i$ the junction has distance
$$
 f(z_i)=\sqrt{D^2-z_i^2/4}-\sqrt{1-z_i^2/4}
$$
to $P_i$: take the intersection on the pivot side of the chord,
as the other lies outside the unit disk about $P_i$. The function
increases strictly from $\sigma$ at zero to $w$ at one. Since
$z_i<1$ and $m\ge w$, **no seam junction is selected**.

Call a unit pair between inactive sites a cut. If there is a cut,
[the cut ledger](cuts.md) gives $\mu(1)\le n$. Otherwise let
$i,j,s$ be the counts of inactive sites having zero, two, one
supports respectively. Then
$$
 i+j+s=n-a,\qquad j\le2,\qquad
 \mu(1)=e+n-a-i+j\le n+1-(a-r_0)-i .
$$
Consequently $\mu(1)>n$ forces $a=r_0,\ i=0,\ j=2,\ e=a-1$.
In particular both ordinary junctions are actual sites; every
other inactive site is a single. From now on assume this saturation.

## 3. Two rotating rows

Identify sites with their vectors. The $a-1$ vectors
$$
 E_j=(-1)^j(P_{j+1}-P_j)\qquad(0\le j\le a-2)
$$
have length $D$, with tails on the even row and heads on the
odd row. After reflection if needed they rotate strictly
counterclockwise with total turn below $\pi$. Indeed each step
moves one endpoint forward in the strict convex order, strictly
rotating the chord in that sense; all vectors after the first
are on the same strict angular side of the first by signed
heights over the line $P_0P_1$. Each turn is less than $\pi/3$
by its seam chord $<1$.

For consecutive turns $\alpha,\beta$ the squared three-step length is
$$
 D^2-8D^2\sin(\alpha/2)\sin(\beta/2)\cos((\alpha+\beta)/2).
$$
The term subtracted increases strictly in either turn, since
$\cos(\alpha+\beta/2)>0$ and likewise with the variables exchanged.
Every three-step length is one, so the turns alternate
$\lambda,\rho,\lambda,\rho,\ldots$. Write $2x=\lambda+\rho$.
The direct rotation through $2x$ sending $P_0$ to $P_2$ sends
every $P_j$ to $P_{j+2}$ when defined, by rotation of all
successive displacements.

Take its center $O$ as origin, with $P_0$ on the positive real ray.
In complex coordinates, for some $r,R>0$,
$$
          P_{2j}=r e^{2ijx},\qquad P_{2j+1}=-R e^{(2j+1)ix}.
$$
Neither row can be stationary. The bisector of $P_0P_2$ gives
the two possible directions for $P_1$; the positive sign would
give $P_0P_3>P_0P_1$ since $0<x<3x<\pi$. Hence
$$
 \begin{aligned}
 r\sin x&=D\sin(\lambda/2), & R\sin x&=D\sin(\rho/2),\\
 D^2&=r^2+R^2+2rR\cos x, & 1&=r^2+R^2+2rR\cos 3x,\\
 p&=4rR\sin 2x\sin x .
 \end{aligned}                                                    \tag{1}
$$

If $a=2k$ is even, $k\ge3$, the ordinary legs give
$$
 2r\sin((k-1)x)=2R\sin((k-1)x)=1 .
$$
Thus $r=R$ and the turns all equal $x$. Since $2(k-1)x<\pi$,
the equality $\sin((k-1)x)=\cos(3x/2)$ forces
$x=\pi/(2k+1)$. A path step is, up to orientation, $k$ steps
on the regular $(2k+1)$-gon. Hence the active set is the regular
$H$-gon minus one vertex, $H=a+1$ odd, and its own second chord
rank is the actual second distance, one.

If $\mu(d)>n$ also, apply
[2224, §§3–4](../regular-path-fourth-distance-rarity-2224/theorem.md)
in this equal-second-rank case. Under both richness assumptions
its §3 allows at most two singles (the two specified extraordinary
arc positions), while its §4 gives at least $H$ extras in total
(the quantity $k+i+y$ in that note). Here there are no unsupported
sites and just two doubles, so at most four extras, impossible
since $H\ge7$. Thus $\mu(d)\le n$.

If $a=2k+1$ is odd, $k\ge3$, [the odd-row argument](odd.md)
gives $\mu(d)\le n$ using (1), with both selected ordinary
junctions essential to its third-distance test. This completes
the proof. $\square$

[verify.py](verify.py) gives supplemental exact checks; run
`python3 -IB verify.py | cmp - replay.txt` against [the transcript](replay.txt).
The proof is not an enumeration of path lengths or possible angles.
