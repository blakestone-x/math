# Rank 18: the ordinary-order-22 \(11+11\) three-edge cut

**Result.** Every remaining simple short cubic seed of ordinary order 22 with a three-edge cut splitting it into two 11-vertex sides is covered. This completes this balanced split only. The \(9+13\) cut with a high-mark triangle-containing 9-side, and an undecorated triangle side, are not covered by this theorem. No whole-graph O22 seed census was run.

## The qualifying side and exact catalogue

The [preceding two-port proof](rank-eighteen-ordinary-twenty-two-two-edge-cuts.md) supplies 3-edge-connectivity for the remaining seeds. A three-edge cut then has two connected sides and distinct port vertices on each side. Indeed, every side component needs at least three external links, and two ports at one cubic vertex would leave a cut of size two after moving that vertex away from its side. There are six marks total. In an \(11+11\) split at least one side has at most three internal marks, irrespective of the marks on the crossing links. The only way this minimum is exactly three is if both sides have three internal marks and none on the cut.

Take a side of ordinary order 11 with \(s\le3\) internal marks. Its 15 internal links have usual cycle rank five. Complete the side to a simple cubic order-12 graph by adding a new apex joined to its three inner ports. This completion is bridgeless: a bypass through the other side maps to one through the apex, and the new apex links have alternative routes via the connected interior. Hence the completion occurs in the exact catalogue of cubic order-12 loopless bridgeless multigraphs, restricted to its simple subcatalog.

Include only units on internal marked links, leaving any units on the cut links outside. Thus each exterior port means the first vertex outside the module across its cut edge. Replace the marked side by a new center with three arms to those distinct exterior ports, distributed over a total of \(q=3+s\) degree-two units. This lowers the fictitious rank by two: the order drops by \(11+s-(1+q)\) and the usual cycle rank by five. The resulting unit graph is simple and bridgeless; each new arm is bypassed through the connected outside, and any previous bypass through the original side can use the replacement route. A smaller rank-16 matching has seven acyclic edges. The exact profile transfer gives at least one additional edge on restoration. The alternative \(q+1\) path-length budget would reduce rank by one, but was not needed.

## Computation and audit

The program uses the previous three-port condition from the [rank-16 three-port transfer](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-three-port-reduction.md). For every replacement state, restore the same externally matched ports, consume only a subset of the locally matched ports, and introduce no new connectivity of selected ports. As in the previous proof, the incidence forest of local and outside components is preserved under splitting local components or removing port incidences.

The optimized evaluator enumerates every local matching by choosing the least remaining vertex and leaving it unmatched or matching it to each remaining neighbor. At a terminal state the endpoint set uniquely determines the matching size and its induced graph. For each distinct endpoint set, one exact induced forest test and component flood-fill suffice: the externally matched ports that are added to it are leaves at their selected module neighbors, or isolated if those neighbors are unselected, so they do not create any cycle. The resulting component labels describe all externally matched port selections. A maximum-over-submasks transform then implements the two subset conditions exactly. The published order-8 cap-seven fixture is independently reproduced: 5 simple completion seeds, 40 roots, and 20,080 positive drop-two profiles.

The order-12 input contains 365 total bridgeless cubic types and 81 simple types, yielding 972 apex choices. Enumerate every internal mark mask of size at most three on each 15-edge side, for exactly
\[
972\left(1+15+\binom{15}{2}+\binom{15}{3}\right)=559{,}872
\]
fixtures. All transfer by rank drop two. There were no rank-one-only cases and no failures. The authoring run took 344.5 CPU seconds.

```sh
g++ -O3 -std=c++17 verify_rank16_short_chains.cpp -o verify_rank16_short_chains
./verify_rank16_short_chains 12 16 -2 > seed12.txt
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_eleven_side.cpp -o verify_o22_eleven_side
./verify_o22_eleven_side 12 3 seed12.txt
```

Keep assertions enabled. The [earlier reproduction](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-sixteen-ordinary-fourteen.md) explains exact order-12 seed generation. The output counts are asserted. This is a local computation at order 12, not a global enumeration at order 22.
