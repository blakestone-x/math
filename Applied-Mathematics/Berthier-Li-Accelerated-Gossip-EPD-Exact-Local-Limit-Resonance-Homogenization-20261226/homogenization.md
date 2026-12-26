# Strong local EPD homogenization from heat-kernel information, including nonlazy graphs

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `23fac70bace30e8e3b0c92caa773768ad24ca3f98d8338588379b7ffcfc97baa`. Source v2 §3.6, not §3.6; assumes heat CLT, diagonal heat kernel LLT, volume measure, specified graph conditions. No arbitrary-graph claim.


Independently internally mathematically audited, December 26 2026; priority remains provisional. This addresses a substantial part of the homogenization question in §3.6 of Raphaël Berthier and Zitong Li, arXiv:2202.10742v2, IMA Journal of Applied Mathematics 87 (2022), 985–1009, DOI 10.1093/imamat/hxac029. Their question asks about homogenizing the EPD algorithm outside translation-invariant lattices, mentioning random percolation clusters. The earlier spectral-dimension studies of Berthier, Bach and Gaillard give norm-rate exponents, a different conclusion from identifying the full rescaled profile and sharp L2 asymptotic. Conventional direct source and exact-title searches found no identical transfer result; specialist exhaustive priority not established. No new result about arbitrary graphs without the stated heat hypotheses is claimed.

## Theorem (heat-to-Jacobi transfer)

Let P be a reversible Markov transition on a countable connected state space V embedded by positions x_v in R^d, d≥1. The root o has x_o=0. The reversible weight m(v)>0 is finite at each vertex. Assume:

1. Finite range: P(v,w)>0 implies |x_v−x_w|≤L for a fixed finite L.
2. There is mbar>0 such that n^-d Σ_v m(v) δ_{x_v/n} converges vaguely to mbar dx; also Σ_{|x_v|≤R}m(v)≤C(1+R)^d for R≥0.
3. For the rate-one continuous-time chain with transition semigroup S_t=exp(−t(I−P)), for each t>0 the law of x(X_{n²t})/n started at o converges to the centered Gaussian density g_t^Q with covariance tQ, for a symmetric positive definite matrix Q.
4. The reversible heat density satisfies the diagonal local limit n^d S_{n²t}(o,o)/m(o)→g_t^Q(0)/mbar for each t>0.

Write f_o=1_{o}/m(o) and p_n(z)=P_n^{(d/2,0)}(z)/P_n^{(d/2,0)}(1) for the normalized Jacobi polynomial. Put U_n=p_n(P)f_o. Let E=Q^{1/2} B_d, where B_d is the closed Euclidean unit ball, and let f_Q=1_E/|E|. Then

 n^-d Σ_v m(v) |n^d U_n(v)−f_Q(x_v/n)/mbar|² → 0.                 (1)

In particular n^d ||U_n||²_{l²(m)}→1/(mbar |E|), and the signed measures Σ_v m(v)U_n(v) δ_{x_v/n} converge weakly against bounded continuous tests to f_Q dx. The signed measures also have uniformly bounded total variation. There is no laziness or spectral-gap-at-minus-one assumption. For the initial datum 1_o rather than f_o, multiply the profile and limiting measure by m(o), and the squared norm by m(o)². At positive macroscopic time t replace n by floor(nt) and dilate E by t, with profile t^-d f_Q(x/t).

### Proof: heat basis

The reversible operator P is a self-adjoint contraction on l²(m), by Jensen and invariance; its spectrum is contained in [-1,1]. Write \tilde m_n=n^-d m and sample continuum functions at x_v/n. Let H_{n,t}=n^d S_{n²t} f_o. Reversibility gives S_{n²t} f_o(v)=S_{n²t}(o,v)/m(v), the heat density. Spectral symmetry and the semigroup property imply

 ||H_{n,t}||²_{l²(\tilde m_n)}=n^d S_{2n²t}(o,o)/m(o) → g_{2t}^Q(0)/mbar.

The sampled function G_t=g_t^Q/mbar has squared norm converging to the same number: on compacts use vague convergence, and outside use the Gaussian exponential decay and polynomial volume bound (dyadic shell summation). The inner product of H_{n,t} with sampled G_t equals E_o G_t(x(X_{n²t})/n), converging by assumption 3 to ∫G_t g_t^Q dx=g_{2t}^Q(0)/mbar. Subtracting yields ||H_{n,t}−G_t(sampled)||→0. By the triangle inequality this holds simultaneously for any fixed finite linear combination of heat profiles.

