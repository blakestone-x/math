# Full-order planar heat transport under simultaneous space and time cutoffs

For fixed horizontal period \(L>0\) and fixed \(b_x,b_t>0\), the prescribed-drift unit-height no-slip period strip has smooth deterministic time-periodic velocities, for all sufficiently large squared-gradient budgets \(P\), satisfying simultaneously
\[
\overline{|\nabla u(t)|^2}\le P\ \text{at each time},\qquad
|k|\le b_xP^{1/3},\qquad |\omega|\le b_tP^{2/3},\qquad
\|u\|_\infty\le C_L P^{1/3}(1+\log P),
\qquad \mathrm{Nu}\ge c_{L,b_x,b_t}P^{1/3}.
\]
The two frequency bounds are exact Fourier support bounds in the horizontal direction and periodic time, respectively, with no cutoff imposed on the temperature and no momentum equation. The result refines [moving squares](../../moving-squares.tex), which gave a temporal cutoff without the near-minimal peak speed, and [4224](../peak-speed-4224/theorem.md), which gave the peak speed from switching rolls without temporal bandwidth control.

## Thickened collars

Use the moving-squares geometry in height \(H=A R\), time period \(R=2^N\), horizontal period \(W=LH\), with fixed \(A=16\lceil3L\rceil/L\). The basement and reflected networks have station height \(16s\) at side length \(s\). In units of \(s\), the travel windows of this scale are \([.45,.55]\) and \([1.45,1.55]\) modulo two; its parent departs during \([.90,1.10]\). Nonadjacent scale corridors are disjoint; moving \(s\)-boxes occupy \([15.5s,33s]\), whereas scale \(4s\) and larger stations and moves start above this. Within a parent tile the two siblings' centers are separated horizontally by at least \(s\), and the second pair travels no higher than the interface to the first pair's waiting top row. Parent masks are at rest during the transfer, and the parent leaves before the next upper arrival. The root arrives from below before its \([.45,.55]R\) move, waits, then splits above in \([.60,.65]R\), before any outgoing child travels; by reflection the next adjacent travel begins no earlier than \(.725R\). The largest noncentral corridors remain separated since \(H\ge48R\). Thus nominal boxes may touch but the moving interiors are disjoint from other active interiors, as required for exact transport on each mask's support.

Change only the collar width at every scale to
\[
g_s=\epsilon\max(s^{3/4},s/(N+1)),\qquad \epsilon=1/1024.
\]
Then \(\epsilon s^{3/4}\le g_s\le\epsilon s\), \(g_{2s}\le2g_s\), and \(\sum_{s<R} g_s/s\le\epsilon[(1-2^{-1/4})^{-1}+1]\). The original spatial and temporal gradient cost estimates cannot increase, since they bound the respective squared norms by a constant times \(\sum_s s^2/g_s^3\); the purely spatial bound holds at each time. The mask test gradient bound \(C\sum_s1/g_s\) also cannot increase. The peak bound is now \(C_L\max_s s/g_s\le C_L(N+1)\). These statements follow by the original product-rule estimates for a translating cutoff, using \(g_s\le\epsilon s\), support size \(O(sg_s)\) for the collar, and speed and acceleration bounded by \(C_L\) and \(C_L/s\). Thicker collars do not enlarge the nominal boxes.

At each stationary handoff the four masks and the larger mask are supported in the same nominal parent tile. Their absolute change costs at most \(32s g_s+16s g_{2s}\le64s g_s\). As their event density is \(1/(64s^2)\) on each side, the absolute mean integral of the handoff gradient in the material test equation is at most \(2\sum_{s<R}g_s/s<15\epsilon\). The unit loading retains total input at least \((1-8\epsilon)/16\), so the same signal bound \(1/32\) holds; indeed \((1-8\epsilon)/16-15\epsilon>1/32\). Here the spatial integral is divided by width but not by height, as in the original argument.

## Exact cutoffs without increasing the peak

On a circle of length \(D\), a positive Fejér convolution of order \(K=\lfloor bD/(2\pi)\rfloor\) has multiplier \(m_j=(1-|j|/(K+1))_+\), so support \(|2\pi j/D|\le b\) and \(|1-m_j|\le |2\pi j/D|/b\). Apply these contractions separately in \(X,t\) with scaled cutoffs \(b_x,b_t\); call the filtered velocity \(V\) and the original \(U\). Both kernels are nonnegative probability kernels and commute with derivatives; they preserve incompressibility and no slip (height is not filtered). They preserve the peak bound and instantaneous spatial gradient cap by Jensen, and satisfy
\[
 \|V-U\|_2\le b_x^{-1}\|\partial_X U\|_2+b_t^{-1}\|\partial_t U\|_2,
\]
by Parseval, the multiplier inequality and the contraction of the other filter. The error is bounded independently of \(H\), with constants depending on fixed cutoffs. This argument also applies when the integer order of a filter is zero; sufficiently large \(P\) supplies arbitrarily many modes below each fixed scaled cutoff.

For the filtered periodic solution \(\Theta\), keep the unfiltered moving-mask test \(\xi\). The test remains bounded by one and the identity
\[
 \mathcal I(\Theta(\partial_t+U\cdot\nabla)\xi)
 =\mathcal I(\nabla\Theta\cdot[\nabla\xi+(V-U)\xi])
\]
holds by integration, using zero trace of the mask and incompressibility. The load/unload terms are at bounded distance from their walls. By vertical integration of \(\Theta\) from its wall values and by \(0\le\Theta\le1\), their integration gives at least the unit loading signal minus \(C\|\nabla\Theta\|_2\); subtract the absolute handoff cost. It follows that
\[
1/32\le (C+\|\nabla\xi\|_2+\|V-U\|_2)\|\nabla\Theta\|_2.
\]
The norm on the left of the gradient factor is uniformly bounded, proving positive height-\(H\) transport. Under the unit-strip rescaling, enstrophy multiplies by \(H^3\), peak by \(H\), horizontal frequencies by \(H\), temporal frequencies by \(H^2\), and integrated thermal dissipation by \(H\). Choose the largest dyadic \(R\) with \(C_0(AR)^3\le P\) for a spatial cost constant \(C_0\ge1\). Then \(H\asymp_L P^{1/3}\), \(b_x H\le b_xP^{1/3}\), and \(b_tH^2\le b_tP^{2/3}\), as required.

## Scope and comparison

The individual temporal necessity argument in [time-scales](../../time-scales.tex) was independently reviewed: a cutoff \(o(P^{2/3})\) precludes order \(P^{1/3}\) for periodic flows. The horizontal counterpart follows directly from no slip and incompressibility: for horizontal cutoff \(K\), the layer \(0<z<h\) has vertical-velocity \(L^2\) norm at most \(h^2 K\sqrt P\) by twice integrating \(-\partial_x\partial_z u_1\). The integrated flux test gives \(\mathrm{Nu}\le h^{-1}+h^{3/2}K\sqrt P\); optimizing implies a cutoff \(o(P^{1/3})\) likewise precludes full-order enhancement. The peak lower bound is given in 4224. The sharp unfiltered enstrophy exponent was anticipated in [Kumar's planar branching-blob proposal](https://www.math.princeton.edu/events/optimal-scalar-transport-using-branching-pipe-flows-2022-09-29t190000), alongside earlier [steady planar](https://arxiv.org/abs/1712.08945) and [optimal 3D](https://arxiv.org/abs/2205.03367) work. The new statement is simultaneous, not an assertion of priority on the original exponent. No peak lower logarithm, Navier–Stokes realization, power-to-pumping conversion, or experimental device is claimed. Independently audited internally, not externally peer reviewed.
