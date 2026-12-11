# Adjacent-endpoint span-four diameter matchings at hull thirteen

**Theorem.** In the nineteen-point, nine-distance Erdős–Pach counterexample scope with thirteen strict hull vertices and precisely two disjoint diameter pairs, the six diameter types with an adjacent pair of active hull vertices and minimum shorter diameter span four are impossible. Their representatives are {04,15}, {04,16}, {04,17}, {04,18}, {04,19}, and {04,1-10}.

## A contact-sensitive off-hull bound

As in the separated matching theorem, a second-distance pair involving a nonextreme site joins it to a diameter endpoint, and that site is in the open ear of the endpoint's unique diameter partner. A nonextreme site may be on a flat portion of an original hull side; the ear is the set outside the hull after removing the partner. Ears of nonadjacent partners are disjoint by convexity.

For the six listed types, the adjacency graph of the four active labels consists of either one edge or two disjoint edges. Hence no site has three second-distance contacts. If a nonextreme site has two, its ear partners P,Q are consecutive vertices among the full hull, and its centers C,D are the other two active endpoints. The two ears lie entirely on the same open side of line CD: the triangles at P and Q consist of four consecutive hull vertices omitting C,D, because no active endpoint is in more than one cyclic adjacency. Those four vertices lie on the same open CD arc. There is at most one intersection of the two equal-radius circles centered at C,D in that open half-plane. Each adjacent pair of partners therefore allows at most one extra contact. With six nonextreme sites and a cyclic active adjacencies, there are at most 6+a off-hull second-distance pairs, so the hull threshold is 14-a. This uses the actual 19-point population.

## Exact census and closure

| Diameter type | Adjacent active pairs | Raw masks | Grouped visits | Rows | Distinct terminals |
|---|---:|---:|---:|---:|---:|
| 04,15 | 2 | 6,508 | 1,230 | 2 | 1 |
| 04,16 | 1 | 8,483 | 2,370 | 2 | 1 |
| 04,17 | 1 | 11,774 | 5,850 | 33 | 17 |
| 04,18 | 1 | 11,765 | 3,716 | 10 | 5 |
| 04,19 | 1 | 9,938 | 2,930 | 0 | 0 |
| 04,1-10 | 1 | 4,576 | 346 | 0 | 0 |

The independent JavaScript census agrees with the Python generator at the applicable per-type threshold. All 24 terminal masks close in every chamber in forward and reverse traversal, with the audited [circumcenter reject rule](https://github.com/blakestone-x/math/blob/dd1d05009dd4080cac636ee5a236a19bf025227a/Erdos-132-convex-lattice/n19-nine-h12-m2-star-u25-1066/theorem.md) and explicit bound 2,000 visits per chamber. Search limit exits and fully assigned noncontradictory words are never accepted. Run `python3 verify.py` to regenerate the mask/chamber rows, derive the terminal masks, replay both orders and compare counts. The [separated span-four proof](https://github.com/blakestone-x/math/blob/45471cb817f308aaff4b9c7a430ba0e8c677c3a8/Erdos-132-convex-lattice/n19-nine-h13-m2-separated-step4-1055/theorem.md) excludes the other three minimum-span-four disjoint types; thus minimum span four is fully excluded for disjoint diameter pairs. This does not resolve the adjoining-endpoint matching types with larger spans.
