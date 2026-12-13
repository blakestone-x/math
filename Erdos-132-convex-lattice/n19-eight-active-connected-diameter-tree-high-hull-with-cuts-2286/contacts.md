# Contacts at the cut scale

Use §§1–2 of [the theorem](theorem.md). The relevant local inputs
are [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
before any sibling restriction, the
[2273 contact estimates](../n19-long-retained-tree-many-actives-strict-cuts-2273/contacts.md)
and the near-cap test of
[2218 §§2,5](../strict-gap-connected-nonagon-single-level-2218/theorem.md).
We give the domains of their use. In particular we do not infer a
cap witness at the middle diameter of a six-vertex retained path.

## 1. Active and supported layers

The active comparison of 2106 §1 applies with $D<5/4$: only
leaves with the same diameter mate can be within $w$ of one
another. Indeed different mates and no common mate give at
least $p/D$ by Ptolemy, while at a common mate one further
diameter gives the strict three-step comparison in that section.
A shortest chord between sibling leaves must be consecutive in
their short fan. At a terminal pivot with $t$ omissions there
are $t+1$ leaves; at an interior split only $t$. Hence
$\varepsilon\le u-v$.

For a site $X\in B$ and **any** unit support $U$, the unit
normal $N=X-U$ satisfies
$$
                   N\cdot(X-W)\ge |X-W|^2/2
$$
for every inactive $W$. This uses $UW\le1$ even when $U$ is
inactive. Thus $B$ is strictly exposed among the inactives.
By 2273 contacts §2 every minimum edge in $B$ joins consecutive
vertices: a site on each side would force the endpoint normals
to have angular distance over $120^\circ$, impossible by
$D+m<\sqrt3$. A cycle must use the whole boundary, joining
the two ends of a cut in at most $\lfloor b/2\rfloor\le5$
minimum steps in the shorter direction, impossible by $5m<1$.
Thus there are $b-k$ edges for $k\ge1$ path components.

## 2. The branch below $\sigma$

For $m<\sigma$ there are no active-inactive minimum pairs by
the triangle inequality with a diameter mate. For $r\ge7$ use
2273 contacts §3 for the sites of $I$: they have at most three
minimum neighbors in $B$, and sites attaining three are not
minimum neighbors of one another. The pure part of that proof
uses the displayed normal inequality and $D+3m<\sqrt3$;
neither a bound $b\le9$ nor active-only supports are needed.
For $r=6$ there is at most one site of $I$ and the degree
bound alone uses $D+2m<\sqrt3$, true since $m<\sigma<.174$.
Specifically, its neighbor rays are separated by at least
$60^\circ$, and the strictly exposing normals of any chosen
$B$ neighbors lie in their own nearest-direction cells. They
fit in an arc shorter than $120^\circ$ by the difference bound
$D+2m$ (unwrap about one of them). Four cells would require
traversing two full cells each of width at least $60^\circ$.

For $i\le3$ the vertices with degree to the outer layers below
three cover all internal minimum edges of $I$. On at most
three vertices the number of edges is at most the size of such
a cover plus $[i=3]$. Thus incident minimum edges cost at
most $3i+[i=3]$, and
$$
       \mu(m)\le u+(b-1)+3i+[i=3]=18-r+2i+[i=3]<20 .
$$
If $i=4$, (1) forces $r=8,\ c=2,\ g=1,\ j=5,\ b=7$.
All five members of $B\setminus C$ are interior to active
triangles. With eight actives and two cut participants, the
hypothesis of **at least eleven strict hull vertices**
therefore puts a strict vertex in $I$. All its minimum rays
fit in an open semicircle, so its **total** minimum degree
is at most three. Count these incident edges first and apply
the same three-vertex cover argument to the remaining members
of $I$, with degrees still measured toward $B$. This gives
$\mu(m)\le 0+6+3+(9+1)=19$. No such configuration is possible.

## 3. The only short length

Take $\sigma\le m<w$. Thus $D<1.144,\ m<.163$. We count
short pairs, of length at most $w$.

* At most $u$ are active-active: by §1 these are sibling pairs,
  and two fan steps give a chord at least $\sqrt3m>w$ by
  summing the chord vectors on an arc of angle below $\pi/3$.
* Each inactive has at most one **retained** short active neighbor.
  Indeed two such neighbors $P,Q$ cannot be at diameter. With
  a common mate they are separated by at most $w$ since the
  cosine law at this mate gives squared separation at most
  $4w^2-(p-w^2)^2=w^2$, impossible for retained vertices.
  Without a common mate choose mates $U,V$ of $P,Q$ with
  $UV\le1$: if all cross pairs of mates were at diameter, two
  choices on either side would give a four-cycle with the
  corresponding vertex and one opposite mate. But the only two
  retained leaves have nonadjacent mates. Now the local
  Ptolemy-angle test of 2218 §5 gives the contradiction. For
  clarity, at the common short neighbor $X$, $PQ\ge p$ forces
  $\angle PXQ\ge2\arcsin(p/(2w))\ge2\pi/3+2w$ by the cosine
  law ($p>w$) and the arcsine derivative from $\sqrt3/2$.
  An argument above one already excludes the pair. Yet
  $UX,VX\in[1-(w-\sigma),1]$ give
  $\angle UXV\le 2\arcsin(1/(2(1-w+\sigma)))<\pi/3+.2w$
  since $w-\sigma<.134w$ and $\arcsin'$ is below $1.18$
  up to $.53$. Each short ray is within $\pi/6$ of its
  reversed mate ray, as
  $\cos\angle UXP\le(w^2-p)/(2w)=-\sqrt3/2$
  by increasing $UX$ to one and then $XP$ to $w$.
* Each omitted leaf has at most two short inactive neighbors.
  Their rays at the leaf are within $\pi/6$ of the mate ray by
  the cosine law: at radius $h\le w$ the cosine is at least
  $(p+h^2)/(2Dh)\ge\sqrt{1-1/(4D^2)}$. Three would give two within $\pi/6$ at radii
  in $[\sigma,w]$, their squared separation bounded by
  $(w-\sigma)^2+4w^2\sin^2(\pi/12)<\sigma^2$.
* Inactive short pairs form a plane graph since $w<\sqrt2m$
  precludes a crossing by a nonacute angle in its quadrilateral;
  no edge can go through a site. The eleven inactive sites
  have at least $b$ strict vertices, so triangulation gives
  at most $33-3-b=19+i$ edges.

Thus there are at most $u+11+2u+19+i=30+3u+i<40$ short
pairs, using $i\le1$ when $u=2$. Since all low lengths
are rich, $m$ is the only short length. Every selected seam
is therefore **matched** to its pivot at distance $m=f(z_l)$,
so $m>\sigma$ strictly. Monotonicity gives the common span
$z$ and common angle $\lambda$ of the theorem.

## 4. Matching, including a possible middle diameter

If $PX=m$ with $P$ active and $X$ inactive, a mate $U$ of $P$
has $UX\in[1-\eta,1]$ for $\eta=m-\sigma<.134m$.
By the active cone of 2230 §2 the rays to all such $X$
at $P$ lie strictly within $\pi/6$ of $PU$, so at most one
is possible. At $X$ the cosine bound of §3 with $m$ replacing
$w$ becomes strict. In particular the comparison of 2273
contacts §1 gives, for any support $R$ of $X$,
$$
                    PR\le1\quad\Longrightarrow\quad UR=D.        \tag{4}
$$
Indeed $UR\le1$ would give $\angle UXR\le\pi/3+.08m$,
whereas $\angle PXR\le\pi/2-m/2$ and $\angle UXP>5\pi/6$.
Thus the implication holds for **each** mate $U$.

We give the additional leaf test needed here. If $P$ is omitted,
$PU=UR=D$ with $P\ne R$, then **$RX\ge D-m$ is impossible**.
Put $\gamma=2\arcsin(m/(2D))$. The angle $XUP$ is at most
$\kappa$ given by
$$
 \cos\kappa=\frac{D^2+1-m^2}{2D},\qquad
 2D\sin\kappa=m z,\qquad 0<\kappa<\gamma/2 .
$$
The first bound uses the cosine law increasing $UX$ to one;
the sine identity follows from $4D^2\sin^2\kappa=
4m^2-(p-m^2)^2$ and $p-m^2=2m\sqrt{1-z^2/4}$ at an occupied
seam. The strict angle bound uses $z<1$. But $RX\ge1-\eta$
and $h=UX\in[1-\eta,1]$ would imply
$$
 \cos\angle XUR\le
 \frac{D^2+h^2-(1-\eta)^2}{2Dh}
 \le\frac D2+\left(\frac D2+\frac1D\right)\frac{\eta}{1-\eta}
 <\frac D2+.22m .
$$
Since this last upper bound is below $.61$,
$\angle XUR>\arccos(D/2)-.28m$. The fan at $U$ extends
at least $\gamma$ beyond $P$ away from $R$, by omission and
minimum separation. Its angle therefore exceeds
$\arccos(D/2)-.28m+\gamma-\kappa>\arccos(D/2)$,
using $\gamma/2\ge m/(2D)$. Yet the fan angle is below
$2\arcsin(1/(2D))<\arccos(D/2)$, since $1<D<1.144$
implies $1-1/(2D^2)>D/2$. This proves the test.

Two active minimum neighbors of an inactive are now impossible.
With a common mate the squared separation bound of §3 at $m$
is strictly below $m^2$. Otherwise the argument there applies
unless both are leaves with adjacent mates. They cannot both
be retained leaves, and the omitted one contradicts the leaf
test with $R$ the other mate.

Finally (4) would give a four-cycle if $P$ had two mates,
and contradicts the leaf test at an omitted $P$. For a retained
leaf $P$, its mate $U$ is terminal and $R$ another mate of $U$.
Here the near-cap argument of 2218 §§2,5 applies: this diameter
$UR$ has a witness diameter with both ends within one of both
$U,R$, namely the last retained edge at the other end of the
path. Hence the intersection point of the unit circles at $U,R$
on the side of $X$ must be at least $\sigma$ away from $X$
by the three-disk contraction. Yet $RX=1,\ UX\ge1-\eta$
put it at distance at most $1.65\eta<\sigma$, as in
[2277 §2](../n19-nine-active-connected-diameter-tree-with-cuts-2277/theorem.md)
(the local estimate uses just $D<1.2,\ w<2\sigma/\sqrt3$;
no active count). Thus every support of an attached site
is indeed a diameter mate of its attachment, so these are
all active supports and $C$ is unattached.

## 5. Unsupported sites in the matched branch

For $r\ge7$ we use 2273 contacts §3 without altering the support
inequality. Its degree bound and independence of sites attaining
three use $D<1.14,\ m<.16$ and uniqueness of the active neighbor;
not the active or supported count. This gives the incident-edge
bound $3i+[i=3]$ for $i\le3$ as in §2. For $r=6$ only a
single site in $I$ is possible. The same **degree** bound holds:
the pure argument uses $D+2m<\sqrt3$. For the mixed argument
there, $(p+m^2)/(2Dm)>\sqrt3/2$ and $4Dm+4m^2<1$ at our
bounds $D<1.144,\ m<.163$. Thus with $Y\in I$ and $YP=m$,
using $P-U$ as direction zero, inactive minimum rays at $Y$
have absolute argument over $80^\circ$ while the $B$ normals
lie within $90^\circ$ of zero. By their nearest-direction cells
at most one $B$ neighbor occurs on either side, as in that
argument. This proves all assertions used in (3).
