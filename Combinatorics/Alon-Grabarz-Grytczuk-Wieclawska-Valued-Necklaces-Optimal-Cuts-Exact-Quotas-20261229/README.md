# Valued necklaces: optimal cuts, exact color quotas, and bounded value discrepancy for all thieves

[Three-page manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Bibliography](references.bib) · [Verification](VERIFICATION.md).

For t thieves and k colors with each color's bead count divisible by t, an indivisible valued necklace with common nonnegative bead values admits an exact equal-color split using at most (t−1)(k+1) cuts. Each thief's total value differs from the overall average by at most (t−1) times the maximum bead value; pairwise discrepancy is at most 2(t−1) times that maximum. The proof uses extreme points of a support-restricted transportation polytope and its fractional graph's cycle-rank budget, then integral support-preserving rounding.

This answers the additive-error part of [Alon–Grabarz–Grytczuk–Więcławska arXiv:2612.09956](https://arxiv.org/abs/2612.09956), §6.2 Question6.1, for all t,k. Alon's continuous necklace theorem and source cut-preserving rounding observation are prior. No EF1, discrepancy optimality or Conjecture1.2 claim. Two independent internal hard audits, priority provisional.

[Lean-checked finite degree and weighted rounding bounds](lean/README.md): eight declarations with separate importer replay; rank/flow/cut reductions remain prose.
