# Eight exact U32 masks excluded by deleting a diameter cover

**Theorem.** The eight exact full d-masks in `cases.json` cannot occur in a nineteen-point exactly-nine-distance counterexample with twelve strict hull vertices and exactly the diameter pairs05 and29. These are individual mask exclusions within diameter typeU32, not a closure of that type or of the five remaining separated matchings.

## Population-free application

For each of these masks, delete hull sites5 and9 from the FULL nineteen-point configuration. They form a diameter cover:5 meets05 and9 meets29, and there are no other diameter pairs. Thus seventeen distinct planar sites remain, with at most eight positive distances, all at mostd. No assumption that all seventeen are extreme is made.

The stored witness exhibits a length-d nine-cycle among nine remaining original strict hull sites. They remain strictly convex in their original cyclic order after any deletions. This cycle makes d the diameter of the entire remaining seventeen-site set, since no larger distance remains. The population-free [same-diameter C9 saturation theorem](../diameter-c9-global-sharp-1064/theorem.md), same-batch sibling, bounds such a set by twelve points, a contradiction.

The distinction from the earlier strictly-convex size-ten theorem is essential. Merely deleting two hull endpoints leaves ten original hull sites and would not contradict size≤10. Here we retain all seventeen remaining sites, including the nonextremes, and explicitly use the stronger theorem whose added points need not be extreme.

## Exact full-mask scope

U32=((0,5),(2,9)) is one of the eight separated endpoint matchings. Pairwise nonadjacent active endpoints give the fresh disjoint-partner-ear bound off≤7, hence at least13 hull d-pairs. The complete necessary full-mask census contains11496 masks. `cases.json` records the full exact edge lists, raw-census indices, original bounded-screen terminal labels, the two deleted endpoints, and the nine-cycle.

The eight raw indices are821,1033,1042,1121,1148,1171,1172,1897. Their terminal labels are respectively773,731,725,675,659,642,643,615. Terminal labels identify their exploratory source only; the proof uses the actual complete masks and explicit cycle edges. Every cover here is{5,9}. The raw masks are distinct, with no multiple-witness overcount.

The scoped proof does not rely on how many other terminal masks were screened, how many hit a budget, or whether any other sector closes. A cutoff is not a contradiction. Other U32 masks remain outside this packet.

## Replay and dependencies

Run `python3 verify.py` using Python3. It regenerates the generic36-type census and the11496 full U32 masks, matches every exact stored edge list, verifies that deleting{5,9} covers both and only the required diameter edges, checks the explicit simple nine-cycle and its star-step-four order in the nine core vertices' cyclic hull order, and asserts eight distinct raw masks.

The generator is unchanged from audited n12 sources in1043, commit50acbfbf42b788b7c373fa4258a0931eb25fcdfd, `../n19-nine-h12-m1-steps34-1043/theorem.md`. It supports arbitrary diameter-edge inputs. Its full-mask membership check is additional provenance; the cover and C9 witnesses themselves are directly checkable from the supplied edges.

The same-batch global C9 theorem and its explicit classified-core dependencies are indispensable and are not rerun by this witness checker. This packet should be used only together with that independently verified theorem. No assertion of the full n19 result is made. Classical exact proof, not Lean formalization.
