# Two four-vertex diameter paths with both jumps occupied, at arbitrary order

Let a finite set of $n$ distinct planar points have as its diameter
graph two disjoint four-vertex paths and any number of isolates.
Write $D>1>d$ for the top three distinct lengths after scaling.
A **cut** is a unit pair of diameter isolates. Assume both opposed
pairs of gaps between the two paths have cuts, as defined in §1.
Write $\mu$ for multiplicity on unordered pairs and put
$$
         p=D^2-1,\qquad \delta=1-d^2,\qquad \sigma=D-1.
$$

**Theorem.** If $\delta\le p$ and $\mu(1)>n$, then
$$
                \mu(1)+\mu(d)\le 2n+1,\qquad \mu(d)\le n.
$$

**Corollary.** With the stated graph and both jumps occupied,
there are two distinct realized distances each occurring at most
$n$ times, at **every** deficit. Indeed $D$ has just six pairs.
For $\delta>p$ use the forest theorem
[2160](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/all-high-deficit-diameter-forests-2160/theorem.md).
We do not assert the joint bound there.

There is no hull count, minimum-distance condition, or prohibition
on selected seam junctions. In fact a rich unit forces at least one
such junction. The proof adapts local arguments of
[2206](../two-components-hinge-star-both-jumps-2206/theorem.md)
and the missing-arm payment of
[2225 §3](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/two-components-hinge-star-one-jump-2225/theorem.md);
neither of their global statements applies to these two paths.
The two hinge counts would naturally give $2n+2$. We exclude
equality by reflecting two forced contacts, then comparing a
different contact in the same hinge.

## 1. Order, high pairs and three defects

Call a diameter endpoint active and a distance at least one high.
Use the original cut ledger
[1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md).
A cut crosses every diameter and every disjoint unit pair. Each
path splits two and two across the cut. The disjoint matching
diameters cross, so their orders on the two forward chains agree;
the middle diameter in each path joins neighboring matching
positions, since skipping a position would violate crossing.
Thus in active cyclic order the two paths have opposite two-letter
blocks, with two jumps between components in a half-period. A jump
consists of the two opposite gaps between blocks. Both jumps have
cuts between their respective gaps by hypothesis.

Focus on either path, or **hinge**. In path order it is $P,U,Q,V$,
and the polygon $H$ of actives and cut sites has cyclic order
$$
        P,Q,\ [X],\ A,B,\ [Z],\ U,V,\ [Y],\ C,F,\ [L].
$$
Here the matching diameters are $PU,QV,AC,BF$ with extra edges
$UQ$ and either $BC$ or $AF$. This naming is possible by
starting at the block with its terminal first. Brackets indicate
nonempty lists of cut sites; subscripts $f,e$ mean first and
last, possibly equal. The jumps have closed strips
$$
        Q[X]A\ ;\ V[Y]C,\qquad B[Z]U\ ;\ F[L]P.
$$
For a strip $r[G]s\ ;\ l[K]m$ we have $rl=sm=D$, where two
letters may denote the distance. Its cuts form a coordinatewise
increasing staircase of cells from first-first to last-last,
with steps advancing either list by one or both by one.
The only possible active-to-cut units, called arms, are
$$
                    rK_f,\quad lG_f,\quad sK_e,\quad mG_e.
$$
Both crossed legs $rm,sl$ are low. The only possible active units
are the two unused hinge corners, $PV$ in the displayed hinge and
the corresponding pair in the other. Call these units marks.
In particular all $H$ sides are low, as are the four active sides
of each strip quadrilateral. The polygon is strict by exposure in
diameter disks or in the unit disks at cut partners.

We record useful scale bounds. For the four matching diameters
and one cut, orient any two segments at their smaller angle modulo
$\pi$ and exchange heads. The sum vector is unchanged. Between
two diameters its norm is bounded by $D+1$ within one path and
by two between paths. Between the cut and a diameter the bound
is two. Thus the three respective lower bounds on line angles are
$$
 2\arccos((1+1/D)/2),\qquad 2\arccos(1/D),\qquad
 \arccos((3-D^2)/(2D)).
$$
The two gaps incident to the cut and at least one remaining gap
between paths give $D<1.09$: at $1.09$ the three arccosines
are above $.288,.409,.589$, respectively, and
$4(.288)+2(.409)+2(.589)>\pi$. This is the scale argument of
[2287 §1](../n19-two-four-vertex-diameter-paths-high-hull-with-cuts-2287/theorem.md),
independent of size. A strip quadrilateral with diagonals $D$
and four low sides gives $2D^2\le4d^2$ by the midpoint identity.
Thus
$$
             0<p<.19,\qquad D^2\le2d^2<1+d^2.                \tag{1}
$$

