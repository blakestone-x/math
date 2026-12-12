# Five second-distance hull pairs force fifteen spokes and six or seven centers

**Corollary.** In the exactly-nine-distance 19-point
counterexample setting for Erdős–Pach #132, suppose the strict hull
has nine vertices and exactly five hull pairs at the second-longest
distance. Then there are precisely fifteen hull-to-interior pairs
at that distance, and precisely six or seven hull vertices have
such a contact.

**Proof.** Each distance other than the diameter occurs at least
twenty times, and no two nonstrict sites are at the second distance.
Thus five hull pairs require at least fifteen spokes. Write s
for their count and c for the center count. Every nonstrict
site has at most two spokes by the [local degree bound](../second-distance-local-degree2-1030/README.md),
and there are at most c double contacts by the [disk endpoint
count](../alternating-odd-diameter-cycle-sharp-multiplicity-1436/theorem.md):
intersect the unit disks at the c centers, whose intersection
contains two distinct nonstrict sites and hence has interior.
Each double contact uses two arc endpoints, with at most two
available per center. Thus s ≤ 10+c, so c≥5. When c=5, s=15 is forced
and [1428](../n19-h9-five-centers-fifteen-spokes-excluded-1428/theorem.md)
excludes it. The [present theorem](theorem.md) excludes c=8,
and [1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md)
excludes c=9. For c=6, write j for the occupied junction count and t for the
number of unsupported nonstrict sites. By [1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
we have j≤5, so s=10−t+j≤15. For c=7, [1449](../n19-h9-five-second-pairs-seven-centers-fifteen-spokes-1449/theorem.md)
already gives s=15. ∎

The six-center row has full support and a weak-gap induced perfect
diameter matching by [1448](../n19-h9-six-center-fifteen-spoke-perfect-matching-necessary-1448/theorem.md)
and its dependencies. The seven-center row retains the three
occupancies of 1449. Neither remaining row is asserted realizable
or excluded here.
