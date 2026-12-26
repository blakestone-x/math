# Exact first-order metric entropy of regularly varying ellipsoids for all finite input and output exponents in the strictly compact regime

26 December 2026. Candidate awaiting independent mathematical and priority audits. No claims of peer review, formal verification or settled priority.

## 1. Exact theorem and source

Let 1≤p,q<∞, m>0 and let μ_j>0 be nonincreasing and regularly varying of index −m:
μ_{\lfloor tn\rfloor}/μ_n→t^{-m} for every fixed t>0. Define the diagonal ellipsoid
$$\mathcal E_p=\{x\in\mathbb R^{\mathbb N}:\ \sum_{j\ge1}|x_j/\mu_j|^p\le1\}.$$
We study its covering number in ℓ^q, with arbitrary ambient centers and every point covered, and natural-log entropy H(ε)=log N(\mathcal E_p,ε B_{\ell^q}). Put
$$m_* = m+1/p-1/q>0,\qquad k=mp,\qquad a=p/q,\qquad \beta=a/(k+1)\in(0,1).$$
For small ε, define n_ε=max{j≥1: μ_j j^{1/q-1/p} ≥ ε}. This maximum is finite and n_ε→∞, as proved below. For any scalar law P with moment M_p(P)=E_P|X|^p<∞ define the scalar Lagrangian rate-distortion value
$$F_\lambda(P)=\inf_{Y|X}\{ I(X;Y)+\lambda\,{\mathbb E}|X-Y|^q\},\quad \lambda>0,$$
and
$$J_{p,q}(s)=\sup_{M_p(P)<\infty}\{F_1(P)-sM_p(P)\},\quad s>0.$$
Define the positive finite integral and constants
$$C=\int_0^\infty J_{p,q}(t^{mp})\,dt,\quad
B=(k+1)(C/k)^{k/(k+1)},\quad
K=(1-\beta)B(\beta B)^{\beta/(1-\beta)}.$$

**Theorem.** In the strictly compact regime above the exact limit is
$$\boxed{\lim_{\varepsilon\downarrow0} H(\varepsilon)/n_\varepsilon=K.}$$
In particular if μ_j∼c j^{-m}, then
$$H(\varepsilon)\sim K(c/\varepsilon)^{1/m_*}.$$
If H_2=H/ln2 and φ(t)=μ_{\lfloor t\rfloor+1}, the exact regularly varying ratio is
$$\boxed{\lim_{\varepsilon\downarrow0}
\varepsilon\,H_2(\varepsilon)^{1/p-1/q}/\phi(H_2(\varepsilon))
=(K/\ln2)^{m_*}.}$$
This determines the leading constant by a scalar integral and two explicit scalar dual optimizations. It does not claim an elementary numerical expression for all cases. The critical m_*=0 summable-axis regime for p>q, and p or q=∞, are excluded.

**Source relevance and prior.** T. Allard and H. Bölcskei, *Metric entropy of ellipsoids in Banach spaces: Techniques and precise asymptotics*, JFA 2026 DOI10.1016/j.jfa.2026.111400, arXiv:2504.18321v2 (5 March 2026, latest version checked), https://arxiv.org/html/2504.18321v2, §3.1 Theorem13(iii) for q≤p with q>p/(mp+1) gives two-sided first-order bounds of the above ratio; Theorem13(iv) and Cor14(iii) for p<q give lower bound and upper bounds with extra iterated-log or log power factors. Exact lower constant is established only in their Hilbertian p=q=2 case (Theorem15/Cor16); their p=q=∞ hyperrectangle exact expression is separately prior. Our theorem directly addresses all their finite p,q strictly positive m_* cases and eliminates those log gaps, not relying on the broader wording of their abstract. The 2026 paper's block decomposition and volumetric methods are explicit prior credit. Historical context D. Donoho, *Wald Lecture I: Counting Bits with Kolmogorov and Shannon*, Stanford report 2000-38, §8.2, leaves non-L² same-norm sequence-ball minimax entropy to future work. No novelty claim for the conceptual relation between entropy and rate distortion (Donoho; Csiszár–Körner type covering; Polyanskiy–Wu §27.6), nor p=q=2. Prior check provisional; no existing all-finite p,q exact formula located in conventional source search. Scope is sequence ellipsoids, not arbitrary function-space norm or general Sobolev equivalence constants.

