# Eight strict hull vertices require at least six active sites

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132, let H be the strict hull vertices, A the sites
incident with diameter pairs, and D>d the two greatest lengths. If
|H|=8 then |A|>=6. If equality holds, the two other strict vertices
are joined at d. In that case their chord crosses every D- or d-pair
in A. No exclusion of that remaining case is asserted here.

Write G for the union of the D- and d-graphs. Recall the
[cover theorem](../n19-nine-core14-unrestricted-1024/README.md):
every vertex cover of G has at least six sites. Every inactive
site has distances at most d to all sites. Thus any d-edge between
inactive sites has both endpoints strict by strict convexity of
squared distance. Since D is rare, d has at least twenty pairs.

## A six-center cover test

The following argument holds at any hull size. Assume |A|>=4. Suppose C is a
six-site subset of H containing A, covering G, with at most four
internal d-pairs. We show this is impossible.

Write W for the thirteen-site complement. It has at most seven
lengths, all below d, so is noncollinear. Each center has a
d-contact in W or else five centers would cover G. There are at
least sixteen d-contacts from C to W. No containment of W in
conv(C) is assumed.

**Removing triple contacts.** If a site P in W contacts three
centers, these lie on the radius-d circle about P in an open
semicircle: for a different Z in W each lies in the disk of
radius d about Z, cutting out a closed arc shorter than a
semicircle. Choose the middle center U of the three. For every
Z in W other than P, the same arc condition for the two flanks
puts U strictly within d of Z, since U is between them on the
unique short arc. Thus U has only one contact. Delete that center,
keeping W fixed. Repeat until no site has three or more contacts.
There are at most two deletions: the middle center can never
be active, by the middle-neighbor lemma in the
[active-center transfer](../n19-h7-active-centers-1228/theorem.md),
and there are at most two inactive centers. Let c be the
number left, so 4<=c<=6 and the contact count n satisfies
n>=10+c. Each remaining center still has a contact.

For c=5, the five-center consequence in the active-center
transfer applies verbatim (at least fifteen contacts). For c=6
the six-center consequence there applies (at least sixteen
contacts): an internal d-pair is necessary because otherwise
all twenty or more d-edges would be contacts, exceeding the
thirteen-plus-six arc bound.

For clarity, the c=4 case follows by the same argument.
Each circle contributes a positive arc on the boundary of the
intersection of the radius-d disks, since the body contains W
and each center has a contact, with triple contacts absent.
As in the transfer, there are at most four occupied junctions.
Hence at least n-4>=10 sites of W are supported, all strict in W.
At least n-8>=6 single contacts are smooth, i.e. flanked on
both sides on their own closed arc. Indeed each unoccupied
junction can spoil at most two singles. A smooth single cannot
be incident with the diameter R of W: on its radius-d circle
the disk of radius R<d about any Z in W cuts out a short arc,
strict between the two flanks. The
[four-smooth argument](../n19-h6-four-hull-cycle-1216/theorem.md)
from “Two finite lemmas” onward, as transferred in the
active-center proof, uses only thirteen sites with at most
seven distances, at most three nonvertices, four designated
strict R-isolates and the global ten-circle exclusion. It
forces every other site on a nine-cycle of R-pairs. This
contradicts even a fifth smooth single.

## Inactive graph and the four-active test

Let B=H minus A, and let L be its d-graph. Every edge of L
crosses every diameter, by the
[inactive-hull bound](../n19-nine-inactive-hull-1020/theorem.md).
In particular L is bipartite. Each side has size at most two:
three independent inactive strict sites would leave the other
five strict sites covering G. Thus |A|>=4. When |A|=5 the
graph L on three sites must be a nonempty star up to isolates,
and when |A|=6 it cannot be empty. These follow respectively
from the cover bound and the two exclusions of the
[active-center transfer](../n19-h7-active-centers-1228/theorem.md).
In the latter case every D- or d-edge in A must cross the
inactive edge: in a disjoint noncrossing quadrilateral both
diagonals meet inactive sites and have sum at most 2d,
impossible by strict diagonal sums.

Suppose now |A|=4. Then L has two disjoint edges: its two
parts have size two and no three sites are independent.
Also L has at most three edges. For four edges it would be a
four-cycle; its two different disjoint edge pairs would both
have to cross, since distances in B are at most d. Only one
pair of diagonals crosses on four strict vertices. The same
argument applies to the diameter graph on A: it is bipartite
across any edge of L and has two or three edges by activity.

Consider the cyclic order on H. Label one active site zero,
and enumerate every four-set A containing it, and every
diameter graph on A of the indicated sizes with no isolates.
For any pair of disjoint noncrossing edges of G in H, the
diagonal sum strictly exceeds the opposite-side sum. Thus
D,D is impossible; D,d requires both diagonals D; d,d
requires at least one D. Enumerate all L as above and all
remaining possible d-edges in H subject only to these tests.
The checker uses increasing-index recursion on the pool of
available edges, recording each partial subset once and
retaining only compatible later edges. This overcounts
geometries and does not quotient by symmetries.

For each row minimize the number of internal d-pairs over
C=A union T where T runs over two-site covers of L in B.
These exist (take one part) and C covers G: every edge of G
not touching A lies in L. The counts by number of diameters,
size of L, and minimum internal d-count 0 through 4 are:
```
 2 2    67 160 122 32 3
 2 3    28  88  96 40 4
 3 2    72  84  32  4 0
 3 3   112 184  80  8 0
```
All 1,216 rows have minimum at most four and contradict the
six-center cover test. This completes the proof.

Run `python3 verify.py` with assertions enabled for the finite
incidence check. The linked core, cycle and active-center
proofs are dependencies, not rerun here.

