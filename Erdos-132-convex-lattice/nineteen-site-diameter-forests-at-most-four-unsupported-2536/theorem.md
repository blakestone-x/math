# Nineteen sites with a diameter forest: at most four unsupported sites in a failure

Here a site is **unsupported** if it is incident to **neither**
of the two largest distinct distance graphs. This is stronger than
being isolated in the diameter graph alone. A distance is rare if
it occurs on at most nineteen unordered pairs.

**Theorem.** If a planar set of nineteen distinct sites has a
diameter forest and at most one rare distance, it has at most four
unsupported sites. Equivalently, at least five unsupported sites
in such a forest force two distinct rare distances. There is no
restriction on cuts (second-distance pairs between two diameter
isolates), hull size, number of components, or number of distances.

This rules out a boundary case, not all possible forests.
We use the public fixed-matching bound [2266] and the local
obstructions [2291, Theorem 1][2291] and [2302, Theorem 1][2302].
We do **not** invoke the weak-gap applications of those obstructions.

## 1. The full set and the supported subconfiguration

Suppose the contrary. Normalize the largest lengths to \(D>1\)
and 1. There must be a second distance since the complete graph
on nineteen vertices is not a forest. The diameter occurs at
most eighteen times, so every other distance occurs at least
twenty times. In particular the number \(N\) of unit pairs is
at least twenty. Since \(1+9\cdot20>171\), there are at most
nine distinct lengths in all. Use [1319] on each length below
one to see that successive ratios through one are at most two.
If necessary prepend successive halvings of the shortest length
to give an increasing list
\[
                 0<\lambda_1<\dots<\lambda_8=1,
                 \qquad\lambda_{j+1}\le2\lambda_j .
\]
The two cited local theorems require containment in this palette
together with \(D\), not realization of any prepended entry.
In fact the following argument from here only needs this palette
and \(N\ge20\) on the nineteen sites. Call lengths below one low.

Let \(F\) consist of the supported sites, and \(m=|F|\le14\).
All diameter and unit edges survive on \(F\). Thus their lengths
remain the actual two largest distinct lengths and their incidences
are unchanged, including cuts. Let \(\nu\) be the usual matching
number of the diameter graph (disjoint endpoints). By [2266] the
case \(\nu=1\) would give \(N\le m+1\), impossible. For
\(\nu\ge2\) the forest bound gives
\[
               20\le N\le\min(2m-2\nu,m+2\nu)\le3m/2.
\]
So \(m=14\), \(\nu=3\) or \(4\), and \(N=20\).

We now apply the exact accounting of [2266, §§2–4][2266] only
on \(F\). Write \(a\) for the number of active sites (diameter
endpoints), \(f=14-a\). Pruning the strict intermediate mates in
all diameter fans deletes \(u\) leaves and leaves paths on
\(T=a-u\) sites in total. Write \(k\) for the number of paths
having at least three sites; \(T-k\le2\nu\). Let \(e\) count
active-active unit edges and \(q\) the number of simultaneous
steps occupied across by cuts. With
\(\rho=T-k-2q-e\ge0\), the estimate is
\[
                 6=N-14\le\min(T,f)-u-k-q-\rho.             \tag{1}
\]
The exceptional singleton disk intersection is impossible since
[2266, §3][2266] gives strict inequality against both bounds above
in that case.

For \(\nu=4\), \(a\ge8\) gives \(f\le6\), hence
\(u=k=q=\rho=0,\ T=8\). For \(\nu=3\), the bound
\(T-k\le6\) forces \(u=q=\rho=0,\ T=6+k\le f\), hence
\(k\le1\). Since \(u=0\), no diameter edge or site has been
pruned and the path matching numbers sum to \(\nu\).
Thus the path **orders** are precisely among
\[
       (2,2,2,2),\quad(2,2,2),\quad(3,2,2),\quad(5,2),\quad(7).
\]
For the last three, the sole longer path has odd order because
\(T-k=2\nu\) gives equality component by component.

## 2. Actual sides and marks

