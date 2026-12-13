# Nine strict hull vertices require at least five diameter endpoints

**Theorem.** A nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices must have at least
five sites incident with diameter pairs.

This is a lower bound only. In particular the four inactive strict
vertices at equality are not assumed to have a star of second-length pairs.

## Small covers

Write D for the diameter, normalize the second-largest length to
one, and let F consist of all diameter and unit pairs. Write A for
the active sites (diameter endpoints) and H for the strict hull
vertices. Every active site belongs to H. All inactive sites are
within one of every site; thus any unit pair between inactive
sites has both ends in H, by strict convexity of squared distance.

The [cover bound](../n19-nine-core14-unrestricted-1024/README.md)
gives vertex cover number at least six for F. The following
consequence of the
[six-center cover test](../n19-h8-low-active-reduction-1323/theorem.md)
applies here:

> If |A|≥3, a six-vertex subset C of H containing A and
> covering F must contain at least five internal unit pairs.

For |A|≥4 this is precisely the any-hull portion of the cited
test. To justify the extra case |A|=3, suppose C has at most
four internal unit pairs. Outside C are thirteen sites W with
at most seven distances, all below one. The diameter is rare
by the planar diameter bound, so at least twenty pairs are
unit. At least sixteen therefore join C to W, and each center
in C has such a contact (otherwise five sites cover F).

As in 1323, while some W-site has three or more contacts,
remove a middle center on its unit circle. The rays lie in
a common open semicircle by comparison with any other W-site.
The removed center has no other W-contact by strictness on
the short arc between the flanks, and is inactive by the
middle-neighbor argument in
[1228](../n19-h7-active-centers-1228/theorem.md),
“Fans and the local contact bound.” We retain all thirteen
W-sites and at least three centers, each still having a
contact. With c centers left the contact count n is at least
10+c. For c≥4 the proof of 1323 now applies unchanged:
its six-center step requires a unit pair inside C, automatic
for c=6, since otherwise twenty contacts exceed 13+6.

For c=3 the same positive-arc argument of 1228 works. The
unit disks contain the noncollinear W; a singleton arc would
require a triple contact at its witness (there is no tangency
of two distinct equal disks with common interior). There are
at most three occupied junctions. At least n−3≥10 W-sites
are supported, hence strict in W; at least n−6≥7 of them
are smooth singles, flanked on both sides on their own
circle arc. Indeed each missing junction can spoil only
one single on each incident arc. A smooth site misses the
diameter R of W: the disk of radius R<1 about any W-site
cuts the unit circle in a short arc, strictly containing
the points between flanking contacts in its disk interior.
But the four-smooth reduction transferred in 1228
(“Contact systems on thirteen sites”) leaves, after four
strict R-isolates, an R-cycle on all nine other W-sites.
This uses the thirteen-site seven-length bound, at most
three nonvertices of W and the global ten-circle cap,
not containment in the hull of the three centers. Even
a fifth smooth single is therefore impossible.

## Nine-letter check

Let B=H minus A and L be its unit graph. Every edge of L
crosses every diameter by strict diagonal sum, since the
other two diagonals in a noncrossing arrangement would
both touch inactive vertices. Thus L is bipartite across
a diameter. Each part has at most three sites, since
four independent members of B would leave the other five
strict vertices covering F. Hence |A|≥3.

For a=|A| equal to 3 or 4 the companion enumerates A in
cyclic hull order 0 through 8 after rotating some active
site to 0. The diameter graph G is bipartite across an edge
of L (which is nonempty); it has between ⌈a/2⌉ and a−1
edges. Indeed on the two sides each disjoint edge pair
must cross, so in the two blocks in cyclic order, sorting
by first endpoint and then second makes the second
endpoints nondecreasing as well.

Test every such G with no isolates on A. Recursively add
unit hull pairs in increasing order, also testing the
empty set and every partial set. For disjoint noncrossing
pairs require three diameter diagonals for D,D (impossible),
two for D,1 and at least one for 1,1. These necessary
conditions follow from strict diagonal sum. Retain exactly
the resulting lists with no independent four-set in B.
Over all (6−a)-subsets T of B meeting every L-edge,
compute the minimum number of unit pairs within A union T.
Such a set covers all of F because the only F-edges not
meeting A are in L.

The checker finds such T in every retained row, with
minimum internal count at most two for a=3 (432 rows)
and at most four for a=4 (23,296 rows). This contradicts
the small-cover result. These are labeled incidence tests,
not geometries or symmetry classes.

Run `python3 masks.py` with assertions enabled; compare
with `replay.txt`. Earlier geometric results are cited,
not reverified by this ledger.