Let $c$ count cut sites, $\ell$ the total simultaneous staircase
steps, $f$ the count of missing arms, and $v$ the number of
marks. There are $c-2-\ell$ cuts. Among sites outside $H$ write
$I$ for the $i$ sites without any high pair, and $E$ for those
with active unit partners, called supports. The intersection
$\mathcal K$ of active unit disks has interior by the midpoint
of two cut sites. By
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
all eight circles supply positive arcs in active order with just
two tight circles at each transition. Indeed no fan has an
intermediate mate. Each $E$ site is a single on an open arc or
a double at a junction. Its supports have the same side sign
against each cut by crossing. Thus doubles can be selected only
on the four seams, the sides within a block, and at most one
per seam. Let $s_0,j$ count singles and selected junctions.
Then
$$
\begin{aligned}
 n&=8+c+s_0+j+i,\\
 \mu(1)&=6+c-\ell-f+v+s_0+2j,\\
             (4-j)+(2-v)+\ell+f+i&\le3 .                    \tag{2}
\end{aligned}
$$
The last inequality uses $\mu(1)>n$. We assume $\delta\le p$
from now on.

## 2. Local geometry and the slots at $H$

For a seam with endpoints $T,S$ of span $x$ and common diameter
mate $O$, take coordinates
$$
 T=(0,0),\quad S=(x,0),\quad O=(x/2,H_1),\quad J=(x/2,H_0),
 \qquad H_1=\sqrt{D^2-x^2/4},\quad H_0=\sqrt{1-x^2/4}.
$$
The junction is $J$, since the other intersection misses the
pivot disk. Every point $B_0$ of $\mathcal K$ is below or at
height $H_0$. In particular
$$
             B_0J<B_0O,\qquad
             h:=OJ=H_1-H_0=p/(H_1+H_0)>\sigma.               \tag{3}
$$
The junction therefore covers all sites and all of $\mathcal K$
within one. Every active vertex is visible at scale one, with
such a covering disk tight there. Cut sites are also visible at
one using a cut partner.

Every $E$ or $I$ site in the closed exterior half-plane of an
$H$ side is strictly closer to both ends than the side length.
For a seam or two consecutive cut sites sharing a partner, use
the common inner witness at radius at least one: in a midpoint
frame the point lies within the circle of radius half the side
about the midpoint, with equality in a full side distance
possible only at an endpoint. Otherwise use
[1963, local comparison (1)](../matching-junction-locality-1963/theorem.md).
For the side $rG_f$ the inner witnesses are $l,K_f$, and
similarly at the other ends. Across a simultaneous step use
the opposite cut partners at the two cells. In each case the
two witnesses are at least one from their own ends and within
one of the other ends, one another and the tested point.
The same exterior comparison holds on the active polygon for
any point of $\mathcal K$, using the two opposite active mates
at an ordinary side.

At each $H$ pin the high neighbors in $H$ form a consecutive
block: a mate block with possible immediate extensions or a cut
interval with possible end arms. For an $E$ pin the block is
its support set. Any $d$-target in $H$ must immediately flank
the block. Use the
[1899 acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md)
from a diameter at an active pin and a unit otherwise. The target
ray is acute to that ray by (1); no intervening visible low
vertex is possible. For an exterior pin, all ends of facing
sides, including tangencies, are lost as targets at least $d$ by
the exterior comparison. The remaining far chain is in angular
order. At an interior pin use cyclic order; on a side, the
inward semicircle. Use both directions for $H$ pairs.

A slot $W\to N$ at an active $W$ and an immediate $H$ neighbor
$N$ pays a pair $ZN=d$ with $WZ=1$. It has capacity one by
the cosine law in the polygon angle. All $E$-to-$H$ ties
(pairs at $d$) use such slots, using the bordering support.
On any one unit arc of angle less than $\pi$, if two positions
are within $d$ of a point then all strictly intermediate positions
are strictly within $d$, by the cosine law. All positions of
$\mathcal K$ on an active unit circle lie in the active polygon
angle and hence in the $H$ angle.

We will need an ordinary junction even if not a site. For the
junction $J_*$ at $r,s$, any single $B_0$ with support outside
$\{r,s,l,m\}$ satisfies $B_0J_*<d$. We recall the local
argument of 2206 §2. Inside the quadrilateral this follows by
strict convexity, since all four letters are within $d$ of
$B_0$. Outside it, $J_*$ inserts across $lm$: the spokes to
$r,s$ cross $sm,rl$ respectively by strict diagonal sums, and
the active vertices remain exposed. Thus it also inserts there
in the active polygon. Its two new sides are shorter than $lm$
by the exterior comparison. The same comparison applies to
$B_0$ on the new sides, with witnesses $r,s$ in the corresponding
order ($lr=D,J_*s=1$, and reflect). If $B_0J_*\ge d$, the ray
is acute to the support ray since $J_*$ is within one of that
support. On the far chain at least one of $l,m$ intervenes, is
visible at one even with $J_*$ added by (3), and is within $d$
of $B_0$, contradicting the scan.

