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

## Second checkpoint, 26 December 2026

The first plan above led to complete proposed arguments for the finite tilted third moment. Reproduce via the [index](README.md). The title and initial critical-only manuscript at [c11d98f5](https://github.com/blakestone-x/math/commit/c11d98f5c6b60487b26b17c7f371c291cedf7a48) have been superseded.

1. The positive tail difference under stochastic ordering has a conserved weighted moment after division by the perturbed product. Its convolution loses the zero term. Short blocks give the needed bounds up to a small scaled time. Plain growth estimates fail to prove uniqueness there. Both signs of a difference would need macroscopic first moment in the same bounded region after scaling. A single convolution produces overlap on each dyadic interval, contradicting persistent difference.
2. For positive perturbations the transform at $m$ diverges halfway to the pole of the local profile. Stopping there would give the wrong time constant by a factor of two. A decaying exponential spatial weight permits continuation. A clipped flat array then amplifies on halving intervals, reaching a fixed supercritical seed in a negligible extra time. The opposite side requires controlling the generating function at $m e^{u/N}$, and needs the stronger initial moment to get a strictly positive exponential rate.
3. Tracking paths requires a separate zero-site recursion. Adding marks at initial sites gives the same continuum perturbation through a different microscopic recursion. This yields the full count law and the empirical proportions of initial values. See the correction in the index and the tree review. Two internal auditors independently checked these arguments. The audits explain the independent reconstructions and remaining scope.
4. The proposed results would give exact equivalents for several questions left open in the cited papers. Their significance rests on identifying the local asymptotic and its simultaneous consequences. The string theorem, continuum ansatz and continuous branching descriptions are prior work. The proposed proofs have no external verification. Seek a fresh check of the inverse problem at time zero, uniqueness and stopped continuation before relying on the conclusions. No submission or correspondence is authorized.

### Next research step

Remove the third moment hypothesis. For $f_0(k)\sim c k^{-2-r}$ after tilting, $0<r\le2$, divide a two-frequency difference of compensated transforms by $P_j$ to remove an unknown quadratic coefficient. Regularize the inverse problem at a positive frequency to include the borderline $r=1$. The lattice estimate when $r\le1$ needs finer control of the initial mass. Follow a largest input with independent tilted siblings, treating ties symmetrically. Test whether a condition on local concentrations of the initial law is necessary even at fixed regularly varying truncated third moment. For the perturbed problem replace $N^2$ by the product scale and determine whether the limiting time of escape is finite.
