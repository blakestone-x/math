# A five-vertex diameter path and an edge: two occupied jumps at weak minimum

Let \(S\) consist of \(n\) distinct Euclidean plane points. Suppose the
whole diameter graph has nontrivial components \(P_5\) and \(K_2\),
with arbitrary isolates. Normalize the two largest distinct
lengths to \(D>1\) and one. A **cut** is a unit pair of diameter
isolates. Assume both jumps of the diameter-cell order are occupied
by cuts, in the sense of [1960, §1][ledger]. Write \(\mu\) for
unordered multiplicity, \(m\) for the minimum distance, \(p=D^2-1\),
and \(w_*=\sqrt{D^2-1/4}-\sqrt3/2\).

**Theorem.** If \(m\ge w_*\), two distinct distances each occur on at
most \(n\) pairs. More precisely, put \(d\) for the third-largest
distance and \(\delta=1-d^2\). If \(\delta\le p\) and \(\mu(1)>n\),
then
\[
                        \mu(d)\le n-2+\tau ,
\]
where \(\tau\in\{0,1,2\}\) counts the jumps whose two shores are both
singleton and whose two crossed legs have length \(d\). Thus one
jump with a nonsingleton shore gives \(\mu(d)\le n-1\), and if
each jump has a nonsingleton shore then \(\mu(d)\le n-2\).

This is population-independent and allows any connected cut
staircase at either jump. There is no assumption on the number of
distinct distances beyond the existence of the three ranks,
and no application to one occupied jump or to a strict minimum
below \(w_*\). The diameter is rare because its graph has five edges
and necessarily at least eleven sites are present. The case
\(\delta>p\) uses the separate all-deficit conclusion of [2160][high].
It does not assert a third-rank bound there.

At nineteen sites this configuration is included in [2276][five],
whose no-seam computation also covers one occupied jump. The
present proof transfers the local geometry and the slot method
of [2278][long] to the short path by an explicit table. It does
not apply the global hypothesis of 2278, which requires a tree
of graph diameter at least five in edges.

## 1. Exact top-two account

Label the diameter edges \(12,23,34,45,67\). With a cut at the
wrap the coordinatewise diameter cells give the active polygon
in order \(1,3,5,6,2,4,7\), up to reversing its orientation and
choosing the path direction. For example the five cells in a
half-period are \((1,2),(3,2),(3,4),(5,4),(6,7)\): the first
three advances alternate since \(P_5\) is a bare path. The two
occupied jumps insert the nonempty lists in the order
\[
       1,3,5,[X],6,[Z],2,4,[Y],7,[T].
       \tag{1}
\]
The opposite shores are \(X,Y\) and \(Z,T\). This follows from
the two simultaneous advances, the second of which exchanges
the coordinate roles at the wrap. Let \(C\) be all cut sites,
\(c=|C|\), and let \(E\) and \(I\) be the other diameter isolates
with and without a unit partner, respectively. Write \(i=|I|\).
Every active and every cut site is a strict hull vertex, exposed
by a diameter disk or a unit disk at a partner. Every cut crosses
each diameter and each disjoint unit pair properly by [1960][ledger].

There is no double (an \(E\) site with two unit supports). Indeed
the intersection of active unit disks has interior by taking the
midpoint of a cut. All seven centers are fan extremes. By
[2255, §2][arcs] their positive tight arcs are in center order,
with exactly two active supports at each junction. The ordering
also follows because the inward normal at a tight point strictly
exposes its center among the centers, by the other disk
inequalities. Thus a double must occupy a gap of consecutive
centers. At an occupied shore, a cut strictly separates the two
active endpoints of that shore; the two support arms of a double
cannot both cross this cut. At any of the other gaps \(13,24,35\)
the endpoints are mates of a pivot. Their span \(x\) is less than
one since they lie on the same side of a cut. In particular
there is a realized distance below one and \(d\) exists. In
coordinates with mates at \((\pm x/2,0)\) and pivot at
\((0,\sqrt{D^2-x^2/4})\), the outside unit junction misses the
pivot unit disk and the inside junction is at distance
\[
          \sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w_*
\]
from the pivot. The strict inequality follows by differentiating
in \(0<x<1\). The minimum assumption forbids this junction as a
site, including at \(m=w_*\). Thus every member of \(E\) is singly
supported by an active.

