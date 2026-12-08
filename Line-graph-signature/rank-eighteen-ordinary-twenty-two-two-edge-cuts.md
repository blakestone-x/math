# Rank 18: all ordinary-order-22 two-edge cuts

Every rank-18 simple short seed of ordinary order 22 with a two-edge cut admits the required eight-edge acyclic matching after its six marked links are subdivided. This is a local exact proof and does not test full order-22 seeds or address the remaining three-edge-cut classes.

## The only new split

The [earlier cut refinements](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) cover splits \(4+18,6+16,8+14\) and \(10+12\) when the 10-side has at most three internal marked links. In the remaining \(10+12\) case the 10-side has at least four of the six total marks, so the 12-side has at most two. Consider that 12-vertex side \(H\). Both sides are connected. The two ports on either side are distinct: if both crossing links met one vertex then its third edge would be a bridge. Complete \(H\) to a cubic multigraph by adding an internal link joining its two ports. Paths through the opposite side of the cut can now use the completion link, so the completion is bridgeless. It may have one parallel pair, containing the completion link, and no other parallel links because \(H\) itself was simple.

The 12-side has 17 internal links and cycle rank six. Include its \(s\le2\) internal units and treat units on either cut link as outside the module (the port is the first vertex across that link). Replace the module by a path through \(q=4+s\) units joining the two outside ports. This replaces \(12+s\) vertices by \(4+s\), decreasing order by eight and usual cycle rank by six, hence decreasing fictitious rank by two. The path preserves simplicity, connectedness and bridgelessness since both outside ports are distinct and joined by an outside route. The smaller rank-16 unit graph has a seven-edge acyclic matching. The local transfer below gains one more on restoration.

## Portable exact boundary profiles

For a fixed module and each pattern of externally matched ports, store the maximum local matching size for each combination of locally matched ports and connectivity pairs in its selected induced forest. Enumerate matchings by taking the first not-yet-considered vertex and either leaving it unmatched or matching it to each available neighbor. The endpoint mask is sufficient to describe the local matching cardinality and the induced selected graph. The new evaluator tests its forest and computes its connected components once per endpoint mask. An externally matched port which is added to that mask is a leaf on its selected internal neighbor when that neighbor is selected, or a distinct isolated vertex otherwise. Since the tested replacement paths have at least one internal vertex and every original boundary port has only one internal incident link, adding these external selections cannot create a local cycle. Port connectivity therefore follows exactly from the computed component labels, without another union-find for every external subset.

Compare every state of the replacement profile with an original-module state gaining at least one match, externally matched ports fixed, consuming only a subset of the old locally matched ports, and with no new connectivity between retained ports. The exact submask-maximum transform implements those last two subset conditions. The outside and local induced forests glue through just their common selected port vertices. Their union is a forest exactly when the incidence multigraph of the two component sets via those ports is a forest; splitting local components and dropping incidences cannot create a cycle. Thus a positive profile comparison lifts every smaller matching.

## Replay and coverage

Use every connected bridgeless cubic order-12 seed in the earlier exact catalogue and every completion link whose deletion leaves a simple side. There are 365 seed isotypes, of which 81 are simple. The number of accepted rooted link choices is \(81\cdot18+105\cdot2=1{,}668\): the 105 nonsimple qualifying seeds have exactly one double pair. After deleting the completion edge, enumerate every subset of the 17 internal edges of size at most two; cut links are not counted. This gives exactly \(1{,}668(1+17+\binom{17}{2})=256{,}872\) local fixtures. Every one transfers with rank drop two; none needs the rank-one-drop alternative and there were no failures. The full authoring replay used 91.7 CPU seconds. The prior independent order-4 replay gives its known 192/186/6 profile counts.

```sh
# Generate the same exact seed list as in rank-sixteen-short-chains.md.
g++ -O3 -std=c++17 verify_rank16_short_chains.cpp -o verify_rank16_short_chains
./verify_rank16_short_chains 12 16 -2 > seed12.txt
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_two_port.cpp -o verify_o22_two_port
./verify_o22_two_port 12 2 seed12.txt
```

Keep assertions enabled. The raw catalogue and generation argument are pinned in the [previous ordinary-order-14 reconstruction](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-sixteen-ordinary-fourteen.md). The result permits assuming 3-edge-connectivity for the remaining O22 seeds. It does not claim that \(9+13\) or \(11+11\) three-edge cuts are eliminated by this two-port calculation.