### Proof: scaled spectral measures and endpoint control

Let A_n=n²(I−P), and ν_n=n^d times its scalar spectral measure at f_o. For s>0,

 ν_n([0,s]) ≤ e n^d ⟨f_o,exp(−A_n/s)f_o⟩ = e n^d q_{n²/s}(o,o),

where q_t is the reversible heat density. Assumption 4 at t=1 gives q_{k²}≤C(1+k²)^−d/2 for integers k≥1. The diagonal is nonincreasing in continuous time by its nonnegative spectral Laplace representation, hence q_u≤C'(1+u)^−d/2 for all u≥0 (interpolate between consecutive integer squares, using q_0=1/m(o)). Consequently

 ν_n([0,s])≤C(1+s)^{d/2} uniformly in n and s≥0.                 (2)

Define J_n(s)=p_n(1−s/n²). Berthier–Li Proposition 3(1), the normalized Mehler–Heine limit, implies locally uniformly for s≥0

 J_n(s)→F(s)=Γ(d/2+1)(2/√(2s))^{d/2} J_{d/2}(√(2s)), F(0)=1.

Indeed n arccos(1−s/n²)→√(2s) uniformly on each compact. On 0≤s≤n² (the nonnegative spectral half), their Proposition 3(2), or Szegő, Orthogonal Polynomials, 4th ed., Theorem 7.32.2, gives

 |J_n(s)|≤C(1+s)^−(d+1)/4.                                    (3)

For s≤1 this follows from the endpoint bound; otherwise use arccos(1−s/n²)≥√(2s)/n. Taking limits gives (3) for F on all s≥0.

It is important not to apply this same asymmetric bound near λ=−1. Instead Jacobi reflection gives

 p_n(λ)=(-1)^n P_n^{(0,d/2)}(−λ)/P_n^{(d/2,0)}(1).

Szegő's theorem cited above bounds |P_n^{(α,β)}(cos θ)| by C n^α for 0≤θ≤c/n and by C n^−1/2 θ^−α−1/2 for c/n≤θ≤π/2, for fixed α,β. Set α=0, β=d/2, to get |P_n^{(0,d/2)}(x)|≤C on x∈[0,1]. The denominator is asymptotic to n^{d/2}/Γ(d/2+1). Thus n^{d/2}|p_n(λ)|≤C for λ≤0 and this scaled value tends to zero at all fixed −1<λ≤0.

There is no −1 eigenfunction on our infinite connected network. If Pf=−f then

 Σ_{v,w} m(v)P(v,w)|f(v)+f(w)|² = 2⟨f,(I+P)f⟩=0.

(The sum is finite for f∈l²(m), by invariance.) The absolute value of f is constant along every edge, hence constant throughout the connected graph. Assumption 2 gives infinite total m-weight, so f=0. The scalar spectral measure of P has no mass at −1. Dominated convergence now gives

 n^d ∫_{[-1,0]} |p_n(λ)|² dμ_{f_o}(λ)→0.                     (4)

This includes bipartite networks and avoids introducing artificial laziness.

Equations (2)–(3), by summing s∈[2^j R,2^{j+1}R], give uniform tails of order R^−1/2 for ∫_{R≤s≤n²}|J_n|² dν_n and ∫_{s≥R}|F|² dν_n when R≥1. The remaining s>n² contribution from J_n tends to zero by (4). Uniform compact convergence and bounded compact masses then give

 ∫ |J_n−F|² dν_n→0.                                            (5)

### Proof: approximating the Bessel multiplier by heat multipliers

Choose q with d/4<q<(d+1)/4. For every ε>0 there exists a finite linear combination g(s)=Σ_j c_j e^−t_j s, t_j>0, with

 sup_{s≥0} (1+s)^q |F(s)−g(s)|<ε.                              (6)

To see it, cut F off continuously at a sufficiently large R, making the weighted sup error <ε/2 by (3). Divide the resulting compactly supported continuous function by e^−s and express it as a continuous function of u=e^−s on [0,1], extending by zero at u=0. Approximating this function uniformly by a polynomial gives an approximant e^−s P(e^−s). The boundedness of (1+s)^q e^−s converts the uniform error to the weighted error. All exponents are positive.

