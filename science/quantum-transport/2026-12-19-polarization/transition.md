# Limited locations at the directional maximum

Fix the [matched heat problem](../2026-12-19-directional-maximum/README.md) with lead temperatures 2 and 1, two floating probes and one mode per terminal. The loss $\varepsilon$ is in power units relative to the ideal directional maximum $0.37428424456118\ldots$ at the heat cap $1.520925068455\ldots$. Use the [rational filter conventions](../2026-12-19-directional-maximum/cost.md). Let $L=\log(1/\varepsilon)$ and $d_k$ be the least determinant degree under a budget of $k$ distinct determinant poles. Write
$$
 f(x)=\log\coth(|x|/2),\quad
 S(h)=\sum_{j\in\mathbb Z} f((j+1/2)h),\quad
 G(\rho)=\rho/S(1/\rho).
$$
Set $f(0)=+\infty$ and $G(0)=+\infty$.

**Proposed theorem.** Whenever $k/L\to\lambda\in(0,\infty)$,
$$
 \boxed{\displaystyle\lim_{\varepsilon\downarrow0}\frac{d_k}{L^2}
   = C(\lambda)=6\min_{\int_0^1 \rho(t)\,dt=\lambda/6}
                      \int_0^1 tG(\rho(t))\,dt .}                 \tag{1}
$$
Use nonnegative measurable densities, ignoring null sets. The same answer holds at exact reference heat. The upper construction attains peak proper delay $O(\varepsilon^{-1/2})$ at the same time and keeps the bias and both reservoir states fixed at their ideal values. The lower bound allows these to vary. The coefficient decreases strictly and is always above $6/\pi^2$, **twice** the free-location coefficient $3/\pi^2$. A position in the budget counts a pole center together with its width.

## 1. The optimum density

The [weighted circle theorem](lattice.md) gives three facts. With at most $n$ positive masses repeated over a period $T$, the minimum mass per unit length to maintain $f*\mu\ge1$ everywhere is $G(n/T)$. Equal spacing and equal weights attain it. Moreover $G$ is smooth and strictly convex, and $-G'$ decreases from infinity to zero.

