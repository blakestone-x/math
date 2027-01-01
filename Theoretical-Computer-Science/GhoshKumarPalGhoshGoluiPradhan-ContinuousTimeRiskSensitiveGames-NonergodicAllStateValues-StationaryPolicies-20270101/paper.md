# Continuous-time risk-sensitive stochastic games without irreducibility: all-state values, one-sided exact stationarity, and conditional polynomial-bit algorithms

Blake Stone — January 1, 2027

## Abstract

For zero-sum risk-sensitive average-cost games on arbitrary finite continuous-time state spaces, with compact metric action spaces and continuous rates and running costs, we establish all individually initialized values without any irreducibility or stability hypothesis. One stationary relaxed minimizing strategy is simultaneously optimal for every initial state against arbitrary predictable history-dependent relaxed opponents; one stationary relaxed maximizing strategy is simultaneously arbitrarily near-optimal. Exact stationary Max optimality in general fails, even for a two-state game. Our proof uses a shifted nonnegative row kernel, maximal-support super-eigenvectors, a compactness extension of the safe-complement argument, and continuous-time Feynman–Kac inequalities. For rational explicit transition/cost arrays and local rational projected polytopes of feasible mixed actions, conditional on [OAI, Theorem 8], all values and a rational stationary near-saddle with finite-horizon certificates are computable in polynomial binary time. In particular this removes every-pair irreducibility and the small-cost condition from the finite-state setting of the continuous-time risk-sensitive average-cost literature, while retaining its relaxed-control objective and including arbitrary positive binary risk parameters.

## 1. Exact source and setting

The original continuous-time risk-sensitive game of Ghosh, Suresh Kumar and Pal [GKP] has conservative rates and relaxed control costs; its §4 assumes every stationary pair irreducible, and Theorem 4.4 uses a Lyapunov hypothesis and a small-cost assumption. In the authors' §5 the risk parameter θ version of the small-cost restriction is explicitly θ||r||∞<δ/2. The later Ghosh, Golui, Pal and Pradhan [GGPP] treats countable spaces and unbounded rates. Its actual Assumption 2.2, PDF p.7, assumes every stationary pair induces an irreducible chain, with blanket stability (2.6) or (2.7). Its equation (2.4), actual PDF p.5, exponentiates the running cost after averaging it over the product of the two relaxed controls at each time, and allows history-dependent predictable controls. We retain this exact objective, with finite state space. We do not claim the countably infinite unbounded-rate hypotheses can all be removed. The adjacent recent Guo–Zheng compact-state result [GZ] derives a common positive Shapley eigenvalue under a compactness/equicontinuity hypothesis; its indexed publisher abstract announces a convergent iteration. We do not infer its detailed hypotheses from an unavailable full body. Here different initial states may have different values and the finite-state proof uses neither such a common eigenvalue nor a mixing premise.

There are n≥1 states. At i let A_i and B_i be nonempty compact metric spaces of pure actions. The off-diagonal rates q_{ij}(a,b)≥0 (j≠i) are continuous in a,b; write q_{ii}(a,b)=−Σ_{j≠i}q_{ij}(a,b). The running cost c_i(a,b) is continuous. All rates and costs are finite and uniformly bounded because there are finitely many states and the action spaces are compact. The Min and Max relaxed choices are probability measures p∈P_i, q∈Q_i on A_i,B_i; in the unrestricted compact model P_i=\mathcal P(A_i), Q_i=\mathcal P(B_i). These are weakly compact convex sets. We may equally impose nonempty weakly compact convex local constraint subsets P_i,Q_i. Define averaged rates and costs by integrations against the product p⊗q. For θ>0 put u_i(p,q)=θc_i(p,q). A behavioral relaxed strategy is a predictable choice of a feasible distribution, depending on time and history, with local product-averaged rate and running cost. This is the continuous-time relaxed-control convention of [GGPP, equations (2.2)–(2.4)]. It does not exponentiate a separately sampled instantaneous random cost process.

