# Exact Bayesian Nagaoka–Hayashi attainability for scalar–vector moments

[Manuscript (PDF)](paper.pdf) · [Source proof](paper.md) · [Diagnostic replay](Diagnostics/replay.py) · [Replay output](Diagnostics/replay.log)

## Results

For scalar-plus-vector prior moment operators with arbitrary complex multiplicities and isotropic quadratic loss in n≥2 parameters, the Bayesian Nagaoka–Hayashi semidefinite lower bound is attained exactly. Its value is an explicit Sylvester-equation formula, and an optimal finite projective measurement is reconstructed by a singular value decomposition and ordinary regular simplices.

As a consequence, one use of a depolarized SU(2) rotation channel with any radial prior is solved exactly, including optimization over general ancilla-assisted probes. A Bell probe and four-outcome projective measurement attain the bound. For the paper's noiseless π/4 ball prior, the attained risk is approximately 0.0906478383 and the SLD bound 0.0818054661, matching the source's numerical ratio.

The source is Bia–Gagatsos, [arXiv:2607.15398v2](https://arxiv.org/abs/2607.15398), which reports numerical near-attainment for k=1–4 but does not establish exact attainment. Related exact ordered optimization, large-k comparisons, and general NH counterexamples are credited in the manuscript. This result is not a claim of general multiparameter NH attainability or finite k>1 exact SU(2) attainability.

The supplementary replay checks 80 actual finite-prior complex matrix models with n=2–5 and noncommuting multiplicity data, including feasibility, projectivity, posterior means, and exact objective agreement up to floating-point rounding. The proofs do not depend on numerical evidence.