The active unit slots are exactly the two candidates \(14,25\):
these are the switches between consecutive single steps; both
jump legs are unavailable at each occupied jump. The eight arms
are the first-last candidates of 1960. Let \(k\) count all missing
marks and arms; let \(g\) be the number of components of the cut
graph on \(C\), with \(g\ge2\). The original-set count is
\[
  \mu(1)-n=1-[\,i+k+(g-2)\,].
\]
Here there are no repeated single steps, one multiedge component,
and two occupied jumps; equivalently sum the \(2\) mark slots,
\(8\) arm slots, \(c-g\) cuts and \(n-7-c-i\) singly supported
isolates, less the \(k\) missing slots. Hence if \(\mu(1)>n\)
then \(i=k=0,\ g=2,\ \mu(1)=n+1\). From now on both marks and
all arms are present and each staircase has only one-coordinate
advances. For a fixed jump in order \(B,[G],B',\ldots,W,[F],W'\)
the arms are \(BF_1,W G_1,B'F_{\rm last},W'G_{\rm last}\).

## 2. Scale, visibility, and two flank tests

The three disjoint diameters \(12,34,67\) have distinct projective
directions. At a gap \(\theta\) between consecutive directions
orient their vectors at angle \(\theta\); exchanging the heads
gives vectors with the same sum. For either gap incident to
\(67\), both exchanged lengths are at most one because the
diameters belong to distinct components. For the remaining gap
their sum is at most \(D+1\): two exchanged diameters would make
a cycle. Thus
\[
       2\arccos(1/D)+\arccos((D+1)/(2D))\le\pi/2.
\]
At \(D=6/5\) this fails, since
\(\cos(2\arccos(5/6))=7/18<\sqrt{23}/12
=\sin(\arccos(11/12))\). Both terms on the left increase with
\(D\), so \(D<6/5\). We take \(\delta\le p\) for the rest of
the proof. In particular \(D^2<1+d^2\), since \(d^2\ge2-D^2\)
and \(2D^2<3\).

Let \(H=A\cup C\) be the strict polygon in (1). Every side is
subunit, by the three seam bounds and the cut and arm inventory.
Every vertex of \(H\) is visible at unit scale, meaning a closed
unit disk contains the whole set and touches that vertex. For
\(6,7\) take a unit step toward its mate: all other sites are
within one of both endpoints, and the mate is less than one
from the proposed disk center. For the cut sites use a cut mate.
For each path vertex take the geometric junction on an adjacent
seam, not necessarily an actual site. This junction sees all
active centers within one, as above. It also sees every isolate
strictly within one: in the above seam coordinates its height
is \(\sqrt{1-x^2/4}\), an upper bound for the height of the
unit lens containing the isolates. Consequently an isolate is
strictly closer to the junction than to the pivot, and the
pivot is within one of every isolate.

We record the exterior-side comparison needed for the angular
scan. For a point \(Q\) of \(E\) on the exterior closed side of
an \(H\) side \(UV\), both \(UQ,VQ<UV\). At a seam use the pivot
as a common equidistant inner witness at radius \(D\). At
consecutive cut sites on a shore use their common cut partner,
which exists by the absence of simultaneous steps, at radius
one. In either case, center \(UV\) at the origin; an exterior
point in the witness's unit disk has norm at most \(UV/2\)
by subtracting the squared heights, with equality in either
claimed comparison possible only at an endpoint. For an
active-to-cut boundary side take the active mate and a cut mate
as the two witnesses in [1963, comparison (1)][exterior].
Both lie on the inner side by strict convexity of \(H\); each
is at least one from its own endpoint, at most one from the
other and from the other witness, and within one of \(Q\).
Only that comparison, not a matching theorem, is applied.