Under such choices the finite-state pure-jump process has bounded predictable intensities, hence is nonexplosive. For example it can be constructed by thinning a bounded-rate Poisson clock using the specified history-dependent intensities. We assume the strategies are admissible in this standard sense. All arguments below apply for any admissible predictable controls and filtration, not just Markov controls. Stationary relaxed strategies depend only on the current state. Define
\[
 C_T(i;\pi,\sigma)=\frac1{\theta T}\log\mathbb E_i^{\pi,\sigma}
   \exp\left(\int_0^T u_{X_{s-}}(p_s,q_s)\,ds\right).
\tag{1}
\]
The integrand can use X_s in place of X_{s-} without changing the integral.

**Theorem A (unconditional).** There are statewise numbers v_i∈[-\max|c|,\max|c|] giving the minimax and maximin values of either limsup or liminf of (1). A single stationary relaxed Min policy guarantees limsup≤v_i for every start i and against every admissible history-dependent Max. For every ε>0 there is a single stationary relaxed Max policy guaranteeing liminf≥v_i−ε simultaneously against any admissible Min. Exact stationary optimality of Max is in general impossible, even with two states and integer rates and costs.

**Theorem B (conditional algorithm).** Suppose the pure action coordinates are finite, rate and running-cost arrays are explicit rational binary arrays, all P_i,Q_i are rational projected polytopes in the local probability simplices given by extended formulations (with possibly exponentially many projected vertices), and θ>0 rational is binary encoded. Conditional on the polynomial-bit maximum-norm contraction oracle assumption [OAI, Theorem 8] used in [S1–S4], for ε=2^{-k} all v_i to additive ε, and feasible rational stationary relaxed policies μ,ν, are deterministically computable in time polynomial in the full input length and k. In addition rational nonnegative numbers D_i^+,D_i^- of polynomial bit length are returned, for which all T>0 and every admissible history-dependent opponent satisfy
\[
 C_T(i;\mu,\sigma)\le v_i+\epsilon+D_i^+/(\theta T),\qquad
 C_T(i;\pi,\nu)\ge v_i-\epsilon-D_i^-/(\theta T).
\tag{2}
\]
No exact symbolic comparison of arbitrary concurrent-game values, no bit complexity polynomial in numerical magnitudes, and no claims about general infinite state spaces are made. Theorem A does not invoke [OAI].

## 2. Shifted kernel and continuous-time certificate identity

Set U=max(1,θ\max|c|), Λ=max_{i,a,b}Σ_{j≠i}q_{ij}(a,b), and choose R=2(U+Λ+1). For fixed relaxed controls at state i define the nonnegative row
\[
 B_{ij}(p,q)=
 \begin{cases}
 q_{ij}(p,q)/R,&j≠i,\\
 1+(u_i(p,q)+q_{ii}(p,q))/R,&j=i .
 \end{cases}
\tag{3}
\]
The diagonal is at least 1/2; every row sum is 1+u_i(p,q)/R∈[1/2,3/2]. The map in relaxed distributions is continuous and affine in each variable (joint continuity follows from continuity of the elementary rates and costs on compact product action spaces; approximate them uniformly by finite sums of products). Define
\[
 F_i(y)=\min_{p∈P_i}\max_{q∈Q_i}\sum_j B_{ij}(p,q)y_j
 \quad(y\ge0).
\tag{4}
\]
The minmax equals maxmin by compact convex minimax (using weak continuity/affinity). F is continuous, monotone and positively homogeneous. No approximation in time is involved in the following crucial identity:
\[
 u_i(p,q)y_i+\sum_j q_{ij}(p,q)y_j
       = R\left(\sum_j B_{ij}(p,q)y_j-y_i\right).
\tag{5}
\]
Thus a row inequality By≥λy is exactly a generator-plus-cost inequality at exponent R(λ−1). This is a nonnegative shift of the risk-sensitive generator, not an assertion that a continuous-time exponential integral equals a discrete product at deterministic times or ordinary uniformization with sampled costs.

