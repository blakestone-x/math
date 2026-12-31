# Exact negative-tail condition for the fixed-signal Airy noise limit

For every fixed real signal (Z) of finite nonzero variance, the nonnegative-noise weak-signal Fisher Gamma-limit holds **if and only if**

`x² log x · Pr(Z ≤ −x) → 0.`

This precisely extends the earlier bounded-below and negative logarithmic-second-moment conditions. The same criterion characterizes the universal mean-constrained Airy constant, and failure yields the quantitative lower bound on the limsup

`limsup m² V_Z(m) ≥ 8 Var(Z)|a₁|³/27 + L/16`,

where `L=limsup x² log x Pr(Z≤−x)`. A sparse explicit finite-variance negative-tail distribution has infinite limsup. No all-scale divergence or general finite-budget optimizer claim is made.

The proof uses a reference-density boundary estimate for sufficiency and additive rare-event detection plus a conditional Fisher lower bound for necessity. A logarithmic-tail example shows strict extension beyond finite negative logarithmic second moment. See `paper.tex` and `VERIFICATION.md`. Classical weak-input Fisher expansions and the earlier Airy and signed-reference results are credited.
[Immutable parent broad and signed theorem](https://github.com/blakestone-x/math/tree/ba2f53e43a4524959f37cba55e75ffe823723d7c/Information-Theory/Kelvin-Fixed-Exponential-Signal-Optimal-Nonnegative-Noise-Exact-Profile-Airy-20261231/General-Fixed-Signal-Airy-Gamma-Limit).

