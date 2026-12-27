# Pure multiplicative inhibition with monotone recovery in both interval variables still permits continuum and robust multiple stationary activities

A strengthening of the same Torres–Perthame–Salort two-elapsed-time stationary-uniqueness program; no extra named-question solve count or external priority claim. Independent audit required. Parent exact note the frozen proof manuscript (16643 B) supplies complete source stationary representation and operator lemmas; those are briefly reconstructed here to make the stronger mechanism explicit.

**Theorem.** In the true instantaneous two-elapsed-time equation of Torres–Perthame–Salort (Nonlinearity 35 (2022), 5051–5075, DOI10.1088/1361-6544/ac8714, arXiv2108.10577v2 §7 Eq34), there is a strictly positive bounded C∞ W^{1,∞} firing law of the separable form
p(s,a,X)=c(X)h(s,a−s), 
where c>0 is globally smooth bounded, bounded below, c'(X)<0 everywhere, and h is nondecreasing separately in current age s and completed previous gap r=a−s, for which the stationary activity equation contains a positive open interval of exact solutions. Distinct activities yield distinct probability densities. A variant of the same separable family gives at least three roots certified by robust strict signs. The monotonicity is at fixed r for increasing s, and at fixed s for increasing r, not necessarily at fixed total elapsed a for increasing s. This meets source Assumption(2) and strict inhibition everywhere. No nonlinear convergence or physical validation is claimed.

## 1. Explicit rate reversal under uniform scalar acceleration

Set ε=10^-6, L=100, M=1000. For previous gap r<1, take h_A(s)=ε if s<L and M if s≥L. For r≥1 take h_B(s)=1 if s<1 and M if s≥1. Thus h_A,h_B are each nondecreasing in current age and h_A≤h_B pointwise. Short completed interval triggers prolonged adaptation/fatigue, while long previous interval permits usual rapid recovery.

Let c∈[1/100,1], and freeze hazard c h(s,r) with the above two types. If A and B denote short/long types, the short next-gap probabilities are
q_A(c)=1−e^{-cε}, q_B(c)=1−e^{-c}.
Hence the embedded chain stationary A mass is w(c)=q_B/(e^{-cε}+q_B), as follows by the two-state balance equation. The conditional gap means are
u_A(c) = ∫_0^L e^{-cεs} ds + e^{-cεL}/(cM),
u_B(c) = ∫_0^1 e^{-cs} ds + e^{-c}/(cM).
Frozen normalized stationary activity equals F_0(c)=[w(c)u_A(c)+(1−w(c))u_B(c)]^{-1} (proved below).

At c=1/100, q_B≤.01, e^{-cε}>1/2, so w<.02. Also u_A≤100+.1=100.1, u_B≤1+.1=1.1. Thus mean<.02×100.1+1.1=3.102<4, giving F_0(.01)>1/4. At c=1, q_B>1/2, e^-ε<1, hence w>1/3; u_A≥100 e^{-100ε}>99, using e^-x≥1−x. Thus mean>33, activity F_0(1)<1/33<1/10. Uniform acceleration of **all** rates can reduce long-run activity by making short preceding gaps more common, even though each conditional gap stochastically decreases.

## 2. Smooth monotone rates, persistence of reversal

Let χ be a C∞ nondecreasing transition function with values 0 below −1, 1 above 1. Put
A_η(s)=ε+(M−ε)χ((s−L)/η),
B_η(s)=1+(M−1)χ((s−1)/η),
W_η(r)=χ((r−1)/η),
h_η(s,r)=(1−W_η(r))A_η(s)+W_η(r)B_η(s),
for 0<η<1/2. Then ε≤h_η≤M. In fact A_η≤B_η everywhere: before B completes its transition A=ε; after B completes B=M. Thus partial derivatives in s and r are nonnegative. All derivatives are bounded for fixed η; h depends nontrivially on r.

For frozen hazard c h_η the next-gap density k(t|r)=c h_η(t,r) exp(−c∫_0^t h_η(v,r)dv), with Markov operator K on L¹. On a compact open enlargement of c∈[.01,1], all hazards lie in common [m,M'] with m>0. The kernel obeys m e^{-M't}≤k≤M'e^{-mt}, so K contracts zero-mass L¹ by factor ≤1−m/M'. It has unique probability invariant density π, bounded by M'e^{-mt}. Let S(t|r) denote survival, u(r)=∫S(t|r)dt; stationary formula n(s,a)=F(c)π(a−s)S(s|a−s) with F(c)=1/(∫πu). Transport along constant previous gap r gives the stationary PDE, invariant equation gives exactly boundary reset, normalization holds by definition of F. Conversely every positive probability stationary density at frozen hazard is of this form. This agrees with source Eq31–34.

