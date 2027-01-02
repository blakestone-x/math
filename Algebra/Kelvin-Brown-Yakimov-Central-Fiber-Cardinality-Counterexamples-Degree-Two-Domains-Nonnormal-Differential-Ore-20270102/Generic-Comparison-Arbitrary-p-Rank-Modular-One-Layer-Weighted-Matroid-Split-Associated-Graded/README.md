# Weighted differential matroids and exact wild associated graded algebras

A full associated graded classification for pure binomial local schemes in arbitrary p-rank, under a specified modular residue presentation with at most one additional nilpotent Frobenius layer per selected coordinate.

The exact Hilbert series, nilpotence index and split truncated polynomial exponents are recovered by maximum-weight greedy basis selection in the relative differential matroid. The weighted formula captures interactions among directions: examples have the same individual coefficient heights, binomial exponents and residue degree but different nilpotence indices.

The prior normalized comparison scheme package (immutable 1c9bb0744c97c66f735f01cc03a803326e104eda) computed exact p-rank-one indices and arbitrary-rank local lengths. The present result treats the higher-rank modular one-layer regime and determines the full associated graded ring, not just its dimension. It does not assert classification of nonmodular residues, arbitrary higher thickening or actual PI-order ordinary or trace-center fibers. Classical p-bases, modular extensions and matroid selection are credited.

Run `python check.py` (SymPy required) for eight exact radical-power filtration diagnostics. The recorded `check.json` compares every Hilbert coefficient and original-ring filtration dimension, using exact sparse elimination over GF(p)(u,v).
