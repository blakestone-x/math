# Eight diameter components with a long retained path and no cuts at orders 25 and 26

Let $S$ consist of $n=25$ or $26$ distinct planar sites, its
two largest realized distances normalized to $D>1$ and one.
An active site is an original diameter endpoint, and a cut
is an actual unit pair between diameter isolates. A retained
path describes an original diameter tree after omitting
only its strictly intermediate true diameter leaves.

**Theorem.** If the original diameter graph has eight
edge-bearing components, one has a retained path on at
least eight vertices, there are no cuts, and the original
minimum satisfies $m\ge\sqrt{D^2-1/4}-\sqrt3/2$, then two
distinct actual distances each occur on at most $n$
original unordered pairs.

This handles both third-deficit bands without a ratio
assumption or a smaller-palette hypothesis in the statement.
All multiplicities are on the original set. A comparison
deletion will only bound a class of original third-distance
pairs. There is no conclusion here for seven components,
actual cuts, or the whole weak band.

## 1. The original four-row roster

Assume failure. By [2199][forest] the original diameter
graph is a forest, its diameter is rare, and at the actual
third distance $d$ we have $\delta=1-d^2<p=D^2-1$.
Write $A$ for the original actives, $a=|A|$, $s_0=n-a$,
$R$ for the maximum retained path order, $\beta$ for the
number of multiedge components, and $u$ for the number of
original omitted intermediate leaves. Each other component
retains at least two sites plus one if multiedge, by
[1964][word]. Thus $a\ge R+2(8-1)+\beta-1+u\ge22$.
The public [3200][pop] applies to this exact weak band and
gives $a\le23$ by the original strict hull bound, and at
$n=25$ gives $a-8\le14$, so $a=22$ there. It follows from
the original lower bound that the complete list is:

| $a$ | Original nontrivial components | $u$ |
|---:|---|---:|
| 22 | Bare $P_8$ and seven single edges | 0 |
| 23 | Bare $P_9$ and seven single edges | 0 |
| 23 | Retained $P_8$ with one original intermediate leaf, and seven single edges | 1 |
| 23 | Bare $P_8$, bare $P_3$, and six single edges | 0 |

For $a=23$ the single extra site must lengthen the long
retained path, be omitted there, or enlarge a different
component; all three rows have $n=26$ and $s_0=3$.

The weak disconnected geometry in [3200 §1][pop] excludes
an actual selected fan seam, including equality in the
minimum hypothesis. Each isolate has at most two actual
unit supports by the original lens arcs of [2255 §2][arcs].
The lens has strict interior: three diameters from distinct
components give $D\le2/\sqrt3$ by projecting the edge directions
and exchanging the heads of a consecutive pair with gap at
most $\pi/3$; an active bounding-box center is therefore
within $D/\sqrt2<1$ of every active. Write $j$ for the total
number of actual two-support isolates and $i$ for pins
(no unit or diameter partner). There are no isolate–isolate
units, so $j+i\le s_0$; we do **not** assume one double per
vacancy.

Let $b$ count original unused active marks: switches within
components and crossed-leg slots at original jumps, all
vacant here. The original mark capacity by [1964 §2][word]
is $a-u-\beta$, with exactly $b$ subtracted by its
unused-slot convention. The isolate contribution is
$s_0-i+j$. Richness of one yields
$$
                    1\le j-\beta-u-b-i,\qquad
                    b+u+2i\le s_0-\beta-1 .                       \tag{1}
$$
In the first row $b\le2$, and $b\le1$ at $n=25$. In the
second row $b\le1$. In the third and fourth rows $b=i=0$.

## 2. The active-only bound and its exact comparison subset

