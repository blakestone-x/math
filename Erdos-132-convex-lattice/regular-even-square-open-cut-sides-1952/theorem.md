# Transverse open cut sides when the diameter endpoints form a square

Let $S$ be a set of $n$ distinct planar sites whose **exact set of
diameter endpoints** $A$ is a square. Normalize the second-largest
distance to one. With $R$ the circumradius of $A$, assume
\[
                      r=\sqrt{1-R^2/2}-R/\sqrt2>1/2 .
\]
**Theorem.** If $n\ge756$, two different distances occur on at most
$n$ unordered pairs each.

We use the open-side lemmas, **not** the $k\ge6$ conclusion, of
[the open cut sides proof](../regular-even-open-cut-sides-1948/theorem.md).
We check the changed pin selection, side counts and two-corner
geometry below. No conclusion for all smaller sets is claimed here.

## 1. Contacts and side tests

Suppose that all distances except the diameter occur more than $n$
times. Write $K$ for the intersection of the four closed unit disks at
$A$. As usual $B$ is the set of sites outside $A$ with a unit partner;
the cut sites $C\subseteq B$ are endpoints of unit pairs wholly outside
$A$. Let $b=|B|$, $i=n-4-b$, and let $L$ be the number of distinct
distances. A boundary site of $K$ touching just one active vertex
at unit distance is a single; one touching two is a junction.
These are the only boundary possibilities. All of $S\setminus A$
lies in $K$. Interior and boundary below refer to $K$.

By [the elementary contact count, §1](../regular-even-dense-gap-1938/theorem.md),
valid also for four vertices, $L<n/2$ and $i<2g-2$, where $g$ counts
the opposite gap pairs having at least three active unit contacts of
cut sites. Thus $i\le1$, and **both** opposite pairs of gaps are
productive, i.e. $g=2$. Each such pair contains a cut site not on
the diameter circle. The two gaps in the pair each contain cut sites;
there are at most two active contacts from each gap's cut sites.
Cuts stay within each opposite gap pair, and if there are $s$ cut
sites in the pair, there are at most $s-1$ cuts. These statements
follow from the crossing count, not an angular smallness estimate.

For a cut $XP$ let $d$ be the cut degree of $X$. Use the two lists
on either open side of the line as in §2 of the open cut sides proof:

* I consists of $X$ and the members of $B$ strictly on that side
  other than cut neighbors of $X$;
* II consists of the same retained **cut** sites strictly on that
  side, plus the active vertices there. Neither $X$ nor $P$ is
  included in II.

That section applies unchanged. The strict half-lens inequality
puts every distance on the open side below one; there is one end
of each diameter there, so there are precisely **two** active
vertices on each side. In List I, unit witnesses of retained
sites are across the cut or at $P$, and no two active witnesses
are antipodes; $X$ uses $P$. In II, all retained cut sites use cut
partners and the active sites use diameter partners for pins.
Consequently the lists have no three collinear points and strict
endpoint monotonicity: for $U,V,W$ in order on the hull arc between
$X$ and $P$, $|UW|>\max(|UV|,|VW|)$. All lengths within either list
are subunit. None of these properties requires a third active
vertex on the side. We also use the circle test at the start of
§3 there: such a list of size $u$ with at most $u-1+s$ distinct
lengths is concyclic if $u\ge44s+16$.

For $1\le d\le4$, the counts of retained $B$ sites on the two
open sides sum to $b-1-d$ and each is at most $L-2$ by strict
increase from $X$. Thus either List I has size
\[
        u\ge b+2-d-L>n/2-3-d\ \ge371 .
\]
Its surplus is at most $L-u-1<4+i+d-3\le6$, hence at most five.
It passes the circle test since $44\cdot5+16=236$.

## 2. Getting two circles that are not active unit circles

First suppose some cut site is interior. In its opposite gap pair
choose an interior $X$ with $d\le4$ and any cut neighbor $P$.
Indeed for $m\ge1$ interior and $f\le4$ boundary cut sites in that
gap pair the sum of cut degrees at the interior ones is at most
$2(m+f-1)-f\le 4m$. Neither List I circle can be a unit circle at
an active vertex since it contains $X$.

