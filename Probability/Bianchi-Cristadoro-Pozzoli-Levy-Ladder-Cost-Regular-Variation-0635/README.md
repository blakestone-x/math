# Regular variation of stopped ladder costs in Lévy random media

**Independent internal mathematical proof audit passed, 23 December 2026.** This companion strengthens the [sharp-order paper 0628](https://github.com/blakestone-x/math/tree/e4b83ad3f411e5ba4b500ecf94a3eb0e8d3d9c4f/Probability/Bianchi-Cristadoro-Pozzoli-Levy-Ladder-Cost-Tail-0628) from matching constant-multiple bounds to actual asymptotic equivalents.

For Bianchi–Cristadoro–Pozzoli's [2025 model](https://doi.org/10.1016/j.spa.2025.104666), assume a symmetric nondegenerate integer-valued control walk in the normal domain of attraction of a beta-stable law, and independent positive gaps with tail asymptotic c times x^(-gamma), 0<gamma<1. Beta=2 is finite positive step variance. In every strict regime beta in (0,1) or (1,2], we prove

- P(first-ladder length > x) ~ K_L x^(-rho);
- P(continuous physical first-passage time > x) ~ K_Q x^(-rho);

where both constants are finite and strictly positive. The exponent is rho=beta gamma/2 for beta<1, and rho=beta gamma/[2(1-gamma+beta gamma)] for beta>1. The constants agree for beta>1; for beta<1 the continuous-time constant is at most the length constant, and equality is not asserted.

Equation (12) gives a stable entrance-limit characterization of the constants through the terminal value of a stable meander and its independent future path. This is a genuine tail equivalent, not merely a bound; it is not an elementary closed numerical prefactor. No precise beta=1 logarithmic multiplier, general slowly varying norming, or quenched theorem is claimed in this paper.

The proof splits off the initial survival segment, proves its clock cost negligible at the rare-event scale, and then uses joint crossing-energy and stable-control-path convergence for the remaining independent walk. It retains the fact that repeated visits share the same scenery. For beta>1 the joint limit uses Fourier occupation smoothing and a bond-count martingale approximation; for beta<1 finite-variation jump intervals give the energy limit. The classical meander and unconditioned clock-limit mechanisms are credited (including Bianchi–Lenci–Pène for finite-variance control with stronger moment assumptions); the stopped rare-entrance tail equivalent is the new contribution.

## Files
- [paper.pdf](paper.pdf) — complete proof.
- [paper.tex](paper.tex) — exact TeX source.
- [AUDIT.md](AUDIT.md) — independent internal mathematical audit.
- [PRIOR-ART.md](PRIOR-ART.md) — precise source comparison and targeted prior checks.
- [SHA256SUMS](SHA256SUMS) — integrity manifest.

The proof uses the elementary sharp-order estimates already proved in the pinned [companion paper PDF](https://github.com/blakestone-x/math/blob/e4b83ad3f411e5ba4b500ecf94a3eb0e8d3d9c4f/Probability/Bianchi-Cristadoro-Pozzoli-Levy-Ladder-Cost-Tail-0628/paper.pdf). This is not external peer review or formal verification.

