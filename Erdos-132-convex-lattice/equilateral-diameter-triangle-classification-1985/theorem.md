# The equilateral diameter case: classification and a five-pair rank

Let $S$ consist of $n\ge5$ distinct planar sites, of diameter
normalized to **one**, containing three sites $A,B,C$ at that
mutual distance. Let $q<1$ be the second-largest distinct distance
and $N$ its multiplicity, counting unordered pairs. A rare distance
is a realized positive length with multiplicity at most $n$.

**Theorem.** There are at least two rare distances. More precisely,
$N>n$ occurs exactly in the following family up to congruence and
relabelling:
\[
\begin{gathered}
 q=(\sqrt5-1)/2,\quad A=(0,0),\quad B=(1,0),\quad
 C=(1/2,\sqrt3/2),\\
 U=(\cos36^\circ,\sin36^\circ),\qquad
 V=(1-\cos36^\circ,\sin36^\circ),\\
 S=\{A,B,C,U,V\}\cup F.
\end{gathered}
\]
Here $F$ is any finite subset of the boundary of the intersection
$K$ of the three closed $q$-disks centered at $A,B,C$, including
all three pairwise boundary junctions of $K$. Write $b=|F|\ge3$.
Then $N=n+1$. The diameter and
\[
                        \lambda=\frac1{2\cos6^\circ}
\]
each occur on exactly five pairs. In fact every realized length
greater than $\operatorname{diam}K$ except $q$ is rare, and the
number of distinct rare distances satisfies
\[
          R\ \ge\
          2+\left\lceil\frac{b-1}{2}\right\rceil+
             \left\lceil\frac{b-3}{3}\right\rceil .               \tag{1}
\]
The classification concerns a *triangle* of diameter edges; it
does not assume that all diameter endpoints lie on a circle or
settle arbitrary diameter graphs.

## 1. Diameter leaves and the top two ranks

Every diameter endpoint is strictly exposed by the disk at its
mate. Disjoint diameters cross in relative interiors by strict
diagonal sum. Thus any other diameter meets one of $A,B,C$,
since a segment cannot cross all three sides of their triangle.
A new diameter endpoint with mate $A$ lies on the open
$60^\circ$ arc centered at $A$ from $B$ to $C$ by the distance
bounds to these two vertices. It cannot be at diameter from
either $B$ or $C$, and hence is a leaf. The analogous statements
hold at the other two pivots.

Let $u$ count these leaves and $F$ be the remaining sites outside
the $3+u$ diameter endpoints. Let $e$ count the $q$-pairs among
the diameter endpoints. We have
\[
                             e\le3.                             \tag{2}
\]
In fact the [active mark bound, §§1–3 of the matching proof](../diameter-matching-support-budget-1964/theorem.md)
after rescaling by $1/q$ gives $e\le h-\beta$: this is the
active-only count, or $\rho\ge0$ in the jump deficit when
there are at least two non-diameter sites and no cuts. There
is no simultaneous step since the diameter graph has a cycle,
so $\beta=0$, and all extra leaves, and only those leaves, are
intermediate mates in the three fans. Hence $h=3$.

No two sites in $F$ can form a $q$-pair. Otherwise their closed
$q$-disks contain all sites. Place the pair at $(\pm q/2,0)$.
Other sites have abscissas strictly between those of the ends,
and two such sites on the same closed side, reflected and ordered
so $y_1\ge y_2\ge0$, have squared distance strictly less than
$(|x_1|+q/2)^2+y_1^2\le q^2$. This precludes the diameter
triangle. Nor can a leaf have a $q$-neighbor in $F$: all site
rays at its pivot lie in one open semicircle, since the unit
disk at a diameter mate contains the set. On the pivot's unit
circle the leaf lies between the two extreme mates, one of which
would therefore be strictly farther from this neighbor, impossible.

If $F$ is empty we have $N=e\le n$. Otherwise every member of $F$
lies in the three-disk intersection $K$, so $q\ge1/\sqrt3$ by
the circumradius (or average the three squared distances).
Altogether at most $|F|+3$ contacts at $q$ go from $F$ to the
triangle. For $q=1/\sqrt3$, $K$ is the center alone. Otherwise
no triple contact exists and each pair of circles has at most
one intersection in the third disk: the intersection beyond the
corresponding edge has distance
$\sqrt3/2+\sqrt{q^2-1/4}>q$ to the third vertex.
Thus $N>n$ forces
\[
                          u<e\le3 .
\]

Put $\theta=2\arcsin(q/2)$, so $30^\circ<\theta<60^\circ$.
With no leaves $e=0$. With one leaf at most one pair can be
marked, since the angular distances from its two fan extremes
sum to $60^\circ$. With two leaves at one pivot $e\le2$:
among the four angles including the arc ends, no angle can be
the middle of two successive increments of $\theta$, so each
angle belongs to at most one pair with difference $\theta$.
Thus $u=2$, $e=3$, and the leaves have different pivots,
say $A,B$.

In the coordinates in the statement write
\[
 U=(\cos\alpha,\sin\alpha),\qquad V=(1-\cos\beta,\sin\beta).
\]
To realize three pairs, each leaf must have a $q$-pair to a
triangle vertex and they must also have $|UV|=q$. Hence
$\alpha,\beta\in\{\theta,\delta\}$ with
$\delta=60^\circ-\theta$.
The identity
\[
           |UV|^2=3+2\cos(\alpha+\beta)-2(\cos\alpha+\cos\beta)
\]
gives these cases:

