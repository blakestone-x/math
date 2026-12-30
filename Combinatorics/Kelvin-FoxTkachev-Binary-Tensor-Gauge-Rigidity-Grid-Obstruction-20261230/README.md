# Gauge rigidity and a seven-configuration obstruction for binary tensors of triple systems

Two structural results extend the gauge and sign-equation theory of [Fox–Tkachev, arXiv:2612.47001v1](https://arxiv.org/abs/2612.47001):

1. **Gauge rigidity.** For every grid-complete generalized quadrangle of order (2,t), t≥1, tensoring with an arbitrary finite binary vector space preserves the homogeneous gauge quotient. Pullback and restriction to the zero section are inverse isomorphisms.
2. **A universal obstruction.** If any partial Steiner triple system contains a grid, binary tensoring with a fibre of dimension at least two produces seven configurations (four grids, three Paschs) whose indicators sum to zero over F₂. Their required negative signs are inconsistent, so no Hsiang decoration exists.

Together these classify Hsiang existence and gauge uniqueness throughout the binary-tensor families of the three known Hsiang quadrangles: exactly fibre sizes 1 and 2 admit Hsiang decorations, and each has one gauge class. The homogeneous quotient is zero for every fibre size, including sizes for which the affine equations are inconsistent.

For every regular Hsiang base and binary fibre dimension at least two, the tensor is Hsiang exactly when the base is a Latin system T(H) and dim H plus fibre dimension is at most three. The general regular gauge uniqueness question and mixed bases at one-dimensional fibre are not settled.

## Files
- manuscript.tex: standalone proof and exact rank table.
- manuscript.pdf: compiled manuscript.
- checker.js: exact GF₂ checker, including the seven-configuration indicator identity (Node.js).
- VERIFICATION.md: proof-audit scope and diagnostic counts.

The source's homogeneous quotient, local Latin gauge theorem, base quadrangle uniqueness, ordinary-double Hsiang existence, incidence characterization, and Latin classification are prior results explicitly credited. The new proofs use global cycle-space gluing for tensor gauge rigidity and the universal seven-configuration dependence. This package has undergone two independent analytic checks for each main argument. It is not a claim of external peer review.


**Subsequent independently audited companion:** [complete grid-free base and arbitrary-base binary tensor classification](Grid-Free-Classification/README.md) extends the regular-base existence result to arbitrary finite PSTS for fibre dimension at least two. This does not claim nonregular gauge uniqueness.