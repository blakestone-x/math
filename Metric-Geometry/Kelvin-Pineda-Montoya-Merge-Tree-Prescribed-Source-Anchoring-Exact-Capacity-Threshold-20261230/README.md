# Exact leaf-capacity threshold for anchored merge-tree max paths

**Status:** independently audited complete prescribed-source anchoring dichotomy; external priority and review provisional.

[Four-page proof](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](AUDIT.md) · [Exact checks](independent-results.txt)

For the explicit question in [Pineda Montoya–Gallego González–Porras Barrera–Rúa Muñoz arXiv:2612.05838v1 §16](https://arxiv.org/abs/2612.05838v1), anchoring at the prescribed lowest source leaf preserves the intrinsic capacity-optimal max path for every endpoint pair exactly when k≤2. For every k≥3 there exist two k-leaf trees with interleaving distance 5, intrinsic capacity-k distance 6, and minimum anchored max-path length 7. The proof gives a 3-leaf base, all-real inequalities, scalable padding, and the exact positive k≤2 argument. This is not a claim about freely choosing either endpoint orientation, nor an objection to unrestricted anchoring.

Run `node check_maps.js` (output L in half-units, t in quarter-units) and `node check_maps_independent.js` (actual L values, exact continuous interval witnesses). Both verify all 729 ordered map pairs and agree on the thresholds. Source max-path and barcode formulas credited.
