# Three short ranks force a large circular set: an explicit finite regime

Let $S$ consist of $n$ distinct planar points. Normalize the second
largest distinct length to one, let $D>1$ be the diameter, put
$p=D^2-1$, and let $m$ be the shortest distance. Write $A$ for
the diameter endpoints, $B$ for the other sites having a unit
neighbor, $H=A\cup B$ and $i=n-|H|$. A rare distance is a positive
length occurring on at least one and at most $n$ unordered pairs;
write $\mathcal R$ for their number.

**Theorem.** Suppose
\[
        n\ge 10^{33},\qquad i\le 10^{-25}n,\qquad
                             p\le 3m/2 .                         \tag{1}
\]
Then either one of the three shortest distinct distances is rare,
or $\mathcal R>n/100$. In particular there are two different rare
distances. No hypothesis on the diameter graph or the multiplicity
of the second-largest distance is made.

We give a finite argument using the
[explicit two-circle estimate of 1962, §1](../low-diameter-matching-linear-rarity-1962/theorem.md)
and [the angular rigidity theorem of 1957, Theorem A](../sharp-chain-angular-rigidity-1957/theorem.md).
The short-rank argument does not require a general inverse theorem
for point sets with few distances. The numerical constants are
sufficient, not sharp.

## 1. Two local scales

Fix $K=10^{20}$. At each $X\in H$ choose one partner $P_X$, a
diameter mate for $A$ and a unit neighbor for $B$. Set
$\ell_X=|X-P_X|$ and $\nu_X=(X-P_X)/\ell_X$. For all sites $Y$,
\[
   2\ell_X \nu_X\cdot(Y-X)
             \le D^2-\ell_X^2-|Y-X|^2\le p,\qquad
   \nu_X\cdot(Y-X)\le 3m/4 .                                    \tag{2}
\]
Within $A$ and within $B$ the chosen normals are strictly
exposing, since the partner disk contains the entire respective
class. In particular any line has at most four points of $H$.
No claim of strict exposure of $B$ in $S$ is needed.

In either class a subset of diameter at most $d$ has size at
most $1+\pi d/m$. Indeed, for at least three sites its own
convex polygon has perimeter at most $\pi d$ (integrate projection
widths over a half-turn) and side lengths at least $m$. The
smaller cases are immediate. Thus $(n-i-2)m\le\pi(D+1)$.
As $m\le1$ gives $D\le\sqrt{5/2}$, we have $m\le10/n$ and
$D\le1+3m/4$. In particular more than three distinct distances
exist: if there were at most three lengths, every site outside a fixed pair would be one
of at most $2\cdot3^2$ intersections of circles about that pair.

For $s\in\{3,1000K\}$ call $X\in H$ exceptional at scale $s$ if
some $Y\in H$ within $sm$ of $X$ has chosen normal making angle
greater than $1/100$ radian with $\nu_X$. We claim that
\[
              \#\{\text{exceptional sites at }s\}
                          \le12\,000\,000(s+1).                  \tag{3}
\]
Here is a pointwise normal-net argument, in the spirit of the
[near-support localization in 1872, §2](../joint-shortest-second-longest-multiplicities-1872/theorem.md).
For such a pair the angle is smaller than $\pi/2$, since
\[
 |\nu_X-\nu_Y|\le sm+D+2(D-1)<1.01 .
\]
Take $2048$ equally spaced directions and select in advance one
site maximizing the projection in each direction. A net direction
lies in the middle third of the short arc of these normals,
since $2\pi/2048<1/300$. It has the form
$a\nu_X+b\nu_Y$ with $a,b>0$ and $1/2\le a/b\le2$, by taking
sines of the two subangles. Write $W$ for the selected site.
The two projections of $W-X$ on the normals are bounded above
by $3m/4$ and $(s+3/4)m$ by (2), and their combination with
coefficients $a,b$ is nonnegative. Thus their absolute values
sum to at most $3(s+1)m$. Inverting the pair of projections
with determinant of magnitude at least $\sin(1/100)>0.009$
gives $|W-X|\le400(s+1)m$. The class size bound in these disks
gives at most $2048(2+1600\pi(s+1))$ sites, proving (3).

## 2. Locking the first three ranks

