# The complete two-level sampling transition in the Lévy–Lorentz gas

**Status:** Complete finite-mean regularly varying two-level limit theorem, independently internally audited twice on the exact final manuscript; not Lean verified or human peer reviewed. Priority provisional.

At time t, sample N independent environments and M independent trajectories per environment. The rare-gap rate is r(t)=sqrt(t) P(Δ>t). The superdiffusive empirical-moment transition occurs at N r(t), independently of M. A finite nonzero limiting threshold gives a marked Poisson integral with finite-M Brownian-hitting/triangular-flight marks; M→∞ recovers the deterministic conditional-mean mark. The additional finite-M variance is explicit. Ordinary and borderline regimes also have complete limits, including finite-total Gaussian-power sample noise. No dependent-environment, infinite-mean, or almost-sure time-series claim.

- [Manuscript PDF](paper.pdf) · [LaTeX](paper.tex)
- [Independent mathematical audit](COMPLEMENTARY-AUDIT.md) · [Independent applied audit](APPLIED-AUDIT.md)
- [Prior-art and scope record](PRIOR-ART.md)
- [Companion exact conditional-expectation theorem](../Zamparo-Levy-Lorentz-Environment-Pool-Quenched-Annealed-Transition-1211/README.md)

Reproduction: compile paper.tex twice with pdflatex and verify the SHA256SUMS manifest. The proof is analytical. The source author announced preliminary results in 2024; no priority over unpublished work is asserted.
