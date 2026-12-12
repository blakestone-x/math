# Nine hull vertices and seven diameter endpoints: at most seven hull marks

**Theorem.** Suppose a nineteen-point set determines exactly nine
positive distances and violates the assertion of Erdős–Pach #132
that two distinct distances occur on at most nineteen unordered
pairs each. If it has nine strict hull vertices and exactly seven
diameter endpoints, at most seven hull pairs have the second-largest
length. The two strict hull vertices that are not diameter endpoints
must themselves form one such pair.

**Proof.** Write D>d for the two largest distances. A diameter
endpoint is necessarily a strict hull vertex: any convex combination
of distinct other sites has squared distance strictly below their
maximum squared distance from a fixed point, by strict convexity.
Thus precisely two strict hull vertices X,Y are inactive, meaning
not incident to a diameter.

The [seven-active transfer](../n19-seven-active-transfer-1324/theorem.md)
applies to the set of all seven diameter endpoints and the twelve
remaining sites, independently of the hull size. It gives a d-pair
among those twelve. Both endpoints are inactive, so neither can
have a longer distance to any site. Each is therefore a farthest
site from the other and is globally strict by the same strict
convexity argument. Hence the pair is exactly XY.

Call a d-pair of hull vertices a mark. Nine or more marks
would imply at most six diameter endpoints by
[1610](../n19-h9-nine-marks-at-most-six-diameter-endpoints-1610/theorem.md).
With exactly eight marks,
[1629](../n19-h9-seven-active-eight-marks-exactly-four-active-marks-1629/theorem.md)
forces exactly four marks between diameter endpoints.
Under precisely these hypotheses
[1636](../n19-h9-seven-active-eight-marks-four-active-marked-inactive-joint-1636/theorem.md)
excludes the mark XY, a contradiction.

For the incidence accounting, 1629 leaves 272 four-active-mark
labels. The transfer excludes all 260 with XY low. Of the twelve
with XY marked, [1633](../n19-h9-seven-active-eight-marks-four-active-marked-inactive-pair-1633/theorem.md)
excludes modes 0–5, [1635](../n19-h9-seven-active-eight-marks-four-active-marked-inactive-axes-1635/theorem.md)
modes 6–9 and 1636 modes 10–11. This is a synthesis of those
results and their computer-assisted dependencies, not another
interval search. It does not rule out seven or fewer marks or
settle the nineteen-point case.