At a pin in \(H\), the high targets in \(H\) (length \(D\) or
one) form a consecutive block. For a cut pin this is its
staircase interval in the opposite shore, extended by the
appropriate arms. For the seven active pins, the blocks in
the forward order starting after the pin are
\[
\begin{array}{c|l}
1& Z_{\rm last},2,4\\
2& T_{\rm last},1,3,5\\
3&2,4\\
4&1,3,5,X_1\\
5&2,4,Y_1\\
6&Y_{\rm last},7,T_1\\
7&X_{\rm last},6,Z_1 .
\end{array}                                                    \tag{2}
\]
At an \(E\) pin its block is just its support. A contact, meaning
a pair at \(d\), with target in \(H\) must flank the pin's high
block immediately. To see this, start a scan from a high ray
nearest to the target along the corresponding direction.
The deviation to a \(d\) ray is acute by the cosine rule,
using \(D^2<1+d^2\) for a unit ray and the inequality
\(D^2<D^2+d^2\) for a diameter. Any intervening subunit visible
site prevents the tie by the acute scan of [1899][scan].
For a pin of \(H\) the angular order agrees with its convex
polygon angle. For an interior \(E\) pin the order is cyclic;
an on-side pin uses the inward half-turn with the side endpoints
excluded. An exterior \(E\) pin has no high or \(d\) target on
a near side (including a tangent side) by the exterior-side
comparison. The far chain, including its tangencies, is
consecutive in polygon order and angularly ordered as viewed
from the pin, because along its successive sides the pin lies
in the inner half-plane. Any intervening site on the scan
from a high target to a later \(d\) target lies on this chain.
This proves the flank test. For a pair in \(H\) impose it
at both ends.

For each active \(W\) and immediate neighbor \(N\) in \(H\), the
**slot** \(W\to N\) is a possible pair \(QN\) at \(d\) with
\(WQ=1\) and \(Q\) on the inner side of \(WN\). This slot has
capacity one: the cosine rule fixes the eligible ray at \(W\),
and the radius is fixed. For \(Q\) in \(E\) its support ray is
strictly inside the polygon angle at \(W\) by exterior-side
comparison at both incident sides. Every \(E\)-to-\(H\) contact
therefore uses an appropriate slot.

## 3. No contact between two singles

Let \(Q\in E\) have support \(W\). On the unit circle at \(W\)
its ray is strictly between two bounds. On an adjacent seam
\(WN\) the bound is the geometric junction in the inward
half-plane. On an adjacent side to a cut site \(N\), use the
actual arm endpoint at \(W\) on the opposite shore: the first
or last cut at this end has \(N\) as its partner. In either
case this bound is unit from \(W\) and \(N\), and \(QN<1\).
In polar angle within the polygon angle of width \(\psi<\pi\),
the two intervals from the side tests give
\[
      \psi-\arccos(WN_2/2)<\arg Q<\arccos(WN_1/2).
\]
The two bounding angles enclose an arc of length less than
\(\pi\), since both inverse cosines are less than \(\pi/2\).
They are the inward choices just specified, whether or not a
geometric bound itself lies inside the full polygon angle.

If \(F\in E\) and \(FQ=d\), the radius-\(d\) disk about \(F\)
cannot contain both bounds. Its intersection with a unit
circle is a short arc (angle less than \(\pi\) as \(d<1\));
if both bounds belonged to it, every point strictly between
them, in particular \(Q\), would have distance strictly less
than \(d\). An actual arm endpoint is within \(d\) of \(F\)
since \(F\) has no cut partner. At a seam junction \(J\) of
pivot \(U\), the height comparison of §2 gives \(FJ<FU\).
Thus this bound can fail only if \(FU=1\). Applying the same
argument with \(F,Q\) reversed forces the two distinct supports
to be adjacent pivots, each with another diameter mate. Only
the pairs \(2,3\) and \(3,4\) can arise here. The local
[adjacent-pivot estimate of 2278 §2][long] shows \(FQ<d\)
for them. For completeness, the exact estimate with
\(D<6/5,\ \delta\le p\) is reproduced in the appendix below.
Hence there are no contacts within \(E\).

## 4. Counting arbitrary occupied lists

