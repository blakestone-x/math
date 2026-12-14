# The four-unsupported boundary for disconnected diameter forests

**Theorem.** Let nineteen distinct planar sites have a diameter
graph that is a forest with **at least two components containing
edges**. Suppose exactly four sites are unsupported, meaning incident
to neither of the two largest distinct distance graphs. Then two
distinct distances each occur on at most nineteen unordered pairs.

This is an exact four-site boundary statement. It allows arbitrary
hull sizes and unit cuts. The proof does not require a result about
five or more unsupported sites. It makes no assertion about the
connected nontrivial part or about three or fewer unsupported sites.

## 1. The two populations

Assume a failure and normalize the largest two lengths to \(D>1\)
and one. The diameter is rare by the forest hypothesis, so all
other lengths occur at least twenty times. In particular the number
\(N_1\) of unit pairs satisfies \(N_1\ge20\). There are at most nine
lengths by \(1+9\cdot20>171\), and all consecutive ratios through
one are at most two by [1319]. Call distances below one low.
Prepend halvings of the smallest length if necessary to obtain a
list
\[
  0<\lambda_1<\dots<\lambda_7<\lambda_8=1<D,\qquad
  \lambda_{j+1}\le2\lambda_j\quad (1\le j\le7)
\]
containing all distances. No realization of a prepended label is
required by the local theorems used below.

Removing the four unsupported sites leaves a set \(F\) of size 15
with all diameter and unit edges unchanged, realizing both ranks.
Call the diameter endpoints active, writing \(a\) for their count
and \(f=15-a\). Use [2266, §§2–4][2266] on \(F\). Its singleton
intersection case is impossible by \(N_1\ge20\) (in that case
the proof bounds the unit count by six). If \(f=0\) its active
estimate also gives at most fifteen units.

In cyclic active order the lifted oriented diameter pairs have
successive steps advancing one coordinate or both by one, with a
half-period continuing by exchanging coordinates. We use the
[jump and mark rule][1867] and [fan pruning][1964] as in [2266].
Delete the \(u\) strictly intermediate mates in all original fans
to describe the diameter word. They are leaves. This leaves paths on
\(T=a-u\) vertices in total. Let \(k\) count paths having at least
three vertices. Each original component retains its nonleaves with
exactly two extreme neighbors apiece, so each such path has the
same graph diameter as the original tree. In fact the retained
terminal leaves extend the path of nonleaves at both ends. A retained
edge represents an original single edge.

Each component forms one block per half-period, with a simultaneous
step between consecutive blocks. Each row or column is an interval
and a shared end links its entries by singles, giving these blocks.
Within a block the retained single steps alternate, since the
retained degrees are at most two. A removed leaf merely repeats
a single advance in its fan. In particular the actual terminal
edge at each end is unchanged, as are both sides of each
simultaneous step. Always count actual marks **before** pruning.

Let \(e\) count units between active sites. Each simultaneous step
\((W,R)\to(N,S)\) gives at most two candidate marks \(WS,NR\).
Each change of single-step type gives at most one, the chord over
the corresponding three edges. These are all possible active units.
For a path with no insertions these internal candidates are exactly
the vertex pairs three path steps apart, counted once. A cut means
a unit pair of diameter isolates. It occupies a simultaneous step
across the two associated gaps and forbids both crossed marks.
Write \(q\) for the number of occupied steps, regardless of how
many cuts occur there. A **clean** simultaneous step is one not
occupied; this does not forbid selected corners or active marks.
Put \(\rho=T-k-2q-e\), the number of missing candidate marks
after excluding both at each occupied step.

The estimate (2) in [2266] gives
\[
 \rho\ge0,\qquad
 5\le N_1-15\le \min(T,15-T-u)-u-k-q-\rho .              \tag{1}
\]
In particular \(T,f\ge5\), so there are enough active and inactive
sites for [1867], and
\[
 5+u+k+q+\rho\le T\le10-2u-k-q-\rho,\qquad
             3u+2k+2q+2\rho\le5.                     \tag{2}
\]

## 2. Missing clean sides

The closed unit disks at the original active sites intersect with
interior (take the midpoint of two inactive sites). By [2255, §2][2255]
their positive boundary arcs correspond to the retained centers and
each corner has exactly two tight centers. The arcs follow the
cyclic order of those centers: at a smooth point \(X\) with sole
tight center \(P\), \(X-P\) is the outward normal and \(P-X\)
strictly exposes \(P\) among all centers, since all lie in the
unit disk at \(X\). The selected outward directions run cyclically
around the convex boundary; the opposite directions therefore
expose the centers in their cyclic order. Thus each of the \(T\)
consecutive sides of the retained polygon corresponds to one
corner. Call a side selected if this corner is present. The two
ordinary sides \(WN,RS\) of the displayed step are among these;
each is an original active side as well.

By [2255, §§3–4][2255] a cut across a pair of gaps uses only
the corresponding two corner opportunities: a participating
corner has its tight centers at the endpoints of the opposite
gap. Either of those two corners, if present, participates in
a cut there. All cut groups are disjoint. In particular, selected
corners on the ordinary sides of a **clean** step cannot be
incident to any cut. The two sides used up by each occupied step
are distinct from those used by any other such step.

Let \(j\) count selected sides among the \(T-2q\) positions
outside the occupied steps. For a cut group with \(m\) participating
sites the cut edges number at most \(m-1\), and the active unit
incidences of those sites number at most four, by the same sections
of [2255]. All other inactive sites have at most one active
unit neighbor plus the extra incidence at a selected side. Hence
\[
   20\le N_1\le e+f+3q+j=15-u-k-\rho+q+j.
\]
The total number of missing sides outside occupied steps is
therefore at most
\[
                  B=T-5-u-k-q-\rho.                  \tag{3}
\]
These are missing selections, not missing marks. We will charge
only ordinary sides at clean steps, not the other sides already
accounted for by the cut groups.