The proof below extends our earlier exact same-norm finite-p covering and weighted/regularly-varying companion. It is self-contained at the level of the new p≠q mechanisms, including the p<q tail (which cannot be dropped by a naive norm comparison). Standard mutual information chain rules, entropy bounds, and elementary multinomial estimates are used.

## 2. Scalar properties and integrability of J

Let R_P(D) be the scalar infimum of I(X;Y) under E|X-Y|^q≤D. For D>0, rounding to a fixed lattice spacing D^{1/q} gives error≤D and finite discrete entropy: integer K=trunc(X/h) has E|K|^p≤M_p/h^p, and entropy H(K)≤log Z_p(s)+sE|K|^p, where Z_p(s)=sum_{\ell∈Z}exp(-s|\ell|^p) is finite for s>0. This follows by the Gibbs relative entropy bound; countable version follows by finite coarse-grainings with tail lumped, and monotone convergence of their entropies bounded by the finite Gibbs cross-entropy. Thus R_P finite for D>0. Convexity and nonincrease follow by mixing channels with an independent selector and discarding it. R_P is continuous on D>0; at zero allow +∞. Set F_0=0. Direct definitions and the supporting line with nonpositive slope at each D>0 yield the usual exact Lagrange relation
$$F_\lambda(P)=\inf_{D\ge0}(R_P(D)+\lambda D),\qquad R_P(D)=\sup_{\lambda\ge0}(F_\lambda(P)-\lambda D).$$
For the possible endpoint D=0 the extended convexity holds also there; any supporting lower line on D>0 is below its value at zero. Infima need not be attained.

F_\lambda(P) is concave in P by
$$F_\lambda(P)=\inf_Q\int -\log\left(\int e^{-\lambda|x-y|^q}Q(dy)\right)P(dx). \tag{1}$$
Indeed I(X;Y)=inf_Q E D_{\rm KL}(P_{Y|X}\|Q), by the KL chain rule (the inf is the output marginal). Inf over channels and Q commute; for each x the Gibbs conditional law proportional to e^{−λ|x-y|^q}Q(dy) attains the pointwise relative entropy + distortion minimum equal to the displayed negative log normalizer. Its integral and cost are well-defined; the kernel is measurable and the normalizer positive. Every conditional summand is nonnegative and the total representation remains valid with extended integrals. Taking the infimum of linear functions in P gives concavity. Scaling X,Y by λ^{1/q} shows that
$$F_\lambda(P)=F_1(P^{(\lambda^{1/q})}),\quad
\sup_P[F_\lambda(P)-s M_p(P)]=J_{p,q}(s/\lambda^{p/q}). \tag{2}$$
The moment scaling is λ^{p/q} (not λ).

J≥0 by constant zero source, convex and nonincreasing as a supremum of affine functions of s. At small s it grows at most logarithmically. Indeed unit-mesh rounding has q-distortion≤1 and with M=M_p(P), integer quantization entropy bounded by log Z_p(h)+h M with h=(1+M)^{-1}. For 0<h≤1, since p≥1 and k^p≥k for integer k≥1, Z_p(h)≤1+2/(e^h−1)≤3/h. Thus F1≤K_0+log(1+M), yielding J(s)≤K_1+log(1/s) for 0<s≤1 by maximizing log(1+M)−sM. More sharply is unnecessary.

For large s:
- If p>q, reproduction zero has distortion E|X|^q≤M^{q/p}. Maximizing M^{q/p}−sM over M≥0 gives J(s)≤C_{p,q}s^{-q/(p-q)}.
- If p=q then F1≤M hence J(s)=0 for s≥1.
- If p<q, unit-mesh rounding obeys |X-trunc(X)|^q≤|X|^p (since residual≤min(|X|,1)). Also |K|^p≤|X|^p. For s≥2 take entropy penalty h=s−1≥1; then F1(P)−sM≤log Z_p(s−1). The exponential series bound Z_p(h)≤1+2e^{-h}/(1−e^{-h}) proves J(s)=O(e^{-s}) there.

