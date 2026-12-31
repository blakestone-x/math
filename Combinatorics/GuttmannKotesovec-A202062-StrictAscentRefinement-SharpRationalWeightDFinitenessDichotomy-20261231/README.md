# 201-avoiding ascent sequences: the rational-weight D-finiteness dichotomy

For the bivariate generating function G(z,q), counting 201-avoiding ascent sequences by length z and strict ascents q:

- **Fixed nonnegative rational ascent weight:** the length series G(z,q₀) is D-finite exactly for q₀ = 0 or q₀ = 1. Both exceptions are algebraic. Every other positive rational ascent weight makes the length sequence non-D-finite.
- **Fixed positive rational length weight 0 < z₀ < 1:** the ascent series G(z₀,q), interpreted using its rational-function coefficients, is non-D-finite.
- **Full bivariate function:** non-D-finite.

The proof converts weighted primitive ascent blocks into an independent-increment quarter-plane walk with simple mode-dependent boundary restrictions. Cone-walk limits yield an explicit growth constant and power exponent. Cyclotomic arithmetic and rational-exponent results for G-functions identify the sole positive rational exception.

The ordinary scalar OEIS A202062 enumerator q=1 was already proved algebraic in the [earlier counting-recurrence packet](https://github.com/blakestone-x/math/tree/6054e2ed4039ce4bc1376d655ef3b24a0730081c/201-avoiding-ascent-sequences). The present paper addresses the previously unsettled refinement, not a second claim of that scalar result.

[Manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact cyclotomic checker](verify_cyclotomic.py) · [Literal word/block checker](verify_blocks.py)

[Lean primitive-block and mode-shift formalization](Lean/README.md): exact literal word/block decomposition, binomial weight multiplicities and both directions of the independent shifted-step inventory; 65 matching theorem reports. The analytic non-D-finiteness conclusion is proved in the manuscript.
