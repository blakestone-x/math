# The exact fixed-interval endpoint-cloning bias: a positive quadratic coefficient and global strict sign

**Verification update, 26 December 2026:** two separate independent internal mathematical audits of this exact proof passed. Original frozen source SHA256 `daebc24f5fc5090a99cffd1f3da626baa1921d283a5d58de5a357834870796da`; editorial status/credit update only, theorem/proof unchanged. External acceptance and priority provisional.

**Additional exact prior:** Cohen–Friedland–Kato–Kelly, LAA45 (1982) 55–95, DOI10.1016/0024-3795(82)90211-7, Theorem 2 strict exponential-product spectral radius inequality, Theorem 3 and Eq45 integer refinement, Corollary 8 continuous limit, already prove the global sign/refinement statements below in more general CTMC setting. These statements are prior, not novel. The explicit positive quadratic coefficient, fixed-interval finite-population convergence and source-specific Richardson correction are candidate distinct contributions.

Candidate full answer to the first open question of Nemoto–Guevara Hidalgo–Lecomte, *Finite-time and finite-size scalings in the evaluation of large-deviation functions: Analytical study using a birth-death process*, Phys. Rev. E 95, 012102 (2017), DOI 10.1103/PhysRevE.95.012102, arXiv:1607.04752, https://arxiv.org/pdf/1607.04752, §V.B p12. Original Eqs (6),(7),(19) and §II.D.1 define the state occupation endpoint reweighting with exact continuous-time mutation and fixed cloning interval. The authors ask for a precise estimate beyond the stated O(Δ) bound, and express expectation that the error might disappear with clone number at fixed Δ, based on other algorithms. We prove it generally does not disappear for this particular endpoint-weight scheme. Distinguish their opening description of exact path-integrated cloning factors in §II.A.2: that version has no infinite-population fixed-interval bias. This distinction is essential, and no universal assertion about stochastic-time cloning is made.

Priority: source exact ID repository search found no match. Conventional source/title/author and fixed interval spectral bias searches found the source, companion continuous-time algorithm studies, and general Feynman–Kac particle approximations, including Angeli–Grosskinsky–Johansen (2021), *Limit theorems for cloning algorithms*, arXiv:1902.00509, SPA 138, 117–152 (general continuous-time particle error analysis). A particular exact endpoint-coefficient/strict sign theorem was not identified. Discrete normalized Feynman–Kac maps, Perron–Frobenius, symmetric splitting/BCH and particle system large population convergence are established methods, not new mechanisms individually. Priority provisional and independent proof independent internal reviews completed; comprehensive priority provisional.

## 1. Statement

Let a continuous-time irreducible Markov chain on {1,...,M} have real column generator Q, so Q_ij≥0 off diagonal, column sums zero. Put V=diag(v_i), where v_i=−s b_i is the real state potential of the source. Let A=Q+V and write λ for its leading real eigenvalue, with positive right vector r and left vector l, normalized by 1^T r=1 and l^T r=1. Then λ is the continuous additive functional scaled cumulant generating function. For Δ>0 let
\[
 K_\Delta=e^{\Delta V}e^{\Delta Q},\quad
 \lambda_\Delta=\Delta^{-1}\log\rho(K_\Delta).
\]
For the source's Eqs (6),(7),(19) fixed-interval endpoint cloning scheme with N clones and exact mutation between cloning times (and uniform restoration of clone count as below), the long-time estimator converges almost surely to a deterministic number λ_{N,Δ}, and
\[
\boxed{\lambda_{N,\Delta}=\lambda_\Delta+O_\Delta(N^{-1}).}
\tag{1}
\]
The constants may depend on the entire fixed model as well as Δ. In particular the source's ordered large-time then large-N limit is exactly λ_Δ, not generally λ.

Moreover
\[
\boxed{\lambda_\Delta-\lambda
=\frac{\Delta^2}{24}\sum_{i,j} l_i Q_{ij}r_j(v_i-v_j)^2+O(\Delta^4)}
\quad(\Delta\downarrow0).
\tag{2}
\]
This coefficient is strictly positive unless all v_i are identical. For every Δ>0 and integer k≥1,
\[
\lambda_\Delta\ge\lambda_{\Delta/k}.
\tag{3}
\]
Consequently λ_Δ>λ for every Δ>0 and nonconstant v. If v is constant the bias is identically zero. Further λ_Δ→max_i v_i as Δ→∞. No arbitrary real-interval ordering beyond (3) is claimed.

