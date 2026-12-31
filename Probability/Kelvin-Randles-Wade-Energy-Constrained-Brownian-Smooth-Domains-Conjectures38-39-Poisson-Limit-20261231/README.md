# Energy-constrained Brownian motion: two universality conjectures resolved

The two explicit general-domain conjectures of Randles and Wade, [arXiv:2611.27594v1](https://arxiv.org/html/2611.27594v1), §3.3 (November 20, 2026), are proved for every fixed smooth bounded connected Euclidean domain. The results hold uniformly over boundary starting points.

For normally reflected Brownian motion in a dilated domain ND, capacity M is depleted at unit rate and reset to full on boundary contact. Let λ be the time at which the energy is first exhausted, and ρ=M/N².

- **Conjecture 3.8:** if ρ→0, then λ/M converges in law to 1+DM(1/2), the Darling–Mandelbrot law identified by the source for the half-line. The proof also gives an explicit uniform CDF error bound on each fixed scaled time interval.
- **Conjecture 3.9:** if ρ→∞, then κ exp(−μρ) λ/N² converges in law to a unit-mean exponential, with exactly the source's κ and principal Dirichlet eigenvalue μ.
- **Stronger process conclusion:** the entire appropriately scaled ordinary-time point process of starts of excursions exceeding capacity converges to a unit-rate Poisson process, as predicted but not proved in source §3.3.

The small-capacity proof uses a smooth boundary collar and Girsanov comparison. The large-capacity proof uses the classical local-time marked excursion compensator, a Neumann Poisson equation to control the ordinary clock, and the deterministic-compensator Poisson characterization. It does not assume independent long excursions or infer a distribution from the stationary mean rate.

The source's half-line exact law, interval lifetime limits, stationary rate formula and predicted coefficient κ are prior. Hsu (1986) and classical Watanabe/Meyer/Brown–Nair random time-change results are credited explicitly. No nonsmooth, oblique, unbounded-domain, or general critical-ratio law is claimed in this manuscript.

See paper.tex and VERIFICATION.md for the analytic proof and exact scope.

