# Löhne–Wagner: the polyhedral DC converse is false, and a corrected criterion

**Two independent cold mathematical audits passed.** The inverse implication of the final question in [Löhne–Wagner (2017)](https://arxiv.org/abs/1610.05470) fails even for an everywhere-finite, locally Lipschitz quadratic convex on each quadrant. A continuous compact-box counterexample also fails. The corrected necessary-and-sufficient condition controls the downward normal derivative jumps on every relative face of the finite polyhedral domain arrangement; it gives a constructive polyhedral subtractand and a quantifier-elimination decision algorithm for algebraic semialgebraic descriptions. Standard convex gluing background is credited; priority provisional.

**Actual Lean component:** `LohneWagner.no_dc_decomposition`, `quadrant_convexity`, and `bounded_box_lipschitz` verify the explicit quadratic example with finite attained max-affine subtractands. Classical finite-polyhedral max-affine equivalence and necessary midpoint convexity are external reductions. Compact example, full face-sensitive criterion and QE algorithm remain prose mathematics.

[PDF](paper.pdf) · [publication markdown](publication.md) · [audited source](audited.md) · [LaTeX rendition](paper.tex) · [audit 1](audit1.md) · [audit 2](audit2.md) · [Lean](LohneWagner.lean) · [receipt](LEAN-RECEIPT.md).
