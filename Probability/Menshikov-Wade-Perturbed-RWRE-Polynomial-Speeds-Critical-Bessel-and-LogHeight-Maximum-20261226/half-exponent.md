# Critical half-exponent perturbed random walk: reflected diffusion in logarithmic Brownian potential

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `b6b20d60fba04214ea427911fde53cf1fc66c474c250b91cc06855f0a4274f37`. No external peer review or settled priority.

Independently internally audited companion to Menshikov–Wade weak SRW perturbation program (parent exact 17154B SHA80a6301b9bd8a93db10e3161c4ec9cc9188fac9a9ae485013159e12b36a61257). Same program, no additional named-conjecture count. Source arXiv:math/0608697v2 §2.2 Eq12–13, Theorem7 treats symmetric α<1/2, §2.3 predicts SRW-like for α>1/2; the α=1/2 boundary is not treated by that theorem. We identify an annealed functional limit and law of random quenched kernels, show it is not ordinary reflected Brownian motion and no quenched full limit in probability of environments. This complements all previous weak-perturbation predictions, but does not claim a.s. pathwise speed or local limit theorem at this boundary.

Prior: classical diffusion in random potentials and Stone, *Limit theorems for random walks, birth and death processes, and diffusion processes*, Illinois J. Math. 7 (1963), 638–660, generalized diffusion construction and invariance principle. Brox, *A one-dimensional diffusion process in a Wiener medium*, Ann. I.H.P. 22 (1986), stochastic environment diffusion. Ramírez–Rider, *Diffusion at the random matrix hard edge*, arXiv:0803.2043, Eq(1.3), explicitly give a closely related logarithmic Brownian stochastic-Bessel speed and scale pair; we state the coordinate correspondence below, not claim the random continuum diffusion itself is unknown. Distinct here is emergence from the exact Menshikov–Wade spatially vanishing perturbation, including the reflecting zero boundary, random quenched-kernel convergence and diffuse-limit distinction. Direct conventional source/critical-half/logarithmic-potential/Stone search did not identify this exact RWRE scaling result, priority provisional. No external edits.

## 1. The theorem

Take the parent reflected nearest-neighbor chain X_t on Z_+ with p_n for left, q_n=1−p_n for right, holding at0 p0=q0=1/2, and bounded iid Y_n with **mean zero**, variance σ²>0. Let α=1/2, so outside finitely many clipped sites \(p_n=1/2+Y_n/\sqrt n\). Symmetric Y is included, but symmetry not required. Set \(V_n=\sum_{i=1}^n\log(p_i/q_i)\), V_0=0.

On an independent probability space take two-sided standard Brownian motion B^e(r), r∈R, with independent positive/negative arms and B^e(0)=0. Define the random potential \(U(x)=4\sigma B^e(\log x)\), x>0. For every realized U define the reflected diffusion on [0,∞) starting from zero with continuous strictly increasing scale
\[
 S(x)=\int_0^x e^{U(y)}\,dy
\]
and speed measure
\[
 m(dx)=2 e^{-U(x)}\,dx.
\]
The construction and boundary convention are specified below. Its formal interior generator is \(\frac12 e^{U(x)}\frac d{dx}(e^{-U(x)}\frac d{dx})\), interpreted through scale and speed since U not differentiable.

Under the annealed law (sample environment and then the chain),
\[
 (X_{\lfloor N^2 t\rfloor}/N)_{t\ge0}\Longrightarrow (Z_t)_{t\ge0}
\]
in local Skorohod topology with continuous limit, where first U is sampled and then the above reflected diffusion Z is run conditionally on U. In fact the random quenched path-law kernels \(K_N(\omega)=\mathcal L_\omega((X_{\lfloor N^2t\rfloor}/N)_{t\ge0})\) converge **in distribution** as random probability measures to \(K(U)=\mathcal L((Z_t)_{t\ge0}\mid U)\). The latter random measure is nonconstant, and K_N has no limit in probability on the original environment probability space (hence no almost-sure quenched full path-law limit). The annealed limiting process is not ordinary reflected Brownian motion if σ²>0. Its hitting time \(\tau_1=\inf\{t:Z_t=1\}\) is finite almost surely and
\[
 \mathbb E[\tau_1]=
 \begin{cases}
 (1-8\sigma^2)^{-1},&8\sigma^2<1,\\
 +\infty,&8\sigma^2\ge1.
 \end{cases}
\]
The original discrete chain is null recurrent (as also known for symmetric case). No assertion of a quenched fixed-environment CLT or moments of the discrete rescaled hitting time (weak convergence need not interchange moments).

