# Heterogeneous Dirichlet random hulls: KL depth, Gaussian profile and optimal sampling shape

**Status:** two independent cold mathematical audits passed, with independent seeded numerical diagnostics; not externally peer-reviewed or Lean-verified. Priority provisional.

For arbitrary heterogeneous sample and target Dirichlet shape arrays in a fixed compact subset of the positive reals, the halfspace depth is characterized to polynomial factors by the total sample concentration times a KL divergence. The actual captured target measure of the random convex hull has an explicit quantitative Gaussian profile, uniform in the sample count, in L1 and almost surely. This includes shapes below one, without log-concavity. At fixed total sample concentration the unique choice minimizing the threshold center has shape proportional to exp(digamma of each target shape).

- [Paper PDF](proof.pdf) · [LaTeX](proof.tex) · [Exact audited original](audited.tex)
- [Cold audit 1](audit-recovery4.md) · [Cold audit 2](audit-predual.md)
- [Prior simplex-uniform companion](../Frieze-Pegden-Tkocz-Simplex-Random-Hull-Sharp-Gaussian-Threshold-20261225/README.md)

The proof credits Yamazato unimodality, includes independent alternative Fourier anti-concentration, and uses established HLO depth-to-hull capture. The sampling optimum minimizes the threshold center under the stated shape criterion, not necessarily the whole finite-N distribution. No claim of solving an additional named conjecture beyond the uniform-companion result.
