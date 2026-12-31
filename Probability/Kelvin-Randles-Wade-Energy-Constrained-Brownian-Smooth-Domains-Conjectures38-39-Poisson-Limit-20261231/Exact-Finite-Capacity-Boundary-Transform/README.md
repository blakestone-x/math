# Exact finite-capacity boundary transform for energy-constrained Brownian motion

This companion gives the lifetime law at every finite positive capacity in any smooth bounded connected domain with normal reflection, complementing the two universality limits in the [core paper](https://github.com/blakestone-x/math/commit/71b764c6dfb84f9c90b074d2a7866e6bbb272049). Randles and Wade, [arXiv:2611.27594v1](https://arxiv.org/html/2611.27594v1), §3.3, did not state a specific general-domain critical-ratio conjecture.

Let f(z)=E_z exp(−q λρ), H_q the q-harmonic extension, and Pρ the killed heat semigroup. Define the operators using inward normal derivatives:

- Λ_q = (1/2) ∂n H_q
- Tρ,q = (1/2) e^(−qρ) ∂n Pρ H_q
- aρ = (1/2) ∂n Pρ 1.

Then **(−Λ_q + Tρ,q) f = e^(−qρ) aρ** has a unique smooth solution and exactly determines the lifetime distribution for all ρ,q>0 and every boundary start.

The proof is analytic: Green's identity gives a nonnegative smoothing form and the usual coercive Dirichlet-to-Neumann term; a stopped local-time martingale with a terminal excursion correction identifies the solution with the desired transform. This also proves the critical-ratio limit for converging rescaled starting points, with no independence assumption on boundary excursions.

Classical one-dimensional Parisian transforms (Gauthier 2002, Sirovich–Testa 2019, Dassios–Zhang 2020), Hsu's boundary process and excursion measures, and a recent Dirichlet-to-Neumann Parisian application (Hou–Yang 2026, Eq.29, different Heston model) are explicitly credited. No new claim for those mechanisms or a universal shape-independent critical law.

See paper.tex and VERIFICATION.md. This packet does not include the separate quantitative asymptotic or moment-generating spectral extensions.

