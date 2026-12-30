# Sharp generic homotopy connectivity of metric-graph obstruction loci

A complement to Ye Luo's [*Higher-Degree Special Open Sets and Rectangular Brill–Noether Obstructions on Metric Graphs*, arXiv:2612.46649v1](https://arxiv.org/abs/2612.46649).

Let Γ be any compact connected unweighted metric graph of genus g, X its kth symmetric product, and U the missed-configuration locus for a divisor D of degree d. Put m = d − k and c = g − m. For 0 ≤ m < g, outside an explicitly defined closed finite polyhedral exceptional subset of divisor classes of dimension at most g − 1:

- U → X is (c − 1)-connected. In particular U is path-connected for c ≥ 2.
- If k < c, U is the entire symmetric product.
- If k ≥ c, the covered locus X \ U has exactly its expected dimension k − c, on every graph.
- The homotopy exponent is optimal uniformly for every g ≥ c ≥ 1 and k ≥ c, via a rose construction.

The proof uses incidence ranks on every original simplex (not merely global codimension), a controlled general-position perturbation producing arbitrarily fine triangulations whose low-dimensional skeletons avoid the covered locus, and a relative disk obstruction for sharpness. The same generic connectivity proof applies to arbitrary finite polyhedral configuration spaces with piecewise affine Abel-type maps, including prescribed multiplicities.

The result is generic in divisor class, with no generic metric-edge-length assumption. It does not settle the all-divisor chamber-count problem or strengthen the all-class quantifier in Luo's established connectivity ranges.

## Files

- `manuscript.tex`: standalone statement and complete proof.
- `VERIFICATION.md`: independent review, source/prior boundaries and reproduction instructions.

Build using two standard `pdflatex manuscript.tex` passes. No computational evidence is needed for the general theorem.


[Compiled manuscript](manuscript.pdf).
