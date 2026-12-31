# Proof and reproduction record

- Frozen complete proof: 17,928-byte research text, 31 December 2026.
- Independent mathematical reconstruction by two separate readers covered
  the polarized Newton identities and PSD defect, passage to nonsmooth
  bodies, polynomial-semigroup spectral convergence including dimension
  d=k, exact Hessian commutator, convex polynomial approximation, equality
  for continuous nonsmooth convex functions via distributional Hessians,
  centroid/chord endpoint k=1, ordinary normal-cone equality, and the
  Strassen martingale coupling and quantitative gap.
- No finite computation, floating-point bounds, or unproved conjectures are
  used in the proof. The only classical inputs beyond standard calculus and
  weak compactness are mixed area measure density/continuity, compact sphere
  heat theory, Dare's covariance characterization, and Strassen's theorem;
  all are stated and cited in the manuscript.
- Compile twice: `pdflatex -halt-on-error -interaction=nonstopmode manuscript.tex`.
  A two-pass TeX Live build completed without warnings or overfull boxes.
  All pages were rendered and visually checked.
- Prior search, 31 December 2026: original Brauner–Ortega-Moreno
  arXiv:2612.48972v1 and Dare arXiv:2612.16501v1 examined directly.
  Historical and current searches for exact multivariate area-measure
  convex order, mixed area measures and convex order, and spherical
  projection convexity-preserving heat comparison found no matching
  theorem. Current research catalogs and own repository checked separately.
  The standard semigroup, mixed geometry, and martingale theorem are
  antecedents; the scope of the comparison is d≤n−j and mixed area measures
  with ball reference copies, not arbitrary reference bodies.