If instead all cut sites are on $\partial K$, then all of $B$ is
there. In this case $i\ge1$ by
[the unit-lens boundary theorem](../regular-even-unit-lens-boundary-1921/theorem.md):
if $i=0$ we have no sites in the interior of $K$ and the third-largest
distance is rare. The largest active chord below the diameter is
$\sqrt2R<1$ by the strict lens hypothesis, as required there. Hence
$i=1$ and the unit count exceeds $b+5$. It is at most $b+6$,
so each productive opposite pair must realize its full surplus
of three beyond one unit edge per site of $B$: with $s$ cut sites
it has at most $s-1$ cuts and at most four active contacts of cut
sites. Any junction in a cut-bearing gap must itself be a cut site,
as its two active edges cannot both cross a disjoint cut there.
Thus **four** active contacts of cut sites are necessary in each
opposite pair.

In particular each of its gaps has exactly two active contacts of
cut sites. Its cut sites are either one junction or two singles
reaching different active vertices (the two bounding the opposite
gap, by the first/last contact rule). Both gaps cannot have
junctions, since opposite junctions have distance $2r>1$.

Choose one of the productive pairs as the first, and a gap there
with two cut singles. In the second pair, either each gap has two
cut singles or exactly one gap has a cut junction $J$ and the other
has two cut singles. In the first alternative take either of the two
chosen singles in the first pair as $X$. In the second alternative
choose the one whose active support is not among the two supports
of $J$. This is possible: each support pair bounds a gap of the
square and the two relevant gaps belong to different opposite
pairs, so these two sets of bounding vertices intersect in just
one vertex. Take any cut neighbor $P$ of $X$; here $d\le2$.

The open hull arcs between $X,P$ each contain one entire gap of
the second pair: its two gaps alternate with those of the first.
All cut sites of that second pair are retained because the cut
neighbors of $X$ are in the first pair. On a side with two of
those singles, their distinct unique supports prevent a common
active unit circle. On a side with $J$, the presence of $X$ on
List I and the choice of its support prevent it. Thus again
neither List I circle is an active unit circle.

For either choice, the retained noncut sites on each open side
lie on the two unit circles at the opposite active vertices.
Each intersects the List I circle in at most two points.
All noncut members of $B$ were retained on one side or the other.
Therefore there are at most eight such sites in total. In the
all-boundary case there are at most eight cut sites too (at most
two per gap), contradicting $b=n-4-i\ge751$. From now on use the
interior choice of $X$.

## 3. A perpendicular second test

On each open side of the first cut, List II deletes $X$ and at
most four noncut sites from List I, and inserts two active vertices.
Hence its size is at least $u-3\ge369$ and its surplus is at most
$5+3=8$. It passes the circle test since $44\cdot8+16=368$.
The two resulting circles, called the old circles, each contain
the corresponding active pair. Their centers thus belong to the
same line through the origin, the perpendicular bisector of two
opposite square sides. Between them they cover every cut site
except possibly $X$ and its at most four cut neighbors.

Now take a cut $X'P'$ in the **other** productive pair, with
$X'$ of cut degree one. Such a site exists since on those $s>0$
cut sites the number of edges is at most $s-1$ and no degree is
zero. The active pairs on the new open sides are the other two
square sides: in polar order, each arc between opposite gaps
contains the two successive active vertices between those gaps.
Changing to the other opposite gaps changes the bisector line to
the perpendicular line through the origin.

For this cut List I has size $u_1>n/2-4\ge374$, and surplus at
most $L-u_1-1<4+i+1-3\le3$, hence at most two. For the new List II use a
per-support count. Each active vertex $A_j$ supports at most two noncut sites:
all sites of $B\setminus C$ supported there belong to the first
List I on the side **opposite** $A_j$ by the strict half-lens
inequality, and its circle differs from the unit circle at $A_j$.
On a new open side only the two opposite active vertices can
support noncuts. Thus at most **four** are lost on each such side.
Consequently the new List II has size at least $u_1-3\ge372$,
surplus at most five, and passes the circle test.

Each new side contains at least $370$ retained cut sites in this
list (its remaining two sites are the active vertices). At most
five cut sites were omitted from the union of the two old lists.
Thus at least $365$ of the new side's cut sites belong to the
old lists, at least three on one of the two old circles. The
new circle coincides with that circle by noncollinearity. Its
center must therefore lie on both perpendicular bisector lines,
so it is the origin. Since the new circle contains active vertices,
its radius is $R$. This applies to **each** new side separately;
there is no need to put $X$ or $P$ on both old circles.

All cut sites in the first productive pair are retained in the
two new lists. They would all have radius $R$, contrary to the
required exceptional site in that pair. This proves the theorem.
