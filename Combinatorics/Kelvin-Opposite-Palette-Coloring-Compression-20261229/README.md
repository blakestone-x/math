# Opposite palette compression for edge and vertex coloring counts in bipartite multigraphs

**Status:** independently internally audited theorem; not external peer review.

Fixed endpoint palette sizes on arbitrary finite bipartite multigraph and common palette: one side initial intervals and other terminal intervals minimize proper edge colorings restricted to endpoint list intersections and maximize proper vertex colorings from lists. Two-color compression fiberwise exact surplus/equality and conditional-weight comparisons; not arbitrary edge lists or arbitrary nonbipartite graphs.

[Dylan Tague MO516673](https://mathoverflow.net/questions/516673/do-nested-lists-minimize-the-number-of-list-edge-colorings-of-a-bipartite-multig) and formal ExactListEdgeLabelings repo already prove exact-degree one-sided nesting and uncrossing surplus; archived full preprint not accessible; scope may overlap further. Classical Kempe and alternating paths prior. No broad priority assertion for elementary vertex dual.

[Manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [verification](VERIFICATION.md) · [exact checker](check.js) · [output](check-output.txt).

Run `node check.js`. Finite checks support but do not replace the proofs.