## 2. Environment convergence in logarithmic space

The Taylor expansion as in parent is
\[
 \zeta_i:=\log(p_i/q_i)=4Y_i/\sqrt i+O(i^{-3/2})
\]
uniformly for large i. The remainder is absolutely summable (even without symmetry). For finitely many small i all clipped probabilities are uniformly elliptic. The independent \(\zeta_i\) satisfy
\[
 |E\zeta_i|\le C i^{-3/2},\quad
 |\zeta_i-E\zeta_i|\le C/\sqrt i,\quad
 \operatorname{Var}\zeta_i=16\sigma^2/i+O(i^{-2})
\]
after enlarging C for small i. In particular \(V_n=o(\log n)\) almost surely: the centered series \(\sum_i(\zeta_i-E\zeta_i)/\log(i+1)\) has summable variances and converges almost surely; Kronecker lemma gives the result, since means summable. This also shows the discrete chain null recurrent by parent scale and speed, as both Σ e^{V_i} and Σ e^{-V_i}/q_i diverge.

Let \(U_N(x)=V_{\lfloor Nx\rfloor}-V_N\) for x≥0, using linear interpolation at gridpoints when appropriate. On any compact [ε,R]⊂(0,∞), independent centered triangular-array increments have maximum O(1/√(εN))→0 and cumulative variance between physical positions x<y tends to \(16\sigma²\log(y/x)\). Means sum to o(1) there. The functional martingale CLT for independent infinitesimal arrays, or the independent-increment Lindeberg FCLT with this continuous deterministic variance clock, yields joint convergence in C on compact subsets of (0,∞) to U=4σ B^e(log x). The x<1 and x>1 arms are independent by the disjoint underlying increments, and the negative-side sign from subtracting V_N has identical Brownian law. Interpolation changes jumps by at most O(N^-1/2) on each such compact; hence no topology issue. The conclusion is local convergence on (0,∞), not a uniform assertion of U_N near zero.

## 3. Scale and speed convergence including the reflecting endpoint

Define piecewise linear strictly increasing \(S_N\) by its grid point values
\[
 S_N(n/N)=\frac1N\sum_{i=0}^{n-1} e^{V_i-V_N},\quad S_N(0)=0,
\]
and speed measure
\[
 m_N=\frac1N\sum_{i\ge0} \frac{e^{V_N-V_i}}{q_i}\delta_{i/N}.
\]
Because V_i=o(log i) a.s., each S_N tends to infinity at infinity, each m_N is locally finite, and all lattice gaps and atoms strictly positive. On compact subsets away from0 the convergence of U_N in §2, Riemann sums and q_i→1/2 immediately imply local scale differences and speed weak convergence. The following separate bound controls the endpoint.

