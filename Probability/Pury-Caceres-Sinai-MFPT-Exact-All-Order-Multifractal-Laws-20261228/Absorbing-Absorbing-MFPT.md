# Two absorbing boundaries: exact all-order Sinai MFPT on a symmetric finite chain

Two independent mathematical/source audits passed. Historical priority and external review remain provisional.

**Source notation correction:** The original title is *Multifractal spectra of mean first-passage-time distributions in disordered chains*. The symmetric binary Sinai example p=1/2±ε, q=1−p is the first model; the paper calls its separate globally biased p∈{1/2,3/2}, q=p−ε example weak disorder. The printed RA mean base β(ε)=(1+4ε)/(1−4ε) is inconsistent with the stated Sinai ratios: E[q/p]=cosh d=(1+4ε²)/(1−4ε²). AA uses cosh(d/2) per site. We use the stated model and exact moment normalization N=2^Ns, not an extrapolation of the fixed-size ε expansion. Older multifractal results and periodic Sinai positive diffusivity L^{1/3} saddle are prior; the RA one-sided and AA competing drawup constants/the exact full-order fixed-law scope distinguish the result.

 Source Pury–Cáceres, *Multifractal spectra of mean first-passage-time distributions in disordered chains*, PRE 67, 061106 (2003), DOI 10.1103/PhysRevE.67.061106, https://arxiv.org/pdf/cond-mat/0305178, Eq. (2), Secs. III–IV. Companion RA note: Pury-Caceres-Sinai-ReflectingAbsorbing-MFPT-AllMoments-Exact-Multifractal-Phase-NegativeMoment-StretchedExponential-Drawup-Companion-20261229.md (14480 bytes). We use its reflected random-walk small-deviation lemma, not any physical transport assumption. Earlier Murthy–Rajasekar–Kehr JPhysA27 L107 (1994), Murthy–Kehr–Giacometti PRE53 444 (1996), Murthy–Giacometti–Kehr Physica A224 232 (1996) already investigate multifractality; the 1996 abstract reports analytical fractal dimension and the article full text was not retrieved. Dean–Gupta–Oshanin–Rosso–Schehr, arXiv:1406.2612, and Dean–Iorio–Marinari–Oshanin, arXiv:1607.00058, already prove the L^{1/3} saddle scale for periodic Sinai inverse partition products, governed by full potential range, not this competing drawup functional. No claim of first saddle or multifractal method. Direct independent priority review outstanding.

## 1. Statement

A continuous-time birth-death chain has transient sites −L,...,L, absorption at −L−1,L+1, start 0. Independent identically distributed rate pairs (p_i,q_i) satisfy 0<c≤p_i,q_i≤C<∞. Assume the law of X_i=log(q_i/p_i) is symmetric, nondegenerate, with variance σ². This holds for the literal source binary disorder p_i=1/2±ε, q_i=1−p_i (0<ε<1/2). Let Φ(r)=log E exp(rX), and T_L the quenched expected exit time. For each fixed r>0,
 log E T_L^r = 2L Φ(r/2)+o(L).
For each fixed p>0,
 log E T_L^{−p} = −3(π²σ²p²/32)^{1/3}L^{1/3}+o(L^{1/3}).
In particular, writing Ns=2L+1 for the number of transient sites, the positive moment rate per site is Φ(r/2), not the reflecting–absorbing rate Φ(r); the negative moment coefficient per Ns^{1/3} is 2^{−1/3} times that of the RA model of equal site count. This is a precise boundary effect rather than an assumed numerical fit.

Additionally the ordinary log time divided by √L converges in law to the functional H defined below with two independent Brownian paths of variance σ² on [0,1]; all fixed positive moments of the nonnegative part converge. This follows by Donsker and maximal concentration and is not claimed original.

## 2. Exact reduction to two competing outward drawups

Set edge potential V_j for edge (j,j+1), −L−1≤j≤L, with V_0=0, V_i−V_{i−1}=X_i at each transient site. Define R_j=e^{V_j}, and reversible weight w_i=e^{−V_i}/p_i. Then w_i p_i=R_i^{-1}, w_i q_i=R_{i−1}^{-1}. For vertices a<b define R(a,b)=Σ_{j=a}^{b−1}R_j, and put a=−L−1,b=L+1. The inverse of the conductance Laplacian with zero boundary yields its Green kernel at vertex 0:
 G(0,i)=R(a,min(0,i)) R(max(0,i),b)/R(a,b).
