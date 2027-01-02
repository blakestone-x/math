# Exact weak-amplitude dissipation and the rapid nonlinear frontier for common-temperature multirate control

Source question: Patrón-Castro, Plata and Prados, [Minimum Dissipation under Bounded Temperature Control](https://arxiv.org/abs/2612.12041v1), §VII (multidimensional extension). The scalar nonlinear solution is prior. The [2022 multirate thermal brachistochrone](https://arxiv.org/abs/2205.01767v2) handles minimum-time bang protocols and time discontinuities; those are not claimed here.

## Main results
- Exact finite-Gram/positive-operator formula for the weak-amplitude entropy minimum at each fixed duration, with strong convergence of actual nonlinear minimizers.
- For d distinct relaxation rates, sharp rapid quadratic exponent 2d−1, explicit coefficient and limiting shifted Legendre polynomial.
- A genuinely simultaneous weak/rapid nonlinear limit, with a strictly convex limiting moment problem, minimizer convergence, and exact signed feasibility threshold away from equality. This yields the small-amplitude minimum-time constant.
- Strict weak-amplitude entropy discontinuity as distinct relaxation rates approach a common value, explained by confluent moment constraints.

These are mathematical statements for the specified bounded-control variance model. No general fixed-nonzero-amplitude rapid-limit claim, hardware or experimental claim, or sequence-independent threshold-equality statement is made.

## Artifacts and status
The manuscript contains complete proofs; the arithmetic checker independently tests the exact Vandermonde and shifted Legendre constants. Internal independent audits passed; external review and priority remain provisional. Compile the LaTeX source twice with a standard pdflatex installation.


[PDF](paper.pdf) · [LaTeX](paper.tex) · [Exact arithmetic checker](check_moments.py) · [Verification](VERIFICATION.md).
