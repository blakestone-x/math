# Essential kernel oscillation and stable martingale convergence

An analytical extension of Markus Passenbrunner's [arXiv:2612.38723v1](https://arxiv.org/html/2612.38723v1), particularly Theorems 3.2 and 4.5. Internal independent mathematical reviews passed; external refereeing and priority remain provisional.

## Results

- A sharp essential-local-cluster error estimate for vector measures and arbitrary Borel scalar kernel rows, covering real and complex coefficients. It is invariant under null modifications and accommodates discontinuity sets that vary from row to row.
- Almost everywhere convergence requires only vanishing row-integrated essential oscillation radius, rather than one common closed null discontinuity set. A concrete weighted dyadic orthogonal family proves the new regularity condition strictly enlarges the earlier one.
- Full Radon–Nikodým-property characterization for nonsymmetric compatible kernel families, with uniform Schur, approximation, localization, and measure maximal assumptions explicitly retained.
- A general two-index backward-evolution criterion under explicit compatibility, uniform dual approximation, and fixed-row (L^infty) convergence. This includes nonstationary and nonprojective families when the stated hypotheses hold.
- Stability under summable one-step (L^1) errors, with a quantitative weak maximal tail guarantee; the dyadic typewriter shows that every (ell^p) time-error condition with (p>1) is insufficient in general.

Passenbrunner's original canonical-measure and maximal-inequality proof, forward nonsymmetric extension, and two-index exact Poisson case are credited directly. The classical quasimartingale/amart decomposition approach is credited to prior literature. No blanket claim is made about arbitrary asymptotic martingales or all nonsymmetric kernels.

## Files

- `paper.tex`: full analytical proof.
- `paper.pdf`: compiled manuscript.
- `VERIFICATION.md`: review and scope.

Build using `pdflatex paper.tex` twice. This is an analytical theorem and no formal proof-assistant certification is claimed.

