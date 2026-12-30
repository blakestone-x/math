# Shape-dependent likelihood limits under arbitrary temporal refinement

For the stationary Hilbert OU entropic trajectory problem of Georgakis–Panaretos (arXiv:2612.46966v1, Section 7), let h_j be arbitrary partition intervals of vanishing mesh, ε the regularization, and S=Σ(h_j/ε)².

The total variation distance from the reference tends to zero exactly when S→0 and to one exactly when S→∞. At finite positive S, the sorted limiting relative interval lengths determine independent centered chi-square likelihood terms, while the unresolved squared mass contributes a Gaussian term. This gives the exact limiting likelihood under both laws, total variation, and both KL limits. Uniform grids give the pure Gaussian case of the [companion](https://github.com/blakestone-x/math/blob/0d8206ef13641664775817cfd140487611e92ba3/Probability/GeorgakisPanaretos-HilbertOU-EntropicTrajectory-TwoRefinementScales-20261230/manuscript.pdf).

Weak path limits instead depend on the time distribution of h_j/ε, through explicit mode-dependent OU clocks. Bounded S always yields weak convergence to the reference, even when total variation remains positive.

The exact source Gaussian edge and bridge formulas, and the source fixed-ε convergence, are used throughout. The analysis is for a stationary common-rate OU reference.

[Manuscript](manuscript.pdf)
