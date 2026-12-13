# Four ranks suffice for a regular odd diameter cycle with arbitrary isolates

Let $n$ distinct planar sites have diameter graph consisting of
one cycle of odd length $h=2m+1\ge7$ and isolated vertices.
Assume the $h$ active sites are the vertices of a regular polygon.
There is **no restriction** on the number or arrangement of
isolates compatible with this hypothesis. Write $\mu$ for
multiplicity on unordered pairs and call an occurring distance
rare if its multiplicity is at most $n$.

**Theorem.** If the second and third largest distinct distances
both occur more than $n$ times, a fourth exists and occurs
**strictly fewer** than $n$ times. Consequently the diameter
and at least one of the next three distances are rare.
Three ranks alone do not suffice by
[2089](../top-three-rank-obstruction-2089/theorem.md).

Only the active polygon is assumed regular. In particular the
unsupported sites below need not lie on circles prescribed in
advance. This is not a result for irregular odd cycles or for
cycles with attached leaves.

## 1. The common body and the actual second length

Use circumradius one, center $O$, active set $A$ and isolates $F$.
Write
$$
 \alpha=\pi/h,\quad c=\cos\alpha,\quad C=\cos(3\alpha),
 \qquad D=\sqrt{2+2c},\quad L=\sqrt{2+2C}.
$$
The first two lengths of $A$ are $D,L$, both on $h$ pairs.
There are at least three distinct lengths in $A$ since $m\ge3$.
The second length $R$ of the **whole set** satisfies $L\le R<D$.
Every isolate is in
$$
 K_R=\bigcap_{P\in A}\overline B(P,R).
$$
For $f(x)=1+x^2+2cx$ let $r_R$ be the positive solution
$f(r_R)=R^2$. Since $1<R<D$, we have $0<r_R<1$.

Each nonzero point $Y\in K_R$ is farthest from one or both
active vertices nearest to its antipodal direction. If its
radius is $y$ and the smallest angular error from that
direction is $\varepsilon\le\alpha$, its maximum squared
distance to $A$ is
$$
                    1+y^2+2y\cos\varepsilon.
$$
Consequently $y\le r_R$. The only points with two tight
centers are the $h$ junctions of radius $r_R$ in the active
vertex directions: equality requires $\varepsilon=\alpha$,
and $h$ is odd. The origin has no tight center.

The boundary comprises the short radius-$R$ arcs
$C_P$ on the circles at $P\in A$ between consecutive
junctions. Indeed directions within $\alpha$ of $-OP$,
interpreting $OP$ as a vector, have $P$ as a farthest active
vertex. The boundary radius on each such ray is the unique
positive solution of $1+y^2+2y\cos\varepsilon=R^2$.
It varies continuously, giving the arc, and the two extreme
directions give its junctions. All rays from $P$ into $K_R$
lie in the open semicircle about $PO$ since $r_R<1$.

For a fixed $Z\in K_R$, the distance to an intermediate point
of an arc $C_P$ is strictly smaller than the larger endpoint
distance: the angle at $P$ from $PZ$ to the intermediate ray
is strictly smaller than the larger of the two endpoint
angles, all in $[0,\pi)$. Also $Z\ne P$. A maximizing pair
for this compact body must be on its boundary, and this
argument at **each** end forces both ends to be junctions.
Therefore
$$
 \operatorname{diam}(K_R)=D r_R<R,\qquad
 R^2-D^2r_R^2=(1-r_R)(1+r_R+2cr_R)>0.                       \tag{1}
$$
This uses all junctions, sampled or not.

Let $j$ be the number of selected junctions, $s$ the number
of other boundary sites (singles), and $i$ the number of
interior isolates (unsupported). Thus $n=h+j+s+i$.
If $R>L$, there are no active $R$-pairs, hence by (1)
$\mu(R)=2j+s\le n$. Under second-length richness we have
instead
$$
            R=L,\qquad \mu(L)=h+2j+s,\qquad j>i.             \tag{2}
$$

## 2. Third-length rigidity

