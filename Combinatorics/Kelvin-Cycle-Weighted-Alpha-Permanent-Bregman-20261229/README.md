# A sharp Brégman inequality for cycle-weighted permanents

**Status:** complete analytic theorem and equality classifications, independently internally audited.

[Standalone manuscript (PDF)](manuscript.pdf) · [LaTeX proof](manuscript.tex) · [Verification and literature comparison](VERIFICATION.md) · [Exact supplementary checks](verify.py)

For every square zero–one matrix with positive row degrees d_i and real z≥1, define per_z(A)=Σ_σ z^{c(σ)} ∏_i a_{iσ(i)}, where c counts permutation cycles including fixed points. Then

**per_z(A) ≤ ∏_i [(z)(z+1)…(z+d_i−1)]^(1/d_i).**

At z=1 this is classical Brégman. At z>1 equality holds exactly for principal all-one blocks up to simultaneous relabeling. No column regularity is required. The theorem extends to all nonnegative matrices by the classical nested row-layer decomposition: for sorted row x_1≥…≥x_n≥x_{n+1}=0, multiply the row functionals Σ_d (x_d−x_{d+1})[(z) rising d]^(1/d). At z>1, with no zero rows, equality holds exactly for positive row scalings of principal all-one block matrices. A row-sum and cap corollary follows.

The proof combines the classical entropy method with the cycle-closing observation of Christoph et al. [arXiv:2507.19417v3](https://arxiv.org/html/2507.19417v3) and a Gibbs tilt. This sharp **unnormalized** bound does not solve the normalized expected-cycle conjecture. For z<1 the bound is false in general.

Run `python3 verify.py` (stdlib), and compile `pdflatex manuscript.tex` twice with AMS packages. Proof independent of computation.
