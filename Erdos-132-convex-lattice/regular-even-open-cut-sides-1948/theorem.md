# Open cut sides in a regular even diameter layer

Let $S$ consist of $n$ distinct planar sites. Assume its exact set
of diameter endpoints $A$ is a regular even $k$-gon, $k=2h\ge6$.
Normalize the second-largest distance to one and write
\[
   D=2R,\quad\theta=\pi/k,\qquad
   r=\sqrt{1-R^2\sin^2\theta}-R\cos\theta ,
\]
where $R$ is the circumradius and $D$ the diameter.

**Theorem.** Suppose $r>1/2$. If $n\ge180k+36$, then two different
distances occur on at most $n$ unordered pairs each.

There is no assumption on angular density or on the number of sites
inside the unit lens. The proof uses two whole open half-planes cut
out by one unit segment. It does not require a small-angle limit.

## 1. The lens and the choice of cut

Assume to the contrary that every distance except $D$ occurs more than
$n$ times (the diameter occurs $k/2$ times). Let $L$ count all distinct
lengths. Write $B$ for the sites outside $A$ incident to a unit pair,
$b=|B|$, $i=n-k-b$. Call a unit pair outside $A$ a **cut**, and
write $C\subseteq B$ for the cut endpoints. Let $K$ be the intersection
of the closed unit disks centered at $A$. Sites outside $A$ are in
$K$. Throughout, **interior** means in the interior of $K$, not
necessarily interior to the planar convex hull of $S$. A member of
$B$ is on $\partial K$ if and only if it has an active unit partner
(a unit neighbor in $A$); every member of $B\setminus C$ has one.

We recall [the elementary contact count, §1](../regular-even-dense-gap-1938/theorem.md).
That section uses only the above hypotheses, independently of the
later density and size assumptions. In particular:

* $L<n/2$ by $(L-1)(n+1)+k/2\le\binom n2$.
* The cut endpoints and $A$ are strictly exposed vertices of
  $\operatorname{conv}(S)$ in polar order. A cut joins opposite
  open gaps of $A$. For each opposite gap pair with $s$ cut sites
  in total there are at most $s-1$ cuts if $s>0$. The cut sites
  on either side have at most two active unit contacts in total.
  Only vertices bounding the opposite gap can supply those contacts.
* Call an opposite gap pair **productive** if its cut sites have
  at least three active unit contacts. Write $g$ for the number of
  productive pairs. The total unit count is at most $b+h+2g$,
  so $i<2g-h\le h$ and $g>h/2$. Every productive pair contains
  a cut site of radius different from $R$. Indeed otherwise the
  first or the last active corner would be reached on both sides
  at the same angular offset, giving two additional antipodal
  sites of radius $R$.

Choose a cut $XP$ as follows, writing $d$ for the total cut degree
of $X$.

1. If $C$ contains interior sites, choose an opposite gap pair with
   $m>0$ such sites. Let $f$ count its boundary cut sites. Here
   $f\le4$ by the active contact bound. The sum of cut degrees of
   those $m$ interior sites is at most
   $2(m+f-1)-f\le 2m+2$, since every boundary cut site has cut
   degree at least one and all cuts stay in this pair of gaps.
   Take an interior $X$ with $d\le4$ and any of its cut neighbors
   $P$.
2. Otherwise all of $B$ is on $\partial K$. We must have $i\ge1$:
   if $i=0$, [the unit-lens boundary theorem](../regular-even-unit-lens-boundary-1921/theorem.md)
   gives a rare third distance. Its other assumptions hold:
   $2R\cos\theta<1$ follows from
   $R^2+r^2+2Rr\cos\theta=1$ and $R,r>1/2$, and the unit
   count exceeds $n$. Therefore $g>(h+1)/2$, in particular
   $g\ge3$. Take a cut site $X$ of degree one in a productive
   pair and let $P$ be its neighbor. Such a site exists since
   the cut graph in this gap pair has fewer edges than vertices
   and no isolated vertices.

In both cases $1\le d\le4$. All $d$ cut neighbors of $X$, including
$P$, lie in the gap opposite $X$.

## 2. Open-side order and strict monotonicity

Place $X,P$ at $(-1/2,0),(1/2,0)$. All other sites belong to the
two unit disks there and have horizontal coordinate strictly between
$-1/2$ and $1/2$. Two other sites on the same closed side of the
line $XP$ have distance strictly below one: reflecting if needed,
order them by $y_U\ge y_V\ge0$ and use
\[
      |UV|^2<(|x_U|+1/2)^2+y_U^2\le1.
\]
There is no other site of $A$ or $B$ on the line. Indeed any such
site could not have a partner at distance at least one, even at
$X,P$. Thus the two open sides each contain one end of every active
diameter, hence exactly $h$ active vertices. In particular no side
contains an antipodal pair of active vertices.

Fix either open side. Two lists will be used.

* List I: $X$ and every site of $B$ on that side except cut
  neighbors of $X$.
* List II: the retained cut sites on that open side, and **all**
  $h$ active vertices there. Neither endpoint $X,P$ is in List II.

All distances within either list are strictly below one. In List I
this includes distances from $X$ because its unit neighbors in $B$
were excluded. In each case the order from $X$ toward $P$ on that
side of the convex hull of the list together with $X,P$ satisfies
\[
                  |UW|>\max(|UV|,|VW|)
             \qquad (U,V,W\text{ in list order}).               \tag{1}
\]

Here are details checking both orders. For each possible pin $U$
choose a long partner $T$:
at $X$ use $P$; at a retained cut site use a cut mate;
at a noncut member of $B$ use an active unit partner;
at an active vertex use its diameter mate. Write $\ell=|UT|$.
Each such $T$ lies on the opposite open side or is $P$.
Indeed the strict half-lens bound excludes the same open side and
the retained sites of $B$ are not unit neighbors of $X$.

