# Arbitrarily weak reciprocal couplings suffice

Use the [two-probe model](../2026-12-19-bistability/roots.md) and [many-state construction](many.md). Take one mode in each lead and each probe. A lead state is its temperature and chemical potential. Both temperatures are positive. The scatterer is fixed and elastic, with symmetric amplitudes, analytic and contractive in the upper energy half-plane and unitary on the real line. A stable state means a locally exponentially attracting equilibrium of the instantaneous flat-density inventory law. Attraction of the indicated stable states also holds for any smooth symmetric positive definite storage matrix in the logit coordinates.

**Proposed theorem.** Fix any two distinct lead states, any integer $n\ge1$ and any $0<\alpha<1$. There is such a rational four-port with at most $n+4$ simple determinant poles satisfying
$$
       \sup_{E\in\mathbb R}\max_i \sum_{j\ne i}|S_{ij}(E)|^2 <\alpha .
$$
It has at least $n$ stable equilibria and at least $n-1$ other regular equilibria with one unstable direction. If the lead temperatures differ, both probe temperatures at all these equilibria can be kept strictly between the lead temperatures.

If the temperatures and the chemical potentials **both** differ, one further pole suffices to give the $n$ stable equilibria pairwise distinct powers, with any prescribed number of them generating and the rest consuming power. All draw positive heat from the hot lead. If the bias can be chosen, all $2n-1$ indicated equilibria can also be kept strictly within the lead ranges for both quantities. This last inclusion uses the bias allowed in the earlier construction.

Thus even a uniform smallness condition on **every transmission probability**, including inter-probe transmission, gives no universal finite bound on the number of stable equilibria for a pair of probes. The determinant degree may grow. The direct comparison at identical lead states is uniqueness, assuming each probe connects to a lead by a path of contacts of positive measure.

## 1. Keeping the bias fixed

For the stronger power statement first take $T_H>T_C$ and $\mu_C>\mu_H$. Put $E_0=(\mu_C+\mu_H)/2$ in the [scaled construction](many.md). In Section 2 of that proof replace its fixed $\delta$ by
$$
             \delta_N=(\mu_C-\mu_H)/(2sN).
$$
Here $s$ scales the temperatures and is strictly between the lead temperatures. For large $N$ the bracketing inequalities still have fixed strict slack. Keep $\eta$ sufficiently small for temperature inclusion, with no condition on the probe potentials. The two asymptotic estimates of Section 5 hold with $\delta_N$ in the exponent. Indeed the logit gaps divided by $N$ stay bounded below by a positive constant at each pinning energy. Taking the ratio between the two hot fractions cancels the common $\delta_N$ term. The limiting logarithmic derivatives, and hence the strict ordering of hot currents, are unchanged. Use the regular perturbation in Section 6 small enough to preserve the order.

For $\mu_C<\mu_H$ first solve the problem at potentials $-\mu_C,-\mu_H$ with the same assignment of leads. Change every potential and energy to its negative and replace $S(z)$ by $\overline{S(-\bar z)}$. The occupation is complemented, so particle currents reverse and energy currents, heats and output power are preserved. The new poles are the reflected lower poles. The transformation of logit coefficients and moment vectors is by the same diagonal sign matrix, so the stability properties persist.

## 2. Converting the construction to simple poles

Fix every parameter through the pinning separation $h>0$ in the point-mass construction. Use the physical energy variable. Each internal contact has weight $w>0$ on a pair. Each external contact has positive weights $p,q$ from a single probe to the two leads. There are $n$ distinct internal energies and four distinct external energies. For a parameter $0<d<1$ put $b=(1+d)/2$. At each energy define one nonnegative row $X$ with unlisted coordinates zero.

* At a two-port contact put $bw/d,bw$ on its two ports.
* At an external contact put $b(p+q)/d$ on its probe, $bp$ on $H$ and $bq$ on $C$.

