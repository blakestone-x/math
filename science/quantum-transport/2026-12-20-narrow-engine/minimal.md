# A sharp probe threshold for sustained power

## 1. Comparing long-time outputs with every stationary bias

An oscillating four-terminal example answers an operating question only if its extra internal freedom matters. Here is a minimality statement which also treats unbounded probe temperatures. It uses the [instantaneous inventory model](../2026-12-20-existence/index.md). Assume fixed lead temperatures, fixed lead potentials during a run, a fixed measurable unitary scatterer independent of state, arbitrary finite channel counts, and a constant positive probe density of states. The two-lead comparison below allows every pair of lead potentials for the same scatterer.

Call the experiment balanced in the long-time mean if the particle and energy inventories of each floating reservoir change by $o(t)$ up to time $t$. A bounded orbit satisfies this. No periodicity, convergence or uniform bounds on temperatures are required in this definition.

**Proposed theorem.** With at most one floating Fermi probe, every such run has a limiting pair of mean outputs $(Q,P)$ in the closure of the equilibrium outputs of the same device. In fact the instantaneous lead currents themselves converge, and one can approach their limits by equilibria whose lead potentials tend to the original potentials. Directional scattering is allowed. With two probes the [reciprocal example](narrow.md) beats even the closed convex hull of steady powers at all lead potentials. Thus the minimum is exactly two, including for reciprocal rational inner scatterers of unrestricted finite degree.

