# Minimal finite transient measurements and sharp Prony rheometer stability

Primary source: Yu Jiang, Takayuki Kurokawa, Ching-Lung Lin and Gen Nakamura, arXiv:2611.22917v2 (Nov 18, 2026), *Exact Inversion of Relaxation from Rheometer Measurement Data*. The source's Section 5 identifies noisy stability and inertia calibration as future work. Its two-inertia characteristic-root method and ordinary continuous transfer-function inversion are prior.

For at most N Prony exponentials with compact positive rate bounds and bounded nonnegative moduli, exactly 2N+1 fixed small uniformly spaced scalar displacement readings from one known harmonic transient and calibrated inertia are sufficient and dimension-minimal for global uniform Lipschitz recovery of the entire relaxation curve. Coincident rates and zero gains are allowed. If inertia is also unknown in a positive compact interval, exactly 2N+2 readings suffice jointly. The spectrum is recovered in bounded-Lipschitz (or normalized W1 under a mass lower bound) with the sharp noise exponent 1/(2N−1).

The exact joint small-grid/measurement-noise minimax rate for curve and equilibrium is min(1,ε/h^b), for spectral metric its power 1/(2N−1), and for unknown inertia min(1,ε/h^(m+1)); b=2N+1+m+2, m=1 or 2 according to the known torque's initial phase. These apply to the specified uniform early-time grid, not all arbitrary designs.

See manuscript.pdf and manuscript.tex. All four proof stages underwent independent cold reviews. Generic sparse moment exponent/cancellation (Wu–Yang) and standard transfer/ODE methods are prior. No experimental/hardware validation, individual unstable pole recovery, unknown torque scale, product development or efficiently solved nonconvex optimization claim.