For any fixed small p∈(0,1), by Hoeffding lemma applied to the independent centered ζ_i, \(\mathbf E\exp[\theta(\zeta_i-E\zeta_i)]\le \exp(C\theta²/i)\). Reversing the sequence within [l+1,N], and using the L² nonnegative-submartingale maximal inequality for the exponentials of centered partial sums (in both signs), yields
\[
 \mathbf E\exp\!\left(p\max_{l\le i\le N}|V_i-V_N|\right)
 \le C_p\exp\!\left(C'p²\sum_{i=\max(1,l)}^N i^{-1}\right)
 \le C_p (N/(l\vee1))^{C'p²}. \tag{1}
\]
Constants independent N,l. More explicitly, the deterministic mean part is bounded by its globally summable total, and the L² norm of the maximum of exp(p centered reversed sum) is at most twice that of its terminal exponent, giving exp(C'p² harmonic sum) after taking square roots. The extra finite i=l term only enlarges the bound.

Partition integer indices 1≤i≤N into dyadic physical blocks \(N2^{-(j+1)}<i\le N2^{-j}\), j≥0 (unimportant equality assigned to adjacent block). Nonempty blocks have j≤log₂ N+O(1); integer count divided by N is at most C2^-j, including the final block. For such a block, let \(B_{N,j}^{\pm}=(1/N)\sum_i e^{\pm(V_i-V_N)}\). Using (1) with l the lower endpoint rounded down (and at least0) gives
\[
 E[(B_{N,j}^{\pm})^p]\le C_p2^{-jp}\,2^{C''p² j},
\]
since N/(l∨1)≤C 2^j also for the final small block. Choose p so small that η=p−C''p²>0. The i=0 atom/scale increment separately satisfies \(E[(N^{-1}e^{\pm(V_0-V_N)})^p]\le C_p N^{-\eta'}\) for some η'>0 by (1) at l=0; choose same p small enough. Consequently by subadditivity of the p-th power on nonnegative sums, uniformly in N sufficiently large for J with N≥2^J,
\[
 E\left[\left(\frac1N\sum_{0\le i\le N2^{-J}}e^{\pm(V_i-V_N)}\right)^p\right]
 \le C 2^{-\eta_0J}\quad(\eta_0>0). \tag{2}
\]
The q_i reciprocal is uniformly bounded by ellipticity, so the same bound applies to corresponding m_N mass. The one interpolated scale interval at the cutoff is covered by choosing the neighboring dyadic cutoff (or one extra lattice cell, absorbed by the same upper sum). Thus as δ↓0, limsup_N of probability the scale S_N(δ) or speed m_N([0,δ]) exceeds any fixed ε>0 tends to zero.

In the limit almost surely U(x)=o(|log x|) as x↓0 or x→∞ by the Brownian strong law. Hence both e^{±U(x)}=x^{o(1)} near either endpoint: integrable near0; integrals to∞ infinite. In particular S,m are finite on compact sets including0, S strictly increasing continuously from0 onto [0,∞), m gives positive density on (0,∞), no mass at0.

Combine away-zero convergence with (2) and these endpoint integrals via the usual converging-together argument: replace scale integral over [0,δ] by zero, and test speed measures only on [δ,∞), obtaining local functional/vague convergence for each δ, while all errors on compact scales/test functions are bounded by the discarded mass. Then let δ↓0. Thus
\[
 (S_N,m_N)\ \Longrightarrow\ (S,m)
\]
jointly in locally uniform scale and vague Radon-measure topologies on [0,∞). These are Polish spaces (or embed the scales as continuous functions with local-uniform topology and measures as nonnegative locally finite Radon measures), so for proof of kernel convergence we may realize these pairs on a common probability space with almost-sure convergence by Skorokhod representation.

## 4. Natural scale and Brownian time-change, including zero

This is the classical Stone construction, with normalization explicit. Write \(\tilde m_N=(S_N)_*m_N\) and \(\tilde m=S_*m\). On any deterministic convergent realization above, inverse scales converge locally uniformly by strict continuity and unboundedness of limiting S. The pushed-forward measures converge vaguely: for a compactly supported continuous natural-scale test φ, φ∘S_N has support contained in one fixed physical compact for all large N (choose R with S(R) beyond support); there φ∘S_N→φ∘S uniformly, and m_N masses on this compact bounded by vague convergence and a larger compact test. Then vague convergence against φ∘S proves the assertion.

Let R_s=|B^w_s| be an independent standard reflected Brownian motion (walk noise), started0, with jointly continuous occupation local times \(\ell_s(z)=L_s^{B^w}(z)+L_s^{B^w}(-z)\) for z≥0; this gives \(\ell_s(0)=2L_s^{B^w}(0)\) and \(\int_0^\infty\ell_s(z)\,dz=s\). Define
\[
 A_N(s)=\frac12\int_0^\infty \ell_s(z)\tilde m_N(dz),\quad
 A(s)=\frac12\int_0^\infty \ell_s(z)\tilde m(dz).
\]
Use generalized inverse \(\theta_N(t)=\inf\{s:A_N(s)>t\}\), taking the right-continuous time-changed path; similarly θ for A. The atomic measure construction produces a nearest-neighbor continuous-time chain on the natural grid \(z_i=S_N(i/N)\). In this normalization, for an interior site with left gap l and right gap r and speed atom m_i, jump rates are \(1/(lm_i)\) left and \(1/(rm_i)\) right. At0 with only right gap r the rate is \(1/(rm_0)\). To check constants independently: for interior Brownian started at z_i, first hitting z_i−l or z_i+r occurs right with probability l/(l+r) and expected occupation local time at z_i until this exit is 2lr/(l+r) (standard killed Brownian Green formula). The local time up to exit is exponential by strong Markov at inverse local time before the exit (memoryless, since at that inverse local time the starting state is z_i); its exit direction is independent of this exponential amount by the same Markov argument (conditional direction probabilities remain constant at each inverse local time before exit). Multiplying expected local time by m_i/2 gives mean holding time m_i lr/(l+r), hence the rates. At0 reflected Brownian exits to r with certainty and expected \(\ell(0)\) until exit is 2r (ordinary BM killed at ±r has E L^0=r); memoryless same proof, so mean holding r m_0. This verifies the boundary normalization rather than relying on an unspecified reflecting convention. Brownian times outside the atomic supports contribute zero time; successive exits and strong Markov give the chain. Nonexplosion also follows from the bounded rates computed below, and A_N unbounded a.s. by recurrence and positive atom at0.

In our grid \(r=e^{V_i-V_N}/N,\ l=e^{V_{i-1}-V_N}/N,\ m_i=e^{V_N-V_i}/(Nq_i)\). Then
\[
 (r m_i)^{-1}=N² q_i,\qquad (l m_i)^{-1}=N² p_i\ (i\ge1),
\]
the latter because e^{V_i−V_{i−1}}=p_i/q_i. At0 only q0=N^0/2 rate factor remains \(N² q_0\). Thus \(S_N^{-1}(R_{\theta_N(t)})\) is exactly the continuous-time Poissonization of original chain divided by N at original clock rate N². At0 the null updates holding with probability p0 are invisible, correctly giving only jump-to1 rate N² q0.

For limiting m, its pushforward has density \(2e^{-2U(S^{-1}(z))}>0\) continuous away from0, locally integrable including0, no atom at0. For almost all walk Brownian paths, A(s) is continuous and strictly increasing: every positive time interval contains nonzero Brownian values and hence a nontrivial subinterval in an interior compact of positive natural coordinates, with strictly positive density. A(s)→∞ since reflected Brownian spends infinite total time in any fixed compact interval inside (0,∞), where density bounded below. Thus θ is continuous finite all times. The diffusion \(Z=S^{-1}(R_{\theta(t)})\) continuously reflects at0; it has no sticky holding there (no speed atom) and no killing or escape at infinity.

On each fixed Brownian-time compact [0,H], the local times \(\ell_s(z)\) are jointly continuous and supported in a common random compact z interval. Vague measure convergence implies \(A_N(s)\to A(s)\) uniformly in s there: convergence for each fixed s and uniformity by equicontinuity on the compact and uniformly bounded measure mass there (take a larger compact cutoff). For continuous strictly increasing unbounded A, generalized inverses converge uniformly on compact t intervals (choose Brownian time H with A(H)>T, sandwich via uniform A_N−A and continuity of θ). This remains true for the piecewise-flat atomic clocks. Uniform continuity of R on [0,H] gives uniform convergence \(R_{\theta_N(t)}\to R_{\theta(t)}\) for t≤T, and uniform inverse-scale convergence yields
\[
 S_N^{-1}(R_{\theta_N(t)})\to S^{-1}(R_{\theta(t)})
\]
locally uniformly almost surely in independent walk Brownian randomness for every such deterministic convergent environment sequence. This establishes continuity of the conditional path-law mapping along convergent scale-speed sequences, both in the local Skorohod topology and for continuous limit.

## 5. DePoissonization and random kernels

For each discrete environment let X_k be original chain; attach independent unit-rate exponential holding times E_k, jump/update times Γ_j=Σ_{k≤j}E_k with Γ_0=0. The rate-N² continuous rescaled path at time t is X_{P(N²t)}/N; at time Γ_j/N² it equals X_j/N with the right-continuous convention. By the exponential waiting-time law of large numbers, uniformly on compact t,
\[
 \Gamma_{\lfloor N²t\rfloor}/N²\to t
\]
in probability (indeed almost surely on a common exponential sequence); the distribution of these waiting times is independent of the environment and chain. For any deterministic environment sequence with convergent scale-speed pair as in §4, the Poissonized paths converge in distribution to continuous Z. Tightness with continuous limits implies their modulus of continuity on sufficiently short intervals tends to zero in probability (standard equivalence of Skorohod convergence to continuous limit and uniform modulus tightness). Composing with this near-identity random time change therefore gives the same path-law limit for discrete rescaled chain; no independence between already Poissonized paths and time-change errors needed. This proves conditional kernel convergence for any such environment sequence.

Apply to the Skorokhod representation of scale-speed pairs in §3. The conditional random kernels then converge almost surely in the representation to K(U), hence original K_N converge in distribution as random probability measures. Taking bounded continuous path tests and averaging over environments gives the claimed annealed FCLT.

## 6. Non-Brownian law and genuinely fluctuating quenched kernels

Given U, hit of physical1 corresponds to reflected Brownian first hit of S(1). Its time in diffusion clock is A at that Brownian stopping time. Brownian on [-S(1),S(1)] started0 has expected local time at interior z equal to S(1)−|z| before exit (Green formula). For reflected Brownian, expected ℓ(z)=2(S(1)−z) for 0≤z≤S(1). Thus by Tonelli,
\[
 E[\tau_1\mid U]=\int_0^1(S(1)-S(y))m(dy)
 =2\int_0^1\int_y^1 e^{U(x)-U(y)}dx\,dy.
\]
This is finite for every almost-sure U because S(1) and m([0,1]) finite; hitting time itself finite by the Brownian construction. For 0<y<x≤1, U(x)−U(y) centered Gaussian with variance 16σ² log(x/y), so annealed expectation is \(2\int_0^1\int_0^x (x/y)^{8\sigma²}dy\,dx\). This equals 1/(1−8σ²) when 8σ²<1 and infinity otherwise. For any σ²>0 it differs from the mean hitting time 1 for ordinary reflected Brownian motion. Thus the annealed process law is genuinely different.

The conditional kernel K(U) is not almost surely deterministic. If it were, its conditional expected hit time above, finite for every typical U, would be a constant. On the negative-time arm U(e^{-r})=4σ B_-(r), apply a deterministic Cameron–Martin shift corresponding to \(h(x)=\epsilon\max(\log x,-L)\) on 0<x≤1 for fixed L,ε>0, and zero shift on the positive-time arm. In the r parameter it is −ε min(r,L), with square-integrable derivative supported on [0,L]; shift divided by 4σ belongs to the Cameron–Martin space on the infinite Brownian path (finite-horizon CM followed by identical fresh increments). Hence the shifted U law is equivalent to original. But h(x)−h(y)≥0 for x>y and strictly positive on a positive-measure set inside [e^-L,1]. The above integral strictly increases under U→U+h for every such continuous interior U. This contradicts a.s. constancy by equivalence. Thus K(U) is nonconstant.

We further rule out a quenched limit in probability on the original iid environment. For fixed K≥1 take an environment ω' obtained by independently resampling the first K perturbations and retaining the common tail. Both environments have the original law. For N>K and all i>K, \(V_i-V_N\) is identical in the two environments. Only finitely many physical grid terms i≤K in scale differences and speed measures differ; their total sizes are O_\omega,\omega'(N^{-1}e^{\pm V_N})=N^{-1+o(1)}→0 almost surely since V_N=o(log N), also with the finite resampled constant. Therefore scale-speed pair distances (locally uniform for scale, vague for measure) tend to zero in probability. Since their marginals converge in law to (S,m), the joint pair converges to the diagonal copy of (S,m) (standard Slutsky on metric spaces). The conditional kernel continuity proved in §§4–5 and the same Skorokhod representation imply the distance between K_N(ω),K_N(ω') in any metric for weak path measures tends to zero in probability.

If K_N converged in probability to a random law K_∞(ω), one may take K_∞ measurable in ω (subsequence a.s. limit of measurable kernels on this probability space). The resampled sequence has same marginal environment law, so K_N(ω')→K_∞(ω') in probability under the coupled resampling product. The preceding distance result forces \(K_\infty(\omega)=K_\infty(\omega')\) a.s. for every fixed K. Invariance under independent resampling the first K iid coordinates implies that K_∞ is measurable with respect to their tail beyond K (e.g. for each member of a countable separating class of measurable weak-kernel tests, conditional variance given tail is zero). Hence invariant under all finite-prefix resampling, K_∞ is measurable with respect to the iid tail sigma-field, trivial by Kolmogorov 0–1, and must be deterministic. This contradicts its already identified nonconstant distributional limit K(U). Therefore no convergence in probability of the quenched random path-law kernels; in particular no almost-sure full quenched path-law limit. We do not exclude subsequential quenched limits.

## 7. Relation to known stochastic Bessel scale-speed measures

For the diffusion killed when physical position reaches1, on 0<x≤1 make the change z=−2 log x, z≥0. Under this coordinate reversal the scale and speed densities in z, up to irrelevant reorientation, are
\[
 \frac12e^{-z/2+U(e^{-z/2})}\,dz,\qquad
 e^{-z/2-U(e^{-z/2})}\,dz.
\]
By Brownian scaling \(U(e^{-z/2})\) is in law \(2\sqrt2\sigma b(z)\), ordinary Brownian b. Compare Ramírez–Rider arXiv:0803.2043 Eq(1.3) and the immediately following displayed scale-speed pair: with a=−1/2, β=1/(2σ²), their speed is exactly our transformed speed, their scale twice our transformed scale, so the formal generator differs only by a factor 2 in the clock. Physical reflecting zero corresponds to z→∞, and physical hitting1 corresponds to killing at z=0; our reflection is explicitly established by the original time-change. The existing random operator construction and stochastic-Bessel measures are prior and credited; the result here is the specific weak-RWRE scaling limit and its quenched-law behavior. No first-priority stochastic-Bessel or random-matrix spectral claim.
