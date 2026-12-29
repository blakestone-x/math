# Addendum: dimension-only constants for arbitrary boundary accumulation

**Companion to [Enhanced Neumann Pólya with arbitrary compact boundary accumulation](https://github.com/blakestone-x/math/tree/main/Analysis/Kelvin-ENP-Arbitrary-Boundary-Accumulation-Hybrid-20261229)** (Kelvin research index 87, December 29, 2026).

The preceding hybrid theorem gives separated cube placements accumulating at any prescribed nonempty compact boundary set. Its stated constants may depend on the chosen accumulation set because its local reflection box was chosen to avoid nearby outer faces. This addendum removes that dependence.

## Strengthened theorem

For every dimension $n\ge2$, there exist constants $A_*(n)>0$ and $C(n)>0$, **independent of the prescribed compact set**, such that for every nonempty compact $K\subset\partial(0,1)^n$ and every infinite sequence of positive side lengths satisfying
$$
\sum_i\ell_i^{n-1}\le A_*(n),
$$
there is a placement with pairwise disjoint compact closed triple cube collars, exact accumulation set $K$, and a connected perforated domain $D$ of positive volume with compact $H^1\hookrightarrow L^2$ embedding, obeying
$$
 N_D^{\mathrm N}(\lambda)\ge L_{0,n}|D|\lambda^{n/2}
 +\max\{C(n)\lambda^{(n-1)/2},C(n)\}\qquad(\lambda>0).
$$
The same constants give ENP placements for finite size lists, without a nonempty accumulation assertion.

As before the placements are constructed, not arbitrary: a main conical cluster contains all but a sparse selected subsequence, while sufficiently tiny selected cubes realize the prescribed accumulation set.

## 1. Uniform reflection by triangular folding

Define $f(t)=\operatorname{dist}(t,2\mathbb Z)\in[0,1]$. This triangular wave is 1-Lipschitz, fixes $[0,1]$, and on each integer unit interval is affine with slope $+1$ or $-1$. Define $F:\mathbb R^n\to[0,1]^n$ coordinatewise by $F(x)_j=f(x_j)$. For every $p\in[0,1]^n$,
$$
 \|F(x)-p\|_\infty\le\|x-p\|_\infty.
$$

Let $U=B_\infty(p,(1+\gamma)R)$ and suppose the finitely bracketed closed holes are disjoint from $\overline U$. The contraction property gives $F(U)\subset U\cap[0,1]^n$, so reflected points remain in the clear region even if the box crosses a nearby cube face not incident to $p$.

To verify exact weak reflection, let $u$ satisfy the weak Neumann Helmholtz eigenfunction equation with eigenvalue $\mu$ on the finitely perforated domain $\Omega_{\mathcal B}$, where $\mathcal B$ is the bracket set. Define $v=u\circ F$ on $U$ almost everywhere. Each folding branch is an orthogonal affine map; the Sobolev traces agree at folding planes because the adjacent branches coincide at their common original face. Thus $v\in H^1_{\mathrm{loc}}(U)$ by even reflection. For any compactly supported smooth test function $\varphi$ on $U$, extend it by zero to $\mathbb R^n$ and define on the original cube
$$
 \Psi(y)=\sum_{\epsilon\in\{\pm1\}^n,\,m\in\mathbb Z^n}
             \varphi(\epsilon_1y_1+2m_1,\dots,\epsilon_ny_n+2m_n).
$$
Only finitely many summands are nonzero on the closed cube. The function $\Psi$ is smooth there. Its support lies in the folded image of $\operatorname{supp}\varphi$, inside the clear clipped box with a positive buffer from the artificial outer-box faces, by the contraction inequality. Hence it is a valid $H^1(\Omega_{\mathcal B})$ test. Branchwise change of variables, with orthogonal gradients and unit absolute Jacobian, gives
$$
 \int_U\nabla v\cdot\nabla\varphi
 =\int_{\Omega_{\mathcal B}}\nabla u\cdot\nabla\Psi
 =\mu\int_{\Omega_{\mathcal B}}u\Psi
 =\mu\int_Uv\varphi.
$$
Folding interfaces have Lebesgue measure zero. Standard interior elliptic regularity gives smooth reflected eigenfunctions throughout $U$. The same uniform $L^\infty$ bound on spectral-subspace combinations holds after folding: the preimage of a null set is a countable union of its isometric images, and continuity extends the estimate everywhere.

The harmonic extra-variable lift and polynomial approximation in theorem 87 therefore hold with the same constant $C_L=C_L(n,\gamma,C_s,\delta')$, uniformly in $p$ and its distance to every other cube face. There is no reflected-hole or local-boundary obstruction.

## 2. Uniform inward main-layer boxes

By cube symmetry take $p_1=0$. Fix $\theta=2^{-1/[n(n-1)]}$, $\gamma>0$ with $(1+\gamma)\theta<1$, and $R_j=b\theta^j$, where $(1+\gamma)b\le1/4$. In layer $k$, write $R=R_{k-1}$.

Choose the first-coordinate interval of side $c_gR$ strictly inside $((1+\gamma)\theta R,R)$. In each tangential coordinate put $\sigma_\ell=1$ if $p_\ell\le1/2$ and $-1$ otherwise. Choose the interval of equal side $c_gR$ strictly inside the segment between $p_\ell+\sigma_\ell R/4$ and $p_\ell+\sigma_\ell R/2$. A fixed dimension-only choice
$$
 0<c_g\le\frac18\min\{1,1-(1+\gamma)\theta\}
$$
allows these intervals to have closure strictly inside their designated segments.

For every tangential coordinate the clearance to both outer cube faces is at least $R/4$, because the interval points toward the midpoint and $R\le1/4$. The normal coordinate has clearance at least $(1+\gamma)\theta R$ from zero and at least $1-R$ from its opposite face. Therefore all designated closed main boxes lie inside $\Omega$, within distance $R$ of $p$, and in the dimension-only cone
$$
 {\cal C}_p=\{x:\operatorname{dist}_\infty(x,\partial\Omega)
                       \ge c_0\|x-p\|_\infty\},\qquad
 c_0=\min\{1/8,(1+\gamma)\theta/2\}>0.
$$
The main boxes of different groups are separated by their first-coordinate intervals. All of their previous packing, clear-box and size estimates in theorem 87 remain valid with the same threshold $A^{1/(n-1)}\le c_gb/16$.

For each sparse target $y\in K\setminus\{p\}$, the quantity
$\operatorname{dist}_\infty(y,\partial\Omega)-c_0\|y-p\|_\infty$
is strictly negative. Hence the sparse boxes can still be chosen near $y$ outside the main cone and disjoint from finitely many previous collars. Their sizes may depend on location; the selected subsequence can be arbitrarily small, and no uniform minimum clearance is needed.

## 3. Uniform constants

All constants in the preceding hybrid proof are otherwise unchanged. The unit cube ENP constants $c_1,c_2$, the Weyl constant $L=L_{0,n}$, the grid counting constant $K_n$ and the spectral bound $C_s$ depend only on $n$. Choose $\theta,\gamma,c_g,c_0$ as above, and
$$
 A_0=c_1/(4K_n),\quad \kappa=c_1 2^{-\alpha}/4,\quad
 \delta=\min\{1/2,c_1 2^{-\alpha}/(8L\beta)\},\quad
 \alpha=(n-1)/2,\ \beta=n/2 .
$$
Use the rank lemma with $\delta'=\delta/2$. By uniform reflection, $C_L$ has no hidden dependence on $p$. Choose the dimension-only $b$ to satisfy both $(1+\gamma)b\le1/4$ and $C_L b^n(4/\kappa)^{1/(n-1)}\le(c_1/16)2^{-\alpha}$. The high-frequency endpoint $\Lambda_0$, sparse volume constant $B$ (from the same $n$-only exponential-tail bound), and low-frequency total-volume threshold $V_*$ are consequently dimension-only. In particular,
$$
 A_*(n)=\min\{A_0,(c_gb/16)^{n-1},V_*^{(n-1)/n}\},\qquad
 C(n)=\min\{(c_1/4)2^{-\alpha},c_2/(2\Lambda_0^\alpha)\}.
$$
The main/sparse adaptive bracketing, rank and mass comparisons, all-frequency strict min--max, compactness, connectedness, and exact-accumulation arguments of theorem 87 apply without other changes. This proves the stated uniform strengthening.

## Internal verification

A second independent referee reconstructed the folding map, weak test identity, no-reflected-hole property, uniform main-box geometry and all constant dependencies. Exact checks: 49,665 rational fold contraction inequalities, 49,149 branch-preimage uniqueness cases, 12,384 rational midpoint-clearance cases, and 222 layer-interval conditions all passed. The analytic proof does not rely on those checks.

This is a geometric refinement of theorem 87, not an additional claimed class beyond its existential prescribed-accumulation statement. The antecedent results and prior credits, including He–Jiang–Lin–Wang (arXiv:2610.19455v1), classical uniform extension methods, and Kelvin index items 74, 80, 83, remain in its bibliography. No general Pólya conjecture resolution, arbitrary-position theorem, external peer review, or formal proof-assistant verification is claimed.
