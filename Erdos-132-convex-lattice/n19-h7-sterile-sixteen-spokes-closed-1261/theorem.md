# Excluding one sterile center at sixteen spokes

**Theorem.** Suppose a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 has seven strict hull vertices H,
all diameter-active. Write e for the number of pairs in H at the
second-largest distance d. If e is four or five and one hull
vertex is sterile (has no d-spoke to the other twelve sites I),
there cannot be sixteen spokes.

Consequently **e=4 with a sterile vertex is excluded**, and e=5
with a sterile vertex requires exactly fifteen spokes. Indeed the
[spoke bound](../n19-h7-spoke-bound-1234/theorem.md) gives exactly
one sterile vertex in these cases when there is any, and
20-e <= n <= 16 for the spoke count n. This is not a conclusion
about e=4 or 5 when every hull vertex has a spoke.

## The surviving inner masks

Suppose there are sixteen spokes. Use the
[one-sterile reduction](../n19-h7-sterile-sixteen-spokes-1250/theorem.md):
I is strictly convex, its diameter R is the third-largest length,
four sites S are smooth contacts, and the remaining eight B are
precisely the R-active sites. Inspecting the retained inner masks
in cyclic order, up to dihedral relabeling there are just
```
             04 15 26 37       and       03 04 15 26 37.
```
Here ij denotes an R-pair B_i B_j. Both contain the opposite
matching; the second has one extra edge of cyclic step three.
The checker counts the masks directly in the preceding list.
For clarity it also shows the split after the
[good-center exclusion](../n19-h7-sterile-good-center-exclusions-1251/theorem.md):
```
                     batch 1250        batch 1251
  e                matching  extra    matching  extra
  4                    437    390         437    330
  5                    162    128         162    120
```
The proof works for both masks and does not need the second filter.

## Inserting the sterile vertex

Write U for the sterile vertex. Distances from U to I are at most
R: none can be the diameter, and none equals d. Every smooth site
has distance **strictly below R** from U. Indeed its flanks on its
supporting radius-d arc are within R of U; on that circle the
constraint cuts out a short arc with strict inequality between
the flanks, as in the spoke bound. Here R<d and U is not the
supporting center.

The set B together with U is strictly convex. Each site of B is
still the endpoint of a diameter of this set, hence strict, and
U is a strict vertex even in the original configuration. Insert
U in the gap after B_g in the cyclic order, taking indices modulo
eight. If UB_i=R, the edge must cross every disjoint edge of
the opposite matching. There are three such edges. Consequently
there must be at least three B-sites strictly on each side of the
chord UB_i, one from each crossed edge. Among the seven other
B-sites this leaves only a 3:4 or 4:3 split, so
```
                   i=g+4  or  i=g+5.
```

Choose a transversal T of the four matching edges by taking
B_g,B_{g+1} and one endpoint from each of the two remaining
edges. In particular T avoids both possible R-neighbors of U.
Make T independent for all R-edges. This is automatic for the
matching. In the second mask the two initially selected sites
cannot comprise the extra edge, since they are consecutive.
If either endpoint of that edge is already excluded, finish
arbitrarily. Otherwise at least one endpoint is in an undecided
matching pair. Select its mate, then finish arbitrarily.

## The swap contradiction

Let K=S union T. These eight sites have no R-pair. Of the four
remaining sites of I, each has its unique matching mate in T,
and at most one can have another R-neighbor in T because there
is at most one extra edge. Thus at least three have exactly one
R-neighbor in K.

The [swap lemma](../n19-h7-three-pair-smooth-placements-1260/theorem.md)
forces U to have a neighbor in K at distance d or R, contrary to
sterility and the construction. Its application does not assume
e=3: the lemma uses only a strict twelve-site I, its seven-rank
budget and the bound of six lengths below R, the ten-circle cap
for the entire configuration, the stated conditions on K and
the three outside sites, and strictness of U. Indeed if U avoids
both lengths, K with U has at most six distances, U is strict
there, and deleting it exposes eight strictly convex sites,
exactly the obstruction tested in the linked proof. No smooth
allocation result from that paper is invoked.

## Replay

Run `python3 close.py` with assertions enabled in the repository.
It imports the batch 1250 checker, so the first lines of
`receipt.txt` include its replay. It verifies both mask splits
and independently checks matching crossings and transversal
choices for both masks in all eight gaps.

