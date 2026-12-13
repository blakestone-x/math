# A sharp pinned degree bound at every distance rank

Let $S$ be any finite set of distinct planar points, $X\in S$, and $d>0$.
Write $g$ for the number of distinct distances realized in $S$ strictly greater
than $d$. Count the targets
\[
 T=\{Y\in S:|XY|=d,\ \exists P\in S\text{ with }|YP|>d\}.
\]
In particular a witness $P$ is allowed to be outside $T$. At the $k$th
largest distinct distance, $g=k-1$.

**Theorem.** For $g=0$ the count is zero. For $g\ge1$ the exact maximum is
\[
 |T|\le
 \begin{cases}
 3g+1 & g\text{ even},\\
 3g   & g\text{ odd}.
 \end{cases}
\]
In the even case, equality is possible only for a regular $(3g+1)$-gon of
circumradius $d$ together with its center $X$, with no other sites.
No uniqueness assertion is made for odd $g$.

This is a bound on degree toward targets with a longer incident edge.
Without this qualifier one could put arbitrarily many sites on a short arc.
This is not a bound on the total number of occurrences of $d$ by that same
constant, nor an assertion about historical priority.

## 1. Small windows

Scale $d=1$ and use angular degrees about $X$. Write $m=|T|$ and suppose
$g\ge1$. A chord between targets is long (length strictly above one) exactly
when its minor angle exceeds $60^\circ$. Among directed differences between
target arguments in $(60^\circ,300^\circ)$ there are at most $2g$ distinct
values: each long length affords at most two.

Any arc of width at most $90^\circ$ contains at most $2g$ targets. For a
nonempty such list choose a median $Y$ and a witness $P$ as above. If the
whole list is at distance above one from $P$, it is contained in the
intersections of the given circle with at most $g$ circles centered at
$P\ne X$, as desired. Otherwise some target in the list is within one of
$P$, so its direction makes a strictly acute angle (or zero) with $XP$ by
the cosine rule. Hence the list's arc cannot contain the direction opposite
$XP$. The distance to $P$ therefore increases strictly from $Y$ to one end
of the list (if $Y$ is at the minimum, either end works). Including $Y$,
that side contains at least half the list and has distinct long distances.
This proves the bound.

Any semicircle, even closed, now contains at most $3g$ targets. Start at
the first target in its angular order. The first $60^\circ$ contain at most
$2g$; each later target gives a distinct long distance to the first.

## 2. Opposite windows

Choose a generic rotation of two opposite open arcs, written after rotation
as $(0^\circ,120^\circ)$ and $(180^\circ,300^\circ)$, with no target on
their boundaries. The mean number retained is $2m/3$. For $m\ge3g+1$
choose a generic rotation retaining at least $\lceil 2m/3\rceil\ge2g+1$.

Both windows must be occupied. Otherwise arrange the retained window first.
The remaining targets are in $(-60^\circ,0^\circ)$ and
$(120^\circ,180^\circ)$. If either of these gaps is empty, all targets fit
in a semicircle. If both are occupied, a target in the first gap sees all
retained arguments $\ge60^\circ$ at distinct long distances (angular
differences strictly between $60^\circ$ and $180^\circ$). A target in the
second gap does the same for the retained arguments $\le60^\circ$. Thus at
most $2g$ are retained, also impossible.

Let the two nonempty sets of arguments be $A,B$ in the stated order. Every
element of the real difference set $B-A$ lies in $(60^\circ,300^\circ)$,
so
\[
 2g\ge |B-A|\ge |B|+|A|-1\ge\lceil 2m/3\rceil-1.
\]
The middle inequality follows by traversing the sorted sum grid for
$B+(-A)$ from bottom left to top right, increasing one index at a time.
This proves $m\le3g+1$.

## 3. Rigidity at $3g+1$

Assume $m=3g+1$. All inequalities just displayed are equalities. In
particular $B-A$ consists of **all** the $2g$ possible directed long
differences: each long length occurs there in both directions, and none
corresponds to $180^\circ$. Thus this difference set is symmetric about
$180^\circ$. If both sets have size at least two, both are arithmetic
progressions of the same positive step $\lambda$. Indeed every increasing
lattice path through the sum grid lists the entire sumset in increasing order.
Switching the two steps in any elementary square must leave its intermediate
value unchanged; hence every adjacent increment in one list equals every
adjacent increment in the other.