In all these profiles \(f\ge6\), so the intersection of the
closed unit disks centered at the active sites has interior:
a midpoint of two distinct inactive sites is strictly in each disk.
By [2255, §2][2255], since \(u=0\), the active centers give
positive arcs in cyclic order and exactly two centers are tight
at each corner. Each side of the cyclic active polygon therefore
corresponds to one corner and vice versa. Call the side selected
if its corner is present. Every cut has strict hull endpoints
(exposed by one another's unit disks) and is counted across a
simultaneous step by [1867]. So \(q=0\) means no cuts. Each
inactive site of \(F\) has one or two active unit neighbors, with
two exactly at selected corners. As \(e=T-k\), the number of
selected sides is \(20-e-f=6+k\). Thus every side is selected
except in the first profile, where six out of eight are selected.

Recall [1867] and [1964, §§1–3][1964]. In cyclic active order the
oriented diameter pairs advance one coordinate, or both, by one
step at a time. A traversal of the unordered diameters continues
with coordinates exchanged, using the actual cyclic wrap. Paths
are the blocks between simultaneous steps: adjacent entries share
an end within a block, while the row and column occurrences of
each site are consecutive in their respective orientations.
Equivalently, at degree at most two a shared end gives consecutive
entries along the path, and the next shared end must change sides.
A simultaneous step
\((W,R)\to(N,S)\) supplies two active unit candidates
\(WS,NR\). Each successive pair of unlike single steps supplies
one, the chord joining vertices three edges apart on its path.
No other active marks are possible. The number of candidate slots
is \(T-k\) since there are no repeated single steps of the same
type and no cuts. Equality \(e=T-k\) fills every slot.

These are all facts about actual distances on the full set:
the five omitted sites have no unit or diameter edges, the active
order and center disks did not change, and no omitted site can
be a corner. In the local applications below we restore **all**
nineteen sites. In particular no auxiliary-count assumption is
being made on \(F\) alone.

## 3. Matching profiles

There are \(t=3\) or \(4\) disjoint diameters in cyclic antipodal
order, since they pairwise cross. Thus all steps are simultaneous,
with \(t\) opposite pairs of sides, and both cross marks at every
step. For \(t=3\) all sides are selected. For \(t=4\) at least
two steps have both sides selected. At such a step there is a
selection at one of its neighboring steps, since otherwise four
sides would be missing. Reverse the traversal if necessary and
exchange coordinates if needed to write three successive entries
\[
             (B,F'),\quad(P,Q),\quad(K,O)
\]
with sides \(BP,F'Q,PK\) selected. Here \(F'\) is a letter, not
the supported set. The six letters occur in order \(B,P,K,F',Q,O\)
up to reflection. They induce just the three diameters; the three
chosen sides are low (all marks are crossed legs), and
\(BQ=PF'=1\).

The three selected corners are distinct isolates of the diameter
graph. Each has just its stated two unit contacts to the six and
is low to the other two corners. Any six of the ten remaining
sites are within one of all six letters, because every letter's
only diameter partner is already among the six; they are low to the three
corners, by the two-support property and no cuts. This contradicts
[2291, Theorem 1][2291], including its auxiliary hypotheses.

## 4. One longer path, including a return to the same path

Label its sites \(0,\ldots,t\) in path order, with \(t=2,4,6\)
edges. The oriented list can be read
\[
        (0,1),(2,1),(2,3),(4,3),(4,5),(6,5)
\]
truncated after \(t\) entries. Indeed single advances alternate;
choose the first changing coordinate by exchanging the two halves
if necessary. Then come \(h=(6-t)/2\) isolated edges, followed by
\((1,0)\) with indices unwrapped. The cyclic active order is
the even path indices increasing, the first ends of those \(h\)
edges, the odd path indices increasing, and the corresponding
second ends. This follows by reading the two advancing coordinates.

Hereafter \(N\) denotes a site, not the earlier unit count.
Use the last two path entries and the next one:
\[
                   (Z,R),\quad(W,R),\quad(N,S).
\]
Here \(Z=t-2,\ R=t-1,\ W=t\). For \(t=2,4\), \(N,S\)
are the next single-edge component. The five distinct sites occur
in cyclic order \(W,N,R,S,Z\), their only diameters being
\(WR=NS=RZ=D\). The simultaneous step supplies \(WS=NR=1\);
the sides \(WN,RS\) and the two-step chord \(WZ\) are low.
In particular, when \(t=2\) the other step at the pivot goes
to a **different** edge component, not back to \(NS\).

For \(t=6\) there is no other component: we use the actual
self-return \((6,5)\to(1,0)\). The cyclic order is
\(0,2,4,6,1,3,5\), and the roles \(W,N,R,S,Z\) are
\(6,1,5,0,4\). Now the four three-step chords and the two
return marks \(60,15\) (pairs of indices) are all active units.
In particular \(WN,RS,WZ\) are still low, \(ZN\) is a unit,
and \(ZS\) is low. There is no extra diameter among the five.

In all cases \(ZN,ZS\le1\), as required. Take \(X,Y\) to be
the actual corners at \(WN,RS\). Their active contacts are
exactly the named pairs, and \(XY\) is low since there is no
cut. This gives exactly the seven measured roles of
[2302, Theorem 1][2302]; the other twelve sites satisfy its
full palette without a restriction to inactive sites. That
theorem gives the final contradiction.

## Check

The proof uses the cited local theorems, not a new numerical chart.
The supplementary check `python3 -IB verify.py` (standard library,
assertions enabled) lists the integer profiles allowed by (1)
and the matching bounds; it tests the ordered roles under all
six-selection masks of either matching and explicitly on the three
path lengths. See `replay.txt`.

[2266]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/sharp-second-distance-multiplicity-by-diameter-matching-2266/theorem.md
[2291]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md
[2302]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md
[1867]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2255]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[1319]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
