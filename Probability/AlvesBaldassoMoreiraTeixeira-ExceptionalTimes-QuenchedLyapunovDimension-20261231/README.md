# Exceptional times on hierarchical percolation lattices

**Full quenched criterion and exact Hausdorff dimension.** This resolves the existence-and-dimension question in [Alves–Baldasso–Moreira–Teixeira, Open Problem 2](https://arxiv.org/abs/2606.11503) for their random locally finite rooted hierarchical graphs.

Let \(\beta_q\) be the logarithmic decay exponent of the arm probability along a typical fixed random address, obtained as a Lyapunov exponent of explicit three-state transfer matrices. Let \(\zeta\) be the derivative of the critical crossing reliability.

- If \(\beta_q<\log\zeta\), exceptional times exist almost surely and their exact Hausdorff dimension is \(1-\beta_q/\log\zeta\).
- If \(\beta_q\ge\log\zeta\), there are no exceptional times, including the equality endpoint.

The exponent admits finite-word bounds with explicit \(O(1/N)\) error. The ordinary diamond has exceptional times for any fixed attachment orientations. For the standard path orientations, the companion exact integer computation certifies the dimension interval **[0.818288971678561, 0.835306483813716]**.

An explicit simple seed, the ordinary diamond with a five-edge pendant path, has no exceptional times even though its annealed arm exponent would predict a positive dimension. Thus quenched rather than annealed decay is genuinely necessary.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Diamond computational certificate](DiamondCertificate/)
- [Technical audit and literature record](VERIFICATION.md)
- [Lean proof of the literal diamond finite-transfer and all-address bound](Lean/DiamondTransfer/README.md)

[Hierarchical percolation research series](../ABMT-HIERARCHICAL-PERCOLATION.md).