We claim one retained window has target span greater than $60^\circ$, and
neither set is a singleton. If there is a singleton, the sum of the two
spans is strictly below $120^\circ$. The same holds if both spans are at
most $60^\circ$ and neither is a singleton, since the two progression
cardinalities sum to the odd number $2g+1$ and hence their spans differ.
In either case the symmetric difference set has span below $120^\circ$.
It follows that *all* long chords between targets have minor angle
strictly above $120^\circ$.

This last conclusion is impossible. Pick two targets separated by more
than $120^\circ$ (they exist from $B-A$). Their closed angular caps of
radius $60^\circ$ are disjoint and together cover $T$, since three
directions cannot be pairwise more than $120^\circ$ apart. Within each
cap any two directions are at most $120^\circ$ apart, hence at most
$60^\circ$ apart by the forbidden intermediate range. Across the caps
all separations exceed $120^\circ$: a point in the first cap is more
than $60^\circ$, thus more than $120^\circ$, from the second center,
and a point in the second cap is at most $60^\circ$ from that center.
Cutting the circle between these two disjoint caps, the real differences
from one list to the other therefore give at least $m-1=3g$ distinct
directed long angles, a contradiction.

Now $B-A$ is an arithmetic progression of $2g$ terms centered at
$180^\circ$, with step $\lambda$. In the wider progression inside a
retained window, the first positive integer multiple of $\lambda$ exceeding
$60^\circ$ occurs as a difference (and is below $120^\circ$). It belongs
to $B-A$, so $180^\circ/\lambda$ is a half-integer, and
$M=360^\circ/\lambda$ is odd. All directed long differences are therefore
multiples of $\lambda$, starting at the first such multiple above
$60^\circ$. All retained targets belong to a common rotated regular
$M$-grid. Some two are separated by $180^\circ-\lambda/2>120^\circ$
because $\lambda<120^\circ$. Every other target is separated by more
than $60^\circ$ from at least one of these two and hence lies on the
same grid.

The $g$ minor long angles are exactly the multiples of $\lambda$ strictly
above $60^\circ$ and below $180^\circ$. Consequently
\[
 g=(M-1)/2-\lfloor M/6\rfloor .
\]
For $M=6q+1,6q+3,6q+5$ this gives $g=2q,2q+1,2q+2$ respectively.
Since $M\ge m=3g+1$, only $M=6q+1=3g+1$ is possible; all grid sites are
occupied and $q\ge1$.

## 4. No extra sites in this equality case

Put $\theta=\pi/M$ (angles in formulas now in radians). An extra site
$Z\ne X$ of radius $r=|XZ|$ sees at least $3q$ vertices at long distances:
the opposite open semicircle contains at least $\lfloor M/2\rfloor$
vertices, and all are farther than one. Since $3q>g$, a tie makes the line
$XZ$ a symmetry axis of the polygon, by perpendicular bisection of a
chord. Even without this symmetry the farthest squared distance is at least
$1+r^2+2r\cos\theta$, while the largest allowed squared distance is
$2+2\cos\theta$. Thus $r\le1$; if $r=1$, the opposite ray must bisect a
gap, so the original ray hits a vertex because $M$ is odd. Hence $0<r<1$.

The smallest gap between consecutive allowed long squared distances
$4\sin^2(j\theta)$, $q+1\le j\le 3q$, is
$4\sin(2\theta)\sin\theta$: the successive gaps are
$4\sin((2j+1)\theta)\sin\theta$, and for $q+1\le j<3q$
the first sine argument lies in $[2\theta,\pi-2\theta]$, with the upper
endpoint attained. But the two largest distinct distances from $Z$ to
vertices are both long since the angular offsets from the opposite ray
are either $0,2\theta$ or $\theta,3\theta$, with $3\theta<\pi/2$.
Their squared gap is respectively $4r\sin^2\theta$ or
$4r\sin(2\theta)\sin\theta$, strictly smaller in either case. This
excludes extra sites.

## 5. Sharp examples

Use the center and all vertices of a regular polygon of radius one.
For $g=2q\ge2$ take $6q+1$ vertices: the long chord steps are
$q+1,\ldots,3q$. For $g=2q+1\ge1$ take $6q+3$ vertices: the long steps
are $q+1,\ldots,3q+1$. The indicated steps give distinct lengths and
there are no other long lengths. Each vertex has a long chord.

The accompanying exact integer check is optional: it verifies the example
and grid arithmetic over a finite range and enumerates small circular
subsets as a diagnostic. The proof does not use a finite cutoff.