Hence J finite on s>0, continuous on that open interval by finite convexity; C integral finite. In the p>q case the tail integrability condition is mp q/(p−q)>1, equivalent to m_*>0, exactly the assumed condition. In the other cases integrability follows from the displayed bounds. Positivity and divergence J(s)→∞ as s↓0 follow from a simple Shannon lower bound: choose X uniform on [-L,L] with L≥1. Its entropy is log(2L) and moment M=L^p/(p+1). The maximal entropy of an error with q-cost D is H(G_q)+(1/q)log D, where G_q has density proportional to exp(-|x|^q/q) with E|G_q|^q=1; this follows from nonnegative KL against D^{1/q}G_q. The same conditional KL or chain rule gives R_X(D)≥log(2L)-H(G_q)-(1/q)log D. Hence F1(P)≥log L−C_q, minimizing D−(1/q)log D over D>0 (zero distortion of continuous source requires infinite information). Choose L=s^{-1/p} for s≤1. Then J(s)≥(1/p)log(1/s)-C'_q, proving divergence and positive C.

We need one additional bounded-source approximation because p<q laws may have infinite q-moment. Put X_T=X1_{|X|≤T} and P_T its law, B_T the tail indicator, b_T=P(B_T=1)→0. Then M_p(P_T)≤M_p(P) and, for any fixed λ>0,
$$F_\lambda(P)\le F_\lambda(P_T)+o(1)\quad (T\to\infty). \tag{3}$$
To see this, on B_T=0 use a near-optimal channel for X_T, on the tail reproduce trunc(X) (unit grid). Adjoining B_T to the output can only increase information and costs at most H(B_T) in the information upper bound. On the central event its weighted conditional information is at most the full information I(X_T;Y_c), since B_T→X_T→Y_c is Markov and X_T=0 on B_T=1; the chain rule gives I(X_T;Y_c)≥(1−b_T)I(X_T;Y_c|B_T=0). On the tail, weighted integer entropy is at most b_T log Z_p(1)+E[|X|^p 1_{B_T=1}]→0. Central weighted distortion is no larger than the full distortion of the chosen X_T channel because the artificial tail input X_T=0 contributes a nonnegative part. Tail distortion≤b_T, since its rounding residual magnitude<1. Thus the full information+λdistortion is at most Fλ(P_T)+arbitrary near-optimal error+H(B_T)+tail terms tending zero, proving (3). This permits replacing arbitrary finite-p-moment sources by bounded sources in any supremum involving F_\lambda subject to an upper moment budget: truncate each and use nonincrease of moment. No q-moment assumption is imposed on arbitrary P.

## 3. Exact finite-block lemma

Fix L groups, weights w_i>0, and integer dimensions n_i with n_i/n→α_i>0, n→∞. The weighted source body has constraint sum_i w_i sum_j |x_{ij}|^p≤n. Cover in ℓ^q at radius (nD)^{1/q}, D>0. The normalized logarithmic covering limit is
$$E_{\alpha,w}(D)=\sup_{\sum_i\alpha_iw_i M_p(P_i)\le1}
\inf_{\sum_i\alpha_i D_i\le D,\ D_i\ge0}
\sum_i\alpha_iR_{P_i}(D_i).\tag{4}$$
For fixed profile P_i, the infimum is finite convex nonincreasing in D>0 by scalar quantization and kernel mixture. Its Lagrangian separates; supporting-line dual gives
$$E_{\alpha,w}(D)=\sup_{\lambda\ge0}\{-\lambda D+U_{\alpha,w}(\lambda,1)\},\quad
U_{\alpha,w}(\lambda,B)=\sup_{\sum_i\alpha_iw_i M_p(P_i)\le B}\sum_i\alpha_iF_\lambda(P_i). \tag{5}$$
The two suprema commute, not sup and inf. E is finite, convex, nonincreasing and continuous on D>0 since a fixed mesh covering all scalar laws under each bounded moment has uniform entropy as above. U(0)=0, U nonnegative finite concave and nondecreasing in B≥0 by (1) and source mixture. Finiteness for fixed B follows from the same lattice quantization (unit grid costs ≤1, entropy bounded by moment). These regularity facts also hold at arbitrary positive weights α.

Lower bound: fix feasible profiles P_i and λ>0 in (5). By (3) it suffices to handle bounded laws. Draw all coordinates independently according to their source groups. Average weighted p-cost converges in probability to sum α_iw_iM_p≤1 (ordinary LLN). For a_0∈(0,1), scaled a_0 X lies in body with probability tending1. On that event reproduce covering center divided by a_0, on complement reproduce zero. The source distributions bounded in finitely many blocks, so normalized expected q-distortion≤D/a_0^q+o(1); the complement error is bounded by a fixed constant times its vanishing probability. Mutual-information chain rule and independence give
$$n^{-1}\log(M_n+1)\ge n^{-1}\sum_{ij} I(X_{ij};Y_{ij})
\ge\sum_i(n_i/n) F_\lambda(P_i)-\lambda(D/a_0^q+o(1)).$$
Let n→∞, a_0↑1, then sup over bounded profiles and λ. Approximation (3) completes lower bound for all profiles. This avoids erroneously using L1 LLN for an uncontrolled q-moment when p<q.

