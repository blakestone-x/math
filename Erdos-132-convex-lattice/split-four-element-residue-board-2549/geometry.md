# Two radii on three or four cells

This is the Euclidean part of the [split four-element board argument](theorem.md).
It uses only the following local hypotheses. There are two distinct positive
numbers $s,t$ (squared lengths), and a finite family of nonempty disjoint
cells of distinct planar points.

1. Across any two cells every squared length belongs to $\{s,t\}$.
2. Within a cell neither squared length is allowed.
3. If two anchors are in different cells, the ordered pair of squared
   lengths to the anchors is injective on **each** third cell.

The third condition is not automatic from ordinary circle intersection.
It is proved for the residue blocks in [the board construction](board.md).
All three conditions are inherited by taking subsets of cells and sites.

**Lemma A.** There are no three cells of sizes $3,2,1$.

**Lemma B.** In four cells of sizes $2,2,2,1$ exactly one of these
possibilities holds:

* Up to interchanging $s,t$, equality $t=3s$ holds and each of the three
  within-cell squares is $4s$.
* Up to interchanging $s,t$, the ratio $t/s$ is $2+\sqrt3$ or
  $2-\sqrt3$ and the within-cell squares, in some order, are
  $2s,2t,2t$.

A regular hexagon with center, paired into opposite vertices and the
singleton center, realizes the first alternative: each site outside
an opposite pair sees its two members at different lengths except
for the center. See also the [mixed fixture](board.md#an-exact-mixed-fixture).
The assertions concern a common two-value list for **all** cross pairs.
No bound is assumed on the total diameter.

## 1. One repeated and one mixed pair

Place the singleton $C$ at the origin. A doubled cell is **repeated**
if its two squared radii from $C$ agree and **mixed** otherwise.
Suppose a repeated pair $A_1,A_2$ and a mixed pair $B_1,B_2$ occur
in different cells (they need not exhaust the cells). Divide squares by
the repeated squared radius, so the list is now $1,t$, where $t\ne1$
can be below one. Order $B$ so that $|B_1|^2=1$, $|B_2|^2=t$.

Each $B_j$ sees both cross values on the $A$ pair, by hypothesis 3
with anchors $C,B_j$. Put $a=A_1+A_2$, $h=A_1-A_2$. Then $a\perp h$,
$h\ne0$, and
$$
 a\cdot B_j=1+|B_j|^2-\tfrac{1+t}{2},
 \qquad |h\cdot B_j|=\tfrac{|t-1|}{2}.
$$
In particular $a\ne0$ since $a\cdot B_1\ne a\cdot B_2$.
Using this orthogonal basis to subtract the two squared norms,
$$
 t-1=\frac{(1+t)^2-(3-t)^2}{4|a|^2}
     =\frac{2(t-1)}{|a|^2}.
$$
So $|a|^2=2$ and the two $A$ vectors are orthogonal unit vectors.
Use them as coordinate axes, interchanging them if needed. The two
distances at $B_1$ give
$$
 A_1=(1,0),\quad A_2=(0,1),\quad B_1=(1/2,(2-t)/2).
$$
Its norm gives $(2-t)^2=3$, i.e. $t^2-4t+1=0$. The choices for $B_2$
are $(1/2,t/2)$ and $(t/2,1/2)$. The latter is at squared distance
$(t-1)^2/2=t$ from $B_1$, forbidden in their cell. Therefore
$B_2=(1/2,t/2)$, and the two within-cell squares so far are
$2$ and $(t-1)^2=2t$.

There are two facts about this calculation we will use.

* No third site in the $B$ cell is possible. Indeed, any point of
  squared radius $1$ or $t$ seeing both cross values on $A_1,A_2$
  has the coordinates of $B_1$ or $B_2$, respectively, up to
  interchange. The two choices at each fixed radius are at squared
  distance $(t-1)^2/2=t$ from one another.
* A point $X=(x,y)$ seeing only the two allowed values on $C,B_1,B_2$
  must be $A_1,A_2$ or one of
  $$
       E_1=(t/2,1/2),\qquad E_2=((2-t)/2,1/2).
  $$
  To check this, put $w=|X|^2$, $d_j=|X-B_j|^2$. Subtracting the two
  circle equations and then using the first gives
  $$
       y=\frac{t-1+d_1-d_2}{2(t-1)},\qquad
       x=w+1-d_1-(2-t)y .
  $$
  For each input the entry below is $4(x^2+y^2-w)$ reduced by
  $t^2=4t-1$, with its point named when the defect vanishes.

| $w$ | $(d_1,d_2)=(1,1)$ | $(1,t)$ | $(t,1)$ | $(t,t)$ |
|---|---:|---:|---:|---:|
| $1$ | $4t-4$ | $0$ ($A_1$) | $0$ ($A_2$) | $0$ ($E_2$) |
| $t$ | $20t-4$ | $12t-4$ | $4t+4$ | $0$ ($E_1$) |

The nonzero entries cannot vanish at either irrational root. Both
$E$ points have squared lengths $1,t$ to the two $A$ points in some
order, by $(2-t)^2=3$ and $t^2+1=4t$. Their mutual square is $2t$.

## 2. Three cells

In a triple cell two radii from $C$ must agree. All three cannot agree:
any fixed point of the double cell together with $C$ gives only two
possible ordered pairs for these three sites, violating hypothesis 3.

If the double cell is mixed, apply §1 with the repeated pair from
the triple cell as $A$ and the double cell as $B$. The third $A$ site
would have to be an $E$ point, impossible by hypothesis 2.
If the double cell is repeated, take it as $A$ and choose the two
different radii in the triple cell as $B$. The first fact in §1
rules out a third site in that cell. This proves Lemma A.

## 3. Four cells

In the presence of both kinds of pair, use §1. The third doubled cell
must consist of $E_1,E_2$, giving the second alternative of Lemma B.

**All repeated.** Write the pairs as $m_j\pm h_j$ for $j=1,2,3$,
where $h_j\ne0$ and $m_j\perp h_j$. Between any two pairs the
squared lengths form a checkerboard: each row and each column has
both values by hypothesis 3 using $C$ as the other anchor. Comparing
the sums in the rows and in the columns gives
$(m_j-m_k)\perp h_j,h_k$. Thus every $m_j$ is perpendicular to every
$h_k$.

If some $m_j$ is nonzero, all $h_k$ are parallel and the centers
$m_k$ lie on a line perpendicular to them. The gap between the two
cross squares is $4|h_j\cdot h_k|=4|h_j||h_k|$ for each $j\ne k$,
so the three positive half-lengths are equal. The smaller cross square
is then $|m_j-m_k|^2$ for all three pairs of centers. Three distinct
equidistant points on a line are impossible, and coincident centers
would give zero as a cross square.

Otherwise the pairs are antipodal about $C$ and the average cross
square between pairs $j,k$ is
$|h_j|^2+|h_k|^2=(s+t)/2$ in the original units. All three squared
radii coincide. Each is one of $s,t$; it must be the smaller one,
say $s$, with $t=3s$. All three within-cell squares are $4s$.

**All mixed.** Normalize the smaller square to $1$ and write $t>1$
for the larger. The three outer sites, one per doubled cell, are on
the circle of radius $\sqrt t$ and each minor separation is either
$60^\circ$ or $\phi<60^\circ$ (the latter chord has length one).
About one outer ray unwrap the other two into
$[-60^\circ,60^\circ]$. Their spread is at most $120^\circ$, hence
the separation of the extremes is itself minor and at most $60^\circ$.
Both positive consecutive gaps must be $\phi$; their sum must then
be $60^\circ$. Thus $\phi=30^\circ$ and
$1=2t(1-\cos 30^\circ)$ gives $t=2+\sqrt3$.

An inner site at radius one sees the two outer sites in the other
cells at minor angles $15^\circ$ or $75^\circ$ by the cosine rule
(the cosines are $\sqrt t/2$ and $1/(2\sqrt t)$). For an adjacent
outer pair the inner site in the third cell must therefore be on
the angular midpoint of that pair: among $\pm15^\circ,\pm75^\circ$
only $-15^\circ,15^\circ$ differ by $30^\circ$ modulo a full turn,
up to order. The two adjacent pairs give two inner sites of different
cells separated by $30^\circ$, with squared distance
$2-\sqrt3<1$. This contradiction proves Lemma B.