We use the following **local active-only** estimate proved
in [2761 §2 (4)][localcap]: in a no-cut diameter forest
consisting of a sole actual longer path and single edges,
with at least three components and no hidden sites, the
active-to-active $d$-pair count is at most
$2+b'+b'_S+2b'_L\le2+3b'$, with $b'$ the unused active
slots and its switch and leg parts $b'_S,b'_L$.
Here $\delta<p$ and the original three-component scale
hold in our application. The argument about **active pairs** uses neither
the source's order-21 population nor its ordinary-double
or supported-isolate count.

In more detail, if both inward high flanks are diameter
edges, the original flank argument charges the pair to an
unused mark. At $D+d>2$ a read from an actual unit requires
a true diameter on the opposite side by the strict
diagonal sum; the extra leaf fallbacks of the sole path
cost at most two. This uses the acute comparison and
original strict convex order, with no lower bound on
$\delta/p$. In $D+d\le2$, the additional five-step
and terminal reads use the original three-switch or
full-leg plus first-switch tests of [2680 §2][turnlocal]:
if a five-step read is not excluded by three real marks,
its middle missing switch supplies its one extra charge.
The full two-vacancy bare shortcut test of
[2672 §2][barelocal] needs only the four real leg marks,
$D<\sqrt2$ and $\delta\le p$, not a ratio assumption or
a particular type for the neighboring blocks. The remaining
faulty-leg shortcuts cost at most two per missing leg
at the affected opposite-shore mate columns, exactly the
active-mark reassignment in 2761. A missing first switch
cannot supply a terminal reading requiring that actual
high pair. This establishes the active-only use in both
sum bands including equality; none of the supported-site
or simultaneous hidden-site rules in 2761 is imported.
In particular, in the low-sum half the half-turn bounds
used in the switch tests follow from $d\le2-D$, not $m$.

For comparison delete a set $B$ of original active sites:
none in the first or second rows, the one original
intermediate leaf in the third row, and the three original
vertices of the $P_3$ in the fourth row. Write
$A'=A\setminus B$ and $S'=S\setminus B$. The surviving
diameter graph is exactly one bare $P_8$ or $P_9$ and six
or seven single edges. Each remaining active keeps a
diameter mate, and each original isolate remains an
isolate. All its isolate pairs were nonunit originally,
so $S'$ still has no cuts. The original diameter survives
on the actual retained long path. The unit length also
survives: all original vacant legs were marked in the
intermediate-leaf case and do not meet that leaf; all
original switches of the long path were marked in the
$P_3$ case and are unaffected. With no deletion this is
automatic. If the original $d$ is absent from $S'$, no
pair in $A'$ has that length. Otherwise its third rank
in $S'$ is the original one, since no ranks between $d$
and one or one and $D$ can be added by deletion.

Here are the only possible changes to the active slots.

* With no deletion $b'=b$.
* The intermediate leaf's spoke is the middle of three
  original mates at a single pivot. Deleting it shortens
  two identical consecutive single advances to one and
  preserves their first and last diameter cells. The only
  switch positions whose actual corner pairs can change
  are at the two interfaces between that run and its
  neighboring runs (fewer if an interface is absent).
  Every original vacancy's terminal diameter edges remain.
  Thus, since $b=0$, there are at most two new missing marks.
* Deleting the $P_3$ component merges its two incident
  simultaneous jumps. In the original half-period one can
  start away from this component; the two neighboring
  terminal cells become consecutive, advancing both
  coordinates in the remaining indices. This creates
  only the merged vacancy's two candidate legs, with
  every surviving switch and every other vacancy's actual
  ends unchanged. The same argument uses the endpoint
  exchange if viewed across wrap. Since $b=0$, at most
  those two positions can be missing.

When $d$ survives, its original conditions on $S'$ hold
unchanged: using at least three components gives
$D\le2/\sqrt3$ and $\delta<p$ gives
$D^2<2d^2<1+d^2$. There are no hidden sites in this
comparison word. Therefore original $d$-pairs within $A'$
number at most eight (five at $n=25$). The absent-$d$
case is zero, as noted. No changed minimum or other rank
statistic of $S'$ is used for any original rarity claim.