At each c=.01 or c=1, as η→0, convergence of rates off two or three threshold lines implies column L¹ kernel convergence for r≠1 by dominated convergence, and pointwise u convergence for the same r, with uniform bound 1/m. If π_η and π are invariant then ||π_η−π||₁≤(M'/m)||(K_η−K)π||₁→0 because π has density. Hence μ_η→μ, F_η→F_0 and for some fixed sufficiently small η,
F(.01)>1/4, F(1)<1/10.
The function F is C∞ in c: parameter derivatives of k are bounded by C_j(1+t^j)e^{-mt} uniformly r and parameters on compact sets, and u derivatives similarly integrable. Thus K is smooth in operator norm, u is smooth in L∞ norm, and inverse on zero-mass space (I−K)^{-1} is norm-bounded by M'/m and smooth by resolvent identities. For fixed π_ref, π_c−π_ref=(I−K_c)^{-1}(K_c−K_ref)π_ref. The resulting π and F are smooth, exactly as in parent operator proof. The mean value theorem ensures c_*∈(.01,1) with F'(c_*)<0.

## 3. A single smooth strictly decreasing common scalar response

Put X_*=F(c_*)>0. On a small open interval J containing X_* and inside (0,∞) the inverse function theorem gives a smooth local inverse c_loc(X) with c_loc'(X)<0, positive values in (.01,1), and F(c_loc(X))=X exactly.

Choose a cutoff ψ∈C_c∞(J), [0,1], equal to 1 on nonempty open J₀ about X_*. Define a global derivative
d(X)=ψ(X)c_loc'(X)−τ(1−ψ(X))e^{-X²},
where outside J the first term is zero and τ>0. Then d<0 everywhere (inside J both nonpositive terms combine with at least one strict, outside J second strict). It is smooth, bounded and integrable. Choose J small enough that ∫_{J}|c_loc'|<dist(c_*,{.01,1})/2, and τ sufficiently small that τ∫_R e^{-X²}dX<dist(c_*,{.01,1})/2. Define
c(X)=c_*+∫_{X_*}^X d(v)dv.
Then .01<c(X)<1 globally, c'<0, and on J₀ c=c_loc. This constructs one global smooth strictly decreasing common inhibitory scalar response, with no additional X-dependent hazard shape. Its composition with h_η is globally W^{1,∞} and satisfies .01ε≤p≤M and p_X=c'h_η<0 everywhere. For each X∈J₀ the exact frozen stationary formula is self-consistent, so there is a continuum of probability equilibria. Distinct X imply distinct n because for fixed probability n the self-consistency integral ∫p(s,a,X)n is strictly decreasing. 

For a robust three-root variant choose smooth nonincreasing c_base equal to 1 for X≤.1 and .01 for X≥.2. Make strictly decreasing by c(X)=c_base(X)(1−τ tanh X) with sufficiently small τ>0. This leaves F defined on a compact enlargement of [.01,1] and positive bounded hazard. For τ=0, F(c(X))−X has strict signs +,−,+,− at X=0,.1,.2,2000 (last since F≤M). These signs persist at the four fixed X via continuity for small τ, giving three distinct roots. Uniform small perturbations preserving a common positive hazard bound preserve the signs: survival difference ≤d t e^{-mt}, kernel difference ≤d(1+M't)e^{-mt} for sup rate discrepancy d; the invariant contraction and holding mean yield uniform O(d) change of F. No claim each individual root attracts dynamics.

## 4. Source and literature scope

Original 2108.10577 §1 explicitly defines inhibition as p decreasing in activity, only Assumption(2) positivity after a fixed age and W1∞ boundedness. Strong inhibition does not require a prescribed scalar law; this companion in fact meets the stronger separable prescription and natural age/gap monotonicity. The 2025 Perthame–Rieutord–Salort J Math Biol91:65 arXiv2503.09157 proves a distinct no-delay one-age inhibitory theorem. Dou–Perthame–Qi–Salort–Zhou 2304.01605 is linear multiple-age hierarchy. The classical one-age formula for F(c) monotone increasing follows from direct mean survival, and does not generalize: here the invariant distribution of previous gaps also varies. The parent exact prior gate (direct source, author list, conventional recent results and live repo) found no competing exact two-age strongly inhibitory counterexample. This companion is stronger than the parent's general nonseparable construction and uses the same proof infrastructure. No settled priority claim.
