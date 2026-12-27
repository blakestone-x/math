# Sharp extremal scramble number for simple planar graphs

Two independent internal mathematical/source audits passed. Explicit connected simple planar graphs with n=5r³−4r²+1 and scramble number ≥r(⌊r/2⌋+1), disproving the square-root bound in Connor et al., Question 7.7. Together with the existing upper bound, the maximum has sharp order Θ(n^(2/3)), including maximal and 3-connected planar graphs. Eriksson's December 2026 prior O(n^(2/3)) upper bound and apex planar construction are expressly credited; the new boundary-only construction closes the genuinely planar gap. No exact leading constant, priority or external acceptance claimed.

[Proof](paper.md) · [Audit A](audit-a.md) · [Audit B](audit-b.md)


[Lean actual finite graph core](Formal-PlanarScramble/README.md): 36 distinct standard-only declarations independently replayed, verifies the graph/egg/hitting/cut construction itself; planarity embedding and upper bound are prose.
