---
title: "Optimal rational energy windows at every order"
subtitle: "A mass-to-spread extremum, two elliptic periods and a switch power law"
date: "19 December 2026"
geometry: margin=0.94in
fontsize: 11pt
colorlinks: true
---

**AI-assisted research draft for independent review.** Let $W$ range over real rational functions of degrees at most $2n$, with $0\le W\le1$ on the full real line, positive integral $M$ and finite second moment. Let $\sigma$ be the standard deviation of $W/M$. For $n\ge2$ the proposed solution is
$$
 \max_W\frac{M}{2\sqrt3\sigma}=\frac{H(q)-XqH'(q)}{H(q)^2},
 \qquad X=\pi\sqrt{2n},\quad q=e^{-X},
$$
where
$$
 H(q)=1+24\sum_{d=1,3,5,\ldots}\frac{d q^d}{1-q^d}.
$$
The optimizer is unique up to translation and positive dilation. The loss from one is asymptotic to $24(1+X)e^{-X}$. An integer calculator and a reconstruction of the optimal profile accompany the paper.

The question arose from Blake Stone's comparison between thermoelectric switches and more general routing. Under the project's fixed-order reduction, this scalar optimum gives the fraction of the ideal leading switch power recovered with $2n$ or $2n+1$ determinant poles. The comparison is at fixed pole count as the relative loss of efficiency from Carnot tends to zero. The power itself vanishes. The scalar theorem does not depend on the physical interpretation.

**Reading guide.** The first three sections reproduce the structural prerequisites from the earlier fixed-order study. The elliptic height argument then determines the common height of the alternating extrema. The following section evaluates the power by a second contour. A second derivation and a profile inversion appear in companion notes. Equation numbering restarts in each paper. Numerical checks support the calculations and do not establish the unbounded assertion. The analytic continuation across the transition interval and the endpoint terms of the two contours deserve particular scrutiny.

\newpage
