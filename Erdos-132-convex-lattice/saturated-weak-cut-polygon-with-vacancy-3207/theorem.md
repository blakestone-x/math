# A saturated weak cut polygon cannot have a vacant jump at orders 25 and 26

Let $S$ consist of $n=25$ or $26$ distinct planar sites. Normalize
its two largest distances to $D>1$ and one. An active is an original
diameter endpoint, and a cut is an original unit pair between
diameter isolates. Put $A$ for the active set and $C$ for the cut
endpoints. An ordinary jump is a simultaneous component step of
the original cyclic diameter word, and is occupied if a cut
joins its two advancing gaps.

**Theorem.** Suppose there are at least three original edge-bearing
diameter components, one has a retained diameter path on at least
eight vertices, some cut is present, and at least one original jump
is vacant. Retention suppresses only original strictly intermediate
true diameter leaves in describing the paths. If
$$
              |A|+|C|=22,\qquad
              m\ge\sqrt{D^2-1/4}-\sqrt3/2
$$
for the original minimum $m$, then two distinct actual lengths
each occur on at most $n$ original unordered pairs.

The result does not require $h+q=8$. It concerns equality of the
cut population, not arbitrary smaller cut polygons, two components
or configurations in which every jump is occupied.

## 1. Original scales and the existence of a marked switch

Suppose failure. By [2199][forest] the original diameter graph is a
forest, $D$ is rare, every non-diameter rank is rich, and the
original third distance $d$ satisfies $\delta=1-d^2<p=D^2-1$.
Write $h$ for the number of original edge-bearing components and
$q$ for the occupied jumps. The exact weak-band results in
[3200][pop] give twelve original ranks, no actual selected fan seam
(including at the stated equality in the minimum), and $h+q\le8$.
By [2444][cutarc] the original strict polygon $H$ on $A\cup C$
has a matching of cuts, and each polygon side is $m$ or the
original rank-two distance $L$. The original rich minimum gives
$L/m\le\sqrt{2+\sqrt3}<2$ by [1319][richgap].
Put $F=S\setminus(A\cup C)$, $s_0=|F|=n-22\le4$.
By [3202][lowpop] the low-deficit case $\delta\le2p/3$ is
already excluded with these exact population, seam and component
hypotheses. In the remaining band there is at most one actual
ordinary double per vacant jump by that source's local two-junction
comparison, even if a leg is unmarked. Occupied jumps have no
ordinary double by cut crossing; a fan double is excluded.

Write $\beta$ for the original multiedge-component count, $u$
for the number of original omitted intermediate leaves, $g$ for
the number of edge-bearing cut-graph components, $i$ for pins
(isolates with no unit partner), and $j$ for the doubles. A
matching has $g=|C|/2$ and $g\ge q$ by the original unique
advancing gaps. Write $b$ for missing original switches and
vacant legs, $w$ for missing original occupied arms.
The original [1960][cuts] unit identity and the two bounds on $j$
are
$$
 \rho=\mu(1)-n=j+2q-g-\beta-u-b-w-i\ge1,\qquad
 j\le \min(h-q,s_0-i).                                        \tag{1}
$$
In particular $b+u\le h-2$. Since $q\ge1$ implies $h\le7$,
this gives $b\le4$ if $h\le6$. If $h=7$ we have $q=1$;
then $j\le4$, $g\ge1$, $\beta\ge1$ in (1) give $b+u\le3$.
The long retained path of order $R\ge8$ supplies $R-3\ge5$
**original** switch positions because they are exactly changes
between its original runs of like single advances [1964][word].
This count is not a claim that any substitute mark there is
real after omission. At least one original switch is marked
since fewer than five original switch/leg slots are missing.

We need a strict angular bound uniform even at $h=3$.
Induce three disjoint diameter edges $01,34,67$ on an
eight-vertex subpath of the retained path, and choose one from
each of two other original components. The matching is induced
in the original graph: retained vertices induce their path and
other components have no cross-diameters. Orient two of these
five edges with a projective angular gap at most $\pi/5$.
Exchanging heads gives two lengths at most one with the same
vector sum, so
$$
                p/D^2\le\sin^2(\pi/10)
                    =(3-\sqrt5)/8<1/10.                        \tag{2}
$$

## 2. All occupied jumps lose both terminal-arm completions

