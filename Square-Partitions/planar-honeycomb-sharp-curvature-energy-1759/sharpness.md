# Boundary-order sharpness of the total curvature energy

Under the hypotheses of the [upper bound](theorem.md), one also has
\[
 \sum_e \ell_e\kappa_e^2\ge c\sqrt N .
\]
Thus the total squared-curvature energy is \(\Theta(\sqrt N)\), and the upper bound by the perimeter deficit implies \(D\ge c\sqrt N\) as well. This is a total energy statement; the lower bound comes entirely from the outer boundary and does not imply an interior lower bound.

For \(N=1\), the unit-area disk has energy \(2\pi\sqrt\pi\). For \(N\ge2\), use the connected regular graph and simple boundary walk of its unbounded face, as proved in batch 1757. Traverse that Jordan curve counterclockwise, with its filled interior on the left. At a triple vertex the exterior sector is \(120^\circ\) and the filled interior angle is \(240^\circ\), so that the turning jump is \(-\pi/3\). Gauss–Bonnet gives
\[
 \sum_{e\ {\rm outer}}\ell_e\kappa_e=2\pi+\frac{\pi}{3}k_\infty,
\]
where \(k_\infty\) is the number of outer edges (equivalently, outer vertices), with curvature signed for this traversal. Every such edge is incident to a unit-area chamber; the uniform perimeter bound from 1757 gives \(\ell_e\le C\). Thus \(k_\infty\ge L_\infty/C\) for outer length \(L_\infty\). Since the outer curve encloses every prescribed chamber, its filled area is at least \(N\), and the planar isoperimetric inequality gives \(L_\infty\ge 2\sqrt{\pi N}\). Cauchy–Schwarz yields the claimed lower bound:
\[
 \sum_{e\ {\rm outer}}\ell_e\kappa_e^2\ge
 \frac{\big(\sum_{e\ {\rm outer}}\ell_e\kappa_e\big)^2}{L_\infty}
 \ge c L_\infty\ge c'\sqrt N.
\]

For literature context, see [Caroccia–DeMason–Maggi, *On the emergence of almost-honeycomb structures in low-energy planar clusters*](https://doi.org/10.1016/j.jfa.2025.111205), Theorem 1.2 and Remark 1.4, for quantitative almost-hexagonal geometry and the role of the topology assumptions. Their near-hexagon result and the present pressure-jump energy are different statements. Targeted literature check: 13 December 2026. Neither this elementary boundary argument nor the cluster estimate is asserted to be a first occurrence in the literature.