To make its probabilistic use precise, suppose a fixed stationary Max choice gives, for every feasible Min distribution, \sum_j B_{ij}(p,\nu_i)y_j≥λ y_i at all states, where y≥0 is a nonzero finite vector. For an arbitrary predictable Min, the process
\[
 e^{\int_0^t u_{X_{s-}}(p_s,\nu_{X_{s-}})ds-R(\lambda-1)t}\, y_{X_t}
\tag{6}
\]
has compensator drift nonnegative by (5). The compensator formula is just the bounded pure-jump Dynkin/product rule: the jump drift of y(X_t) is Σ_jq_{ij}y_j and the continuous exponential factor contributes (u_i−R(λ−1))y_i. On every finite interval the exponential factor is bounded by a deterministic number, the vector is bounded, and jump intensity is bounded; hence the compensated martingale is integrable and taking expectations is justified. Consequently for any start with y_i>0,
\[
 \mathbb E_i e^{\int_0^T u\,ds}\ge
        e^{R(\lambda-1)T} y_i/\max_j y_j.
\tag{7}
\]
Similarly, if a stationary Min on an invariant set L satisfies By≤λy for all Max choices there, with y strictly positive on L, then the negative-drift analog gives
\[
 \mathbb E_i e^{\int_0^T u\,ds}\le
        e^{R(\lambda-1)T} y_i/\min_{j∈L} y_j
 \quad(i∈L).
\tag{8}
\]
Invariance means zero rates from L to its complement under the fixed Min and all opposing actions; bounded predictable jump compensators then imply no exit almost surely. These estimates hold for the exact continuous-time risk objective without restriction on when opponents change their feasible distributions.

## 3. Compact-action spectral and high/low support structure

We give the structural extension needed for arbitrary compact metric actions; finite projected polytopes alone would not justify the new compact existence assertion.

The argument applies to any continuous affine matrix row choices as in (3) with all row sums bounded between fixed m>0 and M<∞, also to any nonempty safe restriction defined below. For each κ>0 let F_κ(y)=F(y)+κ(Σ_j y_j)1; its underlying stationary matrices are B^{\mu\nu}+κJ. Normalizing F_κ by the sum of its coordinates maps the simplex continuously to itself and strictly into its interior. Brouwer gives a positive eigenvector h_κ with eigenvalue r_κ>0, normalize by max coordinate one. At that vector compact minimax supplies stationary local choices μ_κ,ν_κ such that
\[
 (B^{\mu_\kappa,\nu}+\kappa J)h_\kappa\le r_\kappa h_\kappa
    \quad(\forall\nu),\qquad
 (B^{\mu,\nu_\kappa}+\kappa J)h_\kappa\ge r_\kappa h_\kappa
    \quad(\forall\mu).
\tag{9}
\]
Here each inequality is coordinatewise and holds for all stationary profiles. Because h_κ is strictly positive, the elementary nonnegative-matrix spectral bounds (iterating inequalities, or the weighted sup norm and positive left eigenvector) give the same inequalities for spectral radii. In particular
\[
 \rho(B^{\mu_\kappa,\nu}+\kappa J)\le r_\kappa
       \le \rho(B^{\mu,\nu_\kappa}+\kappa J).
\tag{10}
\]
All r_κ are within [m+nκ,M+nκ]. Take a sequence κ↓0 and a convergent subsequence of the normalized eigenvectors, eigenvalues and stationary policies, using the compactness of their finite product spaces. Passing to limits yields a nonnegative eigenvector h (max one), eigenvalue r, and a stationary spectral saddle
\[
 \rho(B^{\mu_*,\nu})\le r\le\rho(B^{\mu,\nu_*})\quad(\forall\mu,\nu).
\tag{11}
\]
The limit r is unique: (11) identifies the common stationary minmax. It also equals the global growth \lim_{k\to\infty}\|F^k(1)\|_\infty^{1/k}, since F^k(1)≥r^k h and F≤F_κ gives upper bound r_κ^k h_κ/\min h_κ. The same statements apply with either stationary policy fixed, by singleton action sets. In particular for fixed Min the one-player max radius equals the maximum of the stationary matrix radii. Since r_κ→r, any such fixed-Min map has positive supersolutions at exponents arbitrarily above its radius, obtained by regularization. These are purely finite-dimensional compactness facts; no communication condition.

Define
\[
 H(\lambda)=\bigcup\{\operatorname{supp}y:y\ge0,\ F(y)\ge\lambda y\}.
\tag{12}
\]
The maximum of finitely many selected witnesses still satisfies the inequality, since F is monotone; there is a witness h with support exactly H. The membership supports are nested decreasing in λ. A local compact-max choice at h and (7) gives lower growth exponent R(λ−1) whenever i∈H.