Finally, an $E$ pair at $d$ crosses every cut line: both ends
are within $d$ of the two cut endpoints. In one closed half of
that lens their separation would be strictly below $d$ (the
half-lens calculation of 1960 §1, with centers separated by
$1>d$). By the two cut signs the supports of such a pair must
belong to opposite blocks of a single hinge.

## 3. Pins and strip charges

We pay all pairs involving $I$, **together with ties on missing
arms**, by
$$
                              2i+f+\ell .                     \tag{4}
$$
First, an $I$ pin has at most two $H$ targets at $d$. Otherwise
take three in their common angular lift of width at most $\pi/2$
by (1). If the middle target is a cut site, its cut partner is
within one of all three and sees the middle at one. The direction
opposite this partner from the pin is strictly between the extreme
rays by angular maximality; both extremes are then strictly farther
than $d$ from the partner and so at one. Three intersections of
two circles with distinct centers are impossible. If the middle
is active use the local argument through the cap in
[2169](../no-active-third-distance-mark-2169/theorem.md),
not its three-component conclusion. For a diameter mate $U_0$
of the middle and extremes $X_0,Z_0$ in some order, that argument
gives $U_0X_0=D$, $U_0Z_0=1$ and a common unit-disk intersection
at $U_0,X_0,Z_0$ of diameter at most one. There are no active
cross-component marks, so $Z_0$ is either inactive or in the
same component. A diameter of the other component lies in this
intersection, impossible.

The rest is the insertion payment of 2225 §3, detailed here
with no vacant sides. For $Y_0\in I$ and $Y_0B_0=d$ with
$B_0\in E\cup I$, the target is strictly exposed by its disk
at $Y_0$ and inserts outside one side $A_0A_1$ of $H$.
An inner common witness $O_0$ at distance $b\ge1$ to both ends
is impossible. Indeed with that witness at zero, diagonal
crossing gives $B_0=\lambda A_0+\nu A_1$ with positive coefficients
of sum greater than one. Since
$2Y_0\cdot A_j\ge |Y_0|^2+b^2-d^2$, we would have
$Y_0B_0^2<O_0B_0^2-b^2+d^2\le d^2$.
This protects seams, consecutive cuts sharing a partner, and all
sides at present arms (use the opposite cut site). Only missing
arms or simultaneous steps leave unprotected sides.

If $i\ge2$ and $\ell=0$, at most one side is unprotected by (2).
Both ends of any $I$-to-$I$ tie would insert there and be within
strictly less than its length of both ends by §2. The half-lens
test forbids that tie. If $i\ge2,\ell>0$ then $i=2,f=0$ and at
most one such tie is paid by $\ell$.

A seam junction sees $Y_0$ strictly within $d$ by (3). A single
is bracketed on its supporting arc by that seam and the present
arm, if available: the arm sees the adjacent cut neighbor at
one whereas the single sees that neighbor within $d$. The
unit-list order follows by strict monotonicity of distance to
that neighbor in the polygon angle, and likewise at the seam
end using the sibling. Hence only a single on a missing-arm
list can tie $Y_0$, and at most one per list by strict clipping
from the seam. If $f=1,\ell=0$, insertion on that very side
is impossible by the exterior comparison since one end is the
support. If $f=1,\ell>0,i>0$, then $i=1$ and $\ell$ pays the
possible tie. If $f=2,i>0$, then $i=1,\ell=0$. Each such
single must insert on the **other** unprotected side, so the
ties inject into missing arms. The arm at the insertion is
strictly below $d$: if it tied, its opposite cut site $O_0$
would see both side ends at least at $d$. The same crossing
argument then gives $2Y_0\cdot B_0>|Y_0|^2$ relative to $O_0$,
so $Y_0B_0<O_0B_0\le d$, impossible. This proves (4).

Call a jump saturated when both shores are singletons, all arms
are present and both legs tie at $d$. Write $\tau$ for their
number. Inside the two strips (pairs between the opposite closed
lists), excluding missing arms, the $d$ charge is at most
$$
                              c-2+\tau .                      \tag{5}
$$
For detail, on one strip a nonunit cut cell passing both flank
tests is a vacant turn corner or one of the two bridge corners
at a simultaneous step. Indeed the cut neighbors form intervals
in each row and column; a candidate must border both intervals.
The first row/column can also give an extra active-to-cut tie
beyond a present arm: $rK_2$ needs $G_1K_2$ unit and $lG_2$
needs $G_2K_1$ unit, incompatible first steps. Reflect at the
other end. If there are $k$ unit cells in $g$ staircase
components, $z$ singleton components and endpoint singleton
indicators $z_1,z_2$, the turn, bridge and extra end charges
total at most
$$
        k-2g+z+2(g-1)+2-z_1-z_2\le k+g-1,
