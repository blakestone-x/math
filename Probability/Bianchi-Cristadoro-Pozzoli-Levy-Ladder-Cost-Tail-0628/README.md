# Sharp first-passage tail exponents in Lévy random media

**Independent internal proof audit passed, 23 December 2026.** This is a mathematical proof, not an experiment on a physical device, a formal Lean check, or external peer review.

## What is established

Bianchi, Cristadoro and Pozzoli's 2025 paper [Ladder costs for random walks in Lévy random media](https://doi.org/10.1016/j.spa.2025.104666), [arXiv:2206.02271v2](https://arxiv.org/abs/2206.02271v2), gives different lower and upper tail exponents for the first-ladder length and the continuous first-passage time when gaps have infinite mean. We determine their sharp polynomial order for a symmetric integer-valued control walk in the normal domain of attraction of a symmetric beta-stable law and independent positive gaps with tail asymptotic c x^(-gamma), 0<gamma<1.

| Control index beta | Tail exponent rho | Scope |
| --- | --- | --- |
| 1<beta<2 | beta gamma / (2(1-gamma+beta gamma)) | Matching polynomial upper and lower orders throughout the source's strict exponent gap |
| beta=2 | gamma/(1+gamma) | Finite nonzero control-step variance, including ordinary simple symmetric Lévy–Lorentz gas |
| 0<beta<1 | beta gamma/2 | Matching order, extending beyond both source corollaries |
| beta=1 | gamma/2 | Matching logarithmic tail exponent, upper log multiplier at most (log x)^(gamma/2); exact multiplier unresolved |

For beta not equal to 1, both probabilities are bounded above and below by positive constant multiples of x^(-rho), not proved asymptotically equal to a constant times this function. For every beta the positive moment orders that are finite are exactly r<rho. A corollary sharpens the heavy averaged-scenery regime of the source's general directional bond-cost theorem, with its exact assumptions stated in the paper.

The mechanism is to combine ordinary control survival probability n^(-1/2) with the size of the fractional energy of repeated bond crossings, using independent future blocks. Repeated visits to the same random gap are not treated as fresh independent samples.

## What is prior, and what remains open

The original paper's first-ladder height asymptotic and positive-side random-sum calculation are explicitly credited. Its beta=1 ladder-length logarithmic exponent was already known; this proof improves the upper logarithmic multiplier and establishes the physical first-passage logarithmic exponent. Its older v1 Remark 3.14 anticipated the nonmatching upper bounds were sharp; the resulting strict-beta theorem rules out that heuristic, but the remark is not a current formal conjecture in v2. No precise tail prefactor, regular-variation assertion, quenched conclusion, arbitrary slowly varying normalization, or signed-cancellation result is claimed.

## Files

- [paper.pdf](paper.pdf): complete mathematical manuscript and references.
- [paper.tex](paper.tex): exact source, including proof.
- [AUDIT.md](AUDIT.md): independent internal mathematical audit.
- [PRIOR-ART.md](PRIOR-ART.md): targeted primary literature and public research archive checks.
- [SHA256SUMS](SHA256SUMS): integrity manifest.