## 3. Two costs at a path end

All-star forests are already impossible: they have \(T\ge5\)
and \(T\ge5+k\) by (2), so if there were just two stars we
would have \(T=4+k\), a contradiction. Apply the all-deficit
corollary of [2183] for three stars and [2086] for four or more,
on the original nineteen sites including all cuts and isolates.
A single edge counts as a star in both.

Choose a longest retained path, of \(t\ge3\) edges. Consider
either of its two ends. Orient the cyclic list toward that end and
put the terminal leaf \(W\) in the first coordinate, reversing the
traversal and exchanging coordinates as needed. The actual list
has consecutive entries
\[
                  (Z,R),\quad(W,R),\quad(N,S).
\]
Here \(R\) is the pivot, \(Z\) its immediately preceding mate
(possibly restored), and \(NS\) the terminal edge of another
component. In cyclic order these five are \(W,N,R,S,Z\) up to
reflection, from the advancing coordinate orders. This includes
the wrap, using the exchanged next half-period. Call this step
full if both crossed marks \(WS,NR\) are present.

**First cost.** A clean full step here must have at least one
missing ordinary side. Indeed \(WN,RS\) are low. Between the
two components there are only crossed-leg candidates, and even
when there are exactly two components the other step uses a
disjoint terminal edge of our path since \(t\ge3\).
The mates \(W,Z\) are on the same side of the line of \(NS\)
because both their spokes cross \(NS\). Thus \(WZ\) is low too:
otherwise the disjoint sides \(WZ,NS\) would have diagonal sum
strictly greater than \(1+D\), though each diagonal has length
at most one. Also \(ZN,ZS\le1\). If both sides were selected
their two distinct corners \(X,Y\) would have unit contacts to
just \(W,N\) and \(R,S\) respectively among the actives.
They are mutually low by cleanliness, as shown in §2.
This gives every hypothesis of [2302, Theorem 1][2302],
which forbids these seven roles. The remaining twelve sites
in the original set, including any restored leaves and the
four unsupported sites, need only obey the palette.

**Second cost.** Suppose now that \(u=0\) and either there are
at least three nontrivial components or \(t\ge5\). If additionally
the first internal change at this end is marked, a clean full
step here must have **both** ordinary sides missing. The four
entries are now
\[
              (Z,V),\quad (Z,R),\quad (W,R),\quad(N,S).
\]
The six sites are in cyclic order \(W,N,V,R,S,Z\) up to reflection,
since \(Z,W,N\) and \(V,R,S\) are consecutive along the two
advancing coordinates. They have diameters \(WR,RZ,ZV,NS\)
and units \(WS,NR,WV\). All remaining pairs among the six are
low. Indeed \(VR\) is low by the same mate argument as for \(WZ\).
No other cross-component unit is possible with three or more
blocks, because this pair of blocks meets only once. With only
two blocks and \(t\ge5\), the other end edge uses the vertices
at path distances \(t-1,t\) from \(W\), both beyond the displayed
four at distances \(0,1,2,3\). Thus no other step supplies a
cross-component mark among the six in that case either. A selection
on either side now supplies the seventh site in one of the two
modes of [2309, §1][2309], with precisely its stated two active
unit neighbors. The other twelve sites are unrestricted beyond
the original palette. This is the **local theorem** only; no
weak minimum or global absence of cuts is being assumed.

## 4. Exhaustion and distinct debits

The two ends charge two **distinct** simultaneous steps even in a
two-component forest: the steps go from one block to the other
and then back. A half-period advances across each active side once.
In particular their ordinary sides are distinct, even when the
other block is a single edge and the two steps use the same
two vertices of that edge. The cut and missing-mark budget allows
at most \(q+\rho\) ends to fail to be clean full steps. Thus
if \(B+q+\rho<2\) the first cost alone contradicts (3).

Otherwise \(T\ge7+u+k\). Combining with (2) gives
\(3u+2k+q+\rho\le3\), so \(k=1,\ u=0,\ q+\rho\le1\).
Since \(8\le T\le9-q-\rho\) and all other components are
single edges, the exact remaining profiles in path **orders**
are as follows:

| \(T\) | profiles | \(q+\rho\) | \(B\) |
|---|---|---:|---:|
|8| \((4,2,2),(6,2)\) | 0 | 2 |
|8| \((4,2,2),(6,2)\) | 1 | 1 |
|9| \((5,2,2),(7,2)\) | 0 | 3 |

Here the all-star profile at \(T=9\) was already excluded.
The second cost applies at any clean full end with its first
internal mark. When \(q+\rho=0\), both ends incur that cost,
exceeding \(B\). When \(q+\rho=1\), either both ends remain
clean full, in which case the two first costs alone exceed
\(B=1\), or exactly one end is spoiled. In the latter case the
unique debit is either its cut or a missing crossed leg, so
no internal mark is missing. The surviving end incurs the
second cost, again impossible. In particular at \(t=3\) the
single internal switch belongs to both ends; its omission
would leave **both** steps clean full, not charge a separate
missing mark to each end. This proves the theorem.

## Reproduction

The proof is analytic relative to the cited results. The supplementary
`python3 -IB verify.py` check enumerates (1) with all retained
path partitions, and replays the residual end costs including the
shared switch. Its three classes count parameter rows, not necessarily
realizable configurations. Compare to `replay.txt`.

[2266]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/sharp-second-distance-multiplicity-by-diameter-matching-2266/theorem.md
[1867]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2255]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[1319]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2183]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[2086]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[2302]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md
[2309]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/three-diameter-one-selected-full-jump-obstruction-2309/theorem.md