For C=H^c, F_i(h)=0 at every i∈C, otherwise a small positive extension at i contradicts maximal support. The safe feasible Min sets are
\[
 P_i^C=\{p∈P_i:\sum_{j∈H}B_{ij}(p,q)=0
                                  \text{ for every }q∈Q_i\}.
\tag{13}
\]
They are compact convex, and nonempty since the minimum in the nonnegative game at h is attained with score zero against every q, and h is positive precisely on H. Safe controls keep the continuous-time process in C as off-diagonal B entries are the rates divided by R. Let G_C denote (4) on C with these safe sets and all original Max choices; if C is empty there is nothing to prove.

**Lemma 1.** The global radius r_C of G_C is at most λ.

Proof. Suppose r_C>λ. Take its maximum-normalized nonnegative eigenvector g, and local Max saddle choices q_i^* at g. Extend g by zero outside C. If H is empty g is itself a larger-support super-eigenvector of F, contradiction. Otherwise we use the compact-action substitute for the finite unsafe-row argument.

The compact metric convex set Q_i contains a countable dense sequence of actions q^{(k)}. Their positive-weight barycenter q_i^0=Σ_{k≥1}2^{-k}q^{(k)} is feasible: for probability measures this is their literal countable mixture, and partial sums with remaining mass assigned to one feasible action converge weakly to it. Weak closedness then gives feasibility. By continuity and nonnegativity,
\[
 \sum_{j∈H}B_{ij}(p,q_i^0)h_j>0
 \quad\Longleftrightarrow\quad p\notin P_i^C .
\tag{14}
\]
Indeed if any q gives a positive score, a dense feasible choice does also, hence the positive mixture does; otherwise score zero is immediate. At each state mix q_i^* with a sufficiently small positive fraction δ of q_i^0, so that (1−δ)r_C>λ. For any i∈C with g_i>0 the mixed choice q_i' gives score at g strictly larger than λg_i on the compact safe set P_i^C. By continuity, that strict inequality holds on an open neighborhood V_i of P_i^C inside P_i. The closed complement P_i\setminus V_i is compact, consists only of unsafe controls, and therefore, by (14), its score at h under q_i' has strictly positive minimum whenever this complement is nonempty. This compactness step is essential when there are infinitely many local actions tending to the safe boundary.

