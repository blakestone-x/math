# Selection near steady operation and an exact network cooling law

Use the notation and hypotheses of the [grounded-network theorem](network.md). Lead temperatures may differ, and the constant scattering matrix can be directional.

**Proposed refinements.**

1. For any fixed constant voltage vector, a confined future starting at the equilibrium potentials and temperatures is constant. Even initial temperature derivatives of unrestricted size cannot give a second confined solution at that starting state.
2. For all bounded smooth voltage histories sufficiently close in sup norm to any fixed constant voltage vector, the confined whole-line response is unique. On a half-line this holds for any nearby prescribed initial probe potentials and temperatures as well. The selected response depends smoothly on these data in the uniform norm. No smallness assumption on voltage derivatives is needed.
3. Start in the remote past with equal constant voltages, arbitrary fixed positive lead temperatures and a nontrivial smooth compact voltage pulse on any lead transmitting to the probes. A solution agreeing with equilibrium before the pulse cools every affected probe to zero. We give its exact exponential rate. Every confined whole-line solution must already have deviated from equilibrium before the pulse, **at any amplitude**.

## 1. No second confined choice at the equilibrium state

Fix arbitrary constant voltages and take the equilibrium initial probe potentials and temperatures. By the particle equation $\mu=\mu_*$ identically. A confined future converges exponentially to equilibrium by the network theorem. Keep the endpoint terms in its Section 5. Put $f=f_*$, $s_i=u_i/f_i$, $\widetilde K=I-\widetilde P$ and $d_i=m_i'(0)/(B f_i)$. All integrals here run from zero to infinity.

