# The worst placement cannot be a finite collection of layers

Consider the excursion functional $J$ in [the layer theorem](layer.md), with $0<a<b$ and total layer width $\lambda>0$. Smaller $J$ gives a shorter limiting rooted path in the stochastic order along every fixed lattice phase.

**Proposition.** Among positive Borel measures of mass $\lambda$ on $[0,1]$, $J$ has a unique minimizer. It is invariant under time reversal, has support compactly contained in $(0,1)$, and has no atoms. Every fixed finite collection of layers can be strictly improved for the purpose of shortening the path. At the other extreme, $J=Q(b)$ precisely when all mass lies at the endpoints.

This is a property of the limiting optimization. It neither identifies the optimal measure explicitly nor asserts that it has a density.

## 1. Existence and uniqueness

Write $B=\{\sup\mathcal E\le b\}$ and $I_t=\mathbf1_{\{\mathcal E(t)>a\}}$. Almost surely the equality set at level $a$ has zero mass for any fixed measure, by Fubini. Consequently $J$ is weakly continuous by the continuity-set theorem and dominated convergence. Existence follows from compactness.

For any measure $\mu$ of the prescribed mass define
$$
  K_\mu(t)=\mathbb E\!\left[\mathbf1_B I_t
                 \exp\!\left(-\mathrm e\int I_s\,\mu(ds)\right)\right].
$$
This function is continuous, vanishes at the endpoints, and is positive at every interior point. Positivity follows from the positive transition densities of the excursion killed at $b$. The maximum statement about $J$ follows at once by integrating $\mathbf1_B I_t$. Differentiating toward any competing measure $\nu$ gives the derivative $-\mathrm e\int K_\mu\,d(\nu-\mu)$. Thus, at a minimum, $K_\mu$ must attain its maximum throughout the support of $\mu$. This condition is also sufficient by convexity. In particular the support stays a positive distance from both endpoints.

On measures supported inside the open interval strict convexity follows from separation by the random variables $\int I_t\,d\mu$. For distinct measures choose an interior interval on which they differ and whose endpoints have zero mass for both. Choose a continuous positive path on $(0,1)$, zero at both ends, with maximum below $b$, exceeding $a$ on precisely this interval and meeting $a$ only at its ends. In a sufficiently small uniform neighborhood the integrals are still distinct. That neighborhood has positive excursion probability by the representation as the norm of three independent Brownian bridges and the uniform support of each bridge. For the latter, prescribe approximate values on a fine finite mesh, using the positive Gaussian density, and use independently small bridge fluctuations on each subinterval. The exponential is strictly convex, which proves uniqueness. Time reversal preserves the objective, proving symmetry.

## 2. Splitting an atom

Suppose the minimizer is $\rho+\alpha\delta_u$ with $\alpha>0$, $\rho\{u\}=0$ and $0<u<1$. Write $Z=\mathbf1_B\exp(-\mathrm e\int I_s\,\rho(ds))$, $r=\exp(-\mathrm e\alpha/2)$, $J_1(t)=\mathbb E[Z r^{2I_t}]$. Replace the atom by two equal halves at $u-h,u+h$. Their new objective is exactly
$$
 \tfrac12(J_1(u-h)+J_1(u+h))
   -\tfrac12(1-r)^2\mathbb E[Z\mathbf1_{\{I_{u-h}\ne I_{u+h}\}}].
$$
This follows by checking the four binary pairs. We show that the subtracted term is bounded below by a positive multiple of $\sqrt h$, while $J_1(u\pm h)-J_1(u)=o(\sqrt h)$.

For interior $s,t$ close to $u$ with $s<t$, the density on $B$ of the two excursion values $y,z$ is a fixed positive multiple of
$$
        l_s(y)\,p^b_{t-s}(y,z)\,l_{1-t}(z),\qquad
        l_s(y)=\lim_{\xi\downarrow0}p^b_s(\xi,y)/\xi ,
$$
where $p^b$ is the Brownian heat kernel killed at $0,b$. This follows by the same bridge limit as for $Q$. The entrance factors are bounded and strictly positive near $a$, uniformly in these times. One can see boundedness from the sine series and strict positivity from the semigroup, since the entrance profile is nonnegative and its first sine coefficient is positive. The free Gaussian kernel bounds the middle factor from above. Integrating on opposite sides of $a$ gives $O(\sqrt{t-s})$. Conversely take strips of width $\sqrt{t-s}$ immediately on either side. The killed kernel there is at least $c/\sqrt{t-s}$ for small $t-s$, by the reflection formula since both endpoints stay away from the boundary. This gives the matching positive lower bound. On $B$ the extra weight in $Z$ is at least $\exp(-\mathrm e\lambda)$.

To bound changes in $J_1$, first remove the restriction of $\rho$ to a small fixed open neighborhood $U$ of $u$. The resulting function is smooth near $u$. Indeed, between two fixed times in $U$ bracketing $u$ the only extra test is at $t$. Given the two outer pieces, integrate $r^{2\mathbf1_{\{y>a\}}}$ against two killed kernels with intermediate value $y$. In the unnormalized bridge integral the conditional normalizer cancels. The time derivatives are uniformly bounded away from zero elapsed times by the sine series, and the outer measures are finite by the entrance densities. Reinstating the deleted weight changes the difference between the values at $u\pm h$ and $u$ by at most
$$
        \mathrm e\rho(U)\Pr(B,\ I_{u\pm h}\ne I_u)
                         \le C\rho(U)\sqrt h.
$$
Divide by $\sqrt h$, send $h$ to zero with $U$ fixed, then shrink $U$ to the point. This proves the little-oh estimate, so the split strictly decreases the objective, a contradiction.

## 3. Returning to finite graphs

Every measure of the given mass is attainable as a limit with a fixed multiset at each sample size. In the example in [the layer theorem](layer.md), divide the layer vertices as equally as possible into $\lfloor t\rfloor$ packets. Put these at empirical quantiles of the desired normalized measure, rounding locations to a grid of $\lfloor t\rfloor$ equal background blocks. Combine tied packets. Rounding errors are negligible, the widths and gaps satisfy the polynomial conditions, and the empirical measures converge weakly. Thus a bounded number of layers cannot realize the optimum even in the limit, by compactness of the class with that bound on the number of atoms.

The Brownian representations used here are classical. See [Pitman and Yor on Bessel bridges](https://doi.org/10.1214/EJP.v4-52) and [their guide to Brownian motion](https://www.stat.berkeley.edu/users/aldous/205B/pitman_yor_guide_bm.pdf). The proposed connection to where to put layers uses the independent-edge graph asymptotics, which need separate review.
