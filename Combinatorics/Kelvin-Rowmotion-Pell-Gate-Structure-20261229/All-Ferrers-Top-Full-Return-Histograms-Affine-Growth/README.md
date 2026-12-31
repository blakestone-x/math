# Ferrers orbit polynomials by top-row first returns
A deterministic dimension-reduced exact forward algorithm for all ordinary Ferrers rowmotion orbit polynomials (including the empty orbit), plus coefficientwise affine growth on each fixed-tail longest-row residue class. Complexity O(k × number of lower-shape ideals) arithmetic operations and storage. This is not an inverse reconstruction theorem.
Run node direct-histogram-checker.js (literal independent mechanism for each author comparison) and node affine-growth-checker.js. Exact proof in paper.tex. Earlier promotion marginal reduction is an alternative structural route, not needed for the stronger direct theorem.

[Read the paper](paper.pdf). Additional independent checkers: `python3 independent-literal.py`, `node independent-elongated.js`, `node independent-affine.js`. See VERIFICATION.md for exact counts.
