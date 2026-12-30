# Verification and scope

Two independent nonauthor analytic reviews passed the complete constructive dependency chain. Both independently checked the padded coloring initializer, exact conditional expectations, bounded three-vertex potential and local clique argument, constructive independent-set lemma, repairs for the one-edge range, biased bipartition donor recursion, two-bound deletion induction, and transfer to the pinned three-bound induction. In particular both verified the net two-edge reduction of the combined move-and-swap and that the intermediate neutral move is not required to be accepted.

The exact arithmetic complexity and recursion were reviewed, including at most \(O((m+1)^3)\) descent steps, \(O(n^3k^3)\) candidate changes per scan, polynomial rational bit complexity, and one residual graph per recursive call. Explicit output with \(k>n\) may require \(O(k)\) space; singleton classes and implicit empty labels suffice for succinct output.

The primary proof is pinned to commit `7152455c7a53a49b0c5e8c447be221e3279682d8`; Lin's arXiv version 1 and the primary Bollobás–Scott 1999 proof were checked directly. Rolling 90-day and older searches and the canonical repository at the review snapshot `80f44aa0cab6c08824604514b04eb7fd192b87c6` did not surface an exact matching all-three deterministic construction; priority is provisional. Earlier polynomial sharp bipartition constructions are credited. This is a companion, not a new existence theorem or an exact global max-cut algorithm.

The reviews are mathematical proof audits, not formal verification or computational benchmark. The local finite diagnostic in discovery was not an input to the theorem and is not part of this packet. The standalone TeX compiled twice locally, 5 pages, without reported warnings.

Public claims are restricted to the theorem as stated.