$$
the number of cut sites of the strip minus one. Here a component
of $h$ cells has at most $\max(0,h-2)$ turns, and an extra end
charge requires two cells there. A tying leg requires both
lists singleton and its two passing arms present by the two
flanks. In this case there are no other charges beyond missing
arms and at most one leg unless saturated. This proves (5).

## 4. The four outer panels and two centers

Here are the local hinge estimates of 2206 §§2,4–6, with the
bookkeeping needed at equality. In the displayed hinge put
$v_0=[PV=1]$ and $\chi=[PV=d]$. Apart from $PV$ itself, the
only external $H$ ties associated to the hinge are
$$
            QZ_e,\quad UX_f,\qquad
            PY_f,\quad VL_e\quad\text{only if }v_0=1
                         \text{ for the last two}.            \tag{6}
$$
Indeed a cut site's flanks can pass at most the adjacent arm
endpoint on either side of its opposite cut interval, and then
reach just the next active in the block. This gives the four
listed possibilities and the corresponding ones of the other
hinge. For $PY_f$ the reverse flank at $P$ must pass $V$,
requiring the mark; similarly for $VL_e$. A pair of actives
outside the strips cannot pass an entire nonempty cut list
beyond a mate except for a leg already in (5); within the hinge
its only low cross-block option is $PV$. This also follows by
reading the high blocks of §2. Each of (6) needs its passing
arm present.

Use two panels per hinge:
$$
\begin{array}{c|cccccc}
 & T&O&S&R&M&N\\ \hline
 \text{first}&P&U&Q&V&L_e&Z_e\\
 \text{second}&V&Q&U&P&Y_f&X_f .
\end{array}
$$
Thus $T$ is a terminal, $O$ its pivot, $S$ the other mate of
$O$, and $R$ the other terminal. The neighboring cut sites of
$T,O$ are $M,N$ respectively, $MN=1$, and the two arm slots
are $OM,TN$. The eight arm slots are partitioned by these four
panels. Use the seam coordinates of §2 at $T,S$ and its
junction $J$. The other seam $O,R$ has junction $J'$.

We use also an entire-hinge frame:
$$
 \begin{aligned}
 Q&=(0,0),& U&=(D,0),\\
 P&=D(1-\cos\alpha,\sin\alpha),&
 V&=D(\cos\beta,\sin\beta),\\
 x&=PQ=2D\sin(\alpha/2),&y&=UV=2D\sin(\beta/2),\\
 \lambda&=(\alpha+\beta)/2,&
 PV^2&=D^2-2xy\cos\lambda .
 \end{aligned}                                               \tag{7}
$$
Both angles are in $(0,\pi/3)$ by low seams and the signs agree
by crossing. Set
$$
 X(\theta)=(\cos\theta,\sin\theta),\quad
 Z(\phi)=(D-\cos\phi,\sin\phi),\qquad \omega=\arccos(D/2).
$$
These functions are distinct from the cut lists. The pivot parts
of $\mathcal K$ on the circles at $Q,U$ start respectively at
$J=X(\theta_0)$ and $J'=Z(\phi_0)$, with
$$
 \theta_0=\arcsin(x/2)-\alpha/2\in(0,\beta/2),\qquad
 \phi_0=\arcsin(y/2)-\beta/2\in(0,\alpha/2).
$$
For example the disks at $P,U$ give $\theta_0\le\theta\le\omega$.
The mean-value bound $\theta_0<\sigma/\sqrt3$ follows by comparing
$\arcsin(x/2)$ with $\arcsin(x/(2D))$. At $\beta=2\theta_0$,
the expression $D^2+x^2-2Dx\sin(\beta+\alpha/2)$ for $PV^2$
is $D^2-2x^2(D\cos\theta_0-1)>1$. Its strict decrease on
the intervening range proves $\beta>2\theta_0$. Reflect at
$U$. The radial steps $X(\beta), Z(\alpha)$ toward the terminal
mates are in the pivot arcs by squared interpolation on a
diameter: the other mate sees the step at squared distance at
most $\sigma^2+1/D<1$, every other disk by convexity.

Call pivot singles with $\theta\le\beta/2$ or $\phi\le\alpha/2$
central. The rest are outer and belong to the panel at that
pivot. In a panel the boundary step on the bisector of the
rays to $T,S$ is $W_0=(x/2,H_1-1)$ in the seam frame of (3),
using $x=TS$ in that frame. This is $Z(\alpha/2)$ at $U$
or $X(\beta/2)$ at $Q$. At $O$ the rays to $N,S,T,M$ occur
in this order up to reflection, in the polygon angle.

**Which pairs are charged.** If $B_0O\le d$, $B_0T,B_0S\le1$
and at least one of the last two lengths is at most $d$, then
$B_0W_0<d$. Indeed
$$
 H_1(B_0W_0^2-d^2)
 =(H_1-1)B_0O^2+(B_0T^2+B_0S^2)/2-D^2+H_1\delta.