Equation (2) and dyadic summation give sup_n ∫(1+s)^−2q dν_n<∞. Equations (5) and (6) imply

 limsup_n ||n^d U_n−Σ_j c_j H_{n,t_j}||_{l²(\tilde m_n)}≤C ε.

For the continuum, the Fourier transform convention is hat h(ξ)=∫ e^{i ξ·x}h(x)dx. The normalized ellipsoid density f_Q has transform F(ξᵀQξ/2), by the radial Fourier integral over the ball; hat g_t^Q=exp(−t ξᵀQξ/2). The pushforward of dξ under ξ↦ξᵀQξ/2 has cumulative mass C_Q s^{d/2}. By Plancherel and (6),

 || f_Q/mbar−Σ_j c_j G_{t_j}||_{L²(mbar dx)}≤C' ε.

The sampled squared norm of this difference converges to the continuum squared norm. Indeed the integrand is bounded, continuous except possibly on ∂E of Lebesgue measure zero, and outside E has Gaussian tails; use vague convergence and the volume bound. The heat-basis convergence previously proved, followed by the triangle inequality and ε→0, gives (1).

Taking norms proves the sharp norm constant. Since U_n is a polynomial of degree n in P acting on a single vertex, its spatial support is inside |x|≤Ln, even if there are infinitely many vertices there; total m-weight there is bounded by C(1+Ln)^d. Consequently Cauchy–Schwarz transfers (1) to weighted L1 error on the union of this support and E's scaled support. Vague convergence for the sampled bounded ellipsoid indicator (null boundary) proves the signed measure convergence and bounded total variation. This establishes the theorem.

## Corollary: every connected finite-cell periodic reversible graph

Let V=Z^d×I for a nonempty finite set I, with x_(z,i)=z+b_i for fixed bounded offsets b_i (translate so root is 0), weights m_i>0, transitions p_ij(a) from (z,i) to (z+a,j) with finitely many shifts. Assume stochasticity and detailed balance m_i p_ij(a)=m_j p_ji(−a), and connectivity of the lifted graph. Then all the theorem's hypotheses hold, with mbar=Σ_i m_i, and effective covariance

 Q=Σ_{i,j,a} π_i p_ij(a) (a+χ_j−χ_i)(a+χ_j−χ_i)^T,

where π_i=m_i/mbar and χ solves (I−P(0))χ=b, Σ_i π_i χ_i=0; here b_i in this corrector equation denotes the drift vector Σ_j,a p_ij(a)a (not the spatial offsets).

For clarity, denote the drift by h_i below. The Fourier fiber P(θ)_{ij}=Σ_a p_ij(a)e^{iθ·a} is Hermitian in l²(π) for θ real. At θ=0 the finite type graph is irreducible; the eigenvalue 1 is simple and all other eigenvalues are strictly below 1, though −1 is allowed. The stationary mean drift Σ π_i h_i vanishes by detailed balance. Analytic perturbation of the isolated simple eigenvalue λ(θ), with eigenvector normalized by Σ π_i v_i(θ)=1, gives v(θ)=1+i θ·χ+O(|θ|²) and λ'(0)=0, by differentiating P(θ)v(θ)=λ(θ)v(θ); the corrector equation follows. The Dirichlet form identity

 1−λ(θ)= [Σ π_i p_ij(a)|v_i(θ)−e^{iθ·a}v_j(θ)|²]/[2||v(θ)||²]

therefore gives 1−λ(θ)=θᵀQθ/2+O(|θ|³). Q is positive definite: if wᵀQw=0 then every corrected increment has zero scalar product with w. Sum along a finite lifted graph path from (0,i) to (e_l,i) (exists by connectivity), telescoping χ, to get w·e_l=0 for every l.

There is no other fiber eigenvalue equal to 1 on the torus θ∈[-π,π]^d except θ=0 modulo 2π: equality in the same form forces v_i=e^{iθ·a}v_j every positive edge and hence a common nonzero modulus, and the lifted paths between (0,i) and (e_l,i) force e^{iθ_l}=1. Compactness thus bounds the largest eigenvalue below 1 away from any fixed neighborhood of zero. The continuous-time semigroup e^{-t(I−P(θ))} has exponentially small nonacoustic contributions on that domain and on the other fiber eigenspaces near zero, by the spectral theorem.

