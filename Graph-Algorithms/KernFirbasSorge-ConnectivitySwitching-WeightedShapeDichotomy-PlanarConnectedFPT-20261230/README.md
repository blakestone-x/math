# Weighted local connectivity switching: exact shape dichotomy and FPT connected switching

Three open questions of Christoph Kern, Alexander Firbas and Manuel Sorge, [Algorithms and Complexity of Connectivity Switching in Graphs](https://arxiv.org/abs/2611.32927v2), §6, are answered.

- **Weighted single-edge switch positions.** For a family of switch-induced shapes, polynomial-time solvability holds when every shape has matching number at most one (stars and triangles). Otherwise the problem is NP-complete even with every switch of one fixed shape, weights 0/1 and budget zero. In particular, the weighted complete multipartite case is NP-complete already for shape \(K_{2,2}\), while the connected two-position single-edge on-off case is polynomial.
- **Connected switches on planar bounded-degree graphs.** Fixed-parameter tractability by the number of on switches when switch size and degree are bounded. More generally FPT by on budget, switch size, maximum simple support degree, Hadwiger number and formula length, for any configured-graph property expressible in first-order logic with vertex-deletion connectivity predicates. Covers local/global connectivity and disconnection.

The weighted classification uses an incidence-path objective and a perfect-matching construction; the planar result uses unary local switch identification and the sub-connectivity logic theorem of Mählmann et al.

[Paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact finite checker](verify.js)

[Lean proof of the exact positive weighted shape reduction (163 declarations)](Lean/Switching/README.md). Includes the original configuration-to-matching budget equivalence and witness reconstruction; algorithmic complexity and negative hardness remain in the manuscript.
