# Exact first-order entropy for the mixed infinite-exponent endpoints: box input, supremum-metric output, and complete volume rigidity

26 December 2026. Candidate for independent mathematical and priority review; no claim of human peer review, formal verification or established priority.

## 1. Definitions, results and sources

Take μ_j>0 nonincreasing, regularly varying with index −m, m>0. Let \mathcal E_p=D_\mu(B_{\ell^p}) in real sequence spaces, with p=∞ interpreted as the box Π[-μ_j,μ_j]. Let H(ε)=log N(ε;\mathcal E_p,\ell^q) in natural logarithms and H_2=H/log2. In the strictly compact regime put m_*=m+1/p−1/q>0 with 1/∞=0 and n_ε=max{j:μ_j j^{1/q−1/p}≥ε}. Define for finite q the scalar Lagrangian
\[
F_\lambda^{(q)}(P)=\inf_{Y|X}\{I(X;Y)+\lambda\mathbb E|X-Y|^q\},\quad X\sim P.
\]
For the supremum metric define instead the scalar hard-error information function
\[
R_D^{(\infty)}(P)=\inf_{Y|X:\,|X-Y|\le D\ a.s.} I(X;Y),\quad D>0.
\]
All information uses nats.

**Theorem A (box input, finite q).** For p=∞, 1≤q<∞, m>1/q, let
\[
G_q(A)=\sup_{\operatorname{supp}P\subset[-A,A]}F_1^{(q)}(P),\quad
C=\int_0^\infty G_q(t^{-m})\,dt,\quad
\beta=\frac1{mq}\in(0,1).
\]
Then C is finite positive and
\[
H(\varepsilon)/n_\varepsilon\longrightarrow K=(1-\beta)C(\beta C)^{\beta/(1-\beta)}.
\]

**Theorem B (finite p, supremum metric).** For 1≤p<∞, q=∞, m>0, let
\[
J_p(s)=\sup_{P:\,M_p(P)=\mathbb E|X|^p<\infty}\big[R_1^{(\infty)}(P)-sM_p(P)\big],
\quad C=\int_0^\infty J_p(t^{mp})\,dt.
\]
Then C is finite positive and
\[
H(\varepsilon)/n_\varepsilon\longrightarrow K=(mp+1)(C/(mp))^{mp/(mp+1)}.
\]
This is genuinely hard-error quantization, not a claim that the q→∞ limit of an average-distortion optimizer can be exchanged.

In both cases if μ_j∼c j^{-m}, then H(ε)∼K(c/ε)^{1/m_*}; for general regularly varying axes, with φ(x)=μ_floor(x)+1, the exact source ratio is
\[
\lim_{\varepsilon\downarrow0}\frac{\varepsilon H_2(\varepsilon)^{1/p-1/q}}{\phi(H_2(\varepsilon))}
=(K/\log2)^{m_*}.
\]

**Theorem C (endpoint volume rigidity).** In both mixed endpoint cases the optimized projected-volume coefficient is strictly smaller than K:
\[
K> K_{\rm vol}=m_*\,W^{1/m_*},\qquad
W=\frac{\Gamma(1+1/p)}{\Gamma(1+1/q)}p^{1/p}q^{-1/q},
\]
where the factor ∞^{1/∞}=1 and Γ(1+1/∞)=1. The previously established all-finite formula has equality exactly p=q=1 and p=q=2. The prior p=q=∞ exact box formula also gives strict gap K>m. Thus in the strictly compact regularly varying regime the optimized projected-volume constant is attained exactly for (1,1) and (2,2), now among all Banach exponent pairs.

**Attribution and exact source scope.** Allard–Bölcskei, *Metric entropy of ellipsoids in Banach spaces: Techniques and precise asymptotics*, JFA 2026 DOI10.1016/j.jfa.2026.111400, latest arXiv:2504.18321v2, https://arxiv.org/html/2504.18321v2, Theorem13(iii),(iv) explicitly covers p,q∈[1,∞]; it supplies comparison bounds, not the above exact limiting constants for mixed infinite exponents. The same paper Theorem18 (lines476–483) gives the explicit all-scale rectangle entropy H_2(ε)=Σ_{k≥1} log₂(1+1/k) #{j:μ_j>k ε}, equivalent to N=Π_j ceil(μ_j/ε) when μ_j→0. Its Corollary19 gives polynomial-axis coefficient. We credit this entirely, including the p=q=∞ exact formula, rather than count it as new. The earlier order of entropy numbers for diagonal operators is classical: Carl 1981 JAT32 135–150; Kühn 2005 Rev.Mat.Complut.18 479–491 Thm2.2; Kühn 2008 JAT153 40–52 and Fischer 2020 JAT251 105343 arXiv1903.00541 (for p>q). Thus our claim is the precise scalar variational limit and rigidity, not the order, finite-dimensional norm estimates, or type covering as a new method. Standard entropy-rate distortion duality, Shannon lower bounds, and discrete type covering credited to Csiszár–Körner and Polyanskiy–Wu *Information Theory: From Coding to Learning* (2025); Donoho 2000-38 Section8.2 historical minimax entropy context. Prior gate provisional: conventional exact mixed endpoint and diagonal entropy searches found no equivalent exact scalar constant beyond the completely prior pure box and Hilbertian endpoints. No settled priority claim. In a separate note the critical compact case p>q with slowly varying summed r-tail has been treated (including p=∞); the present note requires m_*>0.

