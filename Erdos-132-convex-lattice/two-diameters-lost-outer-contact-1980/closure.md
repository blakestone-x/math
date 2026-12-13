# All orders: Erdős–Pach #132 when the diameter graph is two disjoint edges

**Corollary.** Let S be a set of n≥5 distinct planar points. If its entire diameter graph consists of two vertex-disjoint edges and isolated vertices, at least two distinct positive distances each occur on at most n unordered pairs.

The diameter occurs twice. Scale the second-largest distance to one. If it occurs at most n times, stop. Otherwise use the following disjoint proof branches. The diameter and second-largest are distinct, and the latter exists because there are more than three sites.

| Branch | Proof |
|---|---|
| 5≤n≤18 | [Four-endpoint finite bridge](../no-unit-cut-third-rank-1937/finite.md), explicitly allowing cuts and importing the indicated small-distance classifications. |
| n≥19, no unit edge between two sites outside the diameter endpoints | [1937 analytic four-endpoint case](../no-unit-cut-third-rank-1937/theorem.md). |
| n≥19, a cut, all nondiameter sites have unit neighbors | [1947](../two-diameters-supported-with-unit-cut-1947/theorem.md). |
| n≥19, a cut, at least one unsupported site, g=q and k=0 | [1965](../two-disjoint-diameters-fully-marked-cuts-1965/theorem.md). |
| n≥19, a cut, at least one unsupported site, (q,g,k)=(1,2,0) | [1975](../two-cut-components-one-gap-pair-1975/theorem.md). |
| n≥19, a cut, at least one unsupported site, (q,g,k)=(1,1,1); missing contact is an active cross leg | [1977](../two-diameters-lost-active-cross-leg-1977/theorem.md). |
| Same preceding branch, but the missing contact is an outer active-to-cut pair | [1980](theorem.md). |

For clarity about completeness: the [component ledger, §3](../unit-cut-diameter-component-ledger-1960/theorem.md) in the unsupported cut case gives 1≤q≤g and g+i+k≤3, where i≥1 counts unsupported sites and k=k_A+k_C. If g≠q then q=1,g=2,k=0. If k>0 then q=g=1,k=1, distinguished by which summand of k is one. All other cases use g=q,k=0. The rows do not require the identity of the third-largest distance to persist under deletion or across cases.

The conclusion concerns only the model in which the whole diameter graph has these two independent edges. It does not handle two diameter edges sharing a point or general diameter graphs, and it is not the full conjecture.
