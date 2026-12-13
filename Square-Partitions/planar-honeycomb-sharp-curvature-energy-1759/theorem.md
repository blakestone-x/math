# Integrated squared curvature of a minimizing planar honeycomb cluster

Let \(E=(E_1,\ldots,E_N)\) be a globally perimeter-minimizing cluster in the plane, with each prescribed area one. Write \(\mathcal P\) for perimeter counting each physical seam once, \(\rho=12^{1/4}\), and \(D=\mathcal P-\rho N\). For each open edge \(e\) in the regular network let \(\ell_e\) be its length and \(\kappa_e\) its constant signed curvature, in either orientation. When the cluster is a disk, regard its boundary as a single edge.

**Theorem.** With absolute constants,
\[
\sum_e\ell_e\kappa_e^2\le C D,\qquad
\sum_{i=1}^N\left(\sum_{e\subset\partial E_i}\ell_e|\kappa_e|\right)^2\le C D.
\]
In particular the length-weighted squared pressure difference per chamber is \(O(N^{-1/2})\). Here exterior pressure is zero, and pressure differences are across physical interfaces, not deviations from the average pressure.

**Inputs.** Use the metric excess theorem, batch 1736, for the original labels:
\(\sum_i\Psi(d(E_i))\le C D\) with \(\Psi(t)=\min(t,t^2)\), where \(d\) compares the label both in symmetric difference and in the bounded-Lipschitz metric of position and unoriented normal line, encoded by its orthogonal projector. Use the uniform planar regularity theorem, batch 1757, for absolute lower edge length \(\ell_*>0\), and uniform upper perimeter per unit-area label and absolute edge curvature. Both results are statements for every such minimizer, not only minimizers with connected prescribed labels.

**Proof.** For any regular unit-area comparison hexagon \(H\), let \(\mathcal Q_H\) be its three distinct normal-line projectors, and use the test
\[
 f_H(x,Q)=\min\!\big(1,\operatorname{dist}_{\mathrm F}(Q,\mathcal Q_H)\big).
\]
This is bounded by one, is 1-Lipschitz for the product ground metric in 1736, and vanishes on the support of its hexagon boundary measure. On a circular edge with length \(\ell>0\) and nonzero curvature \(\kappa\), lift the normal angle to a real interval \(I\) of length \(T=\ell|\kappa|\in(0,2\pi]\); the upper bound is by embeddedness. This lift is at constant speed. Hexagon normal lines lift to an arithmetic lattice of step \(\pi/3\), since the projectors forget the sign. For \(\delta=T/64\), at most eight lattice points lie within distance \(\delta\) of \(I\): such a set has span at most \(T+2\delta\le(33/16)\pi<7\pi/3\). Thus the subset of \(I\) within distance \(\delta\) of the lattice has length at most \(16\delta=T/4\). For angles outside that subset, the distance \(\theta\) to the lattice is at least \(\delta\) and at most \(\pi/6\); the nearest projector is at Frobenius distance \(\sqrt2\sin\theta\ge (2\sqrt2/\pi)\delta\), and clipping does not decrease this since \(\theta\le\pi/6\). Therefore
\[
 \int_e f_H\,ds\ \ge\ \frac{3\sqrt 2}{128\pi}\,\ell^2|\kappa|.
\]
The straight case is immediate, and the same argument covers the full circumference of a disk. The bound is independent of the alignment or position of \(H\).

For each label \(i\) set \(B_i=\sum_{e\subset\partial E_i}\ell_e|\kappa_e|\). Integrate the test over its entire label boundary and take the infimum over \(H\). Every incident open edge contributes once, since its opposite side has a different label; the vertices have zero measure. Then \(d(E_i)\ge c\sum_{e\subset\partial E_i}\ell_e^2|\kappa_e|\ge c\ell_* B_i\). The uniform upper bounds on perimeter and curvature give \(B_i\le C\). Consequently \(B_i^2\le C\Psi(d(E_i))\), using \(B_i\le C d(E_i)\) when \(d(E_i)\le1\), and the uniform upper bound when \(d(E_i)>1\).

Also, \(\sum_{e\subset\partial E_i}\ell_e\kappa_e^2=\sum_e(\ell_e|\kappa_e|)^2/\ell_e\le B_i^2/\ell_*\). Every physical edge is incident to at least one prescribed label; summing over them proves the first inequality. Since \(\kappa_e\) is the pressure difference across \(e\), the conclusion follows from \(D=O(\sqrt N)\) for a minimizing cluster by the ordinary competitor of a near-square patch of \(N\) regular hexagons.

**Scope.** This controls junction-to-junction curvature on actual interfaces without selecting good hexagons, optimizing common orientation, or imposing a component-area threshold. It does not control absolute chamber pressures in \(L^2\). No priority or external review claim.
