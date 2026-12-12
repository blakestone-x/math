# Forty-nine h13 matching masks excluded by global diameter-C9 saturation

**Theorem.** The49 full d-masks stored in `cases.json` cannot occur in a19-point exactly-nine-distance Erdős–Pach132 counterexample with13 strict hull vertices and precisely the two diameter pairs specified in each case. This is a scoped mask theorem, not closure of the four diameter types investigated or of the h13 frontier.

Write D>d for the two largest distances. Each stored two-element cover meets each of the two D-edges in one endpoint. Delete those two points from the FULL19-point configuration. The remaining17 points have at most8 positive distances, all at most d. The explicit cycle has nine distinct surviving vertices, with each cycle edge in the recorded d-mask, so the remaining configuration has diameter d and a diameter C9. The population-free [global same-diameter C9 bound](../diameter-c9-global-sharp-1064/theorem.md) says such a set has at most12 points, a contradiction. The other points need not be extreme. This is not an application of only the older strict-convex size-ten theorem.

## Fresh scope and exact enumeration

The n13 two-diameter necessary graph census has31 dihedral types. Of the10 separated disjoint matchings (four pairwise-nonadjacent active endpoints), precisely four have minimum shorter cyclic D-span5:

| Generator index | Diameter pairs | Full masks of size at least14 | Witness masks |
|---|---|---:|---:|
|21|05,27|13693|15|
|22|05,28|20242|20|
|23|05,29|20884|14|
|24|05,2-10|17355|0|

The three minspan4 types were previously excluded and are not counted here. The full-mask threshold is the actual h13 population bound: there are **six** nonextreme sites, hence off-hull d-pairs at most6 and at least20−6=14 hull d-pairs. To see the bound, all nonextreme d-neighbors are D-active by strict convexity of the radius-d disk about an inactive site. If A is active with unique D-partner B, a nonextreme d-neighbor of A must lie outside the hull with B removed, in B's open ear. Ears at nonadjacent vertices are disjoint, so each nonextreme has at most one such contact. There are no nonextreme–nonextreme d-pairs by the same disk argument. None of the h12 off7 population is imported.

`cases.json` supplies complete edge lists, raw census indices, two-point covers, nine-cycles and original diagnostic terminal labels. The proof relies on actual masks and cycles, not on the labels or the search budget. There is one witness per distinct (type,raw-index); the49 cases are not49 complete diameter types. No claims about the other masks or about numerical realizability are made.

## Replay and provenance

Run `python3 verify.py` with Python3 and Node.js. It independently recomputes the four exact full-mask counts using Python and a separately implemented JavaScript enumerator, matches every stored raw mask and checks each cover, simple C9 and its star-step-four order on the nine selected cyclic hull vertices. The Python generator is identical to the prior h13 minspan4 packet; the JavaScript enumerator changes only its final selection from containing span4 to minimum span5 and the selected-count assertion3→4. Enumeration and geometric conditions are unchanged.

The global C9 theorem is an explicit upstream dependency and is not rerun here. Its proof handles arbitrary remaining points, including all nonextremes; it cannot be replaced by a strict-hull-only bound. This packet uses no rank-search receipt as a contradiction and requires no cutoff interpretation. It is a classical exact certificate, not Lean formalization.
