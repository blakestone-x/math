# Integral arc-model robust-flow complexity

Under the source's precise local-conservation arc model, the integral problem is strongly NP-complete for every fixed Γ≥1 on unit-capacity directed acyclic multigraphs. With Γ as part of the input, deciding whether the optimum is positive is NP-complete on that same class, ruling out finite-factor multiplicative approximation unless P=NP. A simple graph has zero robust optimum for Γ≥1 even in the fractional arc model: parallel source arcs are essential to the construction. The source's T=1 embedding transfers integral hardness to the dynamic arc model. This closes the integral AM question, not a claim about simple graph hardness or path/general-subpath complexity.

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

**Status:** two independent hard mathematical audits and provisional exact prior gate.

**Lean coverage:** [Actual finite multigraph reduction](Lean/README.md), 28 declarations. Fixed-budget replication, complexity inference and dynamic/simple contrasts remain prose.