Call an \(H\)-pair internal if its ends belong to the two
opposite **closed** shore lists of one jump (the active
endpoints included). The two jumps share just \(67\) among
internal pairs, and it is a diameter.

For an occupied jump with \(h\) cut cells, its two lists contain
\(h+1\) cut sites in total. A cut-to-cut internal contact must
flank both unit intervals. If its cell \((j,k)\) is after its
row interval and before its column interval, those intervals
end at \((j,k-1)\) and begin at \((j+1,k)\). The intervening
cut cell must be \((j+1,k-1)\), because there are only
one-coordinate advances and \((j,k)\) is not a cut. The other
orientation is identical with row and column exchanged.
Flanking both starts or both ends would require incomparable
cut cells, impossible. Thus at most one such contact is charged
to each turn of the staircase, at most \(\max(0,h-2)\).

At the starting end at most one further contact can go from an
active to a cut site. For \(B,[G],B',\ldots,W,[F],W'\), the
candidate \(BF_2\) requires \(G_1F_2\) to be a cut from the
flank at \(F_2\); \(WG_2\) requires \(G_2F_1\) instead.
These are mutually exclusive initial advances; reversal gives
the same bound at the end. Both require \(h\ge2\). A leg
\(BW'\) or \(B'W\) requires both shores singleton by the two
flanks: a longer shore's adjacent cut endpoint would intervene
between the arm and the claimed leg. There are no other
active-to-active internal contacts, as the other two active
pairs are diameters. Hence the internal count is at most \(h\)
for \(h\ge2\), and at most one plus the indicator that both legs
are contacts for \(h=1\). Summing the two jumps gives \(c-2+\tau\).

Here is the complete list of **noninternal** \(H\)-contact slots:
\[
\begin{array}{c|l}
\text{pair} &\text{slot(s)}\\\hline
Y_1,3&5\to3\\
X_1,2&4\to2\\
Z_{\rm last},3&1\to3\\
T_{\rm last},4&2\to4\\
X_{\rm last},T_1&6\to X_{\rm last},\quad7\to T_1\\
Y_{\rm last},Z_1&6\to Z_1,\quad7\to Y_{\rm last}.
\end{array}                                                     \tag{3}
\]
There is no noninternal active–active contact by (2): the only
active flanks possible occur when a bounding cut shore is
singleton, and they are internal legs. A cut site's external
flank must pass an arm endpoint, since otherwise the next
vertex remains on its opposite closed list. Take the next
vertex beyond each of the eight arm endpoints in (1). At the
four path ends these give \(3,2,3,4\) in the first four rows
of (3); at the separate edge the two pairs in the last two rows
are counted from both ends. This enumerates every external
flank. Each slot listed in (3) has the indicated
cut endpoint of the contact at unit distance from the active
slot pin. The capacity-one rule therefore applies jointly to
these contacts and the mixed contacts from \(E\).

