# Explicit local stability neighborhoods for the inscribed pentagonal bipyramid

Two sufficient, distinct coordinate neighborhoods around the regular pentagonal bipyramid:

- Vertex gauge: for the strict T5 configuration, (r^2=|a|^2+\sum_i(\alpha_i^2+z_i^2)) with zero-sum azimuth perturbations, (r\le1/400) guarantees area deficit at least (9r^2/800).
- Face gauge: for origin-interior strict T5, if each face's support height and two spoke angles are within 1/75 of the regular values, a separable stationary face score and exact outward-interval Hessian certificate imply the regular area bound, with equality only at the regular bipyramid.

The earlier [local stability paper](https://github.com/blakestone-x/math/tree/main/Geometry/Kelvin-Pentagonal-Bipyramid-Stability-20261228) already proves qualitative local maximality and a quadratic deficit with unspecified radius. The contribution is the explicit constants and neighborhoods, plus exact stationary face algebra. Freeman et al. [arXiv:2212.12778v2](https://arxiv.org/abs/2212.12778v2) and the Donahue–Hoehner–Li planar-ring theorem are credited. Recent and older source searches did not locate matching explicit local radii; priority remains provisional.

No quantitative bridge between gauges, no claim that arbitrary high-area configurations satisfy either neighborhood, and no unrestricted conjecture solution.

Run the supplied checker with `node checker.js`. The byte-exact published checker is 6303 UTF-8 bytes without a final newline, SHA-256 `c07b7e6618b0467ce71da268cfb56c72534ac3acb6a4de588e271d5cb15ba4f0`.

[PDF](paper.pdf) · [TeX](paper.tex) · [Verification](VERIFICATION.md) · [Exact checker](checker.js).
