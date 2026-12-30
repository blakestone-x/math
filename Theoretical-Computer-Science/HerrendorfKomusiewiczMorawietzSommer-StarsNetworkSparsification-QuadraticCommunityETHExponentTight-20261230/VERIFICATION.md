# Verification

Two independent mathematical reviews reconstructed the bounded-degree edge-CSP, harmonious packing and subexponential instance-size bounds, the guard and forced-star constraints, the exact edge-union cost identity and the ETH consequence.

The deterministic supplemental diagnostic `python verify.py` constructs the actual host and communities, verifies admissible centers and forced edge sets, exhaustively enumerates the doubled-copy centers, independently checks grouped edge-CSP feasibility, and checks the exact identity for every enumerated choice. The log records 300 small grouped instances and 19,136 center choices. This test supplements the proof, which covers arbitrary input sizes.

The three-page manuscript was compiled twice and visually inspected.

## Source and priority

Herrendorf, Komusiewicz, Morawietz, Sommer, *On the Complexity of Community-Aware Network Sparsification*, MFCS 2024, DOI [10.4230/LIPIcs.MFCS.2024.60](https://doi.org/10.4230/LIPIcs.MFCS.2024.60). The [full version §6](https://arxiv.org/html/2402.15494v1) explicitly asks to close the linear/quadratic exponent gap in the number of communities. Source Theorem 25 supplies the upper bound. The standard ETH sparsification lemma and harmonious-coloring idea are prior; the new contribution is the exact reduction to the community objective and conditional tightness.

Direct current repository/source/topic checks found an adjacent citation in existing work, but no matching result. The contemporary 14,045-entry WRS catalog had no matching source/topic record. No clique-host or other-parameter lower bound is claimed.