Upper bound: write α_{i,n}=n_i/n, n_tot≤C_0 n and total ordinary p-cost≤n/w_min. Fix 0<D_0<D, η>0. Choose g,h>0 with D_0^{1/q}+(h+2g) C_0^{1/q}<D^{1/q}. Split x into its sparse coordinates |x|>T_0 and bounded remainder, where T_0 large fixed, round both toward zero on gZ. Each rounding ℓ^q error≤g(C_0 n)^{1/q}; both weighted p-costs remain≤n. Sparse half exact enumeration has support ≤n/(w_min T_0^p) and signed integer magnitudes satisfying sum of their p-th powers≤n/(w_min g^p), hence ordinary integer sum≤same since p≥1. Thus it has at most
$$\sum_{j\le n/(w_{\min}T_0^p)}
\binom{n_{\rm tot}}j 2^j\binom{\lfloor n/(w_{\min}g^p)\rfloor}j$$
possible vectors. The exponent per n of term j>0, z=j/n, is at most z log(2e²C_0/(w_min g^p z²)), uniformly vanishing as the support fraction tends zero. Choose T_0 so that this overhead per n≤η+o(1).

Bounded rounded part has fixed alphabet A=gZ∩[-T_0,T_0] and empirical source distributions P_i with sum α_{i,n}w_iM_p(P_i)≤1. For each tuple, select near-optimal channels for distortion allocation at D_0 with total normalized information ≤E_{α_n,w}(D_0)+η. Clip real outputs to [-T_0,T_0], decreasing distortion, and round toward zero on hZ (alphabet B), increasing total distortion-root by at most h C_0^{1/q} by Minkowski. Information does not increase. Within each block round conditional joint counts much as standard type covering: for each input row, round down all but one cell to integers and use last cell remainder to preserve row total. Total joint probability ℓ1 error per block≤2|A||B|/n_i. Distortion values bounded by (2T_0)^q and entropy uniformly continuous on finite probability simplex. Thus for sufficiently large n, uniformly over all types, resulting joint counts have total normalized information ≤E_{α_n,w}(D_0)+2η and distortion≤D_1 for any fixed D_1 strictly between (D_0^{1/q}+h C_0^{1/q})^q and (D^{1/q}-2g C_0^{1/q})^q.

Choose output word with each block independently uniform on its rounded output type. For every fixed input of these types, probability of desired joint counts in all blocks is at least (C_0n+1)^{-L|A||B|} exp[-n(E_{α_n,w}(D_0)+2η)]. This follows from the ratio of each row multinomial coefficient times the others over the output multinomial coefficient. The elementary bounds (N+1)^{-l}e^{NH}≤multinomial≤e^{NH} follow by evaluating multinomial probability with probabilities k_i/N: the count vector k is a mode (moving a count from surplus to deficit increases probability), there are at most (N+1)^l counts, and any probability≤1. The exponent ratio is H(V|X)-H(V)=−I. Every hit word has distortion≤D_1. Draw ceil(exp[n(E_{α_n,w}(D_0)+4η)]) independent words; for any fixed input its miss probability≤ exp[-(C_0n+1)^{-L|A||B|}exp(2nη)]. Union over at most |A|^{C_0 n} input words shows existence of a codebook covering the full input type tuple, uniformly. Number of type tuples polynomial ≤(C_0n+1)^{L|A|}. Union codebooks and add every sparse list vector; two rounding errors plus D_1 root fit D. Hence rate upper≤limsup E_{α_n,w}(D_0)+5η.

For α_n close to α multiplicatively by 1+ζ both directions, nonnegative F and moment costs imply U_{α_n,w}(λ,1)≤(1+ζ)U_{α,w}(λ,1+ζ)≤(1+ζ)^2U_{α,w}(λ,1), last by concavity and U(0)=0. Hence E_{α_n,w}(D_0)≤(1+ζ)^2E_{α,w}(D_0/(1+ζ)^2). Continuity gives the required limsup; let η↓0,D_0↑D. This proves (4).

