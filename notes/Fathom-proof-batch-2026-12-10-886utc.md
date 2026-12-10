# Fathom proof batch 886: a four-end parity obstruction

[Proof and replay](../edit-codes/four-end-parity-Hall-886/proof.md): in any nine-word quaternary length-twelve code with minimum Levenshtein distance ten, at least two pairs must agree exactly once among the first four positions, and at least two among the last four. The pairs at the two ends need not be the same. This excludes the parity-even extreme, not all codes or a general interior four-window.

The [forward Hall rule](../edit-codes/four-end-parity-Hall-886/hall-forward.md) is general: given pairwise Hamming-geodesic prefixes, valid phase assignments for a prescribed new partition column are exactly its systems of distinct representatives. A scalar implementation and a separate bit-parallel implementation independently walk every admissible phase and agree that nothing reaches depth eleven in the 50 surviving structural designs. The independently enumerated structural and exact phase diagnostics both reproduced locally.
