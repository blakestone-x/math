# Ultrametric Network-PD hardness at level two

The decision version is NP-complete on a restricted tree-plus-disjoint-two-reticulation-blob family, even with binary topology, positive integer arc lengths and subprobability inheritance. This gives a negative answer to the bounded-level question in Schestag–Weller arXiv:2612.04446v1 §5. The gadgets are NOT tree-child; no strong NP-hardness, fixed-half inheritance or general bounded-level NP membership is claimed.

The key is exact calibration of a one-taxon level-two blob's intrinsic score and incoming failure probability, realizing the prior NP-hard Penalty Sum objective. Binary positive length refinement is controlled by an exact denominator gap. Earlier Penalty Sum (van Iersel et al.) and scanwidth-three (Schubr) antecedents are credited.

- manuscript.pdf / manuscript.tex: full proof and source
- verify.js / verification.json: exact rational finite sanity check
- VERIFICATION.md: audit and priority scope


[Lean gadget and threshold core](lean/README.md): 12 independently compiled and imported declarations. Full graph-topology and complexity arguments remain audited prose.