Indeed for fixed i, the function indexed by x formed by replacing 0 in this expression by x is zero at a,b, linear in resistance coordinates on each side of i, and its outgoing conductance flux difference at i is exactly one. Dividing the chain Poisson equation by its reversible inverse weights, equivalently solving the conductance equation with right side w_i, gives
 T_L=Σ_{i=−L}^L w_i G(0,i).
This is the electrical form of source Eq. (2); it does not involve averaging over the actual random exit time beyond its quenched expectation.

Define outward paths U_k=V_{−k} and W_k=V_k for k=0,...,L. They begin at zero. W increments are X_1,...,X_L; U increments are −X_0,...,−X_{−L+1}, so under symmetric iid X the two paths are independent and identically distributed. The extra left endpoint V_{−L−1} differs from U_L by one deterministically bounded step. Let
 A=max U, B=max W,
 D_U=max_{0≤i≤j≤L}(U_j−U_i), D_W=max_{0≤i≤j≤L}(W_j−W_i),
 H=max{D_W−(B−A)_+, D_U−(A−B)_+}.
Then uniformly over samples,
 log T_L=H+O(log(L+2)).                                                  (1)
To prove this, replace each positive resistance sum by the exponential of its maximal potential; the multiplicative error is at most 2L+2. The left total has log A+O(log(L+2)): its index range excludes V_0 but includes V_{−L−1}; omission of V_0 changes the maximum by at most |X_0| (since V_{−1} is included), inclusion of extra endpoint by at most |X_{−L}|. The right total includes V_0,...,V_L, with log B+O(log(L+2)). The full denominator has log max(A,B)+O(log(L+2)).
For a site i=k≥0, the maximal logarithmic contribution is
 A+max_{k≤j≤L}W_j−W_k−max(A,B)+O(log(L+2)).
Maximize over k to obtain first branch. For i=−k≤0, the left segment includes U_{k+1},...,U_L and V_{−L−1}; its maximum differs from max_{k≤j≤L}U_j by no more than a bounded single step even at k=L. The right total is unchanged. Maximizing gives second branch. Site zero can be counted in both maxima because both expressions approximate its same contribution up to bounded error (the two outward drawups at start index zero are respectively B,A). The factor p_i^{-1} bounded uniformly, and outer sum has 2L+1 positive terms, proving (1). Finally H≥0 since D_U≥A,D_W≥B, implying each capped branch is at least min(A,B).

## 3. Positive moments: the half tilt

Denote H_W=D_W−(B−A)_+. For any (i,j), i≤j,
 W_j−W_i−(B−A)_+ ≤ min(W_j−W_i,A−W_i)
 ≤ (W_j−W_i)/2+(A−W_i)/2
 = W_j/2−W_i+A/2.
Consequently exp(rH_W) is at most the sum over i≤j and k≤L of exp[(r/2)U_k−(r/2)W_i+(r/2)(W_j−W_i)]. Here the terms involving W have disjoint increment ranges (first i and next j−i); the U path is independent. Symmetry gives Φ(−r/2)=Φ(r/2)≥0. Every expectation is exp((k+j)Φ(r/2))≤exp(2LΦ(r/2)). By exchanging U,W the same bound holds for H_U. The maximum of the two exponentials ≤ their sum. Therefore
 E exp(rH)≤2(L+1)^3 exp(2LΦ(r/2)).

For a lower bound, tilt both independent outward increment sequences by parameter θ=r/2. The tilted increment mean v=Φ'(θ)>0 by strict convexity. The uniform functional law of large numbers gives, with tilted probability tending to one,
 max_{k≤L}|U_k−vk|+max_{k≤L}|W_k−vk|=o(L),
where an explicit slowly vanishing relative tolerance can be chosen by convergence in probability. Hence A,B,D_U,D_W=vL+o(L) and H=vL+o(L). Radon–Nikodym derivative of original law relative to tilt is
 exp[−θ(U_L+W_L)+2LΦ(θ)].
On the indicated event, exp(rH) times this derivative is exp[2LΦ(r/2)+o(L)] because r=2θ, and tilted event probability→1. This yields the lower exponential rate. Equation (1) transfers the result to MFPT.

