# A fixed connected device is quiet near equilibrium

The [two-probe construction](fixed-two.md) permits arbitrarily small differences between the fixed leads. The device can depend on those differences. We show why this distinction is essential, even allowing directional and merely measurable transmission probabilities.

## 1. Uniform near-equilibrium theorem

Use any finite number of probes with positive constant densities $a_i$ and finitely many leads. Take any passive measurable scattering law with finite mode counts, fixed independently of time and all occupations. As in [the inventory law](../2026-12-20-existence/index.md), let $P_{ij}$ be transmission from $j$ into $i$ with both row and column sums $n_i$ at $i$. The directed graph uses edges with positive integral on some finite interval. Suppose every probe can be reached from a lead. For a balanced scattering law this is equivalent to each connected component containing a lead. Indeed the set of vertices unreachable from a lead would have no incoming edges, hence also no outgoing edges by equality of cut totals.

**Proposed theorem.** Fix any reference state $(\mu_0,T_0)$ with $T_0>0$. For all fixed leads sufficiently close to this state there is exactly one equilibrium, globally attracting from every finite positive-temperature initial condition. Attraction is exponential after entry into a common neighborhood. Every trajectory exists for all positive times. In particular there are no other periodic orbits, even ones far from the operating point.

The neighborhood of lead settings can be chosen uniformly for a family of devices if the terminal counts, mode budgets, and positive inventory densities are fixed and there are common finite $R$ and $\kappa>0$ such that every probe has a directed path from a lead along edges with
$$
                \int_{-R}^R P_{ij}(E)\,dE\ge\kappa .               \tag{1}
$$
The paths may vary with the device. Every single connected device meets this condition for some constants. Multiplying all off-diagonal probabilities by a common positive factor only changes the time unit. One may therefore check the criterion after a common rescaling with a uniform upper bound on the rescaled row and column sums, filling the diagonal by reflection. The proof uses only balance and boundedness of the probabilities.

With two fixed leads and two floating probes the precise dividing line for the **possibility** of a stable periodic orbit, allowing design for the lead pair, is therefore whether the leads differ. Identical leads exclude any cycle. Every distinct pair permits one by the [construction](fixed-two.md). With one floating probe the [single-probe potential](../2026-12-20-oscillation/two.md) excludes periodic motion at all settings.

## 2. A global bound independent of probe temperature

Use $c=\pi^2/3$, $f_i=F((E-\mu_i)/T_i)$ with $F(z)=1/(1+e^z)$. Put $f_0$ at the fixed reference state, $d(p,q)=p\log(p/q)+(1-p)\log((1-p)/(1-q))$ and
$$
 \mathcal D=\sum_{i\text{ probe}}\frac{a_i}{2T_0}
                [(\mu_i-\mu_0)^2+c(T_i-T_0)^2].
$$
Its gradient in particle and energy inventories
$X_i=a_i(\mu_i,(\mu_i^2+cT_i^2)/2)$ is $\theta_0-\theta_i$, with $\theta_i=(-\mu_i/T_i,1/T_i)$. Thus with $v=(1,E)^\top$,
$$
 \dot{\mathcal D}=\sum_{i\text{ probe},j}\int
 P_{ij}\,(\theta_0-\theta_i)^\top v\,(f_j-f_i)\,dE .
$$
The product following $P_{ij}$ equals $d(f_j,f_0)-d(f_i,f_0)-d(f_j,f_i)$ by expansion. Sum the first two terms by row and column balance, dropping a nonpositive term at the leads. This gives
$$
 \dot{\mathcal D}\le
 \sum_{j\text{ lead}} n_j\int d(f_j,f_0)\,dE
       -2\sum_{i\text{ probe},j}\int P_{ij}(f_j-f_i)^2\,dE.          \tag{2}
$$
The last bound uses $d(p,q)\ge2(p-q)^2$, by the lower bound four on its second derivative in $p$. All integrals converge by exponential tails, and the lead sum tends uniformly to zero by dominated convergence.

