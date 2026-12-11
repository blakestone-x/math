# Scope index: all three-diameter P4 graphs at h14

Within a nineteen-point, exactly-nine-distance counterexample with fourteen strict hull vertices, the full three-edge diameter graph is a P4 precisely when its nonzero degree multiset is[1,1,2,2]. The size-generic cap and strict diagonal-sum conditions yield182 necessary three-edge graph types,21 of which are P4. These partition by the smallest cyclic diameter step as1+16+4, for steps4,5,6 respectively.

* The unique shortest-step4 P4 is excluded by `../n19-nine-h14-m3-step4-1034/theorem.md`, pinned at `b10a3a960a6da3eaa5158193d89c3f9838e16a0b`:10367 full masks,1636 grouped visits,zero terminal rows.
* All16 shortest-step5 P4 graphs are excluded by `../n19-nine-h14-m3-p4-step5-1035/theorem.md`, pinned at `bb4ba6734a5fcbc3eaf938fa6b56b92b192559e4`:130822 masks,117498 grouped visits,4379 residual rows,2908 terminal masks; all29080 chambers close in224472 visits in each traversal,zero cutoffs.
* The four remaining P4 types (all steps at least6) are precisely the scope of the present theorem and its complete replay receipts. Their101584 masks,208286 grouped visits,12883 residual rows and5772 terminal masks are disjoint from the other two scopes. Initial budget exits are explicitly rechecked, never merged as contradictions.

The present initial terminal ledger takes1044796 visits in each traversal and leaves exactly four mask cutoffs; all four close at the fixed larger budget in27234 visits in each traversal. Thus all57720 terminal chambers are covered.

Consequently the three packets together exclude all21 P4 diameter graphs. Across the disjoint scopes there are242773 full masks,327420 grouped visits,17262 residual rows and8680 terminal masks. Both complete terminal traversals, including explicit retries, take1296502 visits each; the step-four scope requires no terminal search. This is not a full h14 three-diameter closure: stars, matchings, and a two-edge path plus a separate edge are different families. No triangle is newly counted; triangles were already absent from the generic cap census.

The general P4 off-hull proof in all three packets limits the five nonextremes to at most8 second-distance incidences. It uses only the four active diameter sites, nonadjacent endpoints for every diameter chord, strict convexity of each diameter-inactive site's radius-d disk, and the three possible d-neighbor pairs AC,BC,BE each having capacity one. The n19 exactly-nine circle-cap9 theorem remains an explicit rank-pruning dependency.
