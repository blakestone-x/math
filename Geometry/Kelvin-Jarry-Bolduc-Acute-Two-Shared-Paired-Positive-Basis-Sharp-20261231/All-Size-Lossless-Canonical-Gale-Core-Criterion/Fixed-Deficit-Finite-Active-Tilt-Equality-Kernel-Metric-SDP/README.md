# A finite semialgebraic decision for every fixed-deficit family of positive bases

This companion changes the infinite near-maximal-size family of the positive-basis cosine-measure conjecture into a finite mathematical optimization whose dimension depends only on the deficit t = n − k.

## Main results

- For n = k+t, k ≥ t, let g_t(k) be the optimal squared inverse cosine measure minus k. It is nonincreasing with an exact limit gamma_t. The conjectured value is 3t.
- The lossless canonical central formula bounds the central polar radius by 3t for every configuration no worse than the balanced competitor. At most L_t = t+3t(9t²−1) crossing groups can be retained after deleting all inactive small pair constraints.
- The inactive groups are replaced by a linear tilt and a discarded nonnegative quadratic. Repeated small crossings realize that tilt in the large-k limit. The finite problem has minimum gamma_t exactly, with explicit essential-shared witness conditions.
- Exact real quantifier elimination can decide the bound for the entire infinite family at any fixed t, not just one dimension. The finite minimum is attained and has an explicit O_t(1/k) convergence rate. If it is strictly below 3t, actual counterexamples exist in every sufficiently large dimension, with an effective threshold.
- Conditional on gamma_t = 3t, every equality optimizer splits into orthogonal antipodal pairs and a bounded core of dimension at most L_t+2t.
- Independently, for any fixed central coordinate arrangement, exact optimization over all admissible invertible linear metrics is a finite convex SDP with an attained optimum.

No decision was executed for t ≥ 4. There is no claim of practical complexity, arbitrary spherical covering, or full unrestricted balanced-simplex resolution.

## Reproduce

Compile `paper.tex` twice using `pdflatex`. Entire proof is analytical. No numerical certificate or formalization is required. The semialgebraic decision is an existence theorem for a terminating algorithm; no QE output is claimed. See `VERIFICATION.md`.

## Prior

[Original conjecture and t=1 theorem, Jarry-Bolduc arXiv:2612.30920v1](https://arxiv.org/abs/2612.30920). [Hare–Jarry-Bolduc–Planiden, arXiv:2112.08212](https://arxiv.org/abs/2112.08212) constrained orthogonal structured optimum. [Finite input cosine measure computation, Hare–Jarry-Bolduc arXiv:2004.03507](https://arxiv.org/abs/2004.03507). [Liu Hexagon 2612.04835v1](https://hexagonmath.org/pdf/2612.04835v1), continuous/divisible/stability covering results. The classical Tarski–Seidenberg decision method and the Schur complement SDP representation are credited. The preceding lossless canonical Gale theorem and exact matrix-free admissibility are the main structural dependencies.

Exact canonical dependency: [immutable canonical Gale and core proof](https://github.com/blakestone-x/math/tree/a2190aeb428a9f84b7e7a9e2ec9236b3d3b3e3e6/Geometry/Kelvin-Jarry-Bolduc-Acute-Two-Shared-Paired-Positive-Basis-Sharp-20261231/All-Size-Lossless-Canonical-Gale-Core-Criterion).