For List I, every list site has its unit witness (the chosen
partner), whose unit disk covers the entire list, $X,P$ **and**
the partner $T$ of any other pin in the list. The only possible
failure would be antipodal active witnesses, impossible since all
active witnesses are on the same opposite side. For List II all
sites and all chosen partners are members of $A\cup C$, strictly
exposed on the full hull.

In particular, after adding $T$ to the hull used for a list, all
points in that hull's generating list and $X,P,T$ are still
strictly exposed. For List I this follows from the witness disks
just checked and full-hull exposure of $X,P,T$. Consequently in
either order, if $U,V,W$ are successive in the sense of occurring
in that order, not necessarily consecutively, then $U,V,W,T$
occur cyclically in that order, since $T$ is outside the open
side or is $P$. The same statement holds upon reversing the list
order and cyclic sense. There are no collinear triples in either
list.

We prove $|UW|>|UV|$; the other inequality follows by reversal.
We have $|TV|,|TW|\le\ell$ in both cases. In List I, this uses
that $V,W$ are outside $A$; in List II the pin is an active vertex
with $\ell=D$ or is a cut site with $T$ outside $A$ and $\ell=1$.
Moreover $W$ has a witness $Z$ whose disk through $W$ has radius
at most $\ell$ and contains $U,V,T$. For List I this was checked
above. For List II a cut target uses its cut mate. An active
target can always use the point at radius $1-R$ on the ray of
its antipode from the polygon center: its unit disk contains $A$
by the triangle inequality and contains all other sites since
that point is on the segment from the center to the antipode,
both within one of every nonactive site. Here $R,r<1$ and $r$
is the largest radius in $K$ by the farthest-active calculation.

For completeness put $p=T-U,\ v=V-U,\ w=W-U,\ z=Z-U$.
The cyclic order places $w$ strictly between $p,v$ in angle,
and $\angle(p,v)<\pi/2$ since $|TV|\le\ell$. If
$|v|\ge |w|$, write $w=\alpha p+\beta v$ for positive
$\alpha,\beta$. Taking components perpendicular to $p$ gives
$\beta<1$; exposure gives $\alpha+\beta>1$. Since $|p|>|w|$
and $|ZV|,|ZT|\le|ZW|\le |p|$, subtraction of squares gives
\[
            z\cdot p\ge0,\qquad z\cdot p>z\cdot w,\qquad
            z\cdot v\ge z\cdot w.
\]
Thus $z\cdot w\ge(1-\beta)z\cdot p+\beta z\cdot v>z\cdot w$,
a contradiction. This proves (1).

## 3. Two circle tests on each side

We use the following consequence of
[the small-surplus theorem, §5](../four-by-seven-antidiagonal-rigidity-1933/theorem.md).
If a list of $u$ distinct points with no three collinear satisfies
(1), determines at most $u-1+s$ distinct lengths, and
$u\ge44s+16$ for a nonnegative integer $s$, then it lies on
a circle. Indeed split it after the first $\lfloor u/2\rfloor$
points, then independently one place later. In either split
reversing the first block makes the cross table strictly increasing
in each index. Its surplus is at most $s$, with both dimensions
greater than $22s+6$, so the two entire blocks lie on concentric
circles. In the second split each of these circles is unchanged
by three points shared with its earlier version. The point changing
blocks is on both, so the circles coincide.

Write $s_+,s_-$ for the numbers of retained sites of $B$ on the two
open sides, **excluding** $X$. We have
\[
 s_++s_-=b-1-d,\qquad s_\pm\le L-2
\]
because their distances from $X$ are strictly increasing by (1)
and omit one and $D$. Thus the List I size on either side satisfies
\[
 u=s_\pm+1\ge b+2-d-L
             > n/2-k-i+2-d.
\]
All distances there are subunit. The surplus above $u-1$ is at most
\[
         L-u-1<k+i+d-3,
         \quad\text{hence at most } k+i+d-4\le3k/2-1.           \tag{2}
\]
The size assumption on $n$ and $i\le h-1,\ d\le4$ give
$u>88.5k+17$, more than sufficient for the first circle test.

The resulting circle cannot coincide with an active unit support
circle. In case 1 it contains the interior point $X$ at distance
strictly below one from every active vertex. In case 2, apart from
the productive gap pair containing $X,P$, each of the other
productive pairs supplies at least one cut site on this side:
the two open hull arcs between $X,P$ each contain one of those
two opposite gaps completely, and each gap contains a cut site.
No such site was discarded. Together with $X$, there are cut
sites from at least three distinct gaps on the circle. A single
active vertex can be at unit distance from cut sites in at most
two gaps, by the farthest-active test. This excludes coincidence
also in case 2.

The retained noncut sites on the open side lie on unit circles
centered at the $h$ opposite active vertices. Each intersects the
List I circle in at most two points. Consequently List II removes
at most $2h$ noncut sites and $X$, and inserts $h$ active vertices.
Its size $u'$ satisfies
\[
           u'\ge u-h-1>88k+16.
\]
Its surplus is at most $L-u'-1\le(3k/2-1)+h+1=2k$. Thus List II
passes the circle test as well. It contains all $h\ge3$ active
vertices on the side, so this circle is the original diameter
circle. All retained cut sites on both sides have radius $R$.

Only the gap pair of $X,P$ could have lost cut sites in this
conclusion: $X$ itself and all its cut neighbors lie there.
Since $g>h/2$ and $h\ge3$, some other productive gap pair remains.
Its required non-$R$ cut site contradicts the conclusion. This
proves the theorem. No conclusion about the four-vertex active
layer or smaller $n$ in general is asserted here.