For each $d_0>0$ the second sum without its factor is uniformly bounded below by a strictly positive constant on $\mathcal D\ge d_0$ for all sufficiently close leads. Suppose otherwise. Take a sequence of leads approaching the reference and probe settings with that sum tending to zero. Fix the paths by subselection. If $f_j$ on a path approaches $f_0$ uniformly on $[-R,R]$, then
$\int_{-R}^R P_{ij}(f_i-f_0)^2\to0$ on the next edge. This forces $\theta_i\to\theta_0$. Indeed otherwise along a subsequence the difference of the coefficient vectors has norm at least $\delta>0$. Its normalized direction converges on a further subsequence. The limiting unit affine polynomial vanishes in at most one point. Outside an interval of arbitrarily small length about that point the logit deviations are bounded away from zero. Since the reference logit is bounded there, the occupation deviations too are bounded away from zero. The removed interval can carry less than half the required transmission mass by the common mode bound. This contradicts (1). Thus $f_i\to f_0$ uniformly on the interval. Induction along each path contradicts $\mathcal D\ge d_0$.

Solutions from finite positive-temperature states exist globally. For completeness, the total probe energy in the sea reference at zero is bounded above on finite intervals by the initial total plus the finite incoming absolute excitation energy per time from all leads. This follows from (2) of [the cut proof](../2026-12-20-existence/index.md), which uses only the two sums of $P$. Its equation (5) gives $d(T_i^2)/dt\ge-(n_i/a_i)T_i^2$, preventing any finite-time exit. The field is smooth locally by exponential decay. By (2) above, for sufficiently close leads $\dot{\mathcal D}$ is strictly negative by a uniform margin on $\mathcal D\ge d_0$. Therefore every trajectory enters the sublevel and remains there.

## 3. Local contraction with a common metric

Let $G_i=a_i\int vv^\top f_0(1-f_0)\,dE$ at the reference and $G$ their block diagonal matrix on the probes. This positive matrix is minus the inventory derivative in $\theta$. For a perturbation $w$ in inventory coordinates write $y_i=G_i^{-1}w_i$ at probes and $y_i=0$ at leads. Let $J$ be the inventory derivative of the rate field at the reference. Differentiating the Fermi functions gives by balance
$$
 w^\top G^{-1}Jw=-\tfrac12\sum_{i,j}\int P_{ij} f_0(1-f_0)
                   \big(v^\top(y_i-y_j)\big)^2\,dE .              \tag{3}
$$
The sum includes all terminals. It is uniformly positive before the minus sign on $w^\top G^{-1}w=1$. Otherwise take a converging subsequence of unit vectors and fixed paths. As in Section 2, the limiting affine differences must vanish identically on every path edge by (1). This forces the limiting vector to be zero.

On a common sufficiently small closed ball in the $G^{-1}$ metric about the reference probe inventories, the quadratic form on the left of (3) stays uniformly negative on the unit sphere, now with the derivative at each point in the ball. Indeed differentiation of the rate field to second order is uniformly bounded there by the mode bound and exponential tails, and the lead injection is independent of the probe inventories. Take $d_0$ small enough that the entire sublevel lies in this convex ball. Two trajectories in the sublevel therefore contract exponentially in that metric, by integrating the derivative along their connecting segment at each time.

The sublevel is compact inside the physical domain and invariant. The time-one flow is a strict contraction of this complete set into itself, so it has a unique fixed point. By the semigroup law every later image of that point is again fixed by the time-one map. Hence it is an equilibrium. All other trajectories converge to it exponentially after entry, proving the theorem.

There is no estimate here of the largest quiet neighborhood. Condition (1) identifies one cost of trying to preserve oscillation while the external drive vanishes. In a family approaching equal leads, even after a common rate normalization with bounded mode sums, some required connection must lose its integrated strength on each fixed energy window, possibly along changing cuts.
