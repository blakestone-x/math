# Independent audit: eight-distance n18 low hulls

Reviewed `/tmp/n18-eight-lowhull/theorem.md` as a dependency/interface audit, with an additional finite combinatorial replay. No mathematical gap found in the local arguments.

* **No even diameter cycle:** deleting endpoints of any chosen edge leaves an even-vertex path, all of whose edges cross the chosen edge. Alternating signs give equal populations on both sides. Thus each cycle edge joins the unique opposite vertex in the induced convex order, contradicting cycle degree2. The argument applies separately to every edge, and does not assume the cycle order equals hull order.
* **Odd-cycle attachments are leaves:** an outside-outside edge would cross every odd-cycle edge and impose an impossible alternating two-coloring. A further cycle chord violates the Hopf count on the cycle vertices. Two attachments from the same outside vertex violate that count on cycle plus that vertex. These exhaust all possible non-cycle edges; isolated vertices cause no issue.
* **h≤8 and h9:** the forest smaller-bipartition cover excludes h≤9 forests. The C5 argument omits a leafless parent; the C7 argument finds an independent triple away from at most two leaf parents. Their complements cover both cycle and leaves. Thus h9 requires exactly C9, with no remaining hull site for a leaf.
* **Forest matching:** Kőnig supplies a matching of at least5; pairwise strict crossings put each of its edges opposite in the induced ten-endpoint convex order. At h≤11 the matching has exactly5 edges.
* **h10 C5/C7 filters:** C5 requires one leaf at each parent. C7 requires three distinct parents; the four nonparents have independence number at most2, equivalently their induced path components are4 or2+2. No sufficiency or geometric exclusion is incorrectly asserted.

`check.py` independently computes exact cover numbers for all502 cycle-plus-leaf parent multisets on at most10 nonisolated vertices (cycles3,5,7,9). The only cover-at-least5 patterns are the bare C9, the fully whiskered C5,14 labeled C7 parent triples of the two stated shapes, and C9 with one leaf. Adding isolated hull sites cannot increase the cover number. Replay passes.

Scope caution: the manuscript's final frontier sentence invoking established higher-hull exclusions needs the corresponding frozen references. This audit checks the local reduction and stated cover dependency interface; it does not rerun the upstream cover-four or higher-hull certificates.