The characteristic function of the displacement z at time n²t is the i_o row of e^{-n²t(I−P(θ/n))} times the all-one column. The simple-eigenvector projector tends to the projection onto constants, so this converges to exp(−t θᵀQθ/2), and bounded offsets vanish after division by n. This proves the CLT. Fourier inversion of the diagonal kernel gives

 S_{n²t}(o,o)/m(o)= [m_i_o (2π)^d]^-1 ∫_{[-π,π]^d}[e^{-n²t(I−P(θ))}]_{i_o,i_o} dθ.

Only θ near zero contributes after n^d scaling; change variables η=nθ. The acoustic projector diagonal tends to π_i_o and a uniform Gaussian bound follows from the positive definite quadratic expansion, while all other contributions are exponentially small. Dominated convergence gives g_t^Q(0)/mbar. The volume convergence is an immediate Riemann sum, with finitely many offsets and polynomial volume. This verifies the abstract assumptions for all such periodic networks, including nonlazy.

## Corollary: supercritical percolation cluster

For iid bond percolation on Z^d, d≥2, p>p_c, condition on o belonging to the infinite cluster. Let P be the usual nearest-neighbor myopic random walk on that cluster, with m(v)=degree(v). Barlow and Hambly, *Parabolic Harnack inequality and local limit theorem for percolation clusters*, Electron. J. Probab. 14 (2009), arXiv:0810.2467, Theorem 1.1 and its continuous-time local-limit display (1.5), yield precisely the diagonal heat local limit at scale n² for the rate-one continuous-time walk. The quenched invariance principle used in that paper gives the Gaussian CLT with deterministic covariance D I. Their reversible measure is degrees, and the constant a is the limiting degree-weight density as identified via the measure-volume asymptotic in that paper (Lemma 5.6); equivalently mbar=E[degree(0) 1_{0 in infinite cluster}] by the ergodic theorem. For completeness, vague convergence follows by the spatial ergodic theorem for rational boxes and bounded m, while the polynomial volume bound is deterministic. The graph is connected and has infinite weight almost surely. Apply the theorem quenched: the normalized Jacobi gossip on this actual, nonlazy random graph converges in the precise scale (1) to the uniform ball of radius √D, with degree-weight normalization. It is not merely a statement about annealed expectations.

## Corollary: stationary ergodic uniformly elliptic random conductance networks

For stationary ergodic nearest-neighbor symmetric conductances on Z^d, d≥2, bounded between fixed positive finite constants, use the constant-speed random walk P(x,y)=ω_{xy}/μ(x), μ(x)=Σ_y ω_{xy}. The quenched invariance principle and local limit theorem for the constant-speed model are established in Sebastian Andres and Peter A. Taylor, *Local Limit Theorems for the Random Conductance Model and Applications to the Ginzburg-Landau ∇φ Interface Model*, J. Stat. Phys. (2021), DOI 10.1007/s10955-021-02705-5, Theorem 1.5 and Remark 1.6(i), under more general moment conditions; only the uniformly elliptic subclass is needed here. The theorem normalizes heat transition by θ=μ for the constant-speed model. Its limiting covariance Q is deterministic positive definite, and its normalization is mbar=E μ(0). Volume and range are immediate as above, using ergodicity and uniform boundedness. The conclusion (1) hence holds almost surely with the homogenized effective ellipsoid, no laziness assumption. No assertion about models with missing heat LLT, anomalous spectral dimension, finite graphs, nonreversible dynamics, arbitrary perturbations of polynomial recurrence coefficients, or all degenerate conductance moment assumptions is intended.

## References and scope

- Berthier–Li, arXiv:2202.10742v2, §3.6 question and Proposition 3. https://arxiv.org/abs/2202.10742.
- G. Szegő, Orthogonal Polynomials, 4th ed., AMS Colloquium Publications 23 (1975), Theorem 7.32.2. Primary scanned edition https://people.math.osu.edu/nevai.1/AT/SZEGO/szego%3Dszego1975%3Dops%3DOCR.pdf#page=178.
- Barlow–Hambly, arXiv:0810.2467, https://arxiv.org/pdf/0810.2467.
- Andres–Taylor, DOI 10.1007/s10955-021-02705-5.

This is a transfer theorem plus concrete periodic and random examples, not an assertion that EPD homogenizes for every graph. Its key distinction from a heat kernel invariance principle is the discontinuous compact ellipsoid Jacobi profile and strong unsmoothed local L2 convergence, proved using just the heat CLT and diagonal LLT together with asymmetric control of the two spectral endpoints.
