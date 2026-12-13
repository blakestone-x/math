# Sharp endpoint radius count · 12 December 2026

[Supplement](../stochastic-wall-transport/sharp/endpoint-count/Endpoint-Count-Supplement.pdf) · [Source](../stochastic-wall-transport/sharp/endpoint-count/Endpoint-Count-Supplement.tex) · [Reproduction and reviews](../stochastic-wall-transport/sharp/endpoint-count/README.md)

**Status.** Internally reconstructed theorem conditional on the explicitly
listed D1--D7 results in the existing wall-transport manuscripts.  Two fresh
adversarial reviews passed after repairing two concrete proof-presentation
gaps.  External review and formal verification remain pending.

Write (b=B^2/2), (L=\log b), and let (R_N(b)) be the least physical
resistance among designs using at most (N) distinct positive horizontal
radii.  The endpoint criterion is

\[
\boxed{
bR_N(b)=bR_\infty(b)+o(L)
\iff
\frac{2\pi^2N}{L}-\log L-5\log\log L\to+\infty.}
\]

This resolves the case (s=O(1)) left open in the integrated manuscript.
Necessity uses a localized IMS decomposition on ramps of width
(L^{2/5}), the half-line spectral gap, an (o(L^{-1/2})) normalized
convolution error, and the full-rectangle projector-rank test.  Sufficiency
uses a rounded logarithmic grid with step

\[
h=\frac{2\pi^2}{\log L+5\log\log L+c_L},
\qquad c_L\to\infty,
\]

explicit endpoint and molecular-floor estimates, and exact second-order
budget restoration.  Reusing each radius at both walls prevents a spurious
factor two in the count.

The first audit caught two weak statements in the working proof.  The final
supplement now displays the Jensen competitor that replaces only the middle
list, and it confines (q\gtrsim r) to the genuine grid core while treating
the complete inner ramp by molecular diffusion and the outer ramp with a
vanishing frequency-one floor.  Both independent reviewers rechecked those
repairs and the inherited convolution/rank chain.

The theorem does not determine the finite-(B) active shells or minimum real
driver count.  Those remain separate targets.