Let $Z$ consist of the sites outside $H$ and the exceptions at
scale three. Write $z=|Z|\le i+48\,000\,000\le1.5\cdot10^{-25}n$.
For a pin $X\notin Z$, use axes perpendicular and parallel to
$\nu_X$, called horizontal and vertical. For any two sites of
$H$ in the closed $3m$-disk about $X$, (2) in both directions
and the normal variation bound give vertical separation at
most $(.75+.01\cdot6)m=.81m$. Their horizontal separation is
therefore greater than $.58m$. On either side of the pin the
distances from it strictly increase with absolute horizontal
separation: the increase of the squared horizontal component
is at least $3(.58m)^2>(.81m)^2$. In particular each length at
most $3m$ has at most two targets in $H$ at this pin.

Suppose none of the first three lengths $d_1=m,d_2,d_3$ is rare.
Every pin has at most 49 sites in its closed $3m$-disk, by
packing the disjoint open $(m/2)$-disks in one of radius $7m/2$.
The minimum graph on $S\setminus Z$ thus has more than $n-49z$
edges and maximum degree two. It has no triangle: the middle
horizontal coordinate would have to be at least $.58m$ from
each extreme in the coordinates at one of the vertices.
Since $n-49z>2n/3$, some component contains a path of three
edges on four different sites. Indeed components of size at
most three have at most two edges per three vertices, and a
larger path or cycle suffices.

Viewed from its first site this path is strictly monotone
horizontally. A reversal would put the two sites two steps apart
at horizontal separation below $(1-.58)m$. Its three successive
distances from the first site therefore strictly increase, so
$d_3\le3m$.

At each of the three lengths the induced graph on $S\setminus Z$
has more than $n-49z$ edges and maximum degree two. Fewer than
$98z$ vertices are deficient (degree below two) at any one
length, by the degree sum. If $z=0$ the assumed edge count is
already impossible. Delete these deficient vertices for all
three ranks, as well as $Z$, leaving a set $G$ with
\[
                      n-|G|\le295z .                            \tag{4}
\]
Each pin of $G$ has two targets in $H$ at each of the three
lengths (not necessarily still in $G$), one on each side.

In the minimum graph on $G$, every path segment of up to three
steps on distinct sites has endpoint distance exactly $d_j$ for
$j$ steps. In the coordinates at its first site it proceeds in
one horizontal direction. No site of $H$ in that $3m$-disk can
intervene horizontally between successive sites of the segment,
since $2(.58m)>m$. Consequently the successive sites are the
first ones on this side in increasing distance, and the three
ranks all occur there. This proves the claim.

The components are paths (including isolated sites) or cycles.
There are at most $900z$ path components. Each path has two
units of degree deficit at rank one, all paid by edges to removed
sites because pins in $G$ originally had degree two in the
graph on $S\setminus Z$. Each removed site has at most six
minimum neighbors by the $60^\circ$ separation. Thus at most
$3\cdot295z$ paths are possible.

## 3. Circular blocks

Consecutive directed steps of length $m$ on a path have a
common absolute turn $\alpha\in[0,\pi)$, determined by
$d_2^2=2m^2(1+\cos\alpha)$. The same applies on a cycle,
which has at least four sites. If $\alpha=0$ a run is collinear.
Otherwise the squared three-step distance divided by $m^2$ is
\[
        3+4\cos\alpha+2\cos(2\alpha)
                    \quad\text{or}\quad 5+4\cos\alpha
\]
according as the two turns have like or opposite signs.
They differ because $0<\alpha<\pi$. Thus $d_3$ forces either
the same sign throughout or alternating signs. Alternation puts
the odd and the even subsequences on two lines, since each
two-step vector repeats. As each line has at most four $H$
sites, any run with at least nine sites has a constant nonzero
signed turn. Its points lie on a circle of common radius
$m/(2\sin(\alpha/2))$, since the increments are successive
rotations by one fixed angle. This argument uses only segments
on distinct sites; a cycle can be read after opening it at
one edge.

Every cycle with at most $1000K$ sites lies wholly in the
exceptional set at scale $1000K$. Otherwise, using coordinates
at a nonexceptional site, all chosen normals of that cycle differ
from its normal by at most $.01$. For any two of its sites
within $2m$, the same projection bound gives horizontal separation
greater than $.58m$. At a minimum horizontal coordinate the
two neighbors would lie on the same side, their horizontal
separation below $.42m$, impossible.

