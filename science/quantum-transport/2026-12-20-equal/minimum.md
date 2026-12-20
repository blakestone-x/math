# Sharp minimum with vanishing high-energy lead-to-probe transmission

Within the class where transmission **from external leads into probes tends to zero as $|E|\to\infty$**, two determinant poles are necessary and sufficient for bistability. Sufficiency is the first [two-resonance example](binary.md), with no direct lead-to-lead path. Necessity holds also for directional scattering, any finite numbers of channels and positive-temperature Fermi probes, and arbitrary positive-temperature Fermi leads.

In fact for a connected device of determinant degree one under this condition, all probes at equilibrium have the same distribution. It is explicitly determined by two weighted moments of a mixture of the leads. The equilibrium attracts every finite positive-temperature initial probe state under constant-density inventory dynamics. The rate can depend on the initial bounded set.

Here transmission always means a probability. The scattering matrix is square rational inner in the upper half-plane with finite unitary limit at infinity. We count the poles of its determinant with multiplicity. Reservoirs may have multiple channels, all at that reservoir's Fermi state. Connectivity means that every probe lies in a component meeting a lead, after grouping all channels at a common reservoir and ignoring edge direction. Edges have nonzero transmission on a set of positive measure. The result imposes no restriction on direct transmission between external leads or on static probe-to-probe mixing.

## One effective source

A rational inner matrix with determinant of degree one has the form
$$
 S(E)=S_\infty\left(I+\frac{-2i\gamma}{E-c+i\gamma}vv^*\right),\qquad
 \gamma>0,\quad v^*v=1.
$$
Indeed the determinant has a simple zero at $c+i\gamma$. Choose a unit right null vector there and divide out on the right the displayed factor. The possible upper pole of the quotient cancels by the null-vector condition. The resulting rational inner matrix has constant nonzero determinant and hence is constant. To see this last step, its inverse is analytic in the upper half-plane by the determinant and equals its conjugate reflection across the real line by rational continuation. The matrix thus has no finite poles and is bounded at infinity. This also handles degree zero.

Write $P_{ij}$ for the sum of $|S_{ab}|^2$ over channels $a$ in reservoir $i$ and $b$ in reservoir $j$. Its row and column sums at $i$ are the same channel count $n_i$. With $u=S_\infty v$, the vanishing background condition forces
$$
 P_{ih}(E)=4\gamma^2 A_i B_h L(E),\quad
 A_i=\sum_{a\in i}|u_a|^2,\quad B_h=\sum_{b\in h}|v_b|^2,\quad
 L(E)=\frac1{(E-c)^2+\gamma^2}
$$
for every probe $i$ and external lead $h$. Whenever some probe is coupled to a lead, $\sum_h B_h>0$. This follows also for apparently one-way couplings, since the row and column sums force equality of total fluxes across any cut. Define
$$
 m(E)=\frac{\sum_h B_h f_h(E)}{\sum_h B_h}.
$$
We show there is a unique positive-temperature Fermi state $f_*$ satisfying
$$
 \int_{\mathbb R} (1,E)L(E)(m(E)-f_*(E))\,dE=0.
$$

Fix the weighted particle integral $N=\int Lm$, strictly between 0 and $\int L$. At each slope $s>0$ a unique intercept $a(s)$ makes $f_s=(1+e^{a(s)+sE})^{-1}$ have this same integral, by strict monotonicity and dominated convergence. Its weighted energy relative to $b(E)=\mathbf1_{E<0}$,
$$
 W(s)=\int E L(E)(f_s-b)\,dE,
$$
is finite and strictly decreasing. For two slopes the difference between their Fermi curves has one crossing. Subtract that crossing energy from $E$ in the integral and use equal masses to obtain strict decrease. Continuity follows from the implicit function theorem and exponential tails locally in $s$.