At any actual vacant jump the terminal diagonals are $D$,
the two ordinary bases $x,y$ are sides of $H$, and the
opposite cross legs are at most one (different components).
Ptolemy gives
$$
                               p\le xy\le L^2 .                  \tag{3}
$$

At a real original marked switch, the two changes in the
diameter word advance different coordinates. Consequently
its four original path sites have two adjacent two-step fan
chords $z_1,z_2$ which are **sides of the original $H$**:
each changes by one original active index inside its fan,
and no cut is inserted in such an original gap. This
remains true if one of those sites is an omitted leaf in
the retained description. Their positive half-turns
$\alpha,\eta<\pi/6$ satisfy $z_1=2D\sin\alpha$ and
$z_2=2D\sin\eta$. The turns have one sense in the ordered
diameter cells: moving either endpoint in the forward hull
order rotates the oriented diameter in that sense.
The three signed-vector calculation of [2680 §2][turnlocal]
gives
$$
                    p=2z_1z_2\cos(\alpha+\eta)                  \tag{4}
$$
because the actual switch is unit. It is the identity
$|1-e^{2\mathrm i\alpha}+e^{2\mathrm i(\alpha+\eta)}|^2
 =1-8\sin\alpha\sin\eta\cos(\alpha+\eta)$, without any
comparison of $D+d$ to two.

Each $z_i$ is $m$ or $L$. If both are $L$, (4) contradicts
(3) since $\cos(\alpha+\eta)>1/2$. If they are $m,L$,
put $c_0=\cos(\alpha+\eta)>1/2$. By the sine addition
inequality, (4), and (2),
$$
 c_0(1-c_0^2)\le c_0 (m+L)^2/(4D^2)
     =\bigl(L/m+2+m/L\bigr)p/(8D^2)<9/160 .
$$
If $c_0\le97/100$, concavity of $x(1-x^2)$ on
$[1/2,97/100]$ contradicts this: both endpoint values
are greater than $9/160$. Therefore
$2c_0>97/50>\sqrt{2+\sqrt3}$, the last inequality by
squaring $4409/2500>\sqrt3$. Again (4) violates $p\le L^2$.
Thus every genuine marked switch uses $m,m$, and existence
of one gives
$$
                         p=2m^2-m^4/D^2<2m^2 .                  \tag{5}
$$

Now fix any occupied jump, not necessarily singleton.
In its two gap lists use the forward order
$(G_1,\ldots,G_l)$ and $(Z_1,\ldots,Z_l)$.
The cuts are the ordered matching $G_rZ_r$; by the
original strip order [1960 §1][cuts], in particular
$G_1Z_1,G_lZ_l$ are actual cuts. Write the genuine facing
diameter cells $WR,NS$ so that the local strict polygon
order is $W,G_1,\ldots,G_l,N,\ldots,R,Z_1,\ldots,Z_l,S$.
The arm pair for its first terminal diameter $WR$ is
$(WZ_1,RG_1)$ and for the last $NS$ is $(NZ_l,SG_l)$.
These four positions are distinct even if $l=1$; at
different jumps the cut endpoints belong to disjoint
advancing gaps and hence the actual arm pairs cannot repeat.

If both arms of the first pair were filled, use $G_1Z_1$
as a unit segment at $(0,0),(1,0)$. Its two adjacent
original same-shore sides $a_0=WG_1$, $b_0=RZ_1$ are
in $[m,1)$, and the two original terminal diameter ends
are on opposite sides of the cut. Subtracting squared
distances from the cut endpoints puts them at
$(a_0^2/2,a_0\sqrt{1-a_0^2/4})$ and
$(1-b_0^2/2,-b_0\sqrt{1-b_0^2/4})$, up to reflection.
Their actual diameter gives
$$
 p=a_0^2b_0^2/2+
           2a_0b_0\sqrt{1-a_0^2/4}\sqrt{1-b_0^2/4}\ge2m^2 .
$$
Each term increases in each variable on $(0,1)$, using
$(x\sqrt{1-x^2/4})'=(1-x^2/2)/\sqrt{1-x^2/4}>0$.
Equality at $a_0=b_0=m$ gives the lower bound.
This contradicts (5). The last cut $G_lZ_l$ and
opposite terminal diameter give the identical obstruction
to the second arm pair, even in a multiple-cut gap.
It follows that
$$
                      w\ge2q,\qquad j\ge g+\beta+u+b+i+1.          \tag{6}
$$

## 3. Remaining original roles and full vacant legs

