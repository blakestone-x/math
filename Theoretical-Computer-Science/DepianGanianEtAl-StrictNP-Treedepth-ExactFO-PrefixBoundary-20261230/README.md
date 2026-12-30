# Sharp first-order prefix boundary for Strict NP on bounded treedepth

A scoped refinement of Depian, Ganian, Greilhuber, Gründel and Wietheger, [arXiv:2610.06561v1](https://arxiv.org/abs/2610.06561), Theorems 1, 9 and 53.

- **Uniform FPT:** arbitrary leading existential individual variables before a universal first-order block; more generally, monadic second-order combinations of pointed Strict NP tests with separately scoped witnesses. The upper theorem is derived from their effective finite induced-obstruction computation.
- **Hardness:** a fixed sentence with one existential binary relation, a universal first-order block and exactly one final existential individual is NP-complete on unlabeled star forests of treedepth two. The witness encodes the bins, reference and exact per-bin bijections in a single relation.
- Immediate upper corollaries give FPT for near-perfect MaxSNP parameterized by the number of violations and for exact weighted vertex deletion to any SNP property.

[Manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Exact finite diagnostic](verify.py) · [Diagnostic output](checker.log) · [Verification and scope](VERIFICATION.md).

No first Strict NP metatheorem or first unrestricted ESO star-forest hardness claim. The source already settles the older treedepth Pattern Avoidance direction. AI-assisted independent research, not external peer review.