## 4. Negative moments: only one side pays the small-deviation cost

Write h=h_L→∞ with h=o(√L). For every sample, if B≤A then H≥D_W, whereas if A≤B then H≥D_U. Thus
 P(H≤h)≤P(D_U≤h or D_W≤h)≤2P(D_L≤h).
The RA small-deviation lemma gives limsup h²/L log P(H≤h)≤−c0, c0=π²σ²/8. We only require a matching lower at h=z L^{1/3}, z>0 fixed. For any fixed δ∈(0,1), impose
 D_W≤(1−δ)h,    min_{k≤L} U_k≥0.
Then B≤D_W≤(1−δ)h, and D_U≤A, because U's minimum is zero. If A≥B, H_W=D_W≤(1−δ)h and H_U≤A−(A−B)=B. If A≤B, H_U≤A≤B and H_W≤D_W. Either way H≤(1−δ)h≤h. The events concern independent paths.

For symmetric increments, weak nonnegative persistence obeys P(min_{k≤L}U_k≥0)≥c(L+1)^{−1/2}. One may apply the classical Sparre Andersen generating identity, valid also for lattice and atoms:
 Σ_{n≥0} z^n P(min_{1≤k≤n} S_k≥0)
 =exp(Σ_{k≥1} z^k P(S_k≥0)/k).
Since P(S_k≥0)≥1/2 and the difference series has nonnegative coefficients, the generating function coefficientwise dominates (1−z)^{−1/2}. Its nth coefficient is binomial(2n,n)4^{−n}≥c(n+1)^{-1/2}. Thus persistence has log cost O(log L), negligible on L^{1/3} scale. In fact δ is not necessary, but using it makes the bound robust. Applying the RA drawup theorem to h=(1−δ)z L^{1/3}, then δ→0, yields
 L^{-1/3} log P(H≤z L^{1/3})→−c0/z².
This conclusion is not asserted at arbitrary h=o(√L), because the polynomial persistence cost need not be negligible for h close enough to √L. It is exact for the saddle scales required.

The same finite mesh Laplace argument as RA now gives
 L^{-1/3} log E exp(−pH)→−inf_{z>0}(pz+c0/z²)=−3(π²σ²p²/32)^{1/3}.
For clarity, the lower bound is exp(−pz L^{1/3})P(H≤z L^{1/3}); the upper splits ∫_0∞p e^{-ph}P(H≤h)dh into tails at δL^{1/3}, ML^{1/3}, and a finite mesh of intervals, taking their maximum exponent and finally δ small, M large and mesh fine. Equation (1), with error O(log L), transfers the result. 

The ordinary distributional assertion follows from joint Donsker, continuity of maxima, drawups and positive-part subtraction, and (1). Uniform integrability of powers follows from H≤D_U∨D_W≤2(max|U|+max|W|) and bounded centered increments; maximal Azuma–Hoeffding on each side gives a uniform Gaussian tail after √L normalization. No exact closed form for the ordinary Brownian functional is needed.

## 5. Exact source binary spectra

For the literal equal-probability binary choice, d=log((1+2ε)/(1−2ε)), σ²=d², Φ(r)=log cosh(rd); number of labeled configurations K=2^{Ns}. Use τ, ξ as in Sec. IV source, with Z(r)=K^{1−r}M(r)/M(1)^r. Then
 ξ_AA(r)=1_{r>0} log cosh(rd/2)/log2,
 τ_AA(r)=r−1+r log cosh(d/2)/log2−1_{r>0}log cosh(rd/2)/log2.
Compared with the RA companion, replace d by d/2 in the leading spectrum, not the negative-moment coefficient itself. For negative moment, the precise expansion of log M(r) is −3(π²d²r²/32)^{1/3}L^{1/3}+o(L^{1/3}). We do NOT assert a subextensive expansion of log Z(r) for AA: the positive moment M(1) is controlled here only to o(L), not o(L^{1/3}). At q=0 the leading ξ is zero trivially. The earlier numerical fits are not falsely presented as exact identities. Positive-real-moment symmetry is essential to the simple half tilt in this proof; arbitrary asymmetric centered disorder is not claimed.

## 6. Literal weak-disorder model: fixed bias is ballistic-order MFPT, not quadratic

