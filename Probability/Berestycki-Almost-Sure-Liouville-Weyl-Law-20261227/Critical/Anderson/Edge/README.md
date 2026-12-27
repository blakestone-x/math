# Extreme eigenvalues, Brownian self-intersections and moment explosion

**27 December 2026 · Research proposals for independent evaluation**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Comparison with prior work](reviews/prior.md) · [Internal reviews](reviews) · [Exact checks](verify.py) · [Handoff](HANDOFF.md) · [Related spectral results](../README.md)

## The question

Imagine a quantum particle in a large box with a highly irregular random potential. Its lowest energy states should each be trapped in a small region where the potential is especially favorable. How rare are these regions, how deep must they be to compete for the lowest few places, and what do the particle and potential look like there?

[Hsu and Labbé, Conjectures 1.1 and 1.2](https://arxiv.org/pdf/2108.12230v2#page=3) propose answers. Their theorem gives the leading energy. Our proposed answer **changes the centering in Conjecture 1.1** in both higher dimensions and **gives the two profiles in Conjecture 1.2**. At the printed centering the lowest point escapes to positive infinity in two dimensions and negative infinity in three. With the correction, a Poisson law describes all the extremes. Each has a uniform location and a copy of the same limiting shape. Two different measurements of the deviations from that shape have a joint Gaussian limit.

The same rare regions control a different question. Imagine a planar Brownian path given a large reward for repeatedly visiting the same places. A subtraction is needed since very short pieces of the path overlap at arbitrarily small scales. We propose the exact probability of unusually high self-contact, the random region in which the path spends its time, and its motion on short time intervals under this conditioning.

## Main formulas

Use the mass-one **integrals** from [Hsu and Labbé, Appendix A](https://arxiv.org/abs/2108.12230v2) and the sign $-\Delta-\xi$. Set $Q>0$ equal to the radial decaying solution of $-\Delta Q+Q=Q^3$, $\alpha=2-d/2$, $\rho=\int Q^4/2$, $M=\int Q^2=\alpha\rho$. The positive constant $\mathfrak C$ is given by a projected regularized determinant in the paper.

* [Theorem 1](intro.tex) takes the large solution of $\mathfrak C L^d a^{d/2}\varepsilon^{1-d}\exp(-\rho a^\alpha)=1$ with $\varepsilon=a^{-\alpha/2}$. Subtract $-a+(\log a)/(4\pi)$ in two dimensions or $-a+\sqrt a/(4\pi)$ in three. Divide by $a^{1-\alpha}/M$. The limit has intensity $e^s\,ds\,dy$ with locations in the unit cube. On the spatial scale $1/\sqrt a$, rescaled absolute eigenfunctions and noise converge to $Q/\sqrt M$ and $Q^2$. The sign of the latter reverses for the source's choice of potential. [Theorem 10](fluctuations.tex) treats the first fluctuations at a center determined by a smooth correlation.
* [Theorem 11](tails.tex) gives integrated density of states at $-x$ equivalent to $C_d^* x^{\theta_d}e^{-\rho x^\alpha}$. In two dimensions $(C_2^*,\theta_2)=(\mathfrak C,3/2-M/(4\pi))$. In three dimensions $(C_3^*,\theta_3)=(\mathfrak C e^{-M/(4\pi)},2)$. The same expression times volume holds for the probability of a low level and all fixed positive integer moments of the count on boxes with side bounded below and at most polynomial in $x$.
* [Theorem 12](silt.tex) sharpens logarithmic estimates by [Bass and Chen](https://arxiv.org/abs/math/0503592) and [Matsuda](https://arxiv.org/abs/2011.09180v3). For the centered triangular self-intersection local time $I$ on the unit time interval, $\Pr(I>2x)\sim D_w x^{\theta_2-w}e^{-\rho x}$, with explicit $D_w$, for motion ($w=1$) and bridge ($w=0$). The exponential moment at $\rho/2$ is infinite. [Theorem 13](windows.tex) identifies the conditional path on time scale $1/(2\rho x)$ by the diffusion with drift $\nabla\log Q$. [Corollary 14](silt-gibbs.tex) includes high moments and nearly critical Gibbs sampling.
* [Theorem 15](pam.tex) gives sharp fixed-time upper tails and conditional shapes for the parabolic Anderson model with flat or diagonal point-source data. [Theorem 16](offdiagonal.tex) answers the moment questions in [Matsuda, Remark 4.10](https://arxiv.org/pdf/2011.09180v3#page=25) and treats mixed moments. In the plane with generator $\Delta$, the critical time for the first moment is $\rho$. With a point source it has infinite expectation there at the source and finite expectation elsewhere. The divergence as displacement tends to zero has order $|z|^{-2(1+\theta_2)}$ with explicit constant. Matsuda's generator is $\Delta/2$ and the corresponding critical time is $\rho/2$.

## What changed mathematically

A large-deviation exponent misses the contribution of every possible location of a rare well. In [Sections 4–6](centering.tex) the gradient of the correlation with the minimizing potential provides a coordinate system that counts a well once. Removing translations and the cost direction gives a [strictly integrable second variation](saddle.tex). The [operator construction](gauge.tex) is needed to take that variation before removing the noise smoothing and still control the error on growing boxes.

The normal direction and the translation modes have direct physics precedents in [Yaida](https://arxiv.org/abs/1205.0005). The [determinant comparison](detcompare.tex) identifies the constant in [Rozas Garcia and Hofmann](https://arxiv.org/abs/2311.14785v2) in their scaled subtraction scheme. Converting the energy back to a fixed Hamiltonian is essential. In three dimensions a finite part in the defining integrals contributes at the fluctuation scale. The relevant discrepancies with the quoted small-scale expansion are detailed in Section 3. The leading result of Hsu and Labbé is unaffected.

For Brownian paths, a leading singularity of the Laplace transform alone would give too little local information for an exact tail. The proof compares finite boxes at complex times, transfers Fourier tests with bounded frequencies and inverts at unit resolution. At short time gaps the full semigroup of the limiting well survives. This explains the diffusion and the distinct endpoint laws.

## Status

These are proof proposals. The internal reviews are by collaborating research agents, with overlapping inputs identified in the reports. No independent specialist acceptance or worldwide priority is claimed. The stochastic and analytic arguments are not Lean formalizations. The [exact calculations](checks.txt) cover normalization checks and finite matrix identities only. See the [handoff](HANDOFF.md) for the audit trail and outstanding checks.
