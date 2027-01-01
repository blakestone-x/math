# All-irregular graph-cover connected-domination profile polytope

This companion determines the exact limiting selected-vertex and selected–selected edge profile polytope for connected dominating sets in covers of every finite connected simple base graph containing a cycle.

The linear program uses one parent variable per directed base edge. The construction turns rational local quotas into cyclic selected components and joins those components by matching switches without losing domination or profile counts. The profile sets at every positive covering degree k converge in Hausdorff distance at rate O_F(1/k), uniformly over targets. Arbitrary rational signed vertex and selected–selected edge costs consequently have a rational exact asymptotic LP value and bounded unnormalized error.

The [immutable predecessor](https://github.com/blakestone-x/math/blob/5f3bb5072989414ce4d228131b82a40b57683f42/Graph-Theory/BakerBorgwardtHartkeKim-GraphCovers-ExactFractionalDomination-SharpConnectedRegularAsymptotic-20261229/manuscript.tex) already proves arbitrary-base ordinary/total fractional domination, integer quota and doubling theorems, and the regular connected-domination asymptote. Those are not new contributions.

- [Paper (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification](VERIFICATION.md)
- Exact diagnostic: [checker](checker.py), [fixtures](fixtures.json), [output](checker-output.txt), [optional generator](generate.py).

Replay using `python3 checker.py` from this directory. The fixture generator uses SciPy only to suggest rational feasible quotas, not as a proof dependency.