Source Sec. III specifies p_i=w_i^+∈{1/2,3/2} equiprobably, q_i=w_i^−=p_i−ε, 0<ε<1/2. This is *not* Sinai disorder. Fix ε independently of L. Then q_i/p_i≤r*=1−2ε/3<1. In RA, the explicit sum contains diagonal N terms, and each off-diagonal factor ≤(r*)^{i−k}, so N/C≤T_RA≤N/(c(1−r*)). Thus every real fixed-order moment has log rate zero per transient site, and τ(r)=r−1. At ε=0 the ratio equals one and T_RA=Θ(N²) deterministically.

In AA, the expected exit time is also Θ(L) uniformly over disorder for fixed positive ε. There is a direct optional-stopping identity: the stopped chain has instantaneous drift p_i−q_i=ε on each transient site, so ε E τ=E X_τ, with initial coordinate0. Finite expected τ follows for any fixed L from uniform rates and a positive probability of following enough right jumps in a bounded time. Optional stopping for the stopped coordinate martingale is legitimate: bounded stopping approximants, bounded stopped positions and integrable τ. Thus τ expectation≤(L+1)/ε. To obtain the lower bound, every trajectory needs at least L+1 jumps to hit either boundary; jump intensity ≤2C, and the jump-count compensator gives E J_τ≤2C E τ, hence E τ≥(L+1)/(2C). Thus all real fixed-order moments have order L^r within constants and zero normalized log rate; τ(r)=r−1. At ε=0, the coordinate is a martingale and the stopped coordinate-squared martingale gives (L+1)²=E∫_0^τ(p_{X_t}+q_{X_t})dt, so E τ=Θ(L²) uniformly.

These deterministic estimates identify the exact order-of-limits issue: the source Sec. III Eqs. (5),(6) are explicitly first-order in ε at fixed L, so their subsequent L² statement cannot be applied at fixed nonzero ε as L→∞. The expansion coefficient itself grows with L in RA. The conclusion that this specific weak model has no nontrivial leading multifractal spectrum remains true, but its true fixed-bias MFPT order is linear in size. No broader universal implication between anomalous diffusion and multifractality is claimed. The uniform expectation statements are about MFPT, not a new real-time invariance principle.

## 7. Gates

 by author. Independent audit required for exact electrical representation and sign, two outward paths with unequal one-edge lengths, positive moment tilt and negative one-side persistence, and actual source normalization. Conventional searches identified the older multifractal analyses and periodic Sinai prior above. Direct registry gates and full older PRE inspection are still required. No first generic drawup, inverse waiting-time, or physical device claim.

## 8. Strengthened positive-moment editorial: logarithmic remainder and exact negative partition correction
This supersedes the weaker remainder and withholding sentence in Sections 1, 3 and 5. In fact log E T_L^r=2LΦ(r/2)+O(log(L+2)) for every fixed r>0. The polynomial upper in Section 3 already suffices. For the lower under θ=r/2 tilt, H≥min(A,B)≥min(U_L,W_L) implies
 E exp(rH) ≥ exp(2LΦ(θ)) E_θ exp(−θ|U_L−W_L|).
The difference U_L−W_L is a sum of iid centered bounded nondegenerate increments (the difference of two independent θ-tilted variables). By the classical Berry–Esseen uniform CDF bound, the probability that its absolute value is at most log(L+2) is at least c log(L+2)/√L for large L: the corresponding normal central interval has that order and the absolute error O(1/√L) is smaller. This works for arbitrary symmetric original laws including lattice. Consequently the last tilted expectation is bounded below by (L+2)^{−θ}c log(L+2)/√L, giving the asserted logarithmic remainder. Equation (1) preserves it. In particular the binary source for r<0 now has exact next correction
 log Z_Ns(r)=−Ns log2 τ_AA(r)−3(π²d²r²/64)^{1/3}Ns^{1/3}+o(Ns^{1/3}),
using 2L=Ns−1 and the exact normalization. Positive orders have only O(log Ns) log-error about their extensive rate. This refinement needs no local limit theorem, only Berry–Esseen, and does not alter the original negative-moment proof.


[RA companion](Reflecting-Absorbing-MFPT.md) · [Geometry audit](Audit-Geometry.md) · [Prior audit](Audit-Prior.md).
