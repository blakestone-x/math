# Infinite global and empty-orbit polynomial collisions at every even Young-diagram width

**An exact theorem, not a counterexample to the full rowmotion reconstruction conjecture.**

For every integer r ≥ 2 and b ≥ 3r, the two Young diagrams

$$P=((2b)^{r-1},2b-1,b^r),\qquad Q=((2b)^r,b^{r-1},b-1)$$

have width 2r, are distinct and not transposes, and share both the global antichain polynomial and the polynomial of the rowmotion orbit containing the empty antichain. The paper gives the shared polynomial explicitly and proves this by a seven-phase exact orbit calculation, independent of numerical evidence.

This extends Tony Lee's [MO519995](https://mathoverflow.net/questions/519995/can-one-hear-the-shape-of-a-young-diagram-from-rowmotion) width-four example (10,9,5,5), (10,10,5,4), for which b=5 and r=2. Lee's original antichain corner-deletion argument is credited. Our result shows that the limited pair of statistics fails at every even width at least four, in infinitely many sizes. It neither resolves the width-three question nor asserts equality of full orbit-polynomial multisets, or even orbit length/sum multisets.

- [Manuscript](paper.tex)
- [Verification](VERIFICATION.md)
- [Exact author phase checker](checker.js)
- [Independent literal-cell/DP checker](cold-checker.py)

- [Lean 4: complete all-even-width theorem and actual first-return orbits](Lean/AllEvenWidth/README.md). The exact `Lee.source_lee_collision` theorem covers the arbitrary parameters above; 121 source and fresh-import checks match.

