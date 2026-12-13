# Third-rank rarity on the boundary of a regular even unit lens

Suppose the diameter endpoints of a finite planar set of $n$ distinct
sites are exactly the vertices $A$ of a regular even $k$-gon, $k\ge4$,
with center zero and radius $R$. Normalize the second-largest distinct
distance to one, and put
$$
 \theta=\pi/k,\quad a=R\cos\theta,\quad b=R\sin\theta,\quad
 x=2a,\quad r=\sqrt{1-b^2}-a.
$$
Let $K$ be the intersection of the closed unit disks centered at the
vertices of $A$. Every site outside $A$ lies in $K$. Assume
$x<1$, $r>1/2$, and that the unit length occurs on more than $n$
unordered pairs. Write $d$ for the third-largest distinct distance.

**Theorem.** At most $k$ pairs at $d$ join $A$ to sites on $\partial K$.
This bound allows arbitrary additional sites in the interior of $K$.
If there are no such interior sites, $d$ occurs on at most $n$ pairs,
so both the diameter and $d$ are rare.

## 1. Four positions per antipodal pair of gaps

Use the [third-rank separation theorem](../regular-even-third-rank-separation-1902/theorem.md).
Its hypotheses are exactly those above; in particular $d>x$ and
there is a boundary site with only one unit contact to $A$ and at
least one unit contact outside $A$. A boundary site with one contact
to $A$ is called a single, one with two a junction. The junctions are
the points of radius $r$ on the rays of the gap midpoints, as follows
by taking the active vertex nearest in angle to the opposite ray.

No junction can give a $d$-pair to $A$. After its two unit contacts,
the next active distance has square
$$
  1-2Rr(\cos\theta-\cos3\theta)
    =1-8Rr\cos\theta\sin^2\theta < x^2.
$$
Indeed $2r\cos\theta>R$ since $R<1/(2\cos\theta)\le\cos\theta$
and $r>1/2$, while $4R^2>1$.

Pair the gaps of $A$ by opposite rays. In one such pair use coordinates
with gap axes horizontal, so the right-hand adjacent vertices are
$(a,\pm b)$. A single in the opposite (left) sector, reflecting in
the horizontal axis if needed, has coordinates
$$
    (-h(y),y),\qquad h(y)=\sqrt{1-(b+y)^2}-a,
       \qquad 0<y\le \eta=(1-R)\sin\theta<b.
$$
Here the sector consists of rays at angle at most $\theta$ from
the negative horizontal. The farthest vertex is $(a,-b)$, so the
formula follows by its unit contact. As the single goes from the
junction to the sector boundary, $y$ increases: the circle equation
uses the positive horizontal difference $a+h$, and $h(y)$ decreases
while $y/h(y)$ increases. The sector boundary is the ray opposite
$(a,-b)$, at radius $1-R$ on the circle. The next active length is
the distance to $(a,b)$, with square $1-4by$. At $y=\eta$ it is
strictly below $x$, since
$$
 x^2-(1-4b\eta)=(2R-1)(2R+1-4R\sin^2\theta)>0.
$$
For $0<y<\eta$ the second farthest active vertex is unique, by
angular order. Thus a single gives at most one $d$-pair to $A$,
and to do so it must lie at height
$$
              \tau=(1-d^2)/(4b).
$$
In particular a site on the sector boundary never contributes and
there is no ambiguity in assigning the contributing singles to gaps.

## 2. At most two positions in a paired gap

The single supplied by the separation theorem has some height $y_0$
in its own gap coordinates. Its next active length is at most $d$,
so $0<\tau\le y_0\le\eta$. The same theorem's farthest-junction
argument gives
$$
            (h(y_0)+r)^2+y_0^2\ge1:
$$
the farthest point in $K$ from this single is an opposite nearest
junction, and some site in $K$ is at unit distance from it.
Since $h'(y)=-(b+y)/(a+h(y))$ and $a,r>0$, the derivative of
$(h(y)+r)^2+y^2$ is negative on this interval: indeed $r>a$
because $r>1/2>a$. Consequently, writing $h=h(\tau)$,
$$
      (h+r)^2+\tau^2\ge1,\qquad
      r-h=\frac{2b\tau+\tau^2}{2a+r+h}.
$$
These identities imply
$$
   4(h^2+\tau^2)>1-4b\tau=d^2.
$$
For clarity, the difference between $4(h^2+\tau^2)$ and
$(h+r)^2+\tau^2-4b\tau$ equals
$4b\tau+3\tau^2-(r-h)(r+3h)$; multiplying by $2a+r+h$ gives
$\tau[2b(4a+r-h)+2\tau(3a+r)]>0$.

The four candidates in **each** pair of opposite gaps are
$(\pm h,\pm\tau)$ with independent signs, using the same $h,\tau$
by regularity. Any three contain an opposite pair and a horizontal
pair. The opposite length $2\sqrt{h^2+\tau^2}$ exceeds $d$, hence
if realized must equal one since neither endpoint is in $A$.
But then the horizontal length has square
$$
            4h^2=1-4\tau^2\in(d^2,1)
$$
by $0<\tau<b$, impossible. Thus at most two positions contribute per
pair of gaps, giving at most $k$ mixed pairs.

## 3. The no-interior conclusion

No pair inside $A$ has length $d$ since $d>x$. If all other sites
lie on $\partial K$, they all have eccentricity one. By the
[two-contact theorem](../eccentricity-layer-pinned-two-contact-1909/theorem.md),
each has at most two $d$-neighbors among these same sites.
Their internal $d$-pairs therefore number at most $n-k$. Adding
the mixed bound proves the assertion. The diameter itself occurs
on $k/2$ pairs.

Only the mixed bound is asserted here when there are interior sites.
In particular a site in the interior of $K$ might have a unit contact
to a nonactive site, or no unit contacts at all.
