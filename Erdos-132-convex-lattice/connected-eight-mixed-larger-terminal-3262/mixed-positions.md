# Remaining strict mixed positions after the larger-terminal closure

Scope: original n=25/26, one bare connected common-minimum eight-path with exactly four actual selecting pivots of full turn θ, and two other original true full turns p<θ<q. The [direct 3262 theorem](theorem.md) uses the original unit ledgers, not extra assumptions about ordinary sites or cuts, before any scalar chart is invoked.

Up to reversing the path, the unordered exceptional positions, with their actual role assignments, partition as follows. Here a pair such as (2,4) lists positions in ascending order, not a prescribed p/q ordering.

| Original positions | Assignment / corresponding result |
|---|---|
| Adjacent with the smaller pivot interior | Impossible analytically by the direct theorem: the sole maximal θ,p switch cannot fill the original active ledger, with or without an actual cut. |
| Adjacent (1,2), smaller at P₁ and larger at P₂ | **Remains.** Neither cut status is excluded here. |
| Nonadjacent with the smaller pivot terminal | Impossible analytically by the direct theorem: only one actual θ,p switch can mark. This also treats the two-terminal pair (1,6) in either assignment. |
| Nonadjacent with the larger pivot terminal, smaller interior | The three real placements (1,3),(1,4),(1,5) are excluded by the direct scalar proof. A cut is ruled out before the check; both wraps and both ordinary doubles are actual in the no-cut check. |
| Interior nonadjacent (2,5) | Both assignments excluded by [3252's separate mixed corollary][3252]. |
| Interior nonadjacent (2,4) (or its reversal (3,5)) | **Both assignments remain.** The direct original count permits no cut, forces both actual wraps unit, one pin and both original ordinary doubles. |

This covers all positional types: if no exception is terminal and the pair is nonadjacent, its reversal representative is (2,4) or (2,5); if an exception is terminal, adjacency and each terminal role are separately listed. For the remaining adjacent smaller-terminal pattern, the three θ,θ switches are the only other potentially maximal class. If F(p,q)>F(θ,θ) the sole maximal switch is again insufficient; if F(p,q)<F(θ,θ) exactly the three θ,θ slots can mark, and equality can add the exceptional p,q slot. These are retained rather than treated as a fixed mark pattern. No statement here closes the remaining mixed roles, hidden leaves, other counts, or unrestricted Erdős–Pach #132.

[3252]: https://github.com/blakestone-x/math/blob/5b96fa2c96ec215804581f992f302561e0d6a336/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-distinct-smaller-wrap-3252/theorem.md
