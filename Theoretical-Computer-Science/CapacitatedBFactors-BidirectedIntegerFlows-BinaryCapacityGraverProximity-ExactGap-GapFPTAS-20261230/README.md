# Exact above-optimum algorithms for binary-capacitated factors and bidirected flows

**Results.** Fixed many hard additive labels of bounded coefficient magnitude can be imposed on general capacitated b-factors and signed two-incidence integer flow systems with binary capacities, demands, and primary signed costs. Building on Lassota–Ligthart (ICALP 2025), who proved capacity-independent bounded-label feasibility and left binary objective optimization open, we obtain randomized exact bounded above-optimum gap tests and a fully polynomial approximation scheme for constrained excess cost over the unconstrained optimum, with exact zero handling.

The established augmented Graver/proximity and matching reduction give a polynomial-size residual problem (reproved in the specialized setting for completeness). A second proximity argument discards zero-cost moves from a constrained integer optimizer to handle exact cost gaps. The established signed-incidence reduction covers directed and bidirected flows, including single incidences and loops.

[PDF](manuscript.pdf) · [TeX](manuscript.tex) · [Diagnostics](verify.py) · [Log](verification.log) · [Verification](VERIFICATION.md) · [Lean Graver compression and gap core](Lean/GraverCompression)

No binary-primary exact optimization claim, arbitrary binary-label-coefficient claim, or general unbounded-dimensional Pareto theorem.