If $q\ge3$, (6) gives $j\ge q+2>4$, impossible.
If $q=2$, $j\ge4$ forces $j=4,g=2,\beta=1,u=b=i=0$
and $n=26$. The vacancies require $h\ge6$, and
$h+q\le8$ makes $h=6$. This is two singleton occupied
jumps. If $q=1$, $g\le2$, and $i=0$ follows because
$i\ge1$ would force $j\ge4$ but $j+i\le4$.
If $g=2$, again $j=4,\beta=1,u=b=0,n=26$. This time
there are two matching cuts in the same jump.
If $g=1$ then $\beta+u+b\le2$; the original sole
occupied jump is a singleton. In this last case either
$u=0,\ \beta+b\le2$, or $u=1,\ \beta=1,b=0,j=4,n=26$.
In the omitted-leaf row there is just one original
multiedge component and its retained path still has
at least eight vertices. These conclusions use neither
a hypothetical unit saturation on $F$ nor palette
padding; $i=0$ proves all original members of $F$
are actually supported, and none can have a unit
support in $C$ (that would make it a cut endpoint).

There is at least one fully marked vacancy in each row:
$b=0$ if $g=2$; if $g=q=1$ then $b\le1$ and there are
at least two vacancies. The ordinary bases of every
vacancy are in $\{m,L\}$ by the $H$ side rule. From (5),
with $x=p/D^2<1/10$, we have
$m^2/D^2=1-\sqrt{1-x}$ (take the root below one), and
$$
          p/m^2=2-m^2/D^2
                =1+\sqrt{1-x}>97/50>\sqrt{2+\sqrt3}.
$$
Thus $p>mL$ and (3) forces both bases of every vacancy
to be $L$. For the fully marked vacancy its two diagonals
are $D$ and crossed legs are one, so the product of
its ordinary bases is $p$ (subtract lower endpoint
squares with one base horizontal; the other base length
is $p/x$, as in [2672 §2][barelocal]). Consequently
$p=L^2$. Now (3) forces both crossed legs of **each**
original vacancy to be unit. From here $b$ counts
only missing original switches.

## 4. Counting with the original scales

For the only case with an original omitted leaf, let
$B$ be that one site; otherwise let $B=\varnothing$.
Write $A'=A\setminus B$ and $H'=A'\cup C$. No hidden
site is a terminal end of a component jump, so every
original occupied strip's terminal actives and cut
endpoint lists are unchanged in $H'$. All $H'$ sites
are visible at unit scale in the full original set.
A cut site uses its actual cut mate. At an active
with a degree-one actual mate use the unit step toward
it from [1899][planar]. For any other retained active choose
a mate at which it and the opposite extreme form a
retained seam side. The inward junction of their arcs
in the original lens [2255 §2][arcs] sees all original
actives within one. In bisector height coordinates
the pivot has strictly greater height than this
junction; all original isolates lie at or below the
junction height because they are in both support
disks. Hence each is closer to the junction than
to the original active pivot and within one.
Thus the original support witnesses cover also the
original hidden site when it exists.

### Strips and exits with ends in $H'$

For a singleton strip with original diameter
cells $WR,NS$ and cut sites $G,Z$ between $W,N$
and $R,S$ respectively, the strip pairs are between
$(W,G,N)$ and $(R,Z,S)$. Only missing arms and the
two occupied crossed legs can contribute at $d$.
A crossed leg $WS=d$ requires $WZ=SG=1$:
a low $WZ$ blocks the ray to $S$ in the diameter-scale
monotone scan at $W$ starting with $WR$; reverse
from $S$ for the other arm. The same reasoning
gives both needed arms for $NR=d$. Thus with
$w_g\ge2$ the strip costs at most $1+w_g$.

When $g=2,q=1$, in the corresponding opposed lists
$(W,G_1,G_2,N)$ and $(R,Z_1,Z_2,S)$ the cuts are
$G_1Z_1,G_2Z_2$. The secondary cross pairs between
an active end and the farther cut endpoint are
below $d$: for example $WZ_2=d$ is blocked at
$Z_2$ by the low intervening $G_1$ between its
actual mate $G_2$ and $W$. The other three
secondary cross pairs have the same original scan
upon reversing either list. The crossed leg $WS$
is blocked by the low intervening $Z_2$ between
$R$ and $S$ as seen from $W$; its arm is not to
$Z_2$. Reverse for $NR$. Thus only the two inner
cross pairs of cuts and the missing arms can
contribute, at most $2+w_g$.