$$
For $H_1\ge1$ the right side is at most $D-D^2+p/2<0$;
otherwise it is at most $-p+(H_1-1/2)\delta<0$.
This applies to $N$ since $NS\le d$. Consequently the slot
$O\to N$ at a single can only be used by an outer single,
by increasing distance from $N$ in ray order. The junction
$J'$ sees $N$ strictly closer than $S$ does.

A double at $J$ can tie an $E$ site only if that site has
support $O$, by (3). A $T$-single sees $W_0$ strictly inside
$d$ by the last computation and $J'$ strictly inside $d$ by
(3) at $S$. Thus it cannot tie a central $O$-single. An
$S$-single also sees $W_0$ strictly inside $d$, and the opposite
end of the $O$ arc, its ordinary junction, strictly inside $d$
by the disjoint-support test of §2 (the four centers use $O,T$
and two letters of the other hinge). Thus it cannot tie an outer
$O$-single. A $T$-single cannot tie an $R$-single: both ends
of the $R$ arc are strictly within $d$ of the former, using
$J'$ and the ordinary junction with $R,S$ and two letters
of the other hinge. Together with the two cut signs, these
comparisons leave only the following charges.

* On each panel take the $T$-list of all $m_1$ terminal singles
  plus $J$ if selected, and the $m_2$ outer $O$-singles.
  Charge
  $$
   \begin{array}{ll}
     L_1: MY_0=d,\ TY_0=1, & L_2: NW=d,\ OW=1,\\
     S_0: SY_0=d,\ TY_0=1, & r_0:\ \text{ties between the two lists}.
   \end{array}
  $$
  Here $Y_0$ is on the $T$-list except that $S_0$ may use
  $Y_0=N$ if $TN=1$; $W$ is an outer $O$-single. The first
  three are slots of capacity one. This assigns the first two
  passing possibilities of (6) to $S_0$.
* At the center charge $PV$ if tied, the two inward slots
  $Q\to P,U\to V$ (including the last two passes in (6)),
  and ties across the two central lists. Each central list has
  its central singles and the junction at its start if selected.
  Although a junction can appear in two lists, the assigned
  pairs are distinct. Write $m_c$ for the number of central
  singles on this hinge.

### Outer bound

Each panel costs at most
$$
                            2+m_1+m_2.                         \tag{8}
$$
Every list-to-list tie uses the same outermost $W$: for terminal
singles interpolate from $W_0$ to any later position; for $J$
use strict increase in distance away from the bisector ray $OJ$.
Thus $r_0\le2$ by circle intersection at $T,W$.

If $OM=1$, then $r_0=0$. Indeed outer singles lie strictly
between $W_0$ and $M$ on the $O$-unit arc by $NW\le d<NM$.
For terminal singles use interpolation from $W_0$ to $M$;
for $J$ use $MJ\le d$ when selected and strict increase.
Then $L_2\le m_2$ and $L_1+S_0\le2$. **Equality** in (8)
therefore requires
$$
      m_1=0,\quad J\text{ selected},\quad MJ=d,\qquad
      TN=1,\quad SN=d,\qquad L_2=m_2.                          \tag{9}
$$
Indeed $SJ=1$ so only the passing $N$ can realize $S_0$.

If $OM<1$, then $MJ<MO\le d$ by (3), hence $L_1\le m_1$.
We have $L_2+r_0\le m_2+1$: only $m_2=1,L_2=1,r_0=2$
needs exclusion. In that case $NW=d$. If $TN=1$ then $N$
is a third intersection of the two circles about $T,W$.
Otherwise write $y_0=TN\le d,w_0=TW\le d$. Each tying $Y_0$
satisfies
$$
 \cos\angle NTW=\frac{y_0^2+w_0^2-d^2}{2y_0w_0}
 <\frac{y_0^2+1-d^2}{2y_0}\le\cos\angle NTY_0 ,
$$
using strict increase in $w_0$ and $NY_0\le d$.
But $TW$ bisects the two $TY_0$ rays, impossible with both
deviations from $TN$ smaller. All these rays lie in the
open semicircle about $TO$. This proves (8).

One useful strengthening for a **marked** hinge: if $OM<1$
and $TN=1$, the bound (8) saves at least one. Indeed the
entire $T$-list lies strictly between $N$ and $R$ on the
unit circle at $T$ in the polygon angle. The two ends see
$M,S$ at one and $D$, respectively, whereas list entries
see $M$ within $d$ and $S$ within one. Use the strict
monotonicity of the two distances in opposite senses.
Both ends see each outer $O$-single at most at $d$, so
$r_0=0$. Now $L_1\le m_1$ and $L_2\le m_2$ prove the saving.

### Center bound

The allowance for the center is
$$
                             3-v_0+m_c.                        \tag{10}
$$
It may be exceeded by at most one, and only if $PV=d$,
$m_c=0$, both inward slots are used and $J,J'$ are selected
at mutual distance $d$.

