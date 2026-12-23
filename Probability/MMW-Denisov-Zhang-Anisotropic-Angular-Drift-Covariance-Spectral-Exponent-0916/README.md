# Anisotropic angular covariance and critical-drift wedge exit exponents

**Status:** Independently internally audited mathematical theorem; not external peer review or Lean formalization. Priority remains provisional.

This generalizes the planar isotropic angular-drift theorem to continuous angular raw second-moment covariance matrices Q = [[A,C],[C,D]] that are uniformly positive definite. Under bounded integer jumps, source weak isotropy and continuous inverse-radius angular drift, the derivative-free weighted variational gauge gives a strictly convex principal spectral eigenvalue with a unique positive root p*. The root determines the logarithmic exit-radius and survival tails and the strict moment threshold p*/2 at all fixed wedge angles, including the source's thickened negative half-line for α=π.

The proof uses a weighted gauge with fixed normalization and positive Schur complement A−C²/D, not derivatives of the covariance; continued stochastic barriers and compact restart arguments are explicit. The strict inequality leaves the critical endpoint moment unresolved; no exact tail equivalent, general multidimensional result or conditioned-FCLT claim.

[Paper PDF](paper.pdf) · [LaTeX](paper.tex) · [Independent audit 1](AUDIT-1.md) · [Independent audit 2](AUDIT-2.md) · [Prior-art comparison](PRIOR-ART.md) · [Checksums](SHA256SUMS)

Companions: [wide-wedge polynomial tail](https://github.com/blakestone-x/math/tree/30c4a4b3bb2797639a08c9d3d3f6e5fb4f3feaeb/Probability/MacPhee-Menshikov-Wade-Wide-Wedge-Polynomial-Exit-Tail-0901) and [isotropic angular spectral exponent](https://github.com/blakestone-x/math/tree/807ec84b01f397d88426be4bbdad277ce3595971/Probability/MMW-Denisov-Zhang-Angular-Critical-Drift-Spectral-Exponent-0909).

Rebuild with pdflatex -interaction=nonstopmode -halt-on-error paper.tex twice; verify SHA-256 manifest using sha256sum -c SHA256SUMS.
