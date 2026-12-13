# Seven or eight retained vertices

Use [the theorem](theorem.md) through §3. Here $D<1.14$,
$m<w<.16$ and $v\le1$. All $j$ selected seams are matched
and have the **same** span $z=Z(\lambda)$.

## 1. The two incidence channels are incompatible

We count incidences from selected seam sites to their minimum
neighbors in $B$. Among these let $h$ count neighbors in $C$,
and $L$ count attached neighbors, always with incidence
multiplicity.

**A cut neighbor requires $z<.42$.** Use exactly the local
[2277 endpoint argument](../n19-nine-active-connected-diameter-tree-with-cuts-2277/endpoints.md)
([pinned copy](https://github.com/blakestone-x/math/blob/3605a29233eb70628560acbdec38cef719390cbf/Erdos-132-convex-lattice/n19-nine-active-connected-diameter-tree-with-cuts-2277/endpoints.md)).
Its §1 uses just the matched seam, a cut, $m<.16$, and the
unit-disk conditions, not the active count. The two support
normals lie at angles $\pm\zeta$ from the outward attachment
direction, where $z=2\sin\zeta$. Writing $q$ for the distance
from the seam site to the **other** end of the cut, one has
$1-m\le q\le1$ and
$$
 3\zeta\le\arccos(m/2)+2\arccos(q/2)-\pi,\qquad \zeta<.21 .
$$
Its §2 applies to our same two rows and $D<1.14$: if the pivot
has a same-row predecessor on the side of this cut endpoint,
their chord is below $1.55m$, impossible by (2) with $z<.42$.
Here a predecessor means the next retained vertex toward that
ordinary gap, in either direction. Thus among seam pivots only
$2,r-1$ are eligible. Consequently $h\le4$ by path degree,
and $h\le2$ if $c=2$ since the two cut ends are one apart.

**An attached neighbor requires $z>.5$.** We use exactly the
local slot proof of [2230 §§5–6](../n19-h9-connected-nine-active-strict-2230/mixed.md),
as applied with cuts in
[2277 §5](../n19-nine-active-connected-diameter-tree-with-cuts-2277/theorem.md).
The two attached sites have distinct active attachments by
[contacts §4](contacts.md), and all their supports are active
diameter mates. No two supports across this minimum edge are at
diameter, by 2230 §2's one-step cap test using $D<1.174$ and
$m<.1962$. Its three-disk witness is available for **every**
diameter here: remove its retained endpoints and their retained
neighbors, at most four consecutive path sites, leaving an
edge for $r\ge7$. The test uses a convex combination of the
two inactives, within one of either endpoint of the witness.
The signed-normal and further-mate comparisons of 2230 §§5.1–5.2
now apply just to these two attached sites, with no restriction
on unit supports elsewhere.

Precisely, at a seam with pivot $P$, the neighboring attachment
is a **leaf** $Q$ sharing a diameter mate $U$ with $P$.
This $U$ is a retained mate of $P$, and the bound (4) of
2230 §5 gives $PQ/m\le D+z$. The other retained mate $R$
of $P$ satisfies $RU=z$, and $R,P,U,Q$ is a three-edge
path, so (2) gives
$$
      \sqrt3m<p\le 2z\,PQ\le 2z(D+z)m .
$$
In particular $z>.5$ since $D<1.14$. The neighbor is a
single, as its only possible support is $U$. For each fixed
seam and $U$ at most one slot is available: the unit circle
at $U$ is clipped by the other support disk to a short arc
ending at the seam. The terminal mates $P_2,P_{r-1}$ each
allow just one seam pivot ($3,r-2$, respectively), and each
interior split allows at most two, so $L\le2+2v$.

Thus **$hL=0$**, not just two independent upper bounds.
Of the remaining incidences, at most $2(\theta-c)$ go to
unattached sites outside $C$, and the missing degrees at
seams total at most $2k$ by the path forest. This yields
$$
 2j\le 2k+2(\theta-c)+h+L,\qquad
 h+L\le\max\{2+2v,\ 2+2[c\ge3]\}.                         \tag{5}
$$

## 2. Seven retained vertices

Here $u=1$. If $i=3$ then (1) forces $j=5,\ e=4$.
All turns equal $\lambda$ and all four hinges are marked.
An unsplit hinge gives $H(\lambda,\lambda)=p$, impossible
at a hinge shortened by the omission.

For $i\le2$ use (1), (3), (5):
$$
  i+2\le j\le 3+i-v-c+(h+L)/2 .
$$
Hence $h+L\ge 2(c+v-1)$. In particular $c\le3$. The upper
bound in (5) forces equality throughout: if $v=1$ it needs
$c=2$ and $L=4$; if $v=0$ it needs $h+L=2$ for $c=2$
or $h=4$ for $c=3$. In every case $j=i+2$ and (1) requires
$g=1,\ e=4$, so all four actual hinge candidates are marked.

**Interior split.** If $v=1$, write $U=P_t$ for the split
pivot and $Q$ for its sole omitted leaf. To provide all four
slots, both seam pivots $P_{t-1},P_{t+1}$ must be selected
and use the same single $Y$ attached to $Q$ and supported
by $U$ (there is at most one such attachment). The two
subturns at $U$ are equal: their two marked hinges have
the other angle $\lambda$, and $H$ is strictly increasing.
Reflection in $UQ$ takes $P_{t-1}$ to $P_{t+1}$, and also
$P_{t-2}$ to $P_{t+2}$ because the flanking turns both equal
$\lambda$ and the directed diameter vectors turn in one
sense. Thus it interchanges the two distinct seam sites.
Equidistance from them puts $Y$ on $UQ$, but $UY=1$ then
gives $QY=\sigma$ or $D+1$, neither equal to $m$.

**Terminal split.** Reflect so it is at $2$.
The four full turns at $3,4,5,6$ alternate by the three
unsplit marks and strict monotonicity (the two values may
coincide).

* If $h>0$, both terminal seam pivots $2,6$ are selected,
  since $h$ reaches its full bound and each can have at most
  one cut neighbor for $c=2$, two otherwise.
  Then $\theta_2=\theta_6=\lambda$ and
  $H(\theta_6,\theta_3)=p$ by alternation. But the hinge
  $(2,3)$ uses a strictly shorter subturn at $2$, impossible.
* Otherwise $L=2$, so the slots at pivots $3,5$ are both used.
  Put $\theta_3=\theta_5=\lambda$, $\theta_4=\theta_6=\rho$,
  and $q=Z(\rho)$. The slot at $5$ uses mate $P_6$ and leaf
  $P_7$, hence $q=P_5P_7\le(D+z)m$. Adding the two chords
  $P_2P_4,P_4P_6$ of length $z$ whose directions differ by
  $\lambda+\rho$ gives
  $$
       W=P_2P_6=2z\cos((\lambda+\rho)/2)\le1,\qquad Wq=p
  $$
  by the marked hinge. So
  $D+z\ge p/m=m+\sqrt{4-z^2}$, and $D<1+m$ gives
  $z>(\sqrt7-1)/2>.82$. Hence $W>z>.82$ and
  $q=p/W<.30/.82$, so $\rho<.38$. With $\lambda<\pi/3$
  the formula now gives $W>1$, a contradiction.

## 3. Eight retained vertices

Here there are no omissions. If $i=0$, (3) is impossible.
If $i=1$, (3) forces $k=1,\theta=2$, so $F=8$. The four
active sites in each row take their attachments to the
corresponding side of a cut; the two remaining members of
$B$ are its ends. This contradicts the cut-arc test in §3
of the theorem.

For $i=2,3$, (3) and (5) with $v=0$ give
$$
     i+1\le j\le 2+i+\Delta-c+1+[c\ge3]\le 1+i+\Delta .
$$
Hence $i=2$ forces $j=3,\ e=5$, and $i=3$ forces $4\le j\le5$
and $e+j\ge9$. For $i=4$, (1) alone gives $j=5,\ e=5$.
Thus either all five hinges are marked and $j\ge3$, or four
are marked and $j=5$.

If all are marked, the six turns alternate. For **distinct**
alternating angles use the first part of
[2233 §3](../n19-h9-connected-eight-active-unpruned-strict-2233/theorem.md),
which concerns only the eight path sites and three selected
positions in this calculation. Here are the hypotheses and
the resulting obstruction. Selection forces one common angle,
so three positions of one parity are selected. Write their
angle as $\lambda$, the other as $\rho$, set
$\delta=(\lambda+\rho)/2$, $q=Z(\rho)$. We have
$6\delta<\pi$; both ordinary legs are at most one and
$2qz\cos\delta=p$. The two rows are concentric, and on the
selected row of radius $A=q/(2\sin\delta)$ the three actual
seam sites are inward projections with radial factor $t=1-m/A$.
For $B(Q)=\sqrt{m^2+tQ^2}$, $W=2q\cos\delta$, the proof
of (5) there therefore gives seven low levels
$$
               m<tq<B(q)<q<tW<B(W)<W .
$$
It uses only the above leg bounds and (2) of that proof,
$p/m=2D\cos(\lambda/2)-m$, here from $m=f(z)$.
The opposite row also realizes $z$ and $2z\cos\delta$,
both low as their path gaps are two and four. If $z>q$
the latter exceeds $W$. If $z<q$ then $m<z$, so $z=tq$
or $z=B(q)$ as all seven low levels are used. The first
choice contradicts $z>2m$ (as in that argument, from
$\max(z,q)<.446$) and 1319. The second puts $2z\cos\delta$
strictly between $B(W)$ and $W$ since $B(Q)/Q$ decreases.
No hull count, support assumptions on other sites, or exact
number of low lengths besides the upper bound seven is used.

It remains to handle **equal** alternating angles and the
four-mark case. In the latter, at most one of the six positions
is unselected. At least one of the four marked pairs has both
positions selected, so $\lambda=\tau$. A marked pair with
one turn $\tau$ has both turns $\tau$. Hence an unselected
position with angle different from $\tau$ must be at an end,
next to the one missing mark. If all angles were $\tau$ all
hinges would be marked. Thus in either remaining case, after
reversal, positions $2,\ldots,6$ all have angle $\tau$ and
**at least one of these positions is selected**.

For completeness here is the shortened uniform palette argument.
The first seven letters have coordinates $P_j=(-1)^j R e^{ij\tau}$
after a possible reflection and rigid motion, since successive
step vectors have ratio $-e^{i\tau}$, where
$R=D/(2\cos(\tau/2))$. The unit three-step chord is
$2R\cos(3\tau/2)$. As $6\tau<\pi$ (already $D<1.14$) and
$2R\sin3\tau=P_1P_7<1$ (same row), $\tau<\pi/9$.
Put $t=1-m/R$ and $B(Q)=\sqrt{m^2+tQ^2}$ as before;
every selected site here is $tP_j$ in these coordinates.
A selected index in $\{2,3,4,5,6\}$ with partners at
differences $2,3,4$ in the uniform segment gives
$B(z), B(1), B(W)$ for $z=2R\sin\tau$, $W=2R\sin2\tau$.
Such a selected index exists: the four-mark case selects
all five positions (use $2$), and with all six turns equal
the whole eight-letter segment is uniform, so every interior
position has the needed partners there.

Now $z^2=D\sigma$, $m\le\sigma/\sqrt{1-z^2/4}<1.021\sigma$
by the derivative in $D$ of the formula for $f$, using
$z^2<.16$. Thus $t>.74$ and
$tz/m>\sqrt{D/\sigma}/1.021-2\sqrt{\sigma/D}>2$.
Writing $\lambda_2$ for the next level above $m$, we obtain
$$
        m<\lambda_2\le2m<tz<B(z)<z<B(W)<W<V<B(1)<1 ,
        \qquad V=2R\cos(5\tau/2).
$$
Here $tz$ need not be realized. The two contractions follow
from $mR<z^2$, $W/z=2\cos\tau$ gives $B(W)>z$,
and $V>W$ uses $\tau<\pi/9$. Finally $tD^2+m^2=1$ gives
$1-B(1)^2=tp<p=4R^2\sin2\tau\sin\tau
<4R^2\sin4\tau\sin\tau=1-V^2$.
The eight actual low levels contradict the palette bound.
This completes the proof. $\square$