This statement is about the unrestricted steady power supremum. Closure alone need not imply a finite equilibrium at a prescribed heat or the original voltage. The proof below strengthens the one-probe [gradient argument](../2026-12-20-oscillation/two.md) and [inversion dynamics](../2026-12-20-existence/inversion.md). The related [Shastry–Stafford criterion, Theorem 3](https://arxiv.org/abs/1603.00096) concerns finite steady solutions. We need to handle a trajectory whose only limiting occupation occurs at infinite temperature.


## 2. Convergence without tail or support assumptions

The no-probe case is immediate. Write $p_j(E)$ for transmission from fixed lead $j$ to the probe and $p=\sum_jp_j$. If $p$ vanishes almost everywhere the probe is isolated by the equal row and column sums. Otherwise it is positive on a set of positive measure. The one-probe argument works for any finite number of leads. Put
$$
 \theta=(\alpha,\beta)=(-\mu/T,1/T),\quad u=(1,E),\quad
 f=F(\theta\cdot u),\qquad F(z)=(1+e^z)^{-1}.
$$
Write $X=a(\mu,(\mu^2+cT^2)/2)$ for the inventory vector, with $c=\pi^2/3$ and density $a>0$. The entropy is $S=acT$ and $dS=\theta\cdot dX$. Define the convex function
$$
 \Phi(\theta)=\sum_j\int p_j
 \left[f_j\log\frac{f_j}{f}+
       (1-f_j)\log\frac{1-f_j}{1-f}\right]dE .
$$
Use its integral value, possibly infinite, also at $\beta=0$. Nonnegativity gives lower semicontinuity by Fatou. On $\beta>0$ exponential tails on compact subsets justify integration and differentiation, and
$$
 \dot X=\nabla\Phi=\sum_j\int u p_j(f_j-f),\qquad
 D^2\Phi=\int uu^T p f(1-f).
$$
The function is strictly convex between any distinct points of finite value, since their affine logits differ almost everywhere and the scalar integrand is strictly convex in logit. It is coercive. Indeed on a bounded interval of positive contact mass the lead occupations are uniformly separated from zero and one. The divergence there dominates a positive constant times $|\theta\cdot u|$ minus $\log 2$, before multiplication by contact weight. The integral of $p|\theta\cdot u|$ on that interval defines a norm. This gives a unique minimizer on the closed half-plane.


The matrix $D_\theta X=-a\int uu^T f(1-f)$ is negative definite, so $\Phi$ decreases along trajectories. Coercivity bounds $\alpha,\beta$, in particular bounding $T$ away from zero. For any fixed interior $\theta_0$ let
$$
 H_{\theta_0}(X)=\theta_0\cdot X-S+\text{constant},
$$
where the constant sets the minimum to zero. This is a coercive positive quadratic up to linear and constant terms in $\mu,T$. By convexity
$$
 \dot H_{\theta_0}
   =(\theta_0-\theta)\cdot\nabla\Phi(\theta)
   \le\Phi(\theta_0)-\Phi(\theta).
$$
This also prevents finite-time escape and proves global existence by the smooth interior equations. Integrating and using monotonicity gives
$$
 \Phi(\theta(t))\le\Phi(\theta_0)+H_{\theta_0}(X(0))/t.
$$
The interior infimum equals the closed minimum by taking segments from the minimizer to any interior point. Hence the potential tends to its minimum. Boundedness, lower semicontinuity and uniqueness show $\theta(t)\to\theta_*$, the minimizer.

If $\beta_*>0$, this is the unique finite equilibrium. Convergence is exponentially fast once nearby, since the linearization in logit coordinates is the product of a negative definite and a positive definite symmetric matrix and is similar to a negative definite symmetric matrix. Every lead current converges by dominated convergence. This includes the hot heat with its energy weight.

## 3. What happens on the boundary?

Suppose instead $\beta_*=0$, and put $m=F(\alpha_*)\in(0,1)$. Finiteness of $\Phi$ at this constant occupation implies $\int p<\infty$ since each divergence is bounded below on both distant tails. In fact
$$
                        \int |E|p(E)\,dE<\infty .
$$
To see this, move vertically from $\theta_*$ towards $\beta=1$. The scalar difference quotients of the divergence decrease pointwise as $\beta\downarrow0$ to $E(f_j-m)$. The quotient at one is integrable with the contact weights. Subtracting from it and using monotone convergence shows that an infinite first moment would give right derivative $-\infty$, since both tails have strictly negative limiting sign. That contradicts minimality.


Set $B=\int p$ and $\tau=B^{-1}\int E p$. Differentiating at the boundary now gives
$$
 Bm=\sum_j\int p_j f_j,\qquad
 A=\sum_j\int(E-\tau)p_j f_j\ge0.
$$
By dominated convergence $\dot X\to(0,A)$, so $X(t)/t\to(0,A)$. This gives a trichotomy for arbitrary bounded spectra. In the finite first moment case the constant occupation minimizing on the boundary is the above mass average. The sign $A<0$ excludes it as a global minimizer. For $A\ge0$ the supporting-plane inequality makes it a global minimizer. Consequently $A>0$ gives linear energy accumulation, $A=0$ gives sublinear accumulation with $T\to\infty$, and $A<0$ gives convergence to the finite equilibrium. Infinite first moment always gives a finite equilibrium. In particular the claim about balanced runs needs only the critical case $A=0$ at the boundary.

At $A=0$ all lead currents converge to those computed using occupation $m$. Indeed transmission from the probe to any lead is bounded by $p$ by unitarity, also for directional scattering. Its first moment is integrable. The other lead contributions involve only fixed Fermi differences. Although this limiting probe occupation is constant, the balances hold exactly in the limit.

## 4. Approximating the critical output by physical steady states

At $A=0$, at least one individual chemical potential has
$$
           \partial_{\mu_j}A=\int(E-\tau)p_j
                  \frac{f_j(1-f_j)}{T_j}>0.
$$
Indeed with $w_j=p_j f_j(1-f_j)/T_j$ the ratio $p_j f_j/w_j=T_j/(1-f_j)$ on the support decreases strictly in $E$. Comparing to its value at $\tau$ shows
$$
 \int (E-\tau)p_j f_j
   < \frac{T_j}{1-f_j(\tau)}\partial_{\mu_j} A
$$
for each nontrivial contact. If all derivatives were nonpositive the sum would be strictly negative. Thus an arbitrarily small decrease of one lead potential makes $A<0$.


The resulting equilibria converge in logits to $(\alpha_*,0)$. For example the coercivity constants stay uniform under this small perturbation. Potential values at a fixed interior point remain bounded by uniform Fermi tails. Any limit of minimizing logits minimizes the original function, by Fatou on the moving minimizers and continuity of the objective at each fixed interior comparison point. Uniqueness identifies the limit. The same dominated convergence argument now gives convergence of all lead currents, hence also heat and power. This proves the closure claim. In the two-probe example both inventories are periodic and thus balanced in the required sense, proving sharpness.

This argument requires fixed leads during each run and fixed, state-independent transmissions. A constant occupation at infinity is used only to take limits. Linear energy storage in the case $A>0$ is excluded from the performance comparison because it changes the energy balance by a nonzero rate.