Since $H=m'+Au$ and $u$ agrees at the two ends, equation (2) there gives
$$
        \int(s_i-1)+\frac1{B f_i}\int(m_i')^2=d_i .                 \tag{1}
$$
The storage term in the integrated $z_i^2$ identity vanishes for the same reason. The boundary derivative term in row $i$ is exactly $-f_i^{-1/2}(K m'(0))_i$. The remaining derivative term is nonpositive. Divide by $B f_i^{1/2}$ to obtain
$$
      \int\frac{\sum_j\widetilde K_{ij}(s_j-1)}{\sqrt{s_i}}
                                  \ \ge\ (\widetilde K d)_i .
$$
As in that proof, bound the left by $2\sum_j\widetilde K_{ij}\int(\sqrt{s_j}-1)$, using the missing row weight with value one. Since $\widetilde K^{-1}\ge0$ entrywise this gives $2\int(\sqrt{s_i}-1)\ge d_i$. Subtraction from (1) yields
$$
              \int(\sqrt{s_i}-1)^2+\frac1{B f_i}\int(m_i')^2\le0.
$$
This proves the claim. The initial-velocity terms cancel even without reciprocity.

## 2. Global uniqueness among confined responses to small drives

We explain why no distant confined branches can appear arbitrarily near constant drive and equilibrium initial data. First the uniform bounds from Sections 2–3 of the network theorem hold for **all** confined futures and confined whole-line solutions when voltage magnitudes are bounded and any half-line initial potentials and positive temperatures lie in a fixed compact set. Individual confinement bounds are not used in the resulting constants.

Here are the adaptations. The lower Riccati bound on $H_i$ follows from the impossibility of finite-time blowup on a confined solution. On a half-line, the short initial segment and summed upper estimate apply unchanged. On the whole line, each particular solution has bounded $H$ by its own confinement and the upper Riccati comparison starting one time unit earlier. The summed comparison starting arbitrarily far in the past then gives the uniform upper estimate independent of those individual bounds. Once $H_i$ is bounded above, $u_i$ cannot exceed a sufficiently large threshold, since $u_i'=4u_i((Au)_i-H_i)$ would then give forward finite-time blowup. This replaces the terminal maximum argument.

If the uniform upper bound on $z$ failed, take $M$ as the supremum on a given solution and use points $t_0$ with $z_i(t_0)>3M/4$, taking $M\to\infty$. The normalized Lipschitz bound still holds and gives $Z\ge1/2$ on a uniform preceding interval. The elimination and compactly supported cutoff argument of Section 3 uses no zero derivative at $t_0$. The right cutoff now always runs to zero on the infinite future. This gives the same contradiction and all remaining uniform bounds.

Consider a sequence with voltage histories converging uniformly to a constant and, on the half-line, initial potentials and temperatures converging to their equilibrium values. Every confined solution converges uniformly, including $m'$, to equilibrium. Otherwise recenter at times of a discrepancy bounded below. For bounded times from an initial endpoint take a half-line compact limit without recentering. Otherwise take a whole-line compact limit centered at the discrepancy. The preceding estimates bound both state and velocity and the equations give equicontinuity, so these limits are confined solutions at the limiting constant drive. Their uniqueness, respectively by Section 1 above and the network theorem, contradicts the discrepancy.

Finally the full first-order system in $(\mu,m,m')$ has a hyperbolic linearization $L$ at equilibrium. A bounded forcing $b$ has a unique bounded linear response on the line by exponential convolution on the stable subspace from the past and on the unstable subspace from the future. On a half-line use the same unstable convolution, start the stable convolution at the initial time, and add a homogeneous stable trajectory to set the prescribed initial $(\mu,m)$ exactly. This is possible uniquely by the stable projection isomorphism in Section 6 of the network theorem. The operators are bounded in the uniform norm.

Apply these linear operators to the nonlinear residual after removing the equilibrium linearization. On a sufficiently small uniform ball its state Lipschitz constant is arbitrarily small for sufficiently small voltage perturbations. The forcing at zero and initial perturbations are small as well, so this is a contraction into that ball. This gives a unique small response, smoothly dependent on the data by the implicit function theorem on bounded continuous functions. The compactness argument places every confined solution in the ball, proving global uniqueness in the stated regime.

## 3. Causal cooling after a pulse of arbitrary amplitude

Subtract a common voltage, so the baseline voltages are zero. Take any bounded smooth lead voltage pulse of compact support and set time zero before its onset. Let $f^*=K^{-1}D(T_l^2)_l$ be the equilibrium vector of squared probe temperatures, strictly positive. Then
$$
               \Delta f=f-f^*\ge0
$$
componentwise by the squared voltage terms of the network theorem. It is integrable on the future since the particle dynamics returns exponentially to equilibrium after the pulse.

Call probe $i$ affected if it has a path in the row direction through probe entries of $P$ and one final entry of $D$ to a lead with a nonzero pulse. Equivalently $(\Delta f)_i$ is not identically zero. Indeed, if this function vanished, every square in every row reachable from $i$ would vanish identically by $K^{-1}=\sum_{j\ge0}P^j$. All those probe potentials would have zero derivative by their particle equations and therefore stay zero, forcing all the reached lead pulses to vanish. Conversely, unreachable pulses do not enter the closed particle subsystem of the reachable rows.

Set $Z_i=z_i/(f_i^*)^{-1/4}$, $\kappa_i=\sqrt{B f_i^*}$. Start at equilibrium with no initial temperature derivatives. Then
$$
 \begin{split}
 Z_i''&=\kappa_i^2(Z_i-Z_i^{-3})+b_i Z_i,\\
 b_i&=B(\Delta f)_i+4\sum_j A_{ij} f_j^* Z_j^{-5} Z_j'.
 \end{split}                                                       \tag{2}
$$
The region $Z_i\ge1,\ Z_i'\ge0$ for every $i$ is invariant. On each lower face the corresponding derivative is nonnegative by (2) and $A\ge0$. Thus every $Z_i$ is convex and $b_i\ge0$. Moreover on every existence interval
$$
        \int_0^t b_i
            = B\int_0^t(\Delta f)_i+
                   \sum_j A_{ij}f_j^*(1-Z_j(t)^{-4})\le C .
$$
The linear bound $0\le Z_i''\le(\kappa_i^2+b_i)Z_i$ then gives finite bounds on compact intervals by Gronwall. This proves global existence.

Unaffected probes remain at equilibrium since the corresponding rows form a closed subsystem. Each affected $Z_i$ acquires a strictly positive derivative and then grows at least linearly, so $Z_i^{-4}$ is integrable. For
$$
                       W_i=e^{-\kappa_i t}(Z_i'+\kappa_i Z_i)>0
$$
we have
$$
          |(\log W_i)'|
             \le\kappa_i^{-1}|b_i-\kappa_i^2 Z_i^{-4}|.
$$
Thus $W_i$ tends to a strictly positive finite limit $w_i$. Integrating the defining first-order equation gives $Z_i\sim w_i e^{\kappa_i t}/(2\kappa_i)$. In terms of temperature,
$$
       \boxed{\displaystyle T_i(t)\sim
            \sqrt{f_i^*}\left(\frac{2\kappa_i}{w_i}\right)^2
                       e^{-2\kappa_i t}.}
$$
The exponential rate is independent of all probe storage densities.

Confined whole-line solutions exist by the network theorem. None can agree in full state with equilibrium even at one pre-pulse time when at least one probe is affected, by the initial value problem and the cooling law. A confined whole-line response without the pulse is identically equilibrium. Thus selection of a confined response cannot be causal. The same obstruction applies to an initial derivative rule on the half-line given just the equilibrium initial potentials, temperatures and past drive, since Section 1 forces zero derivative for the undriven future.

## 4. A positive pre-pulse response observable

For an irreducible probe matrix $P$, let $U=\operatorname{diag}(f^*)$. Choose $\lambda>0$ with $\lambda^2$ equal to the spectral radius of $4(\lambda A+B I)U$. This exists by continuity, positivity at zero and at most linear growth of that radius. Let $p$ be a strictly positive left Perron vector. For any fixed nonzero affected pulse shape with scale parameter $\eta$, write $\Delta f=\eta^2 f_2$ exactly by the linear particle equation. The unique confined whole-line response for small $\eta$ has
$$
                    m=m_*+\eta^2 x+O(\eta^4)
$$
uniformly with its first derivative, by Section 2 and evenness of the thermal equation in the scale. The coefficient satisfies
$$
              x''=4A U x'+4 B U x+B f_2 .
$$
Hence $Y=p^T(x'+4 B U x/\lambda)$ satisfies $Y'=\lambda Y+B p^T f_2$. By boundedness,
$$
                 Y(t)=-B\int_t^\infty e^{\lambda(t-s)}p^T f_2(s)\,ds .
$$
This is strictly negative before the pulse. Thus the weighted combination of log temperature deviations and their derivatives with weights $4B p_i f_i^*/\lambda,p_i$ has a strictly positive quadratic coefficient there, since $\log T=-2m$. For equal lead temperatures, $U$ is scalar and the bounded solution of the first-order equation defining $Y$ also gives $p^T x<0$ before the pulse. In this case the weighted log temperature itself rises to quadratic order at each fixed pre-pulse time.

These statements concern the continuum thermal-clock equations with no frequency cutoff. This is an AI-assisted mathematical derivation for independent review.