To prove this, across the central lists distance decreases
strictly as either parameter increases. Indeed the argument of
$QZ(\phi)$ starts at $\beta/2$, has derivative of sign
$D\cos\phi-1$, and ends at $\omega$ when extended to $\phi=\omega$.
Thus it stays at least $\beta/2$ while $\theta\le\beta/2$;
reflect for $\phi$. Only the two first selected positions
can tie, since all pairs between the lists are within $d$.
The slot capacities give the claim except possibly $PV=1$,
$m_c=0$, both inward slots used and $JJ'=d$.

Here is the marked-center argument of 2206 §6. Reflect $J'$
across $QV$ to $L'$. In the $UV$ seam frame with heights
$H_1,H_0$,
$$
   VL'=VP=1,\qquad
   UL'^2=1+\frac{2p y^2 H_1}{D^2(H_1+H_0)}<D^2 .
$$
The increase over $UJ'^2$ is four times the product of the
distances $yH_1/D$ and $y(H_1-H_0)/(2D)$ from $QV$;
use $y<1$ and $H_1<D^2 H_0$ by squaring. The rays $VL',VP$
are opposite $VU$ across $VQ$, all acute to $VQ$. Since
$UP=D>UL'$, we get $\angle QVP>\angle QVJ'$. Thus
$$
                      PX(\beta)>J'X(\beta)>J'J=d ,
$$
using the radial point $X(\beta)$ on $QV$ for the first
comparison and the bisector $QJ'$ for the second.
Any $Q\to P$ use must be beyond $QV$: for a single use
strict decrease of $PX(\theta)$ up to $\beta$ by (7),
and for the passing cut $Y_f$ use polygon order. Such a
position is farther from $J'$ than $X(\beta)$ is, impossible;
the cut ray too is acute to $QV$. This proves the stated bound
on overruns, without having to reassign a single to the center.

## 5. The boundary $d=2-D$ and a reflection forced by equality

Summing (4), (5), (8), (10) gives, before center overruns
and panel savings,
$$
 \mu(d)\ \le\ (2i+f+\ell)+(c-2+\tau)+14-v+s_0 .
$$
With (2) the corresponding sum bound is $2n+2+\tau$.
We must save at least $1+\tau$ net.

Two elementary comparisons will separate the ranges.

**Central junctions.** For either hinge write $a=\sin(\alpha/2)$,
$b=\sin(\beta/2)$, and let $h,h'$ be the two offsets (3).
The two bisectors point to the same side of the central diameter
by crossing of the outer diameters. Expanding, using
$2Dh\cos(\alpha/2)=p+h^2$ and the reflected identity, gives
$$
          JJ'^2=1-p+2hh'\cos\lambda < (2-D)^2 .               \tag{11}
$$
For the strict sign put $c_a=\cos(\alpha/2)$. Then
$$
    c_a-\frac{\sigma}{h}
       =\frac{\sigma a^2}{c_a+\sqrt{1-D^2a^2}}
       <\frac{\sigma a^2}{\sqrt3}.
