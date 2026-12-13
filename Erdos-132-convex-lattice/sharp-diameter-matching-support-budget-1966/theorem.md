# The coefficient five in the diameter-matching budget is asymptotically sharp

Use the notation of [the matching budget](../diameter-matching-support-budget-1964/theorem.md):
$A$ is the set of all diameter endpoints, $B$ the other sites with
a unit neighbor, $I$ the rest; $a,b,i$ are their sizes. One is
the second-largest distinct distance, $N$ its multiplicity, and
$\nu$ the maximum number of vertex-disjoint diameter edges.

For every integer $m\ge2$ there is an example with
\[
 \nu=m+1,\quad N=n+1,\quad N-b=5m+2,\quad a+i=5m+1 .
\]
Consequently the asymptotic coefficient five is necessary both
in $N-b\le5\nu$ and in $a+i\le5\nu-1$ under $N>n$. This does
not assert equality in either finite bound.

## The active polygon

Set $k=4m+1$, $\theta=\pi/k$ and $R=1/(2\cos(3\theta/2))$.
Start with the regular $k$-gon centered at the origin, with
radius $R$; physical residues are in angular order modulo $k$.
Its largest chords are step $2m$, of length
$D=2R\cos(\theta/2)>1$. The next chords are step $2m-1$, of
length $2R\cos(3\theta/2)=1$; all smaller steps have length
below one.

The step $2m$ gives a single cycle. Taking its starting vertex
to have residue zero, delete the vertices in cycle positions
$0,4,\ldots,4(m-1)$. Their physical residues are
$0,-2,\ldots,-2(m-1)$ because $4(2m)\equiv-2\bmod k$.
The surviving diameter graph consists of $m-1$ paths on three
vertices and one path on four vertices: the cyclic gaps between
deleted positions have sizes four and, once, five. Thus all
$a=3m+1$ survivors are active and $\nu=(m-1)+2=m+1$.
No deleted pair were unit neighbors, since the absolute differences
of the displayed representative residues are at most $2m-2$,
smaller than the unit step $2m-1$. The original $k$ unit edges
therefore lose exactly $2m$ edges. There are $e=2m+1$ active
unit pairs. No two deleted sites were consecutive in the physical
polygon, so the largest angular gap of the survivors is at most
$4\theta$.

## The unit-disk junctions

Let $K$ be the intersection of the closed unit disks centered
at the survivors. We have $1/2<R<1$ since
$0<3\theta/2\le\pi/6$. Along a ray in direction $w$ from the
origin, the farthest active center is the one whose radial
direction is nearest to $-w$ in angle. Indeed the squared distance
from $t w$ to such a center is $t^2+R^2+2tR\cos\psi$ where
$\psi$ is that angular difference, and $t>0$. The minimum
$\psi$ is at most $2\theta$. Each active center has its own
strict boundary arc: moving distance one from that center
radially toward and through the origin gives a boundary point
of radius $1-R$ on which all other disks are strict. The
nearest angular center changes exactly at the midpoints of
the cyclic gaps, with exactly the two bounding centers tied
there. Since each ray from the interior origin has a unique
boundary point, this gives exactly $a$ distinct junctions with
two tight disks, one per gap.

In fact the whole of $K$ has radius strictly below $1/2$.
At $t=1/2$ the maximum squared center distance is at least
$1/4+R^2+R\cos(2\theta)$, which exceeds one. To see this,
$\sec x\ge1+x^2/2$ on $[0,\pi/6]$ by the lower bound one
on its second derivative; hence $R\ge1/2+9\theta^2/16$.
Using $\cos(2\theta)\ge1-2\theta^2>0$ gives
\[
 R^2+R\cos(2\theta)
 \ \ge\ \frac34+\frac{\theta^2(32-207\theta^2)}{256}
 \ >\ \frac34
\]
since $\theta\le\pi/9<22/63$. Convexity and $0\in K$ prove
the radius claim.

Insert all $b=a$ junctions. They give $2a$ new unit pairs
to active sites and none among themselves. Finally add $2m$
distinct sites in the open disk of radius $(1-R)/2$ about
the origin. These are strictly inside every active unit disk
and cannot coincide with a junction. They give no unit or
diameter pairs since all nonactive sites lie in $K$. We have
not changed the diameter graph or created any intermediate
length between one and $D$. Now
\[
  n=2a+2m=8m+2,\qquad N=e+2a=8m+3,\qquad i=2m,
\]
as asserted.

The [diagnostic](verify.py) checks the discrete counts on the
first 999 values of $m$ and the rational sign test used above.
Run `python3 -B verify.py` and compare [replay.txt](replay.txt).
The construction for all $m\ge2$ is analytic.
