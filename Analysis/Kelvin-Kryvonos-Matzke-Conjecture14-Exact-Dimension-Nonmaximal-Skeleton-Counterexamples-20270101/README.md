# Exact Riesz-equilibrium support dimensions and counterexamples to full-skeleton support

This manuscript proves the dimension assertion of Kryvonos–Matzke [Conjecture 1.4, arXiv:2612.49974v1](https://arxiv.org/abs/2612.49974v1), and disproves its separate full-skeleton assertion at every nonmaximal integer endpoint.

For a polytope in their exact finite-union convention, and q−3 < s ≤ q−2, the support has Hausdorff dimension q−1. The new ranges are −1 < s < 0 and 0 < s ≤ d−2; the logarithmic and vertex ranges were proved in the source. In the negative interval, the equilibrium is atomless and absolutely continuous with respect to length on the finite edge union, with locally bounded density away from refinement vertices. In the positive range, local bounded densities hold on open top-allowed face cells, and at least one such cell has positive equilibrium mass.

For every 1 ≤ q < d, there is a convex d-polytope at s=q−2 whose equilibrium omits a vertex and a neighborhood on incident faces. At s=−1, the minimum support cardinality is exactly three, attained with arbitrarily many omitted vertices. Already simplices in dimensions ≥3 can attain three. For −2 < s < −1 fixed, the minimum is two.

The proof uses the source skeletal theorem, a localized fractional contact estimate with explicit measure-pairing justification, and orthogonal mass splitting. The latter forces positive mass into the predicted stratum. The endpoint obstruction uses tangential superharmonicity and outward vertex perturbation. Classical Riesz Fourier formulas, conditional negative definiteness, obstacle machinery, and source results are credited.

Scope: no new claim about full-skeleton equality at q=d, no global corner-bounded density, no proof that all positive-exponent lower strata are null, and no external acceptance or priority guarantee.

Build: `pdflatex paper.tex` twice (or `latexmk -pdf paper.tex`).