$$
By (7), $ab\ge p/(8D^2)$ and $a,b<1/(2D)$, so the larger
of $a/b,b/a$ is at most $2/p$ and
$\sigma(a/b+b/a)\le\sigma(2/p+1)<\sqrt3$. Subtracting
products gives
$c_a\cos(\beta/2)-\sigma^2/(hh')<ab$. Thus
$hh'\cos\lambda<\sigma^2$, as required. In particular for
$d>2-D$ there is no central-list tie even with missing junctions,
by the central monotonicity.

**An exact panel.** Suppose $OM=1$ and (8) is attained, so
(9) holds. In the seam frame of (3) set
$$
  a=\arcsin(x/2),\qquad b=\arcsin((x^2+\delta)/(2x)),
       \qquad N=(\sin b,\cos b).
$$
Here $N$ is above the seam line by polygon order, and $b>a$.
The reflection in the internal bisector of $TJ,TN$ interchanges
$J,N$ and sends $S$ to $M$. Indeed $SJ=MN=1$ and $SN=MJ=d$.
The line $JN$ has equation $(J+N)\cdot B_0=1+J\cdot N$.
Both $S,M$ are on the side of $T$: for $S$ use
$x(\sin b+x/2)<1+J\cdot N$ since $x<1$, and for $M$ use
$(J+N)\cdot M=|M|^2+\delta/2\le d^2+\delta/2<1$.
The reflection preserves this side, specifying the intersection
uniquely. Hence
$$
 \begin{aligned}
 M&=(-x\cos(a+b),\,x\sin(a+b)),\\
 p-\delta&=2h\,x\sin(a+b),\\
 x\sin(a+b)&=\tfrac12\{x^2\cos b+(x^2+\delta)H_0\}.
 \end{aligned}                                               \tag{12}
$$
The second identity follows by subtracting $MJ^2$ from $MO^2$.

This forces $d>2-D$. Indeed $x>1.12\sigma$ since
$p\le 2xy\cos\lambda$ in (7), with the other span $y$ satisfying
$y\cos\lambda\le y\sqrt{1-y^2/(4D^2)}<.89$ by monotonicity
up to one. If $d\le2-D$, then $\delta\ge 2\sigma-\sigma^2$.
Since $H_0\ge1-x^2/6$ and $x^2+\delta<1.19$,
$$
 (x^2+\delta)H_0>\delta+.8x^2>2\sigma .
$$
Equation (12) would give $p-\delta>2\sigma^2$, a contradiction.

### The range $d\le2-D$

Every panel with $OM=1$ therefore saves at least one.
There are at least $4-f$ of these panels. If $\tau=0$ the
possible overruns in (10) number at most $2-v$, and
$4-f-(2-v)\ge1$ by (2).

If a strip is saturated, there is no center overrun. Here
are the constants for that assertion. In the quadrilateral of
its four active ends the diagonals are $D$ and both legs are
$d$. If its gap bases have lengths $2\sin A_0,2\sin B_0$ then
$0<A_0,B_0<\pi/6$. Subtracting squares relative to one base
places the other on the parallel line with the same bisector:
the offsets from the normal are opposite, of magnitude
$(D^2-d^2)$ divided by twice that base length. The height is
above $1/2$ since its square is $d^2-(\sin A_0-\sin B_0)^2$
and $d\ge D/\sqrt2$. Thus both cut sites, actual unit
junctions of the two bases, face inward or miss an opposite
disk. Their separation one and height at most one give base
separation $\cos A_0+\cos B_0-1$. Substitution with
$x_0=2\sin(A_0/2)$ and $y_0=2\sin(B_0/2)$ gives
$$
 p=2x_0y_0\cos((A_0-B_0)/2),\qquad
 \delta=2x_0y_0\cos((A_0+B_0)/2).
$$
Consequently
$$
     p-\delta=x_0^2y_0^2
        <\frac{(D+1)^2}{2+\sqrt3}\sigma^2<1.18\sigma^2.       \tag{13}
$$
An overrun requires $PV=d$ and $JJ'=d$ in some hinge.
Then $xy\cos\lambda=(p+\delta)/2\le p<.19$.
But $\cos\lambda>.6$: otherwise
$\sin(\alpha/2)\sin(\beta/2)> .75-.6=.15$ and
$\cos\lambda>1/2$ would give $xy\cos\lambda>.30$.
By (11) we would have $p-\delta=2hh'\cos\lambda>1.2\sigma^2$,
contradicting (13). Each saturated strip supplies two distinct
panels with both arms present, one at each end. The saving
$2\tau\ge1+\tau$ suffices.

## 6. An intact hinge cannot attain all its allowances

It remains that $d>2-D$. Then $\tau=0$ by (13), since
$p-\delta>2\sigma^2$, and the center bound has no overrun
by (11). Suppose no saving occurs, so every panel and center
attains its allowance. In a marked hinge, an absent $OM$ with
present $TN$ would save one by §4; a present $OM$ forces $TN$
present by (9). Thus a marked hinge with any arm missing costs
at least two defects in (2). An unmarked one with any arm
missing also costs at least two, including the mark. There
are only three defects. At least one hinge is **intact**:
both arms of both panels are present, and (9) holds at both.

### The two spans are equal

In (12) hold $D,\delta$ fixed and vary $x$ over the admissible
interval $0<x<1$, $(x^2+\delta)/(2x)\le1$. The right side
of the second identity increases strictly. The offset $h$
increases by (3). In the third identity $(x^2+\delta)H_0$
increases by differentiation since $x^2+\delta<1.19$ and
$H_0^2>3/4$. For $x^2\le\delta$ the factor $\cos b$ is
nondecreasing. For $x^2>\delta$, $\sin b$ increases with
derivative below $1/2$, to at most $(1+\delta)/2<.6$.
Thus $x^2\cos b$ is increasing there too, since its derivative
is at least $2x(.8)-x^2(.6)/(2\cdot.8)>0$.
So both panels have the same span $x$, and $\alpha=\beta$
in (7). Write
$$
 t=\alpha/2=\arcsin(x/(2D)),\qquad x_*=\sqrt{D\sigma},
 \qquad t_*=\arcsin(x_* /(2D)).
$$
Since $2x^2\cos\alpha=2x^2-x^4/D^2\ge p$ and the expression
is increasing until $x=D$, we have $x\ge x_*$.

### Angle control

We claim
$$
        0<b-t<2t_*,\qquad ON^2<D\sigma .                     \tag{14}
$$
Here $b$ is as in (12), so $b>a>t$. Define
$$
        \delta_* = 2x_*\sin(3t_*)-x_*^2
                 = p-\sigma^2(2+1/D)>0 .
$$
We first show $\delta<\delta_*$. Otherwise evaluate the
right side of (12) at $x_*$, keeping this same $\delta$.
It is defined because $x_*^2+p<2x_*$ by $D<1.09$
(equivalently $\sigma(2D+1)^2<4D$).
There $b\ge3t_*$ and $a>t_*$. We have
$\sin(a+b)\ge\sin(4t_*)$: indeed $t_*<.16$, $a<.17$ at
$x_*$, and $4t_*\le a+b<\pi/2+.17<\pi-4t_*$.
By monotonicity in $x$ and $h>\sigma$,
$$
 p-\delta>2\sigma x_*\sin(4t_*)
          = 2\sigma^2\cos t_*\, (D+1)/D
          > \sigma^2(2+1/D),
$$
where $\cos t_* > .98$. This contradicts $\delta\ge\delta_*$.

Next fix $\delta_*$ in place of $\delta$. As $x$ varies from
$x_*$ to one the argument of $\arcsin$ in $b$ stays below one
by convexity and the endpoint checks. The difference $b-t$
decreases strictly. This is immediate for $x^2\le\delta_*$;
otherwise comparison of the two positive derivatives after
squaring is equivalent to
$$
 p+\delta_*<D^2(\delta_*/x^2)(2-\delta_*/x^2).
$$
The right side is at least $D^2\delta_*(2-\delta_*)$, and
$$
 D^2\delta_*(2-\delta_*)-p-\delta_*
  =\frac{\sigma^2}{D}(1+D-D^2)(1-\sigma+\sigma^3)>0.
$$
At $x_*$ with this substituted deficit we have $b-t=2t_*$.
Returning to the strictly smaller $\delta$ proves the first
part of (14). As $O=D(\sin t,\cos t)$ and $N=(\sin b,\cos b)$,
$$
          ON^2<D^2+1-2D\cos(2t_*)=D\sigma ,
$$
as claimed.

### A signed identity at the inward slot

Work at the first panel of the intact hinge, so $T=P,O=U,S=Q,R=V$.
There are no central ties by (11). Equality at the center
in (10) forces **both** inward slots used and $m_c=0$:
indeed the cost is at most $2+\chi$, and $v_0+\chi\le1$.
Take the slot $O\to R$. Its payer $W$ has
$$
                     OW=1,\quad RW=d,\quad NW\ge d .          \tag{15}
$$
For a passing cut it is $M$ and $NM=1$. Otherwise it is an
outer $O$-single, since there are no central singles and $J'$
is unit to $R$. Every outer $O$-single pays $L_2$ by (9),
so $NW=d$.

Identify the seam frame with the complex plane and use
$\mathrm i^2=-1$. The **signed** vectors are
$$
 O=D\mathrm i e^{-\mathrm i t},\qquad N=\mathrm i e^{-\mathrm i b},
 \qquad R-O=-x e^{\mathrm i\alpha},\qquad
 W-O=-\mathrm i e^{\mathrm i(\alpha-b)} .
$$
Indeed the ray $OS$ has direction $-\pi/2+t$ and the remaining
terminal $R$ is opposite $S$ across $OT$ by convex order
$T,S,O,R$. Equivalently the components of $R-O$ are
$-x\cos\alpha,-x\sin\alpha$: its length is $x$ and its
projection on $OS$ has length $x^2/(2D)$ since $SR=D$.
For $W$ the angle from $OR$ is $\arccos((x^2+\delta)/(2x))
=\pi/2-b$ toward the interior of the polygon angle, selecting
the displayed sign. This applies to $M$ as well by the
strict order. Subtracting $N$, the sum of the two subtracted
unit vectors has length $2\cos t$ and direction $\pi/2+t-b$.
Consequently
$$
 \begin{aligned}
 NW^2&=D^2+4\cos^2 t-4D\cos t\cos(\alpha-b),\\
 NW^2-d^2&=-p+2\cos\alpha\; ON^2 .                            \tag{16}
 \end{aligned}
$$
For the second line expand using
$d^2=1+x^2-2x\sin b$, $x=2D\sin t$, $\alpha=2t$ and
$ON^2=D^2+1-2D\cos(b-t)$.
By (14) and $x\ge x_*$,
$$
               2\cos\alpha\; ON^2
             <2\cos(2t_*)D\sigma=p .
$$
This contradicts (15). Thus at least one unit is saved in the
remaining range too, proving $\mu(1)+\mu(d)\le2n+1$. Since
$\mu(1)\ge n+1$, the third-rank conclusion follows. $\square$

## Reproduction and scope

Run **python3 -IB verify.py** with assertions and compare
[replay.txt](replay.txt). The diagnostic tests both relative
hinge orientations, short cut staircases, arm and mark masks,
slot assignments and accounting; it checks rational constants
and exact polynomial identities. The proof for arbitrary list
lengths is analytic, not extrapolated from bounded tests.
Local sources were read at
[6fcdf6ab](https://github.com/blakestone-x/math/tree/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice).
No claim of priority, formal certification or external review.