Hereafter put $r=r_L$ and
$$
                  B^2=1+r^2+2Cr,\qquad M=Dr .
$$
The lengths agree with the aligned construction of
[2089](../top-three-rank-obstruction-2089/theorem.md),
and $M$ here is an **unsquared** length. The comparisons
proved in [2098](../third-ring-fourth-and-fifth-ranks-2098/theorem.md)
give
$$
 D>L>B>M>1.
$$
In detail, $B^2-M^2=(1-r)^2(1+r)>0$; $M>1$ follows from
$c>.9,\ r>.59$. The outer polygon's third chord and all
outer-to-junction distances below $B$ are strictly below $M$
by the same offset comparisons in 2098. These comparisons
of lengths require no third ring to be present.

Since $j>0$, a selected junction supplies $B$ at circular
offset $m-1$ from its vertex direction. Thus the actual
third length $d$ satisfies $d\ge B$.
We show that $d>B$ is incompatible with third-length richness.

At any distance greater than one an unsupported site has at
most two active neighbors by circle intersection: the center
$O$ has none and any other site gives distinct circles.
For a single $Y$ in the open arc $C_P$, only the two polygon
neighbors $Q_-,Q_+$ of $P$ can be active contacts in $[B,L)$.
Indeed every active vertex other than $P,Q_-,Q_+$ has
angular error at least $3\alpha$ from the antipodal direction,
so its squared distance to $Y$ is at most
$1+y^2+2Cy<B^2$, since $y<r$ and $C>0$.

Moreover each $YQ_\pm$ varies strictly monotonically from one
endpoint of $C_P$ to the other, with endpoint lengths $L,B$
in some order. To see this, the rays $PY$ deviate from $PO$
by less than $\alpha$: $Y$ lies within angle $\alpha$ of
the antipodal direction at the origin, and $PY$ is the sum
of the vectors $PO$ and $OY$. The rays $PQ_\pm$ make angles
$\pi/2-\alpha>\alpha$ on opposite sides of $PO$. Hence as
$Y$ traverses the short arc, the two corresponding angles at
$P$ vary strictly monotonically, and the lengths do likewise.
The endpoint values follow from offsets $m,m-1$.

For $d>B$ there are thus at most $\min(2s,2h)$ contacts
from singles, with at most two on each of the $h$ arcs.
There are no active-active or active-junction pairs at $d$,
and (1) excludes isolate-isolate pairs. By (2),
$$
                 \mu(d)\le\min(2s,2h)+2i
                         \le s+h+2i<n .
$$
Under third-length richness this proves $d=B$. It also
forces $s=0$, since every single would give a length
strictly between $B$ and $L$ by the monotonicity just proved.
We now have
$$
                 h+j+i=n<\mu(B)\le2j+2i,
 \qquad\text{so}\qquad j+i>h,\qquad j>h/2.                   \tag{3}
$$

## 3. A later rare length

The $h$ possible junctions form a regular polygon whose
diameter pairs constitute a single $h$-cycle: their circular
offset is $m$, coprime to $h$. An independent set in this
cycle has size at most $\lfloor h/2\rfloor$ (each selected
vertex needs a distinct unselected successor). By (3) two
selected junctions realize $M$, strictly smaller than $B$.
Thus a fourth length $e$ exists, and $M\le e<B$.

The active-active and active-junction remainders are below
$M$ by §2. Within $F$ no length exceeds $M$ by (1), and
only pairs of junctions can attain $M$, including when
some junctions of the common body are absent from the set.
The selected junctions give at most $j$ such pairs by the
cycle degree. The unsupported sites contribute at most
$2i$ active contacts at $e\ge M>1$. Therefore
$$
                        \mu(e)\le j+2i<n
$$
since $i<j\le h$. The diameter itself occurs on $h\le n$
pairs. This proves the theorem. $\square$

The [exact diagnostic](verify.py) checks cyclic offsets,
the independent-set step, and finite instances of the two
integer multiplicity estimates. The proof for arbitrary
sizes and placements is analytic.
