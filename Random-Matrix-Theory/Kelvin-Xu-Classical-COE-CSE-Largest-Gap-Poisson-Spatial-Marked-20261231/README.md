# Poisson statistics of the largest gaps in COE and CSE

We establish the β=1 and β=4 cases of Taiyang Xu's arXiv:2612.48946v1 Conjecture 6.1, along all matrix sizes. At the source's centering and scaling, the number of gaps larger than a fixed rescaled threshold x converges to Poisson(e^{-x}), giving the corresponding Gumbel and higher order-statistic limits. These are the two remaining classical circular ensembles; β=2 is the earlier Feng–Wei theorem. We do not claim arbitrary β.

The proof obtains exact squared-hole determinants built from finite circular Fourier projections and a small endpoint matrix, including an explicit odd-COE correction. Quantitative periodic spectral inequalities give uniform inverse bounds and separated-arc factorization. In CSE, nondecaying sign terms do not vanish individually; reflection decomposes endpoint directions into even and odd lines, making the approximating determinant block triangular. This yields the integrated joint-hole estimates needed for factorial moments.

Inputs and prior: Xu's single-hole expansion and constants are assumed, not re-proved. Classical de Bruijn integration and Tracy–Widom identities, the periodic Egidi–Veselić Logvinenko–Sereda theorem, Feng–Wei's unitary extreme-gap theorem, and Patrick Lopatto's close October 2026 GOE proof (Hexagon:2610.00491v1, AI-assisted provenance as stated on its primary page) are credited. The Forrester–Rains/Gunson alternating-superposition identity gives an optional independent near-region bound in COE. See paper.tex and VERIFICATION.md.

The strongest theorem also establishes vague convergence of the spatially marked extreme-gap process on the circle × real mark line to a Poisson point process with intensity (dθ/2π)e^{-x} dx. This follows from weighted distinct-gap integrals and the same relative joint-hole estimates.

[Proof PDF](paper.pdf) · [Verification](VERIFICATION.md)
