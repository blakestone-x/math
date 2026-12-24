# A Beta-mixture limit and monotone reinforcement phase transition for an urn-driven walk

**Status:** exact manuscript passed two independent internal mathematical and source audits. Priority remains provisional; no external peer review or Lean claim.

For the Nguyen–Volkov urn-driven interval walk, under strictly positive Lipschitz reinforcement the urn proportion converges almost surely to a zero of an explicit averaged drift and the walk converges weakly to the corresponding Beta mixture. Strictly increasing reinforcement gives the arcsine weak limit, while strictly decreasing reinforcement gives a Bernoulli weak limit and persistent endpoint oscillations. The analytic example h(x)=2−x corrects the original literal almost-sure-Bernoulli versus nontrivial-full-support alternative under these assumptions. The original leaves “regularity conditions” unspecified: no claim of refuting every possible interpretation. The earlier h(x)=x result and frozen Beta law, stochastic approximation results of Renlund, and other antecedents are credited.

[PDF](paper.pdf) | [audited LaTeX](paper.tex) | [prior art and scope](PRIOR-ART.md) | [audit 1](AUDIT-1.md) | [audit 2](AUDIT-2.md) | [checksums](SHA256SUMS)

Build with `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice in an initialized TeX environment.