## 4. Exact profile cost dual and continuum optimization

For λ>0 the finite concave nondecreasing U(λ,B) has a supporting slope μ≥0 at B=1. Every profile's value with actual B satisfies ≤U(λ,1)+μ(B−1), including at B=0 by concavity. Hence the standard single-constraint cost dual is exact:
$$U_{\alpha,w}(\lambda,1)
=\inf_{\mu\ge0}\{\mu+\sum_i\alpha_i\sup_{P_i}(F_\lambda(P_i)-\mu w_i M_p(P_i))\}.$$
Indeed the upper bound for feasible profiles holds at any μ; the supporting slope proves the reverse after taking unconstrained profiles (each with finite moments). Separate infima/suprema on finitely many groups. At μ=0 the inner supremum is infinite by growing uniform source as shown in §2, so restrict μ>0. Using (2), the exact rate is
$$E_{\alpha,w}(D)=\max\left(0,\sup_{\lambda>0}\left[-\lambda D+
\inf_{\mu>0}\left\{\mu+\sum_i\alpha_iJ_{p,q}(\mu w_i/\lambda^a)\right\}\right]\right).\tag{6}$$
This order of optimizations is justified by (5) and supporting lines, not an assumed minimax exchange.

For full continuum weight w(t)=t^k and fixed λ,μ>0,
$$\int_0^\infty J_{p,q}(\mu t^k/\lambda^a)dt
=C \lambda^{a/k}\mu^{-1/k}.$$
Thus exact differentiation gives
$$\inf_{\mu>0}\{\mu+C\lambda^{a/k}\mu^{-1/k}\}
=(k+1)(C/k)^{k/(k+1)} \lambda^{a/(k+1)}=B\lambda^\beta,$$
with minimizer μ=(C/k)^{k/(k+1)} λ^{a/(k+1)}; objective diverges at both endpoints. Since β∈(0,1), further exact maximization gives
$$\sup_{\lambda>0}[-D\lambda+B\lambda^\beta]
=(1-\beta)B(\beta B/D)^{\beta/(1-\beta)}
=K D^{-\beta/(1-\beta)}. \tag{7}$$
The optimum λ=(β B/D)^{1/(1-β)} is positive. Multiplying continuum weights by fixed b>0 replaces C by b^{-1/k}C, hence K by b^{-1/(k+1-a)}K.

We will use truncated integrals for lower bounds. For fixed λ,b>0 and nested intervals δ↓0,T↑∞,
$$\inf_{\mu>0}[\mu+\int_\delta^T J_{p,q}(\mu b t^k/\lambda^a)dt]\uparrow
\inf_{\mu>0}[\mu+C(\lambda^a/(b\mu))^{1/k}]. \tag{8}$$
Monotonicity follows from J≥0; bounded above by full inf. Almost minimizers μ bounded above (cost μ included) and bounded away from zero since the intervals eventually include [1,2], whose integral is ≥J_{p,q}(\mu b 2^k/\lambda^a)→∞ as μ↓0. Along a subsequence μ converges to positive value; for every fixed inner compact positive interval the integral converges by continuity of J, hence liminf is at least that value plus its fixed-interval integral. Enlarge the fixed intervals and use monotone convergence to recover full integral at the limiting μ, thus ≥full inf. This proves (8) without a minimizer or unwarranted exchange.

## 5. Regular variation scaling

Let a_j=μ_j^{-p}; positive nondecreasing and regularly varying index k>0; let v_j=μ_j j^{1/q-1/p}, regularly varying index −m_*<0. Then v_j→0. One elementary proof: choose positive ρ<k with ρ/p<m_*, and dyadic ratio bounds as below give a_j≥c j^{k−ρ}, whence v_j≤C j^{-m_*+ρ/p}. Thus n=n_ε is finite for every ε>0 small and tends∞. Although v_j need not be monotone (when q<p), the definition uses largest index, so v_n≥ε>v_{n+1} always. Adjacent a_{n+1}/a_n→1 by monotonicity and RV (bracket by a_{\lfloor tn\rfloor} for fixed t>1 then let t↓1); hence v_{n+1}/v_n→1 and ε/v_n→1.

