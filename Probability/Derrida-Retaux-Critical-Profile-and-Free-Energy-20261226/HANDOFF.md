# Research record, 26 December 2026

## First checkpoint

The goal was an exact asymptotic at criticality and a route to the constant in the free energy. The two critical sections are complete proposed proofs. A separate agent first examined the statement, independently identified an inverse problem, and then audited these versions line by line. The principal investigator and the transform author each obtained the local estimate via summation over meeting times. None of this is external review. A finite calculation was used to check signs, ties and indices. No numerical fit enters the proof.

### What was tried and why

* Guessing a self-similar continuum solution would reproduce the physics prediction. It would not exclude other subsequential profiles. The inverse string argument excludes all competitors at once by using the entire boundary function.
* A direct third-order Taylor expansion without uniform control might assume a fourth moment. The truncated third moment estimate in the manuscript avoids that.
* Tauberian summation alone gives averaged survival. A one-time convolution can preserve arithmetic oscillations. The time sum over a fixed shifted output turns the two-input contribution into an integral over a region with area. A dyadic bound handles the singular time zero and all higher arities.

### Next operation

For the mixture $(1-p)\delta_0+p\mathcal L(X_0^*)$, set $\Delta=aE[X_0m^{X_0}]-E[m^{X_0}]=p/p_c-1$. Study $N^2\Delta\to\sigma>0$ and $n=\lfloor Nt\rfloor$. At criticality the limit $L=\lim P_n/n^2$ equals $3/(2aJ)$, where $J=M_{3,0}+(m-2)M_{2,0}/a-g_0/a^2$ by the exact moment recurrences or [Chen et al.](https://arxiv.org/abs/1705.04787v2) (18)–(19).

The candidate for $aN^2m^kP(X_n=k)$ is $4\kappa^2\csc^2(\kappa t)\exp(-2\kappa(k/N)\cot(\kappa t))$, $\kappa^2=\sigma L$, from the continuum family in [Chen et al.](https://arxiv.org/abs/2001.00853) (24). The first obstruction is uniqueness at the singular initial time. Bound the tilted tail differences between the perturbed and critical laws using positivity of the divided generating function difference. Then show cancellation of signed errors on dyadic intervals by one macroscopic merger. The transform at $m$ fails halfway to $\pi/\kappa$. Continue with a decaying exponential spatial weight. To prove the lower bound on free energy after the pole, restart with clipped, nearly constant tilted weights on a shrinking integer interval. This plan is separate from the critical theorem.

The fixed arity is essential throughout the current proof. The stable heavy-tail regime and convergence of conditioned trees are separate targets. The search so far includes the sources in the manuscript and review and arXiv queries on the model, sustainability, depinning and recursive systems. No matching proof was identified. Check the latest literature and concurrent main again on resumption.

Blake authorizes dated public mathematical checkpoints directly on main under AGENTS.md. Preserve other work, refresh main before integrating, never force-push and verify the published files. No external submission or correspondence is authorized.