In contrast, the exact trajectory-integrated weighting version of the algorithm replaces K_Δ by e^{ΔA} and thus has λ as its infinite-population long-time limit at every fixed Δ. The conclusions do not require reversibility.

## 2. Actual finite population and its deterministic map

Fix Δ>0, P=e^{ΔQ}, W=e^{ΔV}. Both are fixed, P strictly positive by finite irreducibility, W positive diagonal. Denote by x∈simplex the empirical occupancy vector after cloning. Independently mutate every clone according to its P-transition, producing the empirical vector y. Then E[y|x]=Px and E[||y−Px||²|x]≤1/N (sum of conditional independent one-hot variances). Eq (6) prescribes the target clone counts N Ψ_i(y), where
\[
\Psi(y)=Wy/(\mathbf1^TWy),\qquad
\Phi(x)=\Psi(Px)=K_\Delta x/(\mathbf1^TK_\Delta x).
\]
The independent state-count rounding (Eq (7)) produces each integer count within one of its target. Total count differs from N by at most M. The source's maintaining operation (§II.A.3) adds/removes uniformly selected existing clones. At finite Δ, repeat until exact N if needed; if all independently rounded counts vanish for small N, prescribe any fixed restoration convention (this cannot occur for N>M). Our asymptotic statement concerns N>M. The final occupancy X' differs from Ψ(y) in l1 norm by at most 2M/N, regardless of the random choices. This bound also covers any other restoration rule making only the necessary |total−N| count changes.