As $s\downarrow0$, the intercept converges by monotonic bracketing to the logit of $N/\int L$. The integrand is nonnegative and Fatou's lemma gives $W(s)\to\infty$ from the logarithmically divergent tails of $|E|L(E)$. As $s\to\infty$, the chemical potential $-a(s)/s$ converges to the unique $\mu$ with $\int_{-\infty}^\mu L=N$. Indeed any two fixed chemical potentials strictly bracketing $\mu$ bracket the required mass for all large slopes. The limiting energy is that of $\mathbf1_{E<\mu}$, by uniform exponential tails away from a bounded interval. This energy is strictly below that of $m$, by subtracting $\mu$ in the equal-mass comparison. The intermediate value theorem now gives precisely one $f_*$.

Consequently replacing **every** lead state by $f_*$ leaves both particle and energy currents at **every** probe unchanged, at all probe settings. Only the probe equations are asserted invariant. The external currents can change.

## Uniqueness and global attraction

In this equivalent probe system put $\ell_i=(E-\mu_i)/T_i$, $f_i=(1+e^{\ell_i})^{-1}$, and
$$
 j_i(E)=\sum_j P_{ij}(E)(f_i-f_j).
$$
The lead logits are all $\ell_*$. For $\phi(p)=p\log p+(1-p)\log(1-p)$ one has $\phi'(f_i)=-\ell_i$ and $\phi''\ge4$. At each energy, equal row and column sums give
$$
 \sum_i (\ell_*-\ell_i) j_i
 =\sum_{ij}P_{ij}\phi'(f_i)(f_i-f_j)
 \ \ge\ 2\sum_{ij}P_{ij}|f_i-f_j|^2.
$$
This is the supporting-line inequality with the quadratic remainder. The left side integrates to zero at full balance since its probe multipliers are affine and lead multipliers vanish. Each nonzero edge therefore joins identical Fermi distributions. Connectivity forces all probes to equal $f_*$. Conversely this common state solves the equivalent equations.

For dynamics take any fixed positive density $d_i$ per probe. The inventory vector is
$$
 d_i\left(\mu_i,\frac{\mu_i^2}{2}+\frac{\pi^2T_i^2}{6}\right)
$$
relative to the sea $b$, and its derivative is $-\int(1,E)j_i$. Consider
$$
 D=\sum_{i\ \mathrm{probe}}\frac{d_i}{2T_*}
 \left[(\mu_i-\mu_*)^2+\frac{\pi^2}{3}(T_i-T_*)^2\right].
$$
Direct differentiation and the preceding inequality yield
$$
 -\dot D=\int\sum_i(\ell_*-\ell_i)j_i\,dE
 \ \ge\ 2\int\sum_{ij}P_{ij}|f_i-f_j|^2\,dE.
$$
Thus all chemical potentials and temperatures remain bounded. No positive temperature reaches zero in finite time. Indeed $(E-\mu_i)(f_j-\mathbf1_{E<\mu_i})\ge0$ and $\int(E-\mu_i)(f_i-\mathbf1_{E<\mu_i})=\pi^2 T_i^2/6$ imply
$$
 \frac{d}{dt}T_i^2\ge -\frac{n_i}{d_i} T_i^2.
$$
Together with local smoothness for positive temperatures this proves global existence.

On each bounded sublevel of $D$, including its zero-temperature boundary, the rightmost dissipation integral extends continuously by replacing a zero-temperature Fermi curve with its step. This follows by dominated convergence using uniform tail bounds and ignoring finitely many jump points. Each nontrivial rational edge has positive transmission almost everywhere, so the integral vanishes only at the common positive-temperature state. Near that state its quadratic term is positive definite. It is the same integral applied to squared differences of the first variations of $f_i$, each equal to a common strictly positive weight times an affine function of $E$, with zero variation at the leads. Connectivity makes simultaneous zero variation on all edges possible only for the zero parameter perturbation. Taylor expansion under the integral is justified by exponential tails. Compactness therefore gives $-\dot D\ge c D$ for some $c>0$ on the initial sublevel, proving exponential convergence.

A component of probes isolated from the leads has a continuum of common equilibria. The same supporting-line argument with any common reference forces every equilibrium on that component to be common, so no such equilibrium is locally attracting in the full state space. Degree zero with the prescribed vanishing transmission has only isolated probe components. This completes the minimum claim. The proof does not establish minimality with arbitrary nonzero lead-to-probe backgrounds.
