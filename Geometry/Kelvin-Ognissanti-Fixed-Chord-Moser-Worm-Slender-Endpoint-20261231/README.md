# Slender-endpoint limit for the fixed-chord Moser worm problem

This manuscript proves the existence of the limit in Damiano Ognissanti's [Question 5.3, arXiv:2612.07404v3](https://arxiv.org/html/2612.07404v3), gives a precise variational characterization of its coefficient, and obtains a quantitative remainder in every dimension.

For the least covering volume $H_d(t)$ of unit rectifiable curves with chord $t$ in $\mathbb R^d$, with reflections permitted,

$$H_d(1-\delta)=\delta^{(d-1)/2}(C_d+O_d(\delta)).$$

The strictly positive attained coefficient $C_d$ is the minimum volume of a convex universal cover for graphs of the zero-endpoint Sobolev ball $\int|f'|^2\le2$, with individual volume-preserving shear/translation and orthogonal transverse placements. In the plane $1/\sqrt6\le C_2\le1/\sqrt2$.

The proof uses a uniform two-way approximation between stretched curves and Sobolev graphs, convergence of the placement groups with $O(\delta)$ error, and a fixed nondegenerate witness simplex for compactness. It does not assume curves are simple or horizontally monotone.

A separate elementary rectangle construction gives $H(t)\le(1+t)\sqrt{1-t^2}/4$, hence $D<0.945$ for the smallest maximizing chord. This is a partial improvement toward Question 5.4. The exact numerical $C_2$, Questions 5.1–5.2 and the unrestricted Moser worm constant are not determined.

The source Corollary 2.4 is the prior endpoint-order bound; the short-chord drapeability literature and unrestricted convex covers concern different questions. Two independent mathematical reviews passed the endpoint theorem and rectangle bound. No formal-proof or external peer-review status is claimed.

[Proof manuscript (PDF)](manuscript.pdf) · [Verification](VERIFICATION.md)