For any smooth function f on the simplex (smooth extension to a neighborhood, bounded first and second derivatives), the conditional expectation E[f(X')|x] differs from f(Φ(x)) by O_f(1/N), uniformly over x. Indeed replacement of X' by Ψ(y) costs O_f(1/N); Taylor expand f∘Ψ around Px, its linear term has conditional zero mean and its remainder bounded by C||y−Px||². Also the first two conditional moments of the vector difference satisfy
\[
 \|E[X'-\Phi(x)|x]\|\le C/N,\qquad
 E[\|X'-\Phi(x)\|^2|x]\le C/N
\tag{4}
\]
by smoothness and the same variance estimate. All these constants are finite because the normalized map denominator remains bounded between strictly positive diagonal extrema on the simplex. For any fixed integer m, by iterating the smooth test-function estimate using f∘Φ^j (j≤m, fixed), we obtain
\[
 E[f(X_m)|X_0=x]=f(\Phi^m(x))+O_{f,m}(1/N).
\tag{5}
\]
In particular choosing coordinate f gives first-moment error, and choosing f(z)=||z−Φ^m(x)||² (uniform bounded derivatives for x in simplex) gives the second-moment error corresponding to (4) at time m.

The finite-state chain of post-cloning occupancies has a unique closed recurrent communicating class. From every x there is positive probability that mutation sends all clones to any fixed state i (since P strictly positive). Selection and restoration then leave all clones in i, so all monomorphic states communicate, and every closed recurrent class must contain them. In particular the ergodic time-average theorem holds from every starting occupancy. The preselection mutated y at step k is an additional random mark (with finite possible values), so the same ergodic theorem applies to the transition reward g(y)=Δ^{-1} log(1^TWy), or directly subtract its conditional mean and apply bounded martingale difference SLLN. Thus Eq (19) becomes exactly its stationary average λ_{N,Δ}=E_{\pi_N}E[g(y)|x] (initial/final convention contributes O(1/τ) for τ integer multiple of Δ; general final partial interval similarly bounded).

## 3. Uniform contraction of iterated normalized map and order 1/N

Let r_Δ be the strictly positive PF eigenvector of K=K_Δ with 1^T r_Δ=1, and normalize left eigenvector l_Δ^T r_Δ=1. For some a<1 and C,
\[
 \rho(K)^{-m} K^m = r_\Delta l_\Delta^T+E_m,\qquad
 \|E_m\|\le Ca^m
\]
by primitivity and finite Jordan decomposition (choose a above the subleading modulus ratio). Since l_Δ^T x≥min_i l_{Δ,i}>0 for simplex x, the normalized iterates converge uniformly to r_Δ. They also have Euclidean Lipschitz constant O(a^m) on the simplex. Indeed
\[
 \Phi^m(x)-r_\Delta=
 \frac{(I-r_\Delta \mathbf1^T)E_m x}
 {l_\Delta^T x+\mathbf1^TE_m x},
\]
and the denominator is bounded below for large m; elementary difference of fractions bounds the Lipschitz constant. Choose a fixed m with constant a_0<1.

At stationary X~π_N, (5) gives conditional squared distance from Φ^m(X) of X_m at most C/N. Young's inequality with fixed ε>0 small so (1+ε)a_0²<1 gives
\[
 E\|X-r_\Delta\|^2
 =E\|X_m-r_\Delta\|^2
 \le (1+\epsilon)a_0^2 E\|X-r_\Delta\|^2+C_\epsilon/N.
\]
Hence this stationary mean-square deviation is O(1/N). Let J=DΦ^m(r_Δ) restricted to the tangent hyperplane {1^Tz=0}, so ||J||≤a_0. Stationary first-moment estimate (5) and Taylor around r_Δ give
\[
 E(X-r_\Delta)=J E(X-r_\Delta)+O(E\|X-r_\Delta\|^2+N^{-1}).
\]
All differences lie in that hyperplane; invert I−J there to obtain E(X-r_Δ)=O(1/N).

The conditional reward E[g(y)|x] differs from g(Px) by O(1/N) via Taylor and independent mutation variance. Taylor of smooth g∘P around r_Δ and the two stationary estimates show λ_{N,Δ}=g(Pr_Δ)+O(1/N). Finally 1^T WPr_Δ=ρ(K) by normalization, so g(Pr_Δ)=λ_Δ. This proves (1) including existence of the ordered limit. No uniform joint Δ,N estimate is implicit.

## 4. Exact leading interval bias

Feynman–Kac for the finite CTMC gives E_x exp(∫_0^t v(X_u)du)=1^T e^{tA}x, hence growth exponent λ by positive irreducible Metzler PF theory. For sufficiently small real Δ define the analytic matrix logarithm around identity of
\[
 S_\Delta=e^{\Delta V/2}e^{\Delta Q}e^{\Delta V/2}.
\]
This is similar to K_Δ. Since S_{−Δ}=S_Δ^{-1}, its analytic log is odd and H_Δ=Δ^{-1}log S_Δ is even with expansion
\[
H_\Delta=A+\Delta^2 B+O(\Delta^4),\qquad
B=-\tfrac1{24}[V,[V,Q]]-\tfrac1{12}[Q,[V,Q]].
\tag{6}
\]
For clarity the order-three formula follows from direct multiplication of the exponential series: coefficient of Δ³ in S is the sum of V³/6+Q³/6, (V²Q+QV²)/8+VQV/4, and (VQ²+Q²V)/4. The Δ² coefficient is A²/2. Hence the Δ³ coefficient of log S is this cubic coefficient minus A³/6. Comparing gives (6) term by term. Oddness eliminates order Δ⁴ from the logarithm.

The simple eigenvalue of H_Δ continuing λ is even analytic near zero, and by standard simple-eigenvalue differentiation its Δ² coefficient is l^TBr. The eigenvalue equals λ_Δ for real small positive Δ: exponentiating gives an eigenvalue of S, its positive PF eigenvector continues r, and its eigenvalue branch equals the positive logarithm of spectral radius divided by Δ. Since A r=λr and l^TA=λl^T, we have l^T[A,C]r=0 for C=[V,Q]. Therefore l^T[Q,C]r=−l^T[V,C]r. Inserting into (6) yields l^TBr=(1/24)l^T[V,[V,Q]]r. Its entries are (v_i−v_j)^2 Q_ij. Off-diagonal entries nonnegative; diagonal zero. Since l_i,r_j strictly positive, coefficient is positive whenever some edge Q_ij>0 changes potential. If v nonconstant, a directed path of positive rates from vertices of different values must contain such an edge, by irreducibility. If v constant, both matrices commute and λ_Δ=λ=v. This proves (2) with O(Δ⁴) and strict local bias.

## 5. Strict bias for every positive interval by phase averaging

Take the original unweighted Markov trajectory in its invariant probability p>0. At fixed step h, by exact mutation and multiplication weighting,
\[
 F_h(n)=E_p\exp\left(h\sum_{j=1}^n v(X_{jh})\right)
       =\mathbf1^T K_h^n p,\qquad
 \lim_{n\to\infty}(nh)^{-1}\log F_h(n)=\lambda_h.
\]
Let h=Δ/k. The fine-grid quadrature can be split into k interlaced coarse-grid phase choices:
\[
 \exp\left(h\sum_{j=1}^{kn}v(X_{jh})\right)
 =\prod_{r=1}^k
 \exp\left(\frac{\Delta}{k}\sum_{j=0}^{n-1}v(X_{j\Delta+rh})\right).
\]
By generalized Hölder with all exponents k, expectation of product ≤ geometric mean of the k expectations raised to their kth powers. Stationarity means every phase-shifted coarse-grid expectation equals F_Δ(n). Thus F_h(kn)≤F_Δ(n), giving (3) after dividing logarithms by nΔ and taking n→∞. For any given Δ choose k sufficiently large that small-h expansion (2) proves λ_h>λ for nonconstant v. This gives the strict inequality at every Δ, regardless of magnitude, and not just a perturbative sign.

The large-interval limit follows from elementary nonnegative matrix bounds. Column sums of K_Δ at most e^{Δ vmax}, so spectral radius ≤ e^{Δ vmax}. If i maximizes potential, then ρ(K_Δ)≥(K_Δ)_{ii}=e^{Δ vmax}P_{ii}; this follows either from a PF row and positive eigenvector or powers. As Δ→∞, P converges to stationary rank-one transition p1^T and P_ii→p_i>0. Thus λ_Δ→vmax. No global arbitrary real-interval monotonicity is needed.

## 6. Exact trajectory weighting and practical correction

If instead each clone's weight is the exact path factor exp(∫_0^Δ v(X_u)du) before reweighting its endpoint, the finite population can approximate conditional expected weighted endpoint frequencies uniformly as N grows. In detail, conditional on current x, each clone evolves independently with weighted one-hot output Z_j in a fixed compact set because potential bounded. The empirical sum divided by N has mean e^{ΔA}x, conditional squared error O(1/N). The denominator is bounded below by e^{Δ min v} even for realized paths. Normalized weighted output has smooth map on that compact set and Taylor bounds exactly as Sections 2–3. A bounded-count rounding as above therefore has the same fixed-Δ stationary O(1/N) error argument with K=e^{ΔA}; unique recurrent class by the all-endpoint-i mutation event. The resulting infinite-N SCGF is log ρ(e^{ΔA})/Δ=λ. This includes the exact path-integrated algorithm described before Eq (6) in source, but distinguishes it from the endpoint approximation actually implemented in the source matrix Eq (6). For this exact path version no timestep bias occurs at infinite N; finite population error remains.

When retaining endpoint weighting for computational convenience, the source's ordered infinite-population estimator has even analytic expansion. The two-interval Richardson combination (4λ_{Δ/2}−λ_Δ)/3 removes quadratic bias and achieves O(Δ⁴), with no assumption of reversibility. In the finite population approximation (1) the extrapolation has additional O_Δ(1/N) error; no guarantee that constants stay bounded as Δ→0. Exact state potential differences give a useful sign diagnostic and explicit leading coefficient for numerical testing.

## Scope

The first §V.B source open question is answered for precisely the state-observable endpoint algorithm defined by the source's own finite interval matrices, for every irreducible finite-state CTMC. It distinguishes an empirical expectation of no fixed-interval error at infinite population from the exact trajectory-weight version where it is in fact true. The second §V.B extension question concerning statistically distributed cloning intervals/non-Markov systems is not resolved. We do not claim general finite joint asymptotic NΔ→∞ or a uniform stochastic error CLT, no accepted erratum, no external peer review or Lean verification.