Scale z_j=n^{1/q} x_j/ε. Covering radius ε becomes n^{1/q}. The body becomes
$$K_n=\{z:\sum_{j\ge1}w_{j,n}|z_j|^p\le n\},\quad
w_{j,n}=\varepsilon^p n^{1-p/q}a_j.$$
By definition of n, w_{n,n}=(ε/v_n)^p→1. Uniformly on any compact 0<δ≤j/n≤T<∞, w_{j,n}/(j/n)^k→1. This follows from monotonicity of a_j by bracketing at finite grid points and the continuous RV limit t^k.

For all integer j sufficiently large, RV gives 2^{k−ρ}≤a_{2j}/a_j≤2^{k+ρ}, for any fixed small ρ>0. Iteration and monotonicity give for j≥j_0 and n≥j_0:
$$w_{j,n}\ge c_0(j/n)^{k+\rho}\quad(j\le n),\qquad
w_{j,n}\ge c_0(j/n)^{k-\rho}\quad(j\ge n), \tag{9}$$
absorbing w_{n,n}→1 into fixed c_0>0. Indeed for j≤n double j ceil(log2(n/j)) times to exceed n and use upper ratio; for j≥n double n floor(log2(j/n)) times and use lower ratio. Also a_n≤C n^{k+ρ} by upper doubling from fixed j_0, and similarly lower bound used above. Finite j<j_0 have w_{j,n}≥c_1/a_n. These are elementary monotone versions of uniform convergence and Potter bounds (Bingham–Goldie–Teugels, *Regular Variation*, 1987, §§1.2,1.5,1.9, credited).

## 6. Middle interval lower and upper

Fix 0<δ<1 and T>2 and θ∈(0,1). On δ<j/n≤T use a finite partition with positive step weights w^+ and w^- such that
$(1+\theta/2)t^k\le w^+(t)\le(1+\theta)t^k$ and
$(1-\theta)t^k\le w^-(t)\le(1-\theta/2)t^k$.
Existence by uniform relative continuity of t^k on the positive compact interval. Uniform convergence of actual weights makes w^-≤w_{j,n}≤w^+ for sufficiently large n.

For the lower bound restrict K_n to this interval; the finite-block body with weights w^+ is a subset. Project any ambient cover onto these coordinates; error cannot increase in ℓ^q. By (4),(6) and J nonincreasing, for every λ>0 the liminf of the full log covering rate/n is ≥
$$-\lambda+\inf_{\mu>0}\{\mu+\int_\delta^T J_{p,q}(\mu(1+\theta)t^k/\lambda^a)dt\}.$$
Let nested δ↓0,T↑∞ and use (8). Sup over λ and (7) gives ≥(1+θ)^{-1/(k+1-a)}K; let θ↓0.

For the upper bound, allocate a slack τ∈(0,1/3) of the normalized **q-th power** distortion to each outside part (early and tail) and middle budget D=1−2τ. The middle projection of K_n lies in finite-block body with weights w^- and full cost budget n. Its logarithmic covering rate/n is at most the full-continuum value at b=1−θ and D, because the finite sum in (6) is ≤integral over (0,∞) at every λ,μ, and inf then sup preserve inequality. This gives
$$(1-\theta)^{-1/(k+1-a)}K(1-2\tau)^{-\beta/(1-\beta)}. \tag{10}$$
It remains to cover every early and tail coordinate at their allocated budgets with arbitrarily small normalized log-cardinality overhead; the next two sections establish this, including the difficult p<q case.

## 7. Early coordinates: explicit lattice counting instead of norm-conversion loss

Cover finite exceptions j<j_0 first (if any). Their p-cost weights≥c_1/a_n, so each coordinate bounded by (n a_n/c_1)^{1/p}. For their fixed number d_0, choose lattice spacing (nτ/(2d_0))^{1/q}, round toward zero. This costs at most τn/2 q-distortion, with integer counts bounded by a polynomial in n and a_n, since both are polynomially bounded and dimension fixed. Thus log cardinal O(log n)=o(n) for fixed τ. If d_0=0 omit.