Write \(s_W\) for the number of singles supported by \(W\) and
\(s=\sum s_W\). At each path vertex the two slots can carry
at most \(1+s_W\) contacts: if \(s_W=0\) there is at most
one external assignment in (3), and if \(s_W\ge1\) the two
slots suffice. At \(6,7\) let \(a'\) count the external
cut pairs and \(b'\) the mixed pairs. Then
\(2a'+b'\le4\) and \(b'\le2(s_6+s_7)\), so
\(a'+b'\le2+s_6+s_7\). The noninternal \(H\) and mixed
counts together are at most \(7+s\). There are no \(E\) contacts
within \(E\), and no unsupported sites. Thus
\[
             \mu(d)\le c-2+\tau+7+s=n-2+\tau ,
\]
as claimed. The proof uses no finite cut-length or population
restriction. \(\square\)

## Appendix: local adjacent-pivot estimate

Let \(U,V\) be adjacent diameter pivots, with other diameter
mates \(M,N\), respectively. Because the disjoint diameter
chords \(UM,VN\) cross, their far endpoints \(M,N\) lie on the
same open side of \(UV\). Put \(U=(0,0)\) and \(V=(D,0)\),
with the mates above. If \(Q,F\) are singly supported by \(U,V\),
write \(Q=(\cos e,\sin e)\) and \(F=(D-\cos f,\sin f)\).
Set \(\sigma=D-1\) and \(\omega=\arccos(D/2)\).
Let \(y=UN\). The coordinates of \(N\) are
\((y^2/(2D),\,y\sqrt{1-y^2/(4D^2)})\).
Since \(QN\le d\), expansion gives
\[
  2y\sqrt{1-y^2/(4D^2)}\sin e
       \ge \delta+y^2(1-\cos e/D)
       \ge \delta+\sigma y^2/D .
\]
Thus \(\sin e\ge\sqrt{\delta\sigma/D}>0\) by the
arithmetic–geometric mean inequality, and the same holds for
\(f\). Since \(QV,FU\le1\), \(0<e,f\le\omega\).
Put
\[
 g(e,f)=\tfrac12(QF^2-(1-p))
       =(D-\cos e)(D-\cos f)-\sin e\sin f .
\]
It is strictly convex separately on \([0,\omega]^2\): its
second derivative in \(e\) is
\((D-\cos f)\cos e+\sin e\sin f>0\).
We check \(2g<p-\delta\).

* For \(\delta\le\sigma\), the corner values of \(2g\)
  are \(2\sigma^2,\ D^2-2,\ D\sigma\) (the last at each mixed
  corner). The maximum is \(D\sigma=p-\sigma\) and can
  occur only at a corner with a zero angle.
* For \(\sigma<\delta\le\sigma(3-D)\), the sines exceed
  \(0.9\sigma\). At this lower angle,
  \(D-\cos e\le\sigma+0.81\sigma^2<1.17\sigma\).
  At the lower diagonal corner
  \(g<(1.17^2-0.9^2)\sigma^2<\sigma^2\);
  at a mixed corner \(2g<(1.2\cdot1.17-2\cdot0.9\cdot0.8)
  \sigma<0\); at the upper diagonal corner \(g<0\).
  Strict convexity bounds \(2g<2\sigma^2\le p-\delta\).
* For \(\delta>\sigma(3-D)\), the sines exceed
  \(\sigma\sqrt{(3-D)/D}>1.22\sigma\). The lower root of
  \(z+\sqrt{1-z^2}=D\) is
  \(p/(D+\sqrt{2-D^2})<1.14\sigma\), and the larger root
  exceeds \(0.97\). Indeed the denominator decreases on
  \((1,6/5)\) and exceeds \(1.94\). Also
  \(\sin\omega<0.87\). Consequently
  \(\cos e+\sin e>D\) and similarly for \(f\), so
  \(g<0\le(p-\delta)/2\).

In every case \(QF^2<1-\delta=d^2\), proving the estimate.

## Reproduction and dependencies

Run **python3 -IB verify.py** and compare stdout with
[replay.txt](replay.txt). The supplementary diagnostic checks
the exact numerical margins and all layouts with total at
most eleven one-coordinate advances, including every
twenty-site layout. It is not needed for the proof of arbitrary
word lengths or any geometric realizability statement.

[ledger]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[exterior]: https://github.com/blakestone-x/math/blob/22b88bc1b307f3b0c278f74b4e44386e116f38ee/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md
[scan]: https://github.com/blakestone-x/math/blob/22b88bc1b307f3b0c278f74b4e44386e116f38ee/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[high]: https://github.com/blakestone-x/math/blob/22b88bc1b307f3b0c278f74b4e44386e116f38ee/Erdos-132-convex-lattice/all-high-deficit-diameter-forests-2160/theorem.md
[five]: https://github.com/blakestone-x/math/blob/0aeebd69ef9e6788e06cce9f584c9e40c3c24f69/Erdos-132-convex-lattice/n19-five-vertex-diameter-path-and-edge-with-cuts-2276/theorem.md
[long]: https://github.com/blakestone-x/math/blob/22b88bc1b307f3b0c278f74b4e44386e116f38ee/Erdos-132-convex-lattice/two-components-long-diameter-path-edge-weak-gap-both-jumps-2278/theorem.md
