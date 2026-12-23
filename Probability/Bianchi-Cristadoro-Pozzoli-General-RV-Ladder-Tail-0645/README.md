# Stopped Lévy-medium ladder tails under general regularly varying normalizations

**Independent internal proof audit passed, 23 December 2026.** This is a complete general slowly varying extension in the strict control-index regimes, including the infinite-variance normal domain of attraction at beta=2.

For Bianchi–Cristadoro–Pozzoli's [2025 model](https://doi.org/10.1016/j.spa.2025.104666), suppose a symmetric integer-valued control walk converges under norming a_n to a nondegenerate beta-stable law, beta in (0,1) or (1,2], and independent positive gap tails are regularly varying with index -gamma, 0<gamma<1. The normings and gap tails may contain arbitrary slowly varying factors. Define the gap scale c_t by t(1−G(1/c_t))=1, with G the gap Laplace transform. Then let

- b_n = c_(a_n) for beta<1;
- b_n = (n/a_n)c_(a_n) for beta>1.

With b-inverse denoting the asymptotic inverse of any increasing equivalent interpolation of this norming, the stopped ladder-length and continuous first-passage tails are each asymptotic to a positive finite constant times 1/sqrt(b-inverse(x)). The constants coincide for beta>1. The regular variation index is −beta gamma/2 for beta<1, and −beta gamma/[2(1−gamma+beta gamma)] for beta>1. Equation (10) gives a stable entrance-limit characterization of the constants, not a simpler closed numerical value.

This theorem extends the prior pure-power result; it includes beta=2 with infinite variance, does not require normal-domain norming, and preserves the full slowly varying tail factor via the inverse scale. Ordinary stable clock scaling, meander invariance, and source ladder identities are appropriately credited. The new proof verifies all varying-normalization estimates needed for the stopped rare-entrance limit.

**Scope limits:** no arbitrary slowly varying beta=1 theorem, no quenched law, no claim of whether the moment at exactly the tail exponent is finite (the slowly varying factor can decide it). The pure-power Cauchy case has its own distinct logarithmic transition in the pinned companion.

## Related proof packets

- [Sharp-order companion 0628](https://github.com/blakestone-x/math/tree/e4b83ad3f411e5ba4b500ecf94a3eb0e8d3d9c4f/Probability/Bianchi-Cristadoro-Pozzoli-Levy-Ladder-Cost-Tail-0628).
- [Strict-control exact-equivalent proof 0635](https://github.com/blakestone-x/math/tree/7bf993a59937c00c68cc7de0d9bc9719e792c407/Probability/Bianchi-Cristadoro-Pozzoli-Levy-Ladder-Cost-Regular-Variation-0635).
- [Cauchy logarithmic transition 0640](https://github.com/blakestone-x/math/tree/95c02545327c31d45c180f50db5395b192ca4b9e/Probability/Bianchi-Cristadoro-Pozzoli-Cauchy-Ladder-Log-Transition-0640).

## Files

- [paper.pdf](paper.pdf): complete proof.
- [paper.tex](paper.tex): exact TeX source.
- [AUDIT.md](AUDIT.md): independent mathematical verification.
- [PRIOR-ART.md](PRIOR-ART.md): primary source and targeted priority gate.
- [SHA256SUMS](SHA256SUMS): integrity manifest.

This is not a formal Lean proof, an external peer-review result, or a demonstrated physical device.