For an outside $d$-target of an original cut site
in $H'$, its high interval within the opposite
list consists of its real cut mate (the unique
one) and its actual arm or arms when present.
These sites are consecutive in $H'$ (also in
the two-cut case, where only the adjacent terminal
can be its arm). The original angular scan of
[1899][planar] at a unit support, using strict
convex order, the original unit visibility and
$D^2<1+d^2$, excludes passing an intervening low
site to attain $d$. Thus an exit beyond the strip
requires a filled arm and has at most one target:
the immediate next site beyond that arm in $H'$.
The target may be near an empty vacancy. This
is the local flank reading of [2594 §§2–3][bracket]
with the actual interval and original visibility
specified; it needs no assumption that the vacancy
has a double. Charge an exit with two readings just
once. Consequently filled arms pay at most $4q-w$
outside contacts. The combined strip/exit budget
is $5q$ for singleton jumps and six for the
two-cut $q=1$ jump. These pairs are disjoint from
the outside-strip active pairs paid next.

### Active–active pairs outside strips

On a forest of actual paths with the original $D,1,d$
levels, with all vacant legs full and no hidden sites,
the relevant original active-flank estimate is
$2\beta+2b$: for each multiedge path there are two
ordinary leaf fallback places, and unresolved missing
switches pay once as missing marks and once for a
possible five-step extension. We verify its local scope
here rather than applying a no-cut or size-restricted
theorem. Use the two inward active flanks as in
[2702 §3][shoulder]. If both are diametral the contact
is a missing mark (all occupied crossed legs counted
in strips, all vacant legs full, and at most $b$
other missing positions). Otherwise there is an
actual unit mark $UX$ with target $Y$ at the immediate
opposite active neighbor of $U$. For any actual
diameter mate $V$ of $U$, strict diagonal sum gives
$YV+1>YX+UV=d+D$. Hence $YV>d$. An outside target
must therefore be unit from all the corresponding
mates, impossible across an occupied jump, and
impossible for a pivot with two mates across one
vacancy (its two marks use distinct terminal ends).

At a bare component the actual mark and the outside
target require both incident gaps to be vacant.
They are full, so the two-trapezoid bare calculation
of [2672 §2][barelocal] rules out the original
candidate. At a longer path terminal the cross-gap
shortcut, with the original full vacant legs and
the actual first switch, is precisely the low-sum
comparison in [2680 §2][turnlocal]. Its alternate
reading through the terminal pivot's outside mark
still requires the actual first switch, since the
mate comparison above requires that exact first
switch pair to exceed $d$. In high sum the same
strict diagonal inequality already precludes the
shortcut when that mate distance is at most one
(as it is for the exterior neighbor to a mate,
or the first leaf to the fourth path vertex in
the alternate reading). If the path has three
vertices it has no first switch and no such
cross-gap shortcut. The ordinary terminal leaf
fallback contributes at most one per terminal
leaf, hence at most $2\beta$.

Inside a longer actual path a marked three-step
source towards the other true row neighbor gives
either a diameter or a five-step candidate. The
five-step reading needs both outer three-step
marks, since a low intervening ray would exclude
that $d$-contact by the acute scan from its
diameter mate. In high sum the two crossed unit
marks and the opposite central diameter and
five-step pair violate the strict diagonal sum.
In low sum the actual five-vector calculation
of [2680 §2][turnlocal] excludes the candidate
if its middle switch is marked (with the stated
original $d\le2-D,\delta\le p$). Otherwise this
missing middle switch names that one five-step
candidate, another at most $b$. These readings
use the actual full vacant legs, do not require
a double there, and do not place any occupied
crossed leg outside its strip.

If $B$ is empty, apply this count directly. If
$B=\{B_0\}$ is the one hidden leaf, use $S\setminus B$
**only** for the count within $A'$: the diameter
is still realized and the original unit is still
realized by the surviving cut. If $d$ does not
occur in the comparison set, there are zero such
original pairs there; if it occurs it is still
the third distance and the original inequalities
are unchanged. The cut strips and original jump
ends are unchanged. Deleting $B_0$ removes the
middle cell of three consecutive original diameter
mates at its pivot, compressing two like advances
to one and leaving first and last cells fixed.
Only switches at the two interfaces of this run
may use a changed literal pair; the vacant legs
stay marked. Thus from $b=0$ originally there
are at most two missing switches in the comparison,
with one bare path and all other components
single edges. The same local active bound gives
at most six active pairs outside strips within
$A'$. No changed minimum is used.