Divide remaining j_0≤j≤δn into dyadic groups t=j/n in I_l=(δ2^{-l-1},δ2^{-l}], l≥0. Write d_l for coordinate count. An occupied group satisfies δn2^{-l}≥1, and d_l≤nδ2^{-l-1}+1≤2nδ2^{-l}. By (9) its weights at least c_0 δ^{k+ρ}2^{-(l+1)(k+ρ)}. Consequently ordinary p-cost≤n times the reciprocal of this lower bound. Round each coordinate toward zero on lattice spacing h_l=(nτ2^{-l-2}/d_l)^{1/q}, for occupied groups only. Total q-error in this group ≤nτ2^{-l-2}; sum over l gives ≤τn/2. The count bound on d_l gives h_l≥(τ/(8δ))^{1/q}; thus integer magnitudes of rounded coordinates have total p-th powers at most
$$V_l\le C_2 n\,\tau^{-p/q}\delta^{-(k+\rho)}
\,2^{(l+1)(k+\rho)}.$$
We have used δ<1 to drop a favorable δ^{p/q} factor. To count d-dimensional integer vectors with sum |z_i|^p≤V, use
$$M(d,V)\le \exp(hV) Z_p(h)^d,\quad h=d/(d+V)\in(0,1],$$
by summing the positive Gibbs weights, each valid vector weight≥e^{-hV}. Since Z_p(h)≤3/h, hV≤d, this yields
$$\log M(d,V)\le d[1+\log3+\log(1+V/d)].$$
The right side is increasing in d>0 for fixed V (differentiate d log(1+V/d): log(1+y)−y/(1+y)≥0), so put d≤2nδ2^{-l}. The ratio V/(2nδ2^{-l}) is bounded by C_3 τ^{-p/q} δ^{-(k+ρ+1)}2^{(l+1)(k+ρ+1)}. Therefore each log bound is at most 2nδ2^{-l} times K_2+(p/q)log(1/τ)+(k+ρ+1)log(1/δ)+(k+ρ+1)(l+1)log2. Sum over all occupied l using convergent ∑2^{-l} and ∑(l+1)2^{-l}. It follows that early log-cardinality divided by n is bounded by
$$O_{p,q,m,\rho,c_0}(\delta[1+\log(1/\delta)+\log(1/\tau)])+o(1),$$
which tends to zero as δ↓0 for fixed τ. This avoids an n-dependent dimension factor from comparing ℓ^p and ℓ^q balls when p<q. Every coordinate is covered by deterministic rounding and all possible admissible rounded blocks are included in a finite list.

## 8. Tail in all regimes; infinite-coordinate Gibbs cover for p<q

For p=q, (9) gives w_{j,n}≥c_0 T^{k−ρ} for j>Tn; zero reproduction gives total q-error≤n/(c_0 T^{k−ρ}), arbitrarily small relative to n.

For p>q, choose ρ>0 small enough that (k−ρ)q/(p−q)>1 (possible exactly because m_*>0), as well as previous small-ρ conditions. Hölder gives
$$\sum_{j>Tn}|z_j|^q\le \left(\sum_{j>Tn}w_{j,n}|z_j|^p\right)^{q/p}
\left(\sum_{j>Tn}w_{j,n}^{-q/(p-q)}\right)^{1-q/p}.$$
The first factor ≤n^{q/p}; the second inner sum by (9) is ≤C n ∫_{T-o(1)}^\infty t^{-(k-\rho)q/(p-q)}dt. This integral tends0 as T→∞. Hence zero tail reproduction has error≤τ n for sufficiently large fixed T and then n. The same estimate shows tail convergence and compact embeddings here (and p=q immediate).

For p<q the naive zero-tail truncation fails at this dimension scaling. Instead fix τ>0 and each j>Tn set
$$h_j=(\tau w_{j,n})^{1/(q-p)},\qquad z'_j=h_j\,\operatorname{trunc}(z_j/h_j).$$
For all real z_j, rounding toward zero has error magnitude ≤min(|z_j|,h_j). Therefore |z_j−z'_j|^q≤h_j^{q-p}|z_j|^p =τ w_{j,n}|z_j|^p. Summing proves total tail q-error≤τ n. Put integers b_j=z'_j/h_j. Their weighted integer cost satisfies
$$\sum_{j>Tn} A_{j,n}|b_j|^p\le n,\quad
A_{j,n}=w_{j,n} h_j^p
=\tau^{p/(q-p)} w_{j,n}^{q/(q-p)}\ge c_2(j/n)^u,\quad
u=(k-\rho)q/(q-p)>0,$$
where ρ<k. In particular nonzero b_j require A_{j,n}≤n, so there are only finitely many possible nonzero coordinates for each fixed n; each coordinate has bounded integer magnitude, giving a finite list. Every rounded vector is finitely supported and hence an admissible ambient ℓ^q center.