## 2. Scalar lemmas for the box-input endpoint

For P supported in [-A,A], A finite, the scalar F_\lambda is finite (zero reproduction, or bounded quantization), nonnegative, and concave in P by the Gibbs formula
\[
F_\lambda^{(q)}(P)=\inf_Q\int -\log\!\left(\int e^{-\lambda|x-y|^q}Q(dy)\right)P(dx).
\tag{1}
\]
To prove (1), use I(X;Y)=inf_Q E D_KL(P_{Y|X}||Q), by the KL chain rule, and interchange two infima. Pointwise conditional minimization is the Gibbs tilt of Q by e^{-λ|x−y|^q}; its cost equals the negative log normalizer by elementary KL identity. Measurability follows from the positive kernel and integration. Taking inf over Q gives (1) and concavity. Scaling both X,Y yields F_\lambda(P)=F_1(P^{(\lambda^{1/q})}), where superscript denotes scaling.

Scalar constrained rate R_P(D)=inf I under E|X−Y|^q≤D has nonincrease, convexity by independent mixing of channels (discard selector), and finite continuous values on D>0 by fixed lattice rounding. Supporting-line duality, including the extended endpoint D=0, gives R_P(D)=sup_{λ≥0}(F_\lambda(P)−λD). Set F_0=0. All infima may be taken approximately.

