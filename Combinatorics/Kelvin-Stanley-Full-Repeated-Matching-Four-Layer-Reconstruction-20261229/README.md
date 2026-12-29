# Four weighted-forest layers reconstruct trees with matching repeated weights

**Status:** complete scoped reconstruction theorem, independently internally audited. Stanley's unrestricted tree conjecture remains open.

[Standalone manuscript (PDF)](manuscript.pdf) · [LaTeX proof](manuscript.tex) · [Independent verification and sources](VERIFICATION.md)

Let S be any positively integer-weighted tree. Suppose the subgraph induced by vertices whose weight occurs more than once is a matching together with isolated vertices. Then its four highest weighted-forest component-count layers determine S up to weight-preserving isomorphism among **all positively integer-weighted trees**. Repeated edge types may occur with arbitrary multiplicities; no additive or other arithmetic restrictions are imposed. If each unordered repeated-edge type occurs at most once, the top three layers suffice.

The proof recovers edge and wedge counts by Laurent coefficients, shows every competitor inherits the matching condition, subtracts computable matching and wedge corrections at the three-edge layer, and proves exact linear independence of the connected star/path correction columns even with additive collisions. Component-level cliques restore each repeated edge and its endpoint attachments. As a consequence, a proper ordinary tree with such a weighted nonleaf skeleton is determined by its chromatic symmetric function X_T among all ordinary trees. This extends [the independent repeated-weight class](../Kelvin-CSF-Independent-Repeated-Skeleton-Reconstruction-20261229/README.md); it does not establish a first-derivative-only theorem for this larger matching class or the unrestricted Stanley conjecture. Compile twice with standard pdflatex and AMS packages.