Discard these cycles. Partition each path and each longer
opened cycle into consecutive blocks of $K$ sites, discarding
fewer than $K$ remaining sites per component. Also discard any
block consisting entirely of scale-$1000K$ exceptional sites.
The discarded short cycles and these last blocks together
cost at most (3). In total, the loss including (4) is at most
\[
    295z+900Kz+n/1000+12\,000\,000(1000K+1)<.016n .               \tag{5}
\]
Each surviving block has its own circle of the common radius,
and all its normals are within $.01$ of the normal of a
representative site, since it contains a nonexceptional site
and has diameter at most $Km$.

## 4. Forcing a common center

Suppose for contradiction $\mathcal R\le n/100$. If $L$ counts
all distinct positive lengths, then
$(L-\mathcal R)(n+1)\le\binom n2$, so $L<.51n$.
We use [1962, §1, (2)](../low-diameter-matching-linear-rarity-1962/theorem.md):
two disjoint lists of $k\ge2$ sites each on two positive-radius
circles with different centers determine at least
$((k-1)/3)^{4/3}/45$ cross distances. For $k\ge100$ this is
at least $k^{4/3}/200$.

Label each block by the majority class ($A$ or $B$, breaking
ties arbitrarily), and one of ten equal angular bins containing
the representative normal. For a fixed label retain for spacing
purposes the majority-class sites of its blocks. At least $K/2$
sites in each block are so retained. The normals at these
retained sites lie within $\pi/10+.01$ of the central normal
of the bin. By strict support within that class at **both**
ends of any chord, its direction in order of increasing tangent
projection is within $\pi/10+.01$ of the positive tangent.
In particular the projections are distinct. From a fixed retained
pin the distances on each side in that order increase by at
least $.7m$ per step: the outward chord and the next increment
make angle at most $2(\pi/10+.01)<\pi/4$, and projection onto
the first chord gives the bound.

Fix one nonempty label and one anchor block of that label, and
a retained pin in the anchor. Call a same-label block a candidate
if its circle center differs from the anchor's. To each candidate
attach the distance from the pin to its middle site in path
order (either middle site). All distances between the entire
anchor and that entire candidate are within $1.5Km$ of this
number by triangle inequality: any site in the anchor is within
$Km$ of the pin, and in the candidate within $Km/2$ of the
middle site. No projection order is asserted for the minority
sites.

Greedily select a candidate and remove every remaining candidate
whose attached number differs by at most $3Km$, counting the
selection as removed. All the retained sites of all blocks so
removed have pin distances within $3.5Km$ of the selected number.
On each side of the pin at most $10K+1$ retained sites can occur
in this interval by the $.7m$ spacing. Thus at most 41 blocks
are removed each time. The selected blocks have pairwise disjoint
distance intervals against the anchor. Applying the two-circle
estimate to the **entire** blocks, the total number of sites
in candidates of this label is at most
\[
                     41\cdot200 L/K^{1/3}.
\]
Across all 20 labels the resulting loss is less than $.019n$.

The remaining blocks of each label lie on one circle, by the
common radius. Keep only labels with at least $10^{-4}n$ sites
remaining, losing at most $.002n$ more. Their circles must
coincide. Otherwise the two-circle estimate with
$k=\lceil10^{-4}n\rceil$ gives
$L\ge(10^{-4}n)^{4/3}/200>.51n$. By (5) there are now more
than $.963n$ sites on a single circle.

A semicircle contains at least half of these sites. Their
angular list is a chain with no three collinear and each outer
chord of a triple strictly longer than the two inner chords.
With $u$ its size,
\[
                   17u>17(.963)n/2>16L+31.
\]
Thus $u\ge16(L-u+1)+15$. By
[1957, Theorem A](../sharp-chain-angular-rigidity-1957/theorem.md)
the whole set lies on a single circle apart from its possible
center. The circle sites alone give at least $(n-2)/2$ different
positive chords from one pin. Each has multiplicity at most
$n$ by the two-target bound on a circle, except possibly the
radius if a center was added. This contradicts
$\mathcal R\le n/100$ and proves the dichotomy.

Finally the diameter is rare by the planar diameter bound, and
the first three shortest distances are distinct from it. This
proves the two-distance conclusion. $\square$

Run `python3 -B verify.py` for the scalar checks and compare
[replay.txt](replay.txt). They are not a substitute for the proof.