* For unequal angles, $|UV|^2-q^2=2-2\cos\delta>0$.
* If both are $\delta$, then $|UV|=2\cos\delta-1>q$, since
  $4\sin(\delta/2)<\sqrt3$ and
  $q=\cos(\delta/2)-\sqrt3\sin(\delta/2)$.
* If both are $\theta$, then $|UV|=2\cos\theta-1=1-q^2$.

Consequently $q^2+q=1$, and $\theta=36^\circ$ by the
elementary identity $2\sin18^\circ=(\sqrt5-1)/2$.
Since $e=3$, $N>n$ now requires all $b+3$ possible triangle
contacts with $F$. This says precisely that every member of $F$
has a contact and all three double contacts occur. In particular
$b\ge3$. That these choices really work follows from the geometry
below.

## 2. A separating length

Write $O=(1/2,\sqrt3/6)$ and $r_0=1/\sqrt3$. The lens $K$
has interior since $q>r_0$. If $X\in K$, the radius
$r=|X-O|$ satisfies
\[
       r_0^2+r^2+r_0r\le q^2
\]
by choosing a triangle vertex making an angle of at least
$120^\circ$ with the direction to $X$ at $O$, or directly
if $r=0$. Hence $r<2/25$: at $2/25$ the left side exceeds
$q^2=(3-\sqrt5)/2$. In particular $\operatorname{diam}K\le4/25$,
and $|U-X|,|V-X|>4/25$ by
$|U-O|=|V-O|\ge\cos36^\circ-1/2>3/10$.

The junction $J_A$ common to the circles about $B,C$ lies on
the ray from $A$ toward $O$. Its distance to $A$ is the smaller
root of
\[
                        z^2-\sqrt3 z+1-q^2=0.
\]
Indeed the roots are $\sqrt3/2\pm\sqrt{q^2-1/4}$ and the
larger root lies outside the disk at $A$; the smaller is
$\lambda$. For this last identity put $c=\cos6^\circ$,
$s=\sin36^\circ$; then $2c=\sqrt3(1+q)/2+s$,
$s^2=1-(1+q)^2/4$ and $q(1+q)=1$. Substitution gives
$1-2\sqrt3c+4qc^2=0$, with
$1/2<1/(2c)<1/\sqrt3<q$. Thus the smaller root indeed
belongs to the lens. Define $J_B,J_C$ by symmetry.
For any $X\in K$ the angle from $AX$ to one of $AB,AC$
is at least $30^\circ$. Hence
$|AX|^2-\sqrt3|AX|+1\le q^2$, with equality at the lower
root only on the bisector toward $O$. Thus
\[
             |AX|\ge\lambda,\qquad |AX|=\lambda
                     \ \Longleftrightarrow\ X=J_A,              \tag{3}
\]
and similarly at $B,C$.

In the other direction,
\[
             |UX|\le\lambda,\qquad |UX|=\lambda
                     \ \Longleftrightarrow\ X=J_A,              \tag{4}
\]
and similarly for $V,J_B$. To see this, a maximum over $K$ must
be on its boundary. At a smooth boundary point on just one
circle, say centered at $T$, a local maximum on the circle would
require $TX$ directed opposite to $TU$. This is impossible:
the rays from $T$ to $K$ and to $U$ all lie in an open semicircle
toward a diameter mate, since $K$ and $U$ are within one of
that mate. Thus only the three junctions can maximize.
They are a common positive homothetic image of $A,B,C$ about
$O$, by (3) and $\lambda<r_0$. The vector $U-O$ has strictly
positive scalar products with $B-A,C-A$ (both coordinates of
$U-O$ are positive), so $J_A$ is uniquely farthest from $U$
among the three. Finally,
$|UJ_A|^2=1+\lambda^2-2\lambda\cos6^\circ=\lambda^2$.

The only other length among the five specified endpoints besides
one and $q$ is $y=|UC|=|VC|=2\sin12^\circ$, with
$4/25<y<1/2<\lambda$ (use $2t/\pi\le\sin t\le t$ for
$t\in[0,\pi/2]$). These facts prove sufficiency for every
prescribed $F$: no other unit or $q$-pairs arise, and there
are exactly five diameters, $N=3+b+3=n+1$ and exactly five
$\lambda$-pairs by (3) and (4).

## 3. Counting the rare ranks

At any of the five diameter endpoints, at a distance strictly
below $q$ there are at most two targets in $F$. Otherwise take
a target intermediate in angular order, and a triangle vertex
at distance $q$ from it. This witness is not the pin. All these
rays from the pin are in the same open semicircle by its diameter
mate. Some extreme target would then be strictly farther than
$q$ from the witness, impossible.

Between $\lambda$ and $q$ only triangle-to-$F$ pairs occur;
their count is $3b-(b+3)-3=2b-6$, and each rank has at most
six pairs. Between $\operatorname{diam}K$ and $\lambda$ there
are the $2b-2$ leaf-to-$F$ pairs other than the two at $\lambda$,
with at most four per rank, and the two pairs at $y$, giving at
most six per rank altogether. Since $n=b+5\ge8$, every length
in these open ranges is rare. Including one and $\lambda$ gives
(1), using just the leaf-to-$F$ pairs for the lower open range.
If $N\le n$, the diameter is rare by the planar diameter bound
(or directly there are $3+u$ diameters), and $q$ is rare as
well. $\square$

For independent scalar and pair-class diagnostics run
`python3 -B verify.py` and compare [replay.txt](replay.txt).
These checks do not replace the geometry.
