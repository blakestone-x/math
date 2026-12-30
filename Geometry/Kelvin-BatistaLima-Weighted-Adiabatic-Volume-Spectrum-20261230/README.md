# Weighted adiabatic limits of the ordinary volume spectrum

**Result:** Consider a smooth proper submersion E→B of closed connected manifolds, base dimension n≥2 and fiber dimension k≥1, and scale the vertical metric by τ². For connected fibers, the ordinary codimension-one mod-two widths satisfy, for every fixed r,

\[
\lim_{\tau\downarrow0}\tau^{-k}\omega_r(E,g_\tau)=\omega_r(B,v^{2/(n-1)}g_B),
\]

where v(x) is the unscaled fiber volume. The upper bound holds for every positive τ. Arbitrary smooth horizontal distributions and nonconstant fiber volumes are allowed: no symmetry, minimal-fiber condition, or orientation is required.

For disconnected fibers, replace the base by its finite covering of fiber-component labels, using the volume of each individual connected component. The same conclusion holds on that effective base. If there are m≥2 components, the high-index ratio of the correct limiting widths to the naive summed-volume original-base widths is exactly the (n−1)/n power of the ratio of integrals of summed individual volume powers to the power of summed volumes. It lies in [m^(−1/n),1); the lower endpoint is attained iff component volumes are identical at every point. Thus the naive base overestimates all sufficiently large fixed indices.

## Why it matters
The primary Batista–Lima theorem handles circle collapse over a surface. This extends its ordinary (not just equivariant) min–max convergence to arbitrary smooth compact connected fibers and higher-dimensional bases, including varying fiber volumes. The effective conformal metric records the local area weight exactly. The proof controls the nonminimal-fiber divergence error by a uniform Cheeger inequality and adapts the source's interpolation preserving the filling double cover.

## Proof and status
- [LaTeX proof](manuscript.tex) / [PDF](manuscript.pdf)
- [Verification details](VERIFICATION.md)
- Primary source: Batista–Lima, [arXiv:2612.46783v1](https://arxiv.org/abs/2612.46783v1), Theorem A, Sections 2–3.
- Main theorem, component-cover factorization and strict Weyl-ratio obstruction each independently checked twice analytically. External review and priority remain provisional.
- Classical codimension-one volume-spectrum Weyl law, weighted quotient geometry, Ehresmann factorization and source interpolation are credited, not claimed as original.
- Fixed index only, no uniform lower comparison across all r at fixed τ, no asserted convergence rate, minimal-surface convergence, or joint Allen–Cahn/collapse theorem. No single aggregate width asserted for disconnected total spaces.

Build with `pdflatex manuscript.tex` twice (standard AMS and hyperref packages).