### The original omitted site, and the outside population

When $B=\{B_0\}$, original active pairs at $d$ touching
it number at most two by the diameter-scale comparison
[1899][planar]: every original active, including this
leaf, has its actual exposing diameter mate. The
number from $B_0$ to **all original isolates** is
at most one, as follows.

Let $P,Q$ be its extreme mates at the common original
pivot $O$, on its short diameter-radius arc. If an
original isolate $X$ ties $B_0$ at $d$ and has
$XP,XQ\le d$, its $d$-disk clips the $D$-circle
about $O$ by a short arc: after translating $O$ to
zero, membership of a direction $e$ is
$$
                 X\cdot e\ge (|X|^2+D^2-d^2)/(2D)>0 .
$$
The allowed directions are an arc of width strictly
less than $\pi$. Containing both extremes forces
the original strictly intermediate direction of
$B_0$ into its interior, giving $XB_0<d$, impossible.
Thus at least one of $XP,XQ$ is unit. Here every
supported noncut isolate is an actual ordinary
double (all $s_0=j=4$), and the only other original
isolates are the cut endpoints. Their possible
unit supports are ordinary jump terminal ends,
by the exact original junction/arm rules. At most
one of the two retained neighbors $P,Q$ can be one
of the first or last two retained path sites:
they differ by two path indices, not one, and
the two ends of this retained path of order at
least eight are too far apart. Thus every possible
$X$ uses the same unit support, say $P$.

There is at most one such $X$: the actual short
arc from $P$ to $B_0$ has consecutive original
active vertices (there is just one hidden leaf).
Its line is a supporting side of the original
$H$ (no cut inserts in a fan). Put them at
$(\pm z/2,0)$, with $O$ on the inner side at height
$\sqrt{D^2-z^2/4}$. We have $z<1$ by the original
side bound. Any original isolate on the closed
outer side and within one of $O$ has squared
distance from the midpoint at most
$1-D^2+z^2/4<z^2/4$. It is therefore strictly
within $z<1$ of $P$, so cannot be a unit support
source. The unit circle about $P$ and the
$d$-circle about $B_0$ have at most one intersection
in the strict inner half-plane. This pays a
single additional pair with an isolate, even if
that isolate is a cut endpoint. None was in the
$H'$ strip/exit counts or in the following mixed
bound.

Finally $i=0$ makes every original site of $F$ unit
supported, and $D^2<1+d^2$ holds at the original
scale. The visibility of $H'$ gives at most $2s_0$
pairs from $F$ to $H'$ by [1899][planar].
Every pair inside $F$ is below one because its
members are diameter isolates with no cut partners.
Thus $d$ occurs there either zero times or as
its diameter, at most $s_0$ times by the planar
diameter bound. This pays at most $3s_0$ total
without including any contact to $B$.

## 5. Totals

The disjoint charges now give the following upper
bounds on the original $\mu(d)$.

| Role | Retained strips/exits | Retained active outside strips | Hidden active and isolate charges | All $F$ charges except to $B$ | Total at most |
|---|---:|---:|---:|---:|---:|
| $q=g=2$ | 10 | 2 | 0 | 12 | 24 |
| $q=1,g=2$ | 6 | 2 | 0 | 12 | 20 |
| $q=g=1,u=0$ | 5 | 4 | 0 | 12 | 21 |
| $q=g=1,u=1$ | 5 | 6 | $2+1$ | 12 | 26 |

The last row is possible only at $n=26$, so its equality
bound is already rare; the other rows are rare at either
relevant order. This contradicts the original unit-rich
failure in every remaining case. $\square$

**Reproduction.** Run sha256sum -c 3207.sha256 and
python3 -IB verify.py | diff -u replay.txt -. The checker
uses exact rational constants and original-count implications.

[richgap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[planar]: https://github.com/blakestone-x/math/blob/9593a6a90dead263daab180e1e53cb13263cc9df/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[cutarc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[bracket]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[barelocal]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/low-ratio-p3-one-edge-shoulder-2672/theorem.md
[turnlocal]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-path-low-ratio-shoulder-2680/theorem.md
[shoulder]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/saturated-path-forests-low-sum-low-ratio-cut-2702/theorem.md
[pop]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[lowpop]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