The limiting pair weights $2X_iX_j/\sum_l X_l$ are exactly the specified probe weights. At each external site there is an additional direct lead weight $d\,pq/(p+q)$. This extra contact leaves both probe equations untouched. It shifts the lead observables by the same amounts at every equilibrium.

In the power statement, before adding a compensating pole, all the external energies lie below $\mu_H$ with $f_H<f_i$ for the attached probe and $f_H<f_C$. Thus the extra lead weights preserve the strictly negative hot particle currents and positive heat inputs. Choose a distinct energy $x_0$ above $\mu_H$, above the lead occupation crossing and away from all the other centers. One two-port contact there gives any desired nonnegative additive current by varying its weight $w_0$ since $f_H(x_0)>f_C(x_0)$. The ordering is strict. Choose the current strictly between consecutive compensation thresholds, below all, or above all. The added heat is nonnegative. For a vanishing weight omit the contact.

For the resulting $m\le n+5$ rows use physical centers $x_j$ and a new positive scale $\lambda$. Set
$$
 V_{ji}=\sqrt{\lambda X_{ji}/(2\pi)},\qquad
 S(z)=I-2i V^\top(zI-\operatorname{diag}(x_j)+iVV^\top)^{-1}V .
$$
By [the scattering calculation](../2026-12-19-bistability/rational.md) this is symmetric rational inner. Its determinant has $m$ simple lower poles for small $\lambda$, since each pole is $x_j-i\lambda\sum_l X_{jl}/(2\pi)+O(\lambda^2)$ at a distinct real center. No additional channels or coherent time dependence are used.

For fixed $d$ and the fixed finite list, the [single-row limit](../2026-12-19-bistability/split6.md) gives convergence of the moments divided by $\lambda$, and their first derivatives on compact state neighborhoods, to the point-mass model above. To recall the estimate, isolate each center in a fixed disjoint interval. The other rows perturb the real Cayley matrix by $O(\lambda)$ and its unitary by at most twice that norm. The isolated off-diagonal amplitudes are $O(\lambda/(\lambda+|E-x_j|))$. Thus the integrated probability correction is $O(\lambda^2\log(1/\lambda))$ there. Outside those intervals the off-diagonal probabilities are $O(\lambda^2/(1+E^2))$. The occupation differences and first derivatives with their energy factors have uniform exponential tails. This proves the convergence including every lead observable used here.

## 3. Uniform coupling bound and persistence

For one isolated row the fraction of its total coupling weight at the dominant port is $1/(1+d)$. At each other port it is at most $d/(1+d)$. At a port with fraction $p$ the total probability going elsewhere is
$$
 4p(1-p)\frac{\gamma^2}{(E-x_j)^2+\gamma^2},
 \qquad \gamma=\lambda\sum_l X_{jl}/(2\pi).
$$
Its supremum is at most $4d/(1+d)^2$. Take $d<\alpha/8$ before choosing the compensating weight. The uniform amplitude comparison on each interval, including its center by continuity, and the off-interval bound now imply the desired strict uniform limit on leakage for sufficiently small $\lambda$.

Regular roots persist under this continuously differentiable convergence, by applying the fixed inverse of the limiting Jacobian to the residual and using contraction on a small closed ball about each root. Take disjoint balls. The strict stability and saddle tests persist by continuity, including the positive definite symmetric part at each sink. Powers and heats divided by $\lambda$ retain all prescribed strict signs and separations for sufficiently small positive $\lambda$. Each example is one fixed device at one fixed set of lead parameters.

This weak transmission is simultaneous for the leads and probes. The ratio of the probe-to-probe influence to the restoring influence of the leads need not go to zero. The argument supplies no lower bound on delivered power or on equilibration rates. At the final limit both can tend to zero. The reflection phases can still wind rapidly. Uniform smallness of all off-diagonal probabilities is a different hypothesis from smallness of the full complex scattering matrix relative to identity.
