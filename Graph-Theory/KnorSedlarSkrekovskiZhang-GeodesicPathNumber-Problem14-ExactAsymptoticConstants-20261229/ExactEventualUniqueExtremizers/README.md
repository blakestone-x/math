# Unique eventual maximizers of the geodesic subpath number

Complete eventual classification for all connected graphs and bipartite graphs, strengthening the sharp leading constants manuscript. Problem 15 requests an all-order characterization; this resolves it for every sufficiently large order, not the remaining small orders.

- [Manuscript PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification record](VERIFICATION.md)
- [Sharp asymptotic prerequisite (immutable)](https://github.com/blakestone-x/math/blob/8d45bb8be02bc1e0aa225cfe4ff189f9313c996e/Graph-Theory/KnorSedlarSkrekovskiZhang-GeodesicPathNumber-Problem14-ExactAsymptoticConstants-20261229/manuscript.pdf)

The unique maximizers eventually are complete independent-layer path blow-ups with interior triples and the exact residue-dependent outer tails:
- n=6+3h: (1,2, h triples,2,1).
- n=10+3h: (1,2,2, h triples,2,2,1).
- n=8+3h: (1,2, h triples,2,2,1), or its reversal.

The manuscript gives exact maximum formulas. No explicit onset n0 is claimed. Two independent internal proof reviews passed, no external or formal review claimed.


[Actual Lean strict composition supplement](lean/README.md): 23 new declarations, unique exact optimizing shapes for m≥5 and uniform 1% stability, full modular replay81 reports.