For a price $\eta>0$ per location define
$$
 \rho_\eta(t)=(-G')^{-1}(\eta/t),\qquad
 J_\eta(t)=tG(\rho_\eta(t))+\eta\rho_\eta(t),\qquad t>0.
$$
These give the unique minimizer and minimum of $tG(\rho)+\eta\rho$. Put both functions equal to zero at $t=0$. They are continuous there. For $J_\eta$, comparison with any constant $\rho>0$ gives $\limsup_{t\downarrow0}J_\eta(t)\le\eta\rho$. Each density is increasing and bounded on $[0,1]$. Its integral is continuous and strictly decreasing in $\eta$ from infinity to zero, by pointwise monotonicity, bounded convergence on compact price intervals and the endpoint limits. Hence a unique price imposes the required location budget. The pointwise minimum property now gives
$$
                  C(\lambda)=6\int_0^1 J_\eta(t)\,dt-\eta\lambda    \tag{2}
$$
at that price, and the right hand side is a lower bound for every price. This proves uniqueness of the optimal profile almost everywhere. A positive price at the larger of two budgets gives strict decrease by (2). The bound $G(\rho)>2/\pi^2$ for finite $\rho$ gives the stated strict coefficient.

The coordinate $t$ increases from the central transition out towards the pass and stop regions. A unit interval in log distance needs a larger density of distinct poles where the required attenuation is greater.

## 2. From twelve changing probabilities to periodic coverings

Pass to any approaching subsequence with $d=O(L^2)$. Otherwise the lower bound follows on subsequences with $d/L^2\to\infty$. At each of twelve separated moving cuts $p_i$, apply Section 4 of the [semicircle theorem](../2026-12-19-repeated-poles/semicircle.md) with $\beta_i=1$. Put $u=L/2-s$, so distance to the cut is $e^{u-L/2}$ and $t=2u/L$. For that cut use the assigned poles with translated logarithmic distances
$$
           u_j=L/2+\log|\zeta_j-p_i|,\qquad w_j=m_j+1 .
$$
Here $\zeta_j$ is in the original energy coordinates and $m_j$ denotes multiplicity. Up to an exceptional set of length $o(1)$ the estimate is
$$
 \sum_{j\ {\rm assigned}} w_j f(u-u_j)\ge 2u-o(L),
      \qquad 2\sqrt L\le u\le L/2-2\sqrt L.                       \tag{3}
$$
The error is uniform. Across the twelve lists the total site count is at most $k$ and the weight at most $d+k$.

We may delete the exceptional lengths on each log axis. In detail, take the closure of the retained set in this interval. The inequality extends there by continuity into $[0,\infty]$. Contract the axis by mapping $x$ to $x$ minus the length of the discarded open gaps to its left, including discarded end portions. Apply the map also to all centers. All distances weakly decrease, and the entire contracted interval is covered by the image of the closed retained set, since each omitted component maps to a point. Thus (3) holds throughout in the contracted coordinates with another $o(1)$ change on the right. This step does not prescribe the order or the geometry of the original poles.

Divide each contracted axis by a translated grid of length $H=\sqrt L$. Keep only whole blocks in the working interval. In each block take all assigned sites in the block and in an extra $5\log L$ on either side. The missing sites contribute $O((d+k)L^{-5})=o(1)$ uniformly. Choose grid offsets so that the total site count over these enlarged blocks is at most $k+o(L)$, and total weight at most $d+k+o(L^2)$. Indeed for uniform offsets each site is counted an extra time with probability at most $10\log L/H$. The expected extra count divided by $L$ plus extra weight divided by $L^2$ tends to zero. Dropping incomplete blocks can only reduce these costs.

Periodize each resulting list with period $H$, merging coincident points modulo the period. This increases the potential on its block. Let $n_b$ be the count before merging and $M_b$ the block weight. For a common $\omega_L\downarrow0$ the lower bound everywhere on the circle is $Lt_b$, with
$$
 t_b=\left(2\inf_{u\in b}u/L-\omega_L\right)_+ .
$$
For $t_b>0$, necessarily $n_b>0$. The circle theorem and the price formula yield
$$
        \frac{M_b}{HL}+\eta\,\frac{n_b}{H}
        \ge t_b G(n_b/H)+\eta\,n_b/H\ge J_\eta(t_b).
$$
At $t_b=0$ the outer inequality holds directly. Multiply by $H/L$ and sum. The right hand side tends to $6\int_0^1 J_\eta(t)\,dt$ by continuity, since each of twelve axes covers a log length $L/2-o(L)$ with mesh $2H/L$ in $t$. The left side is at most $d/L^2+\eta\lambda+o(1)$ because $k=O(L)$. This proves the sharp lower bound by (2).

## 3. Attainment

Use the upper endpoint values of $\rho_\eta$ on an even number of equal intervals. These positive step functions have integrals tending to $\lambda/6$ as the partition is refined. Their objectives converge by domination by $tG(\rho_\eta(t))$. For strict slack, decrease the densities on $[1/2,1]$ by twice the integral excess plus a small positive quantity tending to zero. This costs $o(1)$ by continuity away from zero density.

For each fixed step function $\rho$, use the [periodic construction](periodic.md) with $r=t/2$ and a single site per period $1/\rho(t)$, of mass $1/S(1/\rho(t))$. Its potential is at least one by the lattice calculation. The twelve gates use at most
$$
             6L\int_0^1 \rho(t)\,dt+o(L)
        \quad\text{locations and}\quad
             6L^2\int_0^1 tG(\rho(t))\,dt+o(L^2)
        \quad\text{degree}.
$$
By the strict slack and uniform delay and error constants, the diagonal construction there applies. It gives (1) with exact balances and heat.

## 4. The pole distribution is forced

In any sequence attaining (1), use the actual number of distinct poles and assign them as in Section 2. For each cut separately, with $t_j=2u_j/L$ in the original coordinates,
$$
 \frac1L\sum_{j\ {\rm assigned}}\delta_{t_j}
     \ \longrightarrow\ \tfrac12\rho_\eta(t)\,dt,\qquad
 \frac1{L^2}\sum_{j\ {\rm assigned}}m_j\delta_{t_j}
     \ \longrightarrow\ \tfrac12 tG(\rho_\eta(t))\,dt .
$$
These are weak limits of finite measures on the real line, supported in $[0,1]$ in the limit. Unassigned sites and degrees are negligible in the same units. Each cut gets one twelfth of each resource to leading order.

Indeed the sum of the nonnegative block deficits
$$
 \frac{H}{L}\left[\frac{M_b}{HL}+\eta\frac{n_b}{H}-J_\eta(t_b)\right]
$$
tends to zero. The discarded count divided by $L$ and discarded weight divided by $L^2$ must both vanish, including unused location budget, since the price is strictly positive and the duplicated resources were negligible. Write $\sigma_b=n_b/H$. On any fixed closed subinterval of $(0,1]$, for any $\alpha>0$, the defect
$$
             tG(\sigma)+\eta\sigma-J_\eta(t)
$$
is bounded below by $c_\alpha(1+\sigma)$ when $|\sigma-\rho_\eta(t)|\ge\alpha$. This follows by compactness and uniqueness on bounded density ranges, divergence at zero and the linear price at infinity. Thus on these interior blocks $\sum_b (H/L)|\sigma_b-\rho_\eta(t_b)|\to0$, first estimating outside the $\alpha$ tolerance and then sending it to zero. By the displayed block deficits the same convergence holds for $M_b/(HL)$ relative to $J_\eta(t_b)-\eta\rho_\eta(t_b)$.

Near zero the rescaled count times price plus rescaled weight are bounded by the corresponding Riemann sum of $J_\eta$ plus $o(1)$, tending to zero with the length of the interval. Assigning each retained site to the block coordinate $t_b$ moves its rescaled location by $o(1)$ uniformly, including the padding and the contraction. Replacing $m_j+1$ by $m_j$ costs $O(k/L^2)=o(1)$. This proves the asserted limits by testing against bounded continuous functions and using the same Riemann sums. The conclusion controls densities in logarithmic distance. It does not assert that every individual pole spacing or angle is forced.
