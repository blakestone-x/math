# Verification

The exact 13,281-byte mathematical note received independent cold HARD passes
from the root and geometry review lanes. Both reconstructed the order-polytope
face dimension, maximal optional-root deletion algorithm, and all three cases
of the subset-flip radius potential including the prescribed-color parity.
The geometry lane independently implemented exhaustive JavaScript BFS
covering all 47,884 graph/start/target cases on connected labeled graphs
through five vertices, with 471,352 transitions counted per target.

The supplied Python checker independently compares:
- binary graph flooding to each prescribed color by arbitrary connected
  monochromatic subset flips, on every connected labeled graph of orders
  one through five and every starting coloring (47,884 exact cases);
- two-move ideal recognition against exhaustive adjacency on all 2-by-3
  bipartite cover graphs and a deterministic sample of 64 3-by-3 graphs
  (35,366 distinct endpoint comparisons).

All cases agree. These diagnostics are not the general proof.

## Source and priority scope

Cardinal et al., MFCS2026.37 (arXiv:2604.24132), Section 6 asks the complexity
on bipartite graphs; their distance-two NP-completeness construction is
not bipartite. Yao--Liu arXiv:2612.44231v1 solves distance-hereditary graphs,
not the general bipartite question. The independent priority review
checked the live 14,045-record research registry, exact source IDs, author,
SymISR and order-polytope flip terms, and own repository and historical
source-specific searches; no matching exact theorem surfaced.

Classical order polytopes (Stanley 1986), the ordinary two-color
whole-component flooding radius (Meeks--Scott 2012, Lemma 3.1 and
Theorem 3.2), and Belmonte et al. 2019 Definition 6.3 and Lemma 6.4
(fixed-pivot subset moves) are credited. No first ordinary Free-Flood-It
radius claim. The specific extension permits arbitrary connected
monochromatic subcomponents and requires a prescribed final color.
No matching exact theorem for that extension or arbitrary order-polytope
distance-at-most-two recognition was found by the targeted review.
This remains a provisional priority assessment.

The manuscript is a complete proof of the restricted statements,
not a full classification of SymISR on bipartite graphs. No claim of
hardness at three moves, general arbitrary-length tractability or Lean
formalization; external review pending.