## 3. The remaining original pairs

Every active is visible at scale $D$ in the original set
using its actual diameter mate. By [1899][planar] it has
at most two $d$-neighbors within the original actives.
Thus at most $2|B|$ original active pairs at $d$ touch
$B$, even counting pairs with both ends in it.

Every retained active is also visible at scale one **in
the full original set**. If a retained active $P$ has a
degree-one diameter mate $Q$, the point $X=Q+s(P-Q)$,
$s=1-1/D$, has $XP=1$. For each other original site $T$,
$QT\le1$, $PT\le D$, and by expanding squares,
$$
                 |XT|^2\le(1-s)|QT|^2+s^2D^2\le1
$$
since $D(D-1)\le1$. This is the original-set radial
witness from [1899][planar]. Otherwise choose a mate
$Q$ of $P$, with another original mate. Retained $P$ is
its extreme mate and it and the opposite extreme $P'$
are consecutive retained centers by the original fan
word. Their two positive lens arcs meet by the cyclic
center order: at a smooth arc its inward normal strictly
exposes its center by comparing the other disk constraints.
[2255 §2][arcs] identifies exactly those positive arcs
using all original active disks. Thus their junction
$X$ sees every original active within one, omitted
leaves included. Put $P,P'$ at $(\pm z/2,0)$ and $Q$
at height $G=\sqrt{D^2-z^2/4}$. The inward junction
has height $F_1=\sqrt{1-z^2/4}$; the other misses the
unit disk of $Q$ since $z\le D<\sqrt2$ and $G+F_1>1$.
Any original isolate $T$ is within one of both supports,
so its height is at most $F_1$. Hence $|TX|<|TQ|\le1$
since $G>F_1$. This proves scale-one visibility without
deleting any original vertex or assuming a real seam.

Every originally supported isolate has a unit partner,
so [1899][planar] gives at most two $d$-neighbors among
these retained actives using $D^2<1+d^2$. At an original
pin the [2169][pin] bound gives at most two active
targets, since $h\ge3$, $\delta<p$ and $D^2<2d^2$.
So the total from original isolates to original retained
actives is at most $2s_0$. Only the third table row
has an additional original hidden active; count at most
three isolate pairs to it. The three deleted $P_3$ sites
in the fourth row are **retained in the original
description** and counted in $2s_0$, not added again.
Finally a pair of original isolates is never $D$ or one.
If $d$ occurs among them it is their diameter, so the
planar diameter bound [1899][planar] gives at most $s_0$
such pairs; otherwise their count is zero.

The disjoint original charges sum as follows.

| Case | Active avoiding $B$ | Active touching $B$ | Isolate to active | Isolate to isolate | $\mu(d)$ at most |
|---|---:|---:|---:|---:|---:|
| $n=25$ | 5 | 0 | 6 | 3 | 14 |
| $n=26$, no deletion | 8 | 0 | 8 | 4 | 20 |
| $n=26$, one intermediate leaf | 8 | 2 | 9 | 3 | 22 |
| $n=26$, separate $P_3$ | 8 | 6 | 6 | 3 | 23 |

In every case the original $d$ is rare, contradicting
failure. $\square$

**Reproduction.** Run sha256sum -c 3204.sha256 and
python3 -IB verify.py | diff -u replay.txt -. The checker
verifies the population roster, original candidate-slot
locations in the two comparison deletions, and the
final integer bounds.

[planar]: https://github.com/blakestone-x/math/blob/9593a6a90dead263daab180e1e53cb13263cc9df/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[pin]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/no-active-third-distance-mark-2169/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[barelocal]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/low-ratio-p3-one-edge-shoulder-2672/theorem.md
[turnlocal]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-path-low-ratio-shoulder-2680/theorem.md
[localcap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/many-bare-n21-no-cut-outside-band-2761/theorem.md
[pop]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