G_q(A) in §1 is nonnegative nondecreasing, continuous on A>0. For continuity, clip all reproductions to [-A_0,A_0] for sources in that interval, decreasing error. Hence |F_{\lambda'}(P)−F_\lambda(P)|≤ (2A_0)^q|λ'−λ| uniformly over these sources, by infimum comparison of the linear λ objectives. Since G_q(A)=sup_{supp P⊂[-1,1]}F_{A^q}(P), local continuity follows even after supremum. For small A, zero reproduction gives G_q(A)≤A^q. For large A, deterministic unit-grid quantization has distortion ≤1 and output alphabet size≤2A+3, giving G_q(A)≤1+log(2A+3). Positivity for large A follows from the standard Shannon lower bound or directly from Section9 below; choose uniform on [-A,A], then F_1≥log(A/Γ(1+1/q)). Thus C integral finite positive: near t=0 logarithmic growth, near t=∞ decay O(t^{-mq}), using mq>1.

## 3. Exact finite-block box-input covering lemma

Let L fixed, A_i>0 and n_i/n→α_i>0. Cover the box with n_i coordinates in [-A_i,A_i], each group i, by ℓ^q balls of radius (nD)^{1/q}, D>0. Then the normalized log covering limit is
\[
E_{\alpha,A}(D)=\sup_{\lambda\ge0}\left[-\lambda D+\sum_i\alpha_i G_q(\lambda^{1/q}A_i)\right],
\tag{2}
\]
where G_q(0)=0. Indeed for any independent group source distributions P_i supported in their intervals, choose a deterministic covering center for every vector (first valid of finite centers, measurable). Information ≤log(number of centers). Source independence and chain rule imply I(X;Y)≥Σ_{ij} I(X_{ij};Y_{ij}); total expected q-error≤nD. Therefore lower bound at each λ is Σ α_i F_\lambda(P_i)−λD. Take n→∞, then sup over λ,P_i independently, giving (2).

For upper bound, fix D_0∈(0,D) and η>0, then grid spacings g,h>0 so D_0^{1/q}+(g+h)C_0^{1/q}<D^{1/q}, with n_total≤C_0 n. Round original input toward zero on g-grid; it stays in each allowed interval. Each coordinate value is from fixed finite alphabet A_i^g. For tuple of empirical group types P_i, choose approximate channels optimizing Σα_{i,n}R_{P_i}(D_i) under Σα_{i,n}D_i≤D_0. This infimum is convex nonincreasing in available distortion by mixing and finite for positive D, thus supporting-line dual as above yields sup_λ[-λD_0+Σα_{i,n}F_\lambda(P_i)]; bounded by E_{\alpha_n,A}(D_0). Take total information ≤E_{\alpha_n,A}(D_0)+η. Clip outputs to each interval and round to h-grid; error-root per n increases at most h C_0^{1/q} by Minkowski, I cannot increase. Round each row of conditional joint counts to integers, down all but one cell then use last cell remainder, preserving input row sums. The ℓ^1 probability perturbation per group ≤2|A_i^g||B_i^h|/n_i. Finite alphabets (fixed before n→∞) imply uniform continuity of entropy and bounded error functions, so rounded types' normalized I ≤ E_{\alpha_n,A}(D_0)+2η and total distortion-root ≤ fixed D_1^{1/q} strictly between D_0^{1/q}+h C_0^{1/q} and D^{1/q}−g C_0^{1/q} for large n, uniformly in the input type.

For each tuple choose output word uniformly from its prescribed output types independently across groups. For every input word of that tuple the probability of prescribed joint counts is the ratio of conditional row multinomials to the output multinomial in each group. Standard elementary bounds (n+1)^{-l}e^{nH(type)}≤multinomial≤e^{nH(type)} give probability ≥(C_0n+1)^{-C_1} exp[-n(E_{\alpha_n,A}(D_0)+2η)], with C_1 fixed. These bounds follow by evaluating multinomial probability at the empirical probabilities: the count vector is a mode (transfer a surplus count to deficient cell increases mass) and number of possible count vectors ≤(n+1)^l; upper follows probability ≤1. Draw exp[n(E_{\alpha_n,A}(D_0)+4η)] words, rounded up. Miss probability for a fixed input is ≤exp[-(C_0 n+1)^{-C_1}exp(2nη)]. Union over at most exp(O(n)) inputs and polynomially many type tuples (or each type separately then union codebooks) gives full deterministic cover of the quantized inputs at D_1-root. Original rounding fits D-root. Thus limsup rate ≤limsup E_{\alpha_n,A}(D_0)+4η.

For α_n multiplicatively within 1+ζ of α, (2) implies E_{\alpha_n,A}(D_0)≤(1+ζ) E_{\alpha,A}(D_0/(1+ζ)), by nonnegativity of all G. E finite by uniform lattice-quantization bound (use each group bounded support, choose fixed small spacing at each coordinate so normalized q-distortion meets D, hence uniform rate); E convex nonincreasing by (2) and continuous for D>0. Let ζ→0, η→0 and D_0↑D. This proves exact finite-block lemma, with all inputs covered (not only random source realizations).

## 4. Scalar hard-error lemmas for finite p, q=∞

Fix D>0 and set R_D(P)=R_D^{(\infty)}(P). A deterministic lattice rounding to spacing D has error≤D. If integer rounded coordinate K=trunc(X/D), E|K|^p≤M_p(P)/D^p. Gibbs entropy bound gives H(K)≤log Z_p(s)+s M_p(P)/D^p for s>0, Z_p(s)=Σ_{k∈Z} e^{-s|k|^p}. Therefore R_D(P)<∞ for finite p-moment P. Countable entropy bound follows by relative entropy against the Gibbs discrete distribution (or finite coarse-grainings and monotone limit), which has finite cross entropy. The hard-constrained analogous exact Gibbs identity is
\[
R_D(P)=\inf_Q\int -\log Q([x-D,x+D])\,P(dx).
\tag{3}
\]
For any Q the optimal feasible conditional law relative to Q is Q restricted to the interval, normalized by its positive mass; relative entropy =negative log interval mass, by KL chain rule. If mass zero on a set of positive P measure the objective is infinite; if zero only on a null set define any feasible conditional point mass there. This is a measurable kernel. Formula (3) follows interchanging infima of conditional relative entropy and Q as in (1), and shows concavity in P. Scaling R_D(P)=R_1(P^{(1/D)}).

For J_p(s) in §1, constant zero source gives J≥0. It is convex nonincreasing as supremum of affine functions. At s≥1 unit-grid rounding and Gibbs penalty s give J_p(s)≤log Z_p(s)=O(e^{-s}) as s→∞ (because |k|^p≥|k| for integer |k|≥1). At 0<s≤1, choose lattice penalty 1/(1+M), M=M_p(P); Z_p(h)≤3/h for h≤1, giving R_1(P)≤log3+1+log(1+M). Maximization of log(1+M)−sM yields J(s)=O(1+log(1/s)). Thus finite, continuous on s>0, integrable at t=0 and ∞ after s=t^{mp}. For lower bound and divergence choose X uniform on N equally likely real points mutual spacing strictly greater than 2; then any hard-error output determines X uniquely and R_1(P)=log N. Support in [−3N,3N], moment≤(3N)^p, choose N=floor(s^{-1/p})≥2 for small s. Gives J(s)≥log N−3^p→∞, hence C positive.

Bounded-source approximation: write X_T=X1_{|X|≤T}, P_T its law, B=1_{|X|>T} with b=P(B=1)→0. Then M_p(P_T)≤M_p(P) and R_D(P)≤R_D(P_T)+o(1). On B=0 use an approximate optimal hard-feasible channel for P_T; on B=1 round X on spacing D. Error≤D everywhere. Include indicator B in the information upper bound (discard selector for real reproduction), cost H(B)→0. Weighted central conditional information ≤full I(X_T;Y_c) by B→X_T→Y_c Markov and chain rule. Weighted tail entropy bounded by b log Z_p(1)+D^{-p}E[|X|^p;B=1]→0. Thus inequality, after arbitrary near-optimal error→0. This allows restricting each profile supremum with upper moment budget to bounded sources.

One lower-bound technical point: define relaxed penalized function
\[
L_{\lambda,D}(P)=\inf_{Y|X}[I(X;Y)+\lambda P(|X-Y|>D)].
\]
For bounded source P, L_{\lambda,D}(P)↑R_D(P) as λ→∞. Indeed monotonicity and ≤R_D immediate. Clip reproductions to the fixed source interval, preserving or decreasing violation probability and I. Given λ→∞ choose near-minimizing joints; objective bounded by R_D+1, so violation probability→0. By weak compactness of probability laws on the compact product, take a subsequence with convergent joint laws; input marginal is fixed. The violation set {|x−y|>D} is open, hence its probability in the limit is ≤liminf and zero. Mutual information is lower semicontinuous under weak convergence of joints: relative entropy variational formula against bounded continuous test functions and weak convergence of joint marginals and their products imply this. Thus the limit is hard-feasible and I(limit)≤liminf objectives, yielding equality. This step avoids treating a rare uncovered input event as exact hard-distortion feasibility.

## 5. Exact finite-block hard-error covering lemma

Fix L groups, w_i>0, n_i/n→α_i>0. Consider weighted p-ball Σ_i w_i Σ_j |x_{ij}|^p≤n. Let E_{\alpha,w}(D) denote normalized log covering limit at sup radius D>0. Then
\[
E_{\alpha,w}(D)=\sup_{\sum_i\alpha_i w_i M_p(P_i)\le1}\sum_i\alpha_i R_D(P_i).
\tag{4}
\]
Define U_{\alpha,w}(D,B) same supremum with budget B≥0. For fixed D, U finite by uniform Gibbs lattice bound under moment budget, nonnegative, nondecreasing, concave in B≥0 by (3) and mixing each source, U(D,0)=0 (all sources zero). Thus continuous on B>0. Scaling gives U(D,B)=U(1,B/D^p) (source/reproduction step D) and E(D)=U(1,D^{-p}), hence E continuous for D>0.

Lower bound: choose feasible bounded profile P_i in (4), using bounded approximation above without increasing moment. Draw independent coordinates according to this profile. For fixed a_0∈(0,1), scaled source a_0 X belongs to weighted body with probability→1 by LLN and n_i/n→α_i. Reproduce center divided by a_0 on this event, and zero otherwise. The information of whole reproduction ≤log(M_n+1) where M_n number centers; expected sum of indicators |X_{ij}−Y_{ij}|>D' over coordinates is o(n) for any fixed D'>D/a_0, since all errors≤D/a_0 on the body event. Then tensorization by independence gives
\[
n^{-1}\log(M_n+1)\ge\sum_i(n_i/n)L_{\lambda,D'}(P_i)-\lambda o(1)
\]
for every λ>0. Take n→∞, then λ→∞, yielding ≥Σα_i R_{D'}(P_i). For each D'>D select a_0 near 1 satisfying D/a_0<D'. Sup over all feasible bounded profiles, then all profiles by truncation gives ≥E(D'). Let D'↓D and continuity above gives lower bound E(D). No hard-feasibility asserted on exceptional events.

Upper bound: fix 0<D_0<D, η>0 and small grid spacings g,h>0 with D_0+2g+h<D. First split vector x into sparse part of coordinates |x|>T and bounded remainder, and round each toward zero on g-grid. Each ordinary sup error≤g and weighted p-cost≤n. The sparse part after rounding has ≤n/(w_min T^p) nonzeros and signed integer magnitudes with ordinary sum≤n/(w_min g^p) since p≥1. Thus it has at most
\[
\sum_{j\le n/(w_{\min}T^p)}
\binom{n_{\rm tot}}{j}2^j\binom{\lfloor n/(w_{\min}g^p)\rfloor}{j}
\tag{5}
\]
possible rounded vectors, including zero. Here n_tot≤C_0 n. The normalized log of the nonzero-support term with fraction z=j/n bounded by z log(2e² C_0/(w_min g^p z²)) using elementary binomial upper bounds; supremum→0 as support fraction→0. Choose T large after g fixed so normalized log list ≤η+o(1).

The bounded rounded type in each group has fixed alphabet A, profile P_i satisfying Σ α_{i,n}w_iM_p(P_i)≤1. Choose channels with pointwise error≤D_0, total normalized information≤U_{\alpha_n,w}(D_0,1)+η. Clip output to [-T,T], decreasing error, and round on h-grid, increasing every error by at most h, information nonincrease. Discrete joint supports only include pairs with distance≤D_0+h. For each input row with positive count, choose one of its allowed cells having positive conditional probability, round all other allowed cell counts downward, assign remaining integer count to that chosen allowed cell. All disallowed cells remain zero. This gives joint type with correct input row counts, all errors≤D_0+h, probability ℓ^1 discrepancy≤2|A||B|/n_i, information increase at most η uniformly for sufficiently large n by continuity on finite simplex. Row count zero contributes zero and needs no choice.

As in §3, uniform output-word types give probability for each input to achieve the prescribed joint counts at least (C_0 n+1)^{-C_1} exp[-n(U_{\alpha_n,w}(D_0,1)+2η)]. With ceil(exp[n(U+4η)]) independent output samples, union bound covers every input of each tuple, and there are polynomially many type tuples. Thus bounded rounded part covered with hard sup error≤D_0+h and rate≤limsup U(D_0,1)+4η. Sum centers with every sparse exact rounded vector, costing (5); both original rounding errors plus D_0+h fit D. This produces a worst-case cover.

For α_n multiplicatively close to α by 1+ζ, nonnegative R and moment cost give U_{\alpha_n,w}(D_0,1)≤(1+ζ)U_{\alpha,w}(D_0,1+ζ). By continuity in positive budget and D, let ζ↓0, η↓0, D_0↑D, concluding (4).

Cost duality: supporting nonnegative slope μ at B=1 of U_\alpha,w(D,B) yields exact
\[
E_{\alpha,w}(D)=\inf_{\mu>0}\left[\mu+\sum_i\alpha_i J_p(\mu w_i D^p)\right].
\tag{6}
\]
Indeed for any μ≥0, maximize R_D(P)−μ w_i M_p(P) separately per group and add μ, an upper bound under budget. Supporting slope gives reverse by considering every actual finite budget B: U(B)≤U(1)+μ(B−1), also at B=0 by concavity. Then taking unrestricted profiles proves equality. μ=0 cannot give finite bound, since arbitrarily widely spaced equiprobable sources have R_D→∞. Scale by D to obtain the argument μ w_iD^p in (6). There is no interchange of unequal sup/inf operations; (6) follows from one-dimensional supporting lines.

## 6. Regular variation and universal normalized middle intervals

Let v_j=μ_j j^{1/q−1/p}. For either mixed endpoint v_j is RV index −m_*<0, not necessarily monotone. It tends zero by elementary dyadic Potter bounds on monotone μ. Hence n=n_ε finite and tends∞. Since v_n≥ε>v_{n+1}, and adjacent ratios μ_{n+1}/μ_n→1 (bracket by μ_floor(tn) then t↓1), ε/v_n→1. For all fixed 0<δ<T<∞, normalized scales converge uniformly on δ≤j/n≤T by monotone bracketing and continuity of the RV limiting function.

For p=∞, q finite scale z_j=n^{1/q}x_j/ε, target radius n^{1/q}; allowed |z_j|≤A_{j,n}=n^{1/q}μ_j/ε=(μ_j/μ_n)(v_n/ε). Thus A_{j,n}→(j/n)^{-m} uniformly in relative ratio on compact intervals. For each small ρ>0 there is C independent of n and j large enough with
\[
A_{j,n}\le C(j/n)^{-m-\rho}\quad(j\le n),\qquad
A_{j,n}\le C(j/n)^{-m+\rho}\quad(j\ge n).
\tag{7}
\]
This follows by bounding μ_{2j}/μ_j between 2^{-m−ρ} and 2^{-m+ρ} for large j, then doubling and monotonicity. Fixed exceptional j have A_{j,n} bounded by a polynomial in n using the same bounds on μ_n.

For finite p, q=∞ scale z_j=x_j/ε, target radius 1; constraint Σ w_{j,n}|z_j|^p≤n with w_{j,n}=n ε^p μ_j^{-p}=(ε/v_n)^p(μ_n/μ_j)^p, and v_n=μ_n n^{-1/p}. Write k=mp. Uniform middle asymptotic w_{j,n}/(j/n)^k→1. For small ρ>0, possibly using different ρ from (7), and j≥j_0,
\[
w_{j,n}\ge c(j/n)^{k+\rho}\quad(j\le n),\qquad
w_{j,n}\ge c(j/n)^{k-\rho}\quad(j\ge n).
\tag{8}
\]
Fixed j<j_0 have w_{j,n}≥c'/a_n, a_n=μ_n^{-p}, bounded polynomially. Same doubling argument applied to monotone increasing μ^{-p}.

For p=∞, finite q, continuum of middle box widths A(t)=t^{-m} gives at fixed λ>0
\[
\int_0^\infty G_q(\lambda^{1/q}t^{-m})\,dt=C\lambda^{1/(mq)}=C\lambda^\beta.
\]
Consequently the full continuum expression in (2) at budget D is
\[
\sup_{\lambda\ge0}[-\lambda D+C\lambda^\beta]
=K D^{-\beta/(1-\beta)}.
\tag{9}
\]
Positive finite maximizer λ=(β C/D)^{1/(1−β)}. Changing width A(t) by multiplicative b>0 replaces integral C by b^{1/m}C, hence K by b^{1/[m(1−β)]}K. On δ<j/n≤T choose fixed finite step widths A^- and A^+ within multiplicative (1−θ) and (1+θ) of A that sandwich A_{j,n} for large n: e.g. lower between (1−θ)A and (1−θ/2)A, upper between (1+θ/2)A and (1+θ)A; uniform relative continuity and convergence. For lower restrict full box to middle, use step lower widths and (2). For each fixed λ, truncated sum bounded below by ∫_δ^T G_q(λ^{1/q}(1−θ)t^{-m})dt. Enlarge intervals by monotone convergence, then optimize λ and θ→0; gives liminf rate ≥K at D=1. For upper, middle lies in upper step box; allocate D=1−2τ (0<τ<1/3) to middle, and τn error power each to head/tail. The step sum in (2) is bounded by full integral with b=1+θ because G≥0 and nondecreasing; hence limsup middle rate ≤(1+θ)^{1/[m(1−β)]}K(1−2τ)^{-β/(1−β)}. Tail/head overhead negligible (§7).

For finite p, q=∞ continuum weights t^k give at D=1 in (6)
\[
\int_0^\infty J_p(\mu t^k)\,dt=C\mu^{-1/k},
\quad \inf_{\mu>0}[\mu+C\mu^{-1/k}]
=(k+1)(C/k)^{k/(k+1)}=K.
\tag{10}
\]
Fixed multiplicative b>0 on weights replaces K by b^{-1/(k+1)}K. On δ<j/n≤T choose finite step weights w^− and w^+ within factors (1−θ) and (1+θ), sandwiching actual weights by uniform relative convergence (as above with positive t^k). Lower restrict to middle body with upper weights; (6) and monotonicity of J give lower rate ≥inf_{μ>0}[μ+∫_δ^T J_p(μ(1+θ)t^k)dt]. As δ↓0,T↑∞ this increases to full infimum: almost minimizers bounded above by objective (some fixed μ gives finite full value), away from zero since the intervals contain [1,2] and J_p(s)→∞ as s↓0. Extract convergent subsequence of μ, on each fixed compact t-interval integral continuous, then enlarge by monotone convergence. This proves the lower rate ≥(1+θ)^{-1/(k+1)}K, θ↓0. Upper middle with w^- has rate ≤(1−θ)^{-1/(k+1)}K from (6) and full integral (10), since J nonnegative; inf of a pointwise smaller function is smaller. Both head and tail can independently be covered at sup radius 1 with negligible entropy overhead (§8), since disjoint-coordinate errors combine by maximum, not sum.

## 7. Box-input endpoint head and tail

Fix τ>0. For j<j_0 any fixed coordinate number has width polynomially bounded in n by (7); round on common lattice spacing (nτ/(2d_f))^{1/q} with d_f finite coordinates, omit if zero. Maximum coordinate rounding error≤spacing; total q-error≤τn/2; log list O(log n) for fixed τ. For j_0≤j≤δn use dyadic groups with j/n in (δ2^{-l-1}, δ2^{-l}], l≥0, dimension d_l. If occupied, δn2^{-l}≥1, so d_l≤2nδ2^{-l}. Their widths by (7) are ≤C δ^{-m-ρ}2^{(l+1)(m+ρ)}. Round toward zero at spacing h_l=(nτ2^{-l-2}/d_l)^{1/q}, giving error power ≤nτ2^{-l-2} and h_l≥(τ/(8δ))^{1/q}. The log number of rounded possibilities in a block is at most
\[
d_l\log\!\left[1+2C\delta^{-m-\rho}2^{(l+1)(m+\rho)}(8\delta/\tau)^{1/q}\right].
\]
For δ<1 this bounded by 2nδ2^{-l} times C'+(m+ρ)log(1/δ)+(1/q)log(1/τ)+(l+1)(m+ρ)log2. Summing using geometric series and l2^{-l}, head rate O(δ[1+log(1/δ)+log(1/τ)])+o(1)→0. Its q-error budget ≤τn (including finite exceptions).

Tail j>Tn: choose ρ>0 so (m−ρ)q>1. Zero reproduction gives sum |z_j|^q≤Σ A_{j,n}^q≤C n∫_{T-o(1)}^\infty t^{-(m−ρ)q}dt by (7). For sufficiently large fixed T this ≤τn. No tail codebook needed. Actual original box compact in ℓ^q since Σ μ_j^q finite by m q>1 and Potter. Combine head, middle, tail covers by Cartesian product: disjoint q-error powers add to ≤n. Let δ↓0 for fixed τ,T, then τ↓0 and θ↓0 (with T chosen large enough for each τ) to get full limsup ≤K via (9). Lower established in §6. This proves Theorem A.

## 8. Supremum-metric endpoint head and infinite tail

All allowed z satisfy weighted constraint with weights (8). Cover head and tail by deterministic rounding toward zero on unit lattice, so error≤1 coordinatewise. Fixed early exceptions j<j_0 admit polynomially many integer possibilities per coordinate, since coordinate bound ≤(n a_n/c')^{1/p}; log count O(log n).

For j_0≤j≤δn same dyadic groups as §7, d_l≤2nδ2^{-l}. Integer p-cost in block ≤V_l=C n δ^{-k-\rho}2^{(l+1)(k+\rho)} by (8), since rounding never increases coordinate magnitude. For all integer vectors length d with sum powers≤V, Gibbs counting yields
\[
M(d,V)\le e^{hV} Z_p(h)^d,\quad h=d/(d+V).
\]
Indeed weight of each counted vector at least e^{-hV}; sum all integer weights factorizes. Since hV≤d and Z_p(h)≤3/h for h≤1, log M(d,V)≤d[1+log3+log(1+V/d)]. This is increasing in d at fixed V (differentiate d log(1+V/d) to get log(1+u)−u/(1+u)≥0); use d≤2nδ2^{-l} and V_l bound. Each log block count ≤2nδ2^{-l} times C''+(k+ρ+1)log(1/δ)+(l+1)(k+ρ+1)log2; sum gives head rate O(δ[1+log(1/δ)])+o(1)→0.

Tail j>Tn, round each allowed coordinate to integer b_j=trunc(z_j). Weighted cost Σ w_{j,n}|b_j|^p≤n, and sup error≤1. Nonzero b_j require w_{j,n}≤n, which by (8) and k−ρ>0 confines them to a finite prefix for each n; each integer magnitude bounded. Hence list finite and its centers (unit integers padded by zero) are admissible ℓ∞ sequences, even finitely supported. For any s_0>0 Gibbs count bound gives
\[
M_{\rm tail}\le e^{s_0 n}\prod_{j>Tn} Z_p(s_0 w_{j,n}),\qquad
\limsup n^{-1}\log M_{\rm tail}\le s_0+\int_T^\infty\log Z_p(s_0 c t^{k-\rho})dt.
\tag{11}
\]
The product bound holds first on finite possible support then enlarge to infinite product with factors≥1; convergence follows from exponential decay log Z_p(s)=O(e^{-s}) at large s. The sum-to-integral bound uses monotone decreasing positive function of j/n; for j>Tn its normalized sum ≤∫_{floor(Tn)/n}^\infty etc. Given η>0 take s_0<η/2 then T large so integral<η/2. This is a finite cover of every possible infinite tail, not a typical-source code. Original ellipsoid compact in ℓ∞ since coordinate sup on tail≤μ_{N+1}→0 and bounded finite projections. Cartesian product of middle, head and tail covers all with sup error≤1, log rates add. By (10), let δ↓0, η↓0 and θ↓0 to get full limsup≤K. Lower §6, proving Theorem B.

Normalization for both theorems: ε/v_{nε}→1 as proved, and if μ_j∼c j^{-m}, nε∼(c/ε)^{1/m_*}. In general H_2/nε→K/log2>0, so monotone uniform RV gives φ(H_2)/μ_{nε}→(K/log2)^{-m}; multiply ε nε^{1/p−1/q}/μ_{nε}→1 and (H_2/nε)^{1/p−1/q} to obtain stated source ratio. No divergent-compact-boundary inversion issue here since m_*>0.

## 9. Strict optimized volume rigidity at both mixed infinite endpoints

For completeness the projected-volume comparison extends directly to p or q infinite. For finite d, vol B_p^d=(2Γ(1+1/p))^d/Γ(1+d/p), including p=∞ by 1/p=0 (vol B∞^d=2^d). Stirling applied to finite exponents yields
\[
(\operatorname{vol}B_p^d/\operatorname{vol}B_q^d)^{1/d}
\sim W e^{1/p-1/q} d^{1/q-1/p}.
\]
The normalized mean log ratio of μ_j to μ_d tends m: on [δ,1] use RV uniform convergence; near 0 use dyadic Potter log bound C+(m+ρ)log(d/j) and summability of its mean near zero, finite initial j contribution O(log d)/d. Projection volume lower bound H≥Σ_{j≤d}log μ_j−d log ε+log(vol B_p^d/vol B_q^d). For d/nε→u∈(0,∞), normalized value tends f(u)=u[m+log W+1/p−1/q−m_* log u]. Maximum over u>0 equals m_* W^{1/m_*} at u=W^{1/m_*}. Escaping dimension d/n→0 gives upper bound (d/n)(C+(m_*+ρ)log(n/d))→0 by Potter (bounded d trivial); d/n→∞ gives eventually negative bound (d/n)(C−(m_*−ρ)log(d/n)) if ρ<m_*. Thus Kvol precisely the best leading constant from these projections, just as in the finite-p,q proof. No new volume inequality claimed.

**Box-input p=∞, finite q.** For X uniform on [-A,A], differential entropy h(X)=log(2A). Let Z_q have density g(z)=exp(−|z|^q)/(2Γ(1+1/q)). For any finite-objective reproduction Y, E=X−Y, the conditional KL identity is
\[
D_{\rm KL}(P_{Y,E}\|P_Y\otimes P_{Z_q})
= I(X;Y)-h(X)+\log(2\Gamma(1+1/q))+\mathbb E|E|^q.
\tag{12}
\]
The first reference conditional density of E given y in the mutual information identity is f_X(y+e), and actual pair has |y+e|≤A a.s., so f_X(X)=1/(2A) on the actual support. Relative entropy to the positive g is obtained by log ratio and integration; finite I and distortion ensure identity, without requiring output density. Hence F_1(P)≥log(A/Γ(1+1/q)). If equality were approached, (12)→0, objective bounded so E tight by q-moment and Y=X−E tight. Extract weak limit of Y marginals; Pinsker gives joints approach independent product of those marginals and Z_q, so continuous sum convergence gives exact independent decomposition X=_dY+Z_q. Impossible because Z_q has unbounded positive right tail and some fixed M has P(Y≥−M)>0; P(X>A) would be positive by independence. Thus strictness whenever baseline positive. G_q(A)≥[log(A/Γ_q)]_+, Γ_q=Γ(1+1/q); strict for every A>Γ_q. Integrate at A=t^{-m}:
\[
C>C_{\rm vol,box}=\int_0^\infty[-m\log t-\log\Gamma_q]_+dt=m\Gamma_q^{-1/m}.
\]
K formula in Theorem A strictly increasing in positive C. At baseline C=C_vol,box, with β=1/(mq), simplification gives
\[
(1-\beta)m\Gamma_q^{-1/m}
\left[\frac{\Gamma_q^{-1/m}}q\right]^{1/(mq-1)}
=(m-1/q)(q^{-1/q}/\Gamma_q)^{1/(m-1/q)}
=K_{\rm vol}.
\]
Strictness of C proves K>Kvol.

**Finite p, supremum metric.** For M>0 take the generalized-Gaussian source X=M^{1/p}G_p, where G_p density (2p^{1/p}Γ_p)^{-1} exp(−|x|^p/p), Γ_p=Γ(1+1/p). Then moment M, h(X)=log(2Γ_p)+(log(pM)+1)/p. Use independent reference noise uniform Z on [-1,1]. For every hard-feasible channel with finite I, E=X−Y satisfies |E|≤1 a.s. and the exact KL identity is
\[
D_{\rm KL}(P_{Y,E}\|P_Y\otimes P_Z)=I(X;Y)-h(X)+\log2.
\tag{13}
\]
Actual error has no mass at the endpoints causing singularity if I finite: conditional reference f_X(y+e) is positive Lebesgue density and actual conditional laws absolutely continuous a.e. by finite mutual information; restricting to [-1,1] yields absolute continuity with respect to uniform noise. The same log-ratio proof then gives (13). Infinite I cannot improve. Thus R_1(P_M)≥h(X)−log2. Equality would force convolution X=_dY+Z with independence by Pinsker, extracting tight Y (bounded error, fixed X), exactly as in (12). Uniform noise characteristic function sin t/t has positive zero at π; source characteristic ψ_p(t) of G_p analytic on a real neighborhood of the entire real axis (holomorphic on strip by exponential moments for p=1, entire for p>1). It is not identically zero as ψ_p(0)=1, so its real zeros isolated, at most countable. Decomposition requires ψ_p(M^{1/p}π)=0, possible only at countably many M. For all s>0 choose M=1/(ps), yielding
\[
J_p(s)\ge[\log\Gamma_p-(1/p)\log s]_+.
\]
For s in (0,Γ_p^p) outside at most countably many exceptions, the baseline positive and strict because exact independent factorization impossible. J_p continuous on positive s, strict on an open interval. Integrate at s=t^{mp}:
\[
C> C_{\rm vol,hard}=m\Gamma_p^{1/m}.
\]
Theorem B's K monotone in C; at baseline = (mp+1)(\Gamma_p^{1/m}/p)^{mp/(mp+1)}
=(m+1/p)(\Gamma_p p^{1/p})^{1/(m+1/p)}=Kvol. Strictness proves claim.

**Pure rectangle p=q=∞ (prior).** Allard–Bölcskei Theorem18 gives exact H=Σ_{j≥1} log ceil(μ_j/ε). For nε=max{j:μ_j≥ε}, normalized rate→∫_0^1 log ceil(t^{-m})dt. On compact [δ,1], use uniform RV and monotonicity; discontinuities t=k^{-1/m} isolated finite there, so sandwich by step intervals and pass to Riemann integral. For j≤δn, dyadic Potter log bound ≤C+(m+ρ)log(n/j), whose normalized sum tends zero as δ↓0, finite initial terms O(log n)/n. For j>n ceil=1, no contribution. The prior exact coefficient is also Σ_{k≥1} log(1+1/k) k^{-1/m} (via monotone layer sum). It exceeds m=∫_0^1 log(t^{-m})dt by strict inequality whenever t^{-m} noninteger, and optimized volume coefficient is m. Thus the two exact attainment pairs across all Banach exponents remain the classical Laplace and Gaussian diagonal norms (the p=1 same-norm rate-distortion/repair and p=2 prior credited separately). This completes Theorem C and the all-Banach strictly compact leading-constant framework, combined with the previous independently audited finite-p,q theorem.

## 10. Scope and review requirements

The mixed endpoint variational constants are scalar functional characterizations, not numerical/elements expressions for all choices. Both cover real sequence ellipsoids; no general Banach function-space equivalence constant or complex case. Full p=q=∞ exact formula is prior; no new rectangle solution count. Critical m_*=0 compact tails addressed by a separate proof, not by singular substitution into these formulas. For m_*<0 and p>q the diagonal unbounded criterion Σ μ_j^r=∞ is classical. No claim that either mixed endpoint dual functional was previously unknown as an information quantity, only that their associated exact diagonal covering limits and strict optimized volume gap are established mathematically here, with priority provisional.

Independent reviewers should in particular check the hard-error Gibbs identity, λ→∞ compact lower proof, type support-preserving integer row rounding, exact continuity in positive budget and D, all infinite-tail counting constants, normalization and rigidity KL conditions. No assumption of rate-distortion attainment or arbitrary minimax exchange.