To bound the list cardinal M_tail, take an arbitrary b_0>0. Gibbs product estimate (first on finite prefixes; nonzero coordinates are uniformly confined to a finite prefix, and enlarging the product only increases it) gives
$$M_{\rm tail}\le e^{b_0 n}\prod_{j>Tn} Z_p(b_0 A_{j,n}),\qquad
Z_p(s)=\sum_{\ell\in\mathbb Z} e^{-s|\ell|^p}.$$
For s≥1, Z_p(s)≤1+2e^{-s}/(1−e^{-s}), hence log Z_p(s)=O(e^{-s}). The nonincreasing function t↦log Z_p(b_0 c_2 t^u) is integrable on [T,∞) for any T>0; comparison to an integral for the decreasing function implies
$$\limsup_{n\to\infty}n^{-1}\log M_{\rm tail}
\le b_0+\int_T^\infty\log Z_p(b_0 c_2 t^u)dt.$$
For any desired η>0 choose b_0<η/2 fixed and then T sufficiently large depending on τ,b_0 so that the integral<η/2. Thus tail overhead per n≤η. This is an actual finite cover for every allowed infinite tail; not a typical-source estimate. For p≤q the unscaled ellipsoid is compact in ℓ^q because simple unscaled tail bounds \|x_{\rm tail}\|_q≤\|x_{\rm tail}\|_p≤μ_{N+1}, and finite-coordinate boxes totally bounded; for p>q strictly compact condition was proved above. This proof does not address the critical summable case.

## 9. Finish and convert the normalization

For given τ,θ,η choose T as required by tail and then δ small. Combine all early and tail lattice codebooks (or zero tail center) with the middle codebook: disjoint coordinate blocks' q-th power errors add, giving total ≤τn+(1−2τ)n+τn=n. Cartesian product cardinalities multiply and all resulting centers are in ℓ^q. By (10) plus early vanishing overhead and tail η, letting δ↓0, η↓0, τ↓0 and θ↓0 proves limsup log N(K_n,n^{1/q}B_q)/n≤K. The lower bound in §6 proves the opposite, giving the exact limit.

For μ_j∼c j^{-m}, v_j∼c j^{-m_*}. We already know ε/v_{n_ε}→1, so n_ε∼(c/ε)^{1/m_*}. In general H_2(ε)/n_ε→K/ln2>0 and the monotone uniform RV implies φ(H_2(ε))/μ_{n_ε}→(K/ln2)^{−m}. Since ε n_ε^{1/p−1/q}/μ_{n_ε}→1 from v_n relation, multiplication yields
$$\frac{\varepsilon H_2(\varepsilon)^{1/p-1/q}}{\phi(H_2(\varepsilon))}
=\frac{\varepsilon n_\varepsilon^{1/p-1/q}}{\mu_{n_\varepsilon}}
\left(\frac{H_2(\varepsilon)}{n_\varepsilon}\right)^{1/p-1/q}
\frac{\mu_{n_\varepsilon}}{\phi(H_2(\varepsilon))}
\longrightarrow (K/\ln2)^{m_*},$$
exactly the ratio of source Theorem13.

## 10. Same-norm reduction and scope

When p=q, a=1, β=1/(k+1); C is the earlier integral over [0,1] since J vanish s≥1. Simplifying the displayed K gives K=C, precisely the prior same-norm candidate. Its endpoint p=1,2 equality and strict p≠1,2 volume gap were established separately (Laplace and Gaussian worst-case RDF, generalized Gaussian non-self-decomposability). The new formula for distinct p,q should not be confused with a completed closed form for every numerical constant; it is a one-dimensional scalar variational-integral characterization and provides genuine exact existence, leading exponent and constant. It eliminates log factors in p<q source upper estimates, if priority confirmed.

Independent audits should scrutinize (3) bounded-source approximation for p<q; per-group finite channel selection and rounding uniformity; cost dual using concavity in P; exponents λ^{p/q}, k=mp, β and m_*; n_ε with nonmonotone v_j; early lattice count especially d_l small; infinite-dimensional p<q tail finite support/Gibbs bound; all compactness threshold assumptions and source Eq13 limits. Conventional source research directly found Allard–Bölcskei latest exact comparison bounds, Donoho historical context, but no exact matching finite-distinct-norm integral in the limited searches; deeper priority review required. No external edits or scientific-hardware claims.