It follows that for sufficiently large M' the vector w=M'h+g has \sum_j B_{ij}(p,q_i')w_j≥λg_i for every p∈P_i at each i∈C with g_i>0: on V_i the contribution of g alone suffices; on the complement the h contribution suffices. There are finitely many states so the same scale works throughout. On H, monotonicity gives F(w)≥M'F(h)≥λw, and zero coordinates outside both supports have automatic nonnegative left side. Thus F(w)≥λw with strictly larger support, contradiction. ∎

By the compact spectral saddle, a stationary Min on C has fixed-Min max radius ≤λ. For any η>0 positive regularization gives a strictly positive vector y on C satisfying the upper row inequality for this fixed choice at exponent λ+η (choose eigenvalue ≤λ+η). Its policy does not change with η. Equation (8) and η↓0 give an all-history upper asymptotic exponent R(λ−1) on C.

Define
\[
 \lambda_i=\sup\{\lambda>0:i∈H(\lambda)\}.
\tag{15}
\]
The constant vector lower bound and maximum-coordinate upper bound imply \lambda_i∈[1/2,3/2]. If λ<\lambda_i then i∈H(\lambda), if λ>\lambda_i then i∉H(\lambda). Membership at equality is not required. The high and low guarantees establish the value
\[
 v_i=\frac{R(\lambda_i-1)}{\theta}.
\tag{16}
\]
It is automatically bounded by max|c| using (1) and bounded running costs. More tightly, the same constant-vector bounds use the actual minimum and maximum row sums 1+u_i/R. The liminf/limsup reversed criteria and minimax/maximin agree because (7) and (8) approximate these exponents from both sides.

## 4. Simultaneous stationary policies and their sharp asymmetry

Let the distinct \lambda_i levels in ascending order be \lambda^{(1)}<...<\lambda^{(m)}, with tier T_j and cumulative lower set L_j=\bigcup_{k≤j}T_k. For all small positive η, L_j=H(\lambda^{(j)}+η)^c. The safe subgame depends only on L_j, so Lemma 1 by η↓0 gives its global radius≤\lambda^{(j)}. Choose a stationary spectral-optimal Min μ^{(j)} on L_j, then use this policy just on its new tier T_j. Any stationary Max matrix under the patched Min is block lower triangular in increasing tiers (safe choices have no upper transitions). Its diagonal block on T_j is a nonnegative principal submatrix of a stationary matrix of the local μ^{(j)} subgame, hence has radius ≤\lambda^{(j)}. The restriction to each invariant L_j therefore has all these stationary matrix radii ≤\lambda^{(j)}. By the one-player compact spectral result of §3, this fixed-Min max radius is also ≤\lambda^{(j)}. Apply positive regularization with an arbitrarily small exponent increase and (8) to the chosen fixed policy on L_j, yielding limsup≤R(\lambda^{(j)}−1)/θ for every start in its tier against arbitrary predictable Max. This is one exact stationary Min simultaneously.

For Max choose positive strictly increasing thresholds a_j<\lambda^{(j)} sufficiently close to the levels that H(a_j)=H_j=\bigcup_{k≥j}T_k and R(\lambda^{(j)}−a_j)/θ≤ε. Choose maximal-support super-eigenvectors h^{(j)} for these thresholds and their stationary maximizing choices. Use the choice on T_j only. In descending order let g_m=h^{(m)} and g_j=max(h^{(j)},s_jg_{j+1}), where s_j>0 is sufficiently large that s_jg_{j+1} dominates h^{(j)} on H_{j+1}. On T_j the old right-side coordinate h^{(j)} is unchanged and all left-side coordinates increase. On H_{j+1} the previous scaled right sides are preserved and the earlier stronger threshold ≥a_j still holds; zero coordinates are automatic. Thus the globally patched fixed Max has a super-eigenvector g_j of support H_j at threshold a_j for each tier, with row inequalities against all feasible Min. Equation (7) proves the asserted simultaneous near-optimality.

Exact stationary Max need not exist. Take two states i,H, θ=1, H absorbing with running cost 2. At i Min actions A,B, Max b_1,b_2. Row A has no jump for either action, with running cost 1 under b_1 and 0 under b_2. Row B has zero running cost under either action, no jump under b_1 and rate 1 jump to H under b_2. Min always choosing A gives rate≤1. For any η∈(0,1), fixed Max probability q∈(0,η] on b_2, set y_i=1 and y_H large enough that q(y_H−1)≥1−η. At i row A generator-plus-cost score is 1−q≥1−η; row B gives q(y_H−1)≥1−η, and at H score is 2y_H≥(1−η)y_H. The lower bound (7) directly, or its generator form, gives rate≥1−η. Thus value i is 1. If a stationary Max chooses q=0 then Min B guarantees rate 0. If q>0, Min A guarantees rate 1−q<1. No exact stationary Max guarantee from i exists. This establishes all of Theorem A, including the asymmetry.

## 5. Conditional algorithm via a rational-cost reduction

We now restrict to the rational finite-coordinate and projected-polytope input of Theorem B. Choose U,Λ,R rational as in §2. Each elementary row B^{ab}_{ij} of (3) is nonnegative rational and has positive row sum
\[
 s_i^{ab}=\sum_j B_{ij}^{ab}=1+\theta c_i^{ab}/R\in[1/2,3/2].
\tag{17}
\]
For a local choice (p,q), B_i(p,q)=Σ_{a,b}p_a q_b B_i^{ab}, just as in the earlier discrete kernel. Instead of redoing the entire conditional discrete proof for general rational nonnegative row kernels, we make an exact rational-probability reduction and a certified small relative error in entries.

Let ε=2^{-k}; choose dyadic
\[
 0<\delta\le\min(1/64,\theta\epsilon/(64R))
\tag{18}
\]
within a factor of two of the upper bound. All numbers including log(1/δ) have polynomial binary lengths. Form exact stochastic rows
\[
 \widetilde p_{ij}^{ab}=B_{ij}^{ab}/s_i^{ab},
\]
and choose a rational dyadic cost \widetilde u_i^{ab} within δ of \log s_i^{ab} (all log arguments lie in [1/2,3/2], so this is ordinary polynomial-bit arithmetic). Use θ'=1 for the constructed discrete risk-sensitive game and the same nonempty local polytopes. Its elementary multiplicative row
\[
 \widetilde B_{ij}^{ab}=\widetilde p_{ij}^{ab}e^{\widetilde u_i^{ab}}
\]
has, coordinatewise, the uniform comparison
\[
 e^{-\delta}\widetilde B_{ij}^{ab}\le B_{ij}^{ab}
                 \le e^\delta\widetilde B_{ij}^{ab}.
\tag{19}
\]
In particular zeros are preserved exactly, the artificial probabilities/costs and polytopes have polynomial rational input length, and mixing over any feasible pair retains (19). The artificial game is just an algorithmic surrogate, not a time-sampled version of the continuous process.

Apply the conditional projected-polytope theorem [S4] (finite-actions version [S3] when unconstrained), with precision δ in its log units, to the discrete kernel \widetilde B. Its proof computes all approximations \hat \ell_i with |\hat\ell_i-\log\widetilde\lambda_i|≤δ, rational feasible stationary μ,ν, and rational logarithmic witness vectors from its tier patching proof. Precisely for each start i it supplies a positive vector on an invariant lower set containing i with row upper guarantee ≤e^{\log\widetilde\lambda_i+\delta} and a nonnegative vector positive at i with row lower guarantee ≥e^{\log\widetilde\lambda_i-\delta}. These are actual row certificates against every local opposing feasible distribution, not merely asymptotic value claims: see [S3, equations (19)–(24)] and [S4, §§5–6]. Their log coordinates (for positive entries) are rational of polynomial binary length; zeros are symbolic. Invariance of the lower sets is an input support property and therefore unchanged by (19).

The high supports of B and \widetilde B give
\[
 H_{\widetilde B}(\lambda)\subset H_B(e^{-\delta}\lambda),\qquad
 H_B(\lambda)\subset H_{\widetilde B}(e^{-\delta}\lambda),
 \qquad
 |\log\lambda_i-\log\widetilde\lambda_i|\le\delta .
\tag{20}
\]
Indeed (19) implies the same pointwise multiplicative upper/lower comparison of the two nonnegative minimax maps and hence transforms each super-eigenvector inequality, with its exact support, into the stated one for the other map. Taking membership suprema proves the last inequality without any assumption that a limiting eigenvector is positive at a particular state.

Transfer the row certificates themselves by (19). For each i the upper policy witness now certifies B at rate ≤e^{\log\widetilde\lambda_i+2\delta}≤\lambda_i e^{3\delta}, and the lower at rate ≥e^{\log\widetilde\lambda_i-2\delta}≥\lambda_i e^{-3\delta}. Equations (7) and (8) give the continuous-time rates R(\lambda_i e^{±3δ}−1)/θ with the original rational logarithmic spans divided by θT. Since \lambda_i≤3/2 and δ≤1/64,
\[
 \frac{R\lambda_i}{\theta}(e^{3\delta}-1)
 \le\frac{6R\delta}{\theta}<\epsilon ,
\]
and the lower exponential error is no greater. This proves (2) for every admissible predictable opponent, using the exact continuous generator and the returned feasible rational stationary policies.

To approximate the numerical values compute a rational approximation z_i of e^{\hat\ell_i} to error ≤δ. The logs \hat\ell_i are within 2δ of \log\lambda_i by (20), and bounded uniformly because \lambda_i∈[1/2,3/2]. Thus |z_i−\lambda_i|≤δ+(3/2)(e^{2δ}−1)≤5δ. The rational result R(z_i−1)/θ has error ≤5Rδ/θ<ε. This last approximation and the artificial log costs require only polynomial precision bits even if the numerical rate R or θ is exponentially large (their logarithms in magnitude are polynomial in their binary input size). All polynomial-bit complexity follows from [S4] on the rational surrogate. Its cap-LP oracle does not enumerate projected vertices, and the new reduction introduces none. This completes Theorem B.

## 6. Consequences and proper scope

The result solves the finite-state relaxed-control version of the continuous-time nonergodic statewise risk-sensitive average problem without any small-cost, blanket Lyapunov, or every-pair communication hypothesis. Countably many states with unbounded costs/rates require additional arguments and are not claimed. For compact spaces we prove unconditional existence, not polynomial algorithms for black-box continuous spaces; the computational theorem is precisely the explicit rational elementary arrays with projected-polytope inputs.

The proof imports the finite-action maximal-support criterion and tier patching from [S3], the positive regularization spectral saddle from [S2], and the logarithmic projected-polytope game oracle from [S4]. The new structural ingredient for compact spaces is the safe-set open neighborhood using a strict radius gap on the safe controls and uniform positive mass into H over the compact complement, instead of choosing a finite scale by a finite list of unsafe rows. The new model transfer is (5) with all-history predictable Feynman–Kac inequalities and the controlled log-relative rational reduction (17)–(20). Positive-cone spectral methods and Dynkin's formula are classical ingredients; no generic first HJI-equation or compact-action minimax claim is made.

## References

[GKP] M. K. Ghosh, K. Suresh Kumar, C. Pal, *Zero-sum risk-sensitive stochastic games for continuous time Markov chains*, arXiv:1603.02400, https://arxiv.org/pdf/1603.02400 ; Stochastic Analysis and Applications (2016), DOI10.1080/07362994.2016.1180995. Actual §4 p.8 every stationary pair irreducible; Theorem 4.4 and §5 p.18 small-cost condition. General countable-space source and relaxed cost convention.

[GGPP] M. K. Ghosh, S. Golui, C. Pal, S. Pradhan, *Zero-sum stochastic games in continuous-time with risk-sensitive average cost criterion on a countable state space*, arXiv:2109.08837, https://arxiv.org/pdf/2109.08837 ; Mathematical Control and Related Fields, DOI10.3934/mcrf.2023003. Equation (2.4) and Definitions 2.2–2.3 individually initialized predictable/relaxed average criterion, actual Assumption 2.2 every stationary pair irreducible plus stability. The HJI and general countable-space methods are credited.

[GZ] Guo and Zheng, *Risk-sensitive continuous-time stochastic games with the average criterion and a compact state space*, Stochastic Processes and their Applications 188 (2025), 104688, DOI10.1016/j.spa.2025.104688. Publisher abstract https://www.sciencedirect.com/science/article/abs/pii/S0304414925001292 . Adjacent common-eigenvalue existence/iteration under compactness and equicontinuity, not asserted to have the present statewise nonergodic scope.

[S1] B. Stone, *Polynomial-bit value approximation and stationary near-optimal play in concurrent risk-sensitive stochastic games*, January 1, 2027. https://github.com/blakestone-x/math/tree/2bb1bddf6b90e76c65f569c5191a65d9f16e8638/Theoretical-Computer-Science/ChenGuoGuoZhang-EntropicConcurrentGames-AllRiskParameters-PolynomialBitValueStationarySaddle-20270101 .

[S2] B. Stone, *Concurrent entropic stochastic games: Global spectral saddle and full-support initial laws without irreducibility*, January 1, 2027. https://github.com/blakestone-x/math/tree/9fc5489103fb1dabf6419cf7958013027007220f/Theoretical-Computer-Science/ChenGuoGuoZhang-ConcurrentEntropicGames-GlobalSpectralSaddle-NoIrreducibility-20270101 .

[S3] B. Stone, *Concurrent risk-sensitive games without irreducibility: Statewise values, stationary near-saddles, and conditional polynomial-bit algorithms*, January 1, 2027, immutable preceding discrete finite-action companion https://github.com/blakestone-x/math/tree/eaa9e91941ebbf2acd0397c9bf48e02800ab9397/Theoretical-Computer-Science/ChenGuoGuoZhang-ConcurrentEntropicGames-FullNonergodicStatewiseValue-StationarySaddleApproximation-20270101 .

[S4] B. Stone, *Succinct polyhedral concurrent entropic stochastic games: All-state stationary near-saddles and polynomial-bit log oracles*, January 1, 2027, immutable preceding discrete polyhedral companion https://github.com/blakestone-x/math/tree/59eb05e075bf6c687d2db9de6952424b0d1a4cf9/Theoretical-Computer-Science/ChenGuoGuoZhang-ConstrainedConcurrentEntropicGames-SuccinctPolyhedralMixedActions-AllStatePolicies-20270101 .

[OAI] OpenAI, *Strongly polynomial linear programming*, November 24, 2026, §8 Theorem 8, actual PDF p.38. https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints/Strongly-polynomial-linear-programming-November-24-2026 . Conditional contraction input used solely in Theorem B.
