# Cooperative short-time stock depletion: exact multiparticle phase diagram and convex-boundary logarithmic law

**Status:** Independent internal mathematical audits passed. External expert review and novelty remain provisional. Frozen pre-publication proof SHA256: `f2bd56ef7136ee35e4bd9e68d95aedd037a0b03775334e70ac534c5930bca6c9`. 


Independent internal mathematical audits passed. Source D. S. Grebenkov, "Depletion of resources by a population of diffusing species", Physical Review E 105, 054402 (2022), primary https://arxiv.org/pdf/2205.02449 and author-hosted published PDF https://pmc.polytechnique.fr/pagesperso/dg/publi/2022_05.pdf. Section II.B printed p4, Eq22 and 25 claim U_N≈N U_1 and Q_N≈N Q_1 for particles starting away from stock, as t→0. Explicit half-line Eq(A31), printed p9, states the same density asymptotic. These fail for sufficiently large positive threshold ℓ relative to starting distance δ, even with N=2, as proved below. Source numerics Fig5 use ℓ=δ=1, which falls in the valid single-particle regime. Their Eq(A7) exact single local-time density, Eq(A8) exact single crossing density, exact Fourier N-particle representations and Eq(A33) all particles released on boundary are credited. We prove complete fixed-N positive-threshold half-space phase diagram including ties, heterogeneous starting distances/diffusivities, and corresponding geometric logarithmic theorem for whole boundaries of smooth bounded convex domains. No global arbitrary-domain density prefactor or accepted erratum/first priority claim. Live repo exact source ID 2205.02449 no results; conventional author/title/exact equation/cooperative asymptotic search found source and associated single/local-time works, not matching correction, specialist prior screen pending.

## 1. Exact setting and main theorem

Let N≥1 independent normally reflected Brownian motions on [0,∞), or the d-dimensional half-space with full flat boundary as stock; D_i>0 diffusion coefficient (generator D_i Δ), normal distance δ_i≥0 from stock. The boundary local time convention is the inward unit normal Skorokhod regulator (length units), agreeing with source A7/A8. Let L_i(t) be accumulated local times, T_ℓ=inf{t:Σ L_i(t)>ℓ}, ℓ>0 fixed. As in source Q_N=P(T_ℓ≤t)=P(Σ L_i(t)>ℓ), and U_N=dQ_N/dt on t>0; equality at ℓ has probability zero in the half-space model. Write for nonempty subsets S⊆{1,…,N}
  A_S=ℓ+Σ_{i∈S}δ_i, B_S=Σ_{i∈S}D_i, I_S=A_S²/(4B_S),
  I=min_S I_S, M={S:I_S=I}.
Then every S∈M includes all i with δ_i=0 and has
  y_i^*=D_i A_S/B_S−δ_i>0 for all i∈S.
The complete sharp asymptotics are
  Q_N(ℓ,t) ~ √t e^(−I/t) Σ_{S∈M} 2^{|S|} √B_S/(√π A_S),                    (1)
  U_N(ℓ,t) ~ t^(−3/2)e^(−I/t) Σ_{S∈M} 2^{|S|} A_S/(4√(π B_S)).              (2)
Conditioned on the rare depletion event at t, the active particle set converges to a distribution on M with mass proportional to the corresponding coefficient in (1). Given each minimizing S, individual L_i(t)→y_i^* for i∈S and zero otherwise in conditional probability. Thus cooperation is genuine, not a reinterpretation of independent completion by one species. This is a fixed-parameter t↓0 theorem; no universal moving-N or moving-threshold asymptotic.

## 2. Identical-particle explicit transitions

For δ_i=δ>0 and D_i=D, put I_j=(jδ²+2δℓ+ℓ²/j)/(4D), 1≤j≤N. The difference I_{j+1}−I_j=[δ²−ℓ²/(j(j+1))]/(4D). Thus the unique minimizing active size is j exactly when
  δ√((j−1)j)<ℓ<δ√(j(j+1)),
with the omitted lower endpoint for j=1 and omitted upper endpoint for j=N. At each internal transition ℓ=δ√(j(j+1)) exactly j and j+1 tie. The sums (1),(2) become
 Σ_{j minimizing} binom(N,j) 2^j √(jD)/[√π(ℓ+jδ)] and
 Σ_{j minimizing} binom(N,j) 2^j (ℓ+jδ)/[4√(π jD)].
Consequently, for N≥2, the claimed source Eq22/25/A31 equivalences hold exactly when 0<ℓ<√2 δ; at ℓ=√2 δ the exponent agrees but the leading coefficient strictly exceeds N times its single-particle counterpart, and for ℓ>√2 δ even the exponent is wrong. Explicit δ=D=1,N=2,ℓ=2: I_1=9/4, I_2=2 and Q_2/(2Q_1), U_2/(2U_1) grow exponentially at logarithmic rate 1/(4t). At δ=0, all particles necessarily active, unique M is full set, and (2) reduces to source A33. Finite positive threshold and fixed N are essential; ℓ=0 is fastest first hit, separately covered by source.

## 3. Proof: exact one-particle law and Gaussian reduction

In one dimension, the Skorokhod formula is L_i(t)=(max_{0≤s≤t}[-√(2D_i)W_i(s)]−δ_i)_+. The reflection principle gives the atom p_i(t)=erf(δ_i/√(4D_it)) at0 and density
 f_i(t,y)=(πD_i t)^(-1/2) exp[−(δ_i+y)^2/(4D_it)], y>0.
In higher-dimensional flat half-space the normal Brownian coordinate gives exactly this same process. Therefore Q_N decomposes into a finite sum over nonempty S containing all δ=0 indices (else atom factor zero) of
 P_S(t)= [∏_{i∉S} p_i(t)] ∫_{y_i>0,Σy_i>ℓ} ∏_{i∈S} f_i(t,y_i) dy.
For S eligible, omitted atom factors→1. The density product is exactly 2^{|S|} times independent normal law Y_i∼N(−δ_i,2D_it) restricted to positive orthant. The unconstrained sum L=ΣY_i has law N(−Σδ_i,2B_St). Its tail is
 P(L>ℓ)=Φbar(A_S/√(2B_St)) ~ √(B_St)/(√π A_S)e^(−I_S/t)
by the standard Gaussian tail estimate.

Every minimizer S includes all δ_i=0 because adding such i increases B and leaves A fixed. If any unconstrained y_i^*=D_i A_S/B_S−δ_i≤0, then |S|≥2 (for singleton y*=ℓ). Remove i. Since A_S−δ_i>0 and δ_i≥D_iA_S/B_S, we obtain
  (A_S−δ_i)^2/(B_S−D_i) ≤ A_S²(B_S−D_i)/B_S² < A_S²/B_S,
contradicting minimality. Thus all minimizing subsets have strictly interior positive coordinates. Conditional on L=s, the Gaussian vector has mean m_i(s)=D_i(s+Σδ)/B_S−δ_i and residual covariance
 2t[diag(D_i)−(D_i D_j)_{ij}/B_S],
independent of L. On L≥ℓ the conditional mean coordinates are at least y_i^*>0. The probability of any negative coordinate, conditionally uniformly in s≥ℓ, is O(e^(-c/t)) for a fixed c>0 (deterministic for singleton). Hence each minimizing P_S has the same sharp asymptotic as the unconstrained Gaussian tail multiplied by 2^{|S|}. Nonminimizing S have P_S at most 2^{|S|} times this unconstrained tail, whose exponent is strictly worse. Finite sum proves (1). Conditional L→ℓ in probability by Gaussian tail ratio; residual Gaussian concentrates. This proves the assertions about the individual contributors and ties.

## 4. Proof of density asymptotic, not unsupported differentiation of a survival equivalent

Fix eligible S, j=|S|, q_S(y)=Σ_{i∈S}(δ_i+y_i)^2/(4D_i), and let G_S be its positive orthant integral in §3. Differentiation under the integral for t in any compact interval of (0,∞) follows Gaussian domination:
 G'_S(t)=∫ (q_S(y)/t²−j/(2t)) ∏ f_i(t,y_i) dy.
For all y in integration region q_S(y)≥I_S>0 by Cauchy–Schwarz. In the unrestricted tilted Gaussian law conditional on L>ℓ, q_S(Y)= (L+Σδ)^2/(4B_S)+R, where R is the residual quadratic with mean O(t), independent of L. Conditional overshoot L−ℓ has all fixed moments O(t^k): the Gaussian conditional excess survival is bounded by exp(−A_S v/(2B_St)) for v≥0 by shifting the normal density integral. Thus conditional E q_S=I_S+O(t), and E q_S² is bounded. For minimizing S, removing the exceptional nonpositive orthant changes this conditional expectation by o(1), by Cauchy–Schwarz and exponentially small conditional probability. Therefore t² G'_S/G_S→I=I_S. For any other S, absolute derivative bounded by O(t^-2) times unconstrained Gaussian tail because q expectations bounded, hence exponentially negligible after normalization. Omitted atoms' logarithmic derivatives are exponentially small times polynomial in 1/t, since omitted δ_i>0 and p_i→1; their contributions cannot change leading coefficient. Summing derivatives gives (2) by multiplying each (1) coefficient by I_S. This proof applies directly to the differentiated finite integral and does not infer density equivalence from CDF equivalence alone.

## 5. Whole-boundary convex domain theorem: exact logarithmic law

Let Ω⊂R^d be a bounded convex domain with nonempty interior and C² boundary (or a bounded interval in d=1), all of ∂Ω the stock. Independently normally reflected Brownian particles, generators D_iΔ, start x_i∈closure Ω. Set δ_i=dist(x_i,∂Ω). Keep same regulator normalization, finite N and fixed ℓ>0. Then
  lim_{t↓0} t log P(Σ_i L_i(t)>ℓ)=− min_{S nonempty} (ℓ+Σ_{i∈S}δ_i)^2/(4Σ_{i∈S}D_i).   (3)
The same for ≥ℓ, hence for the source crossing CDF whichever endpoint convention is used. This proves the exact exponential part of source's one-particle conjectural Eq23 at CDF level for this class, and generalizes short-time cooperation beyond flat geometry. No density rate or prefactor assertion from this argument alone, and no partially reflecting stock result.

### 5.1 Single-particle upper estimate
For fixed ε>0 choose a C² function f on closure Ω, equal to signed inward distance d(x) near ∂Ω, |f−d|≤ε and |∇f|≤1+ε. Here is an explicit construction. Signed distance is globally 1-Lipschitz, C² in a tubular collar for C² boundary. Convolve signed distance with a sufficiently small smooth mollifier to obtain globally smooth d_η with uniform error ≤η, gradient ≤1. On a fixed collar use smooth cutoff χ(d) equal1 near the boundary, zero before leaving the collar, and f=χ d+(1−χ)d_η, agreeing with d_η away. The extra gradient term (d−d_η)∇χ is bounded Cη; choose η small relative ε. Then ∂_n f=1 for inward normal on ∂Ω, and Δf bounded for fixed ε. In one dimension same elementary construction.

Itô formula for X with regulator L gives
  f(X_s)=f(x)+M_s+D∫_0^s Δf(X_r)dr+L_s,
  [M]_s=2D∫_0^s |∇f(X_r)|² dr≤2D(1+ε)² s.
At first time L reaches l>0 (if ≤t), X is on boundary, because L continuous and carried by boundary visits. Thus −M_s≥f(x)+l−C_ε t. The exponential martingale maximal inequality implies P(L_t≥l)≤ exp[−(f(x)+l−C_ε t)_+²/(4D(1+ε)² t)]. Let t→0 and then ε→0:
 limsup t log P(L_t≥l)≤−(δ+l)²/(4D).
For l=0 event probability1, so the rate at zero is0, not δ²/(4D); this distinction produces cooperation.

### 5.2 Single-particle lower estimate
Fix l'>l>0 and nearest boundary point z to x. If δ>0, segment from x to z lies in closure Ω, is interior before endpoint by open ball of radius δ about x, and direction v=(z−x)/δ is outward normal by closest-point first-order condition. If δ=0 choose z=x and its unit outward normal v. Deterministic driving velocity h'=(δ+l')v on scaled interval s∈[0,1] yields deterministic normal reflection path ξ_s=x+s(δ+l')v until contact s=δ/(δ+l'), then stays at z; deterministic regulator L^*_s=(s(δ+l')−δ)_+ with L^*_1=l'.

Under Cameron–Martin change of Brownian driving measure on scaled time, the reflected diffusion has equation
 dX_s=h'ds+√(2Dt)dW_s+n(X_s)dL_s,
with n inward normal and W standard d-dimensional Brownian motion under tilted law. Its deterministic comparison ξ has the same drift and deterministic normal regulator. Convexity gives (X−ξ)·n(X)≤0 on X's boundary and −(X−ξ)·n(ξ)≤0 when ξ on boundary (inward normal half-space contains all domain). Itô applied to |X−ξ|² then gives pathwise |X_s−ξ_s|²≤2Ddt+2√(2Dt)∫_0^s (X−ξ)·dW. BDG, using Cauchy–Schwarz and Young, yields E sup_{s≤1}|X_s−ξ_s|²≤Ct. Apply f from 5.1, fixed smooth collar extension. Its drift integral, endpoint terms and bounded-gradient stochastic noise imply via uniform convergence in probability that L_1→L_1^*: indeed
 L_1=f(X_1)−f(x)−∫∇f(X_s)·h'ds−Dt∫Δf ds−√(2Dt)∫∇f(X_s)dW,
and the deterministic chain rule on ξ gives the same expression without stochastic/small drift terms. Thus P_tilt(L_1>l)→1.

Density of original Brownian driving law relative to tilted law is exp[−|h'|²/(4Dt)−(h'·W_1)/√(2Dt)] (Girsanov with constant deterministic shift). Intersect with |W_1|≤t^-1/4; under tilted law this event has probability→1, and the additional exponent is O(t^-3/4)=o(t^-1). Consequently liminf t log P(L_t>l)≥−(δ+l')²/(4D). Let l'↓l. Together with §5.1 this proves one-particle log asymptotic for > and ≥ thresholds, all fixed l>0.

### 5.3 Independent sums without assuming continuity at zero
For lower bound choose any nonempty S attaining I, whose y_i^*>0 as in §3. Independent events L_i>y_i^* for i∈S imply sum>ℓ; their product logarithmic rate is −Σ(δ_i+y_i^*)²/(4D_i)=−I. No constraint on omitted local times needed.
For upper bound choose mesh a>0 with Na<ℓ. The event that some local time exceeds fixed K has probability at most sum of individual tails; choose K>ℓ large enough that all single-particle rates (δ_i+K)²/(4D_i)>I+1. On complement partition each coordinate into intervals of width a (last interval truncated at K). If sum≥ℓ, floor levels y_i≥0 satisfy Σy_i≥ℓ−Na. In each nonzero floor coordinate require L_i≥y_i. By independence each finite box has limsup t log probability at most minus Σ_{y_i>0}(δ_i+y_i)²/(4D_i), which is at least
 I(ℓ−Na)=min_{S nonempty} (ℓ−Na+Σδ_i)^2/(4ΣD_i)
by Cauchy–Schwarz for its active subset; zero coordinates impose no penalty. Finite union gives limsup ≤−I(ℓ−Na) or −(I+1), whichever larger. Let a→0; finite minimum continuous in positive ℓ. This proves (3). No unsupported continuous-rate assumption across the atom at0.

## 6. Interpretation and scope

Rare arrivals and rare large consumption are not the same event. The source approximation replaces a product of Laplace transforms by its first-order perturbation at fixed nonnegative Laplace parameter. That controls an absolute transform error but cannot uniformly control an inverse transform exponentially small tail at fixed positive ℓ. The true optimum balances the cost of reaching the stock for each active particle against distributing the prescribed consumption among them. The phase diagram specifies when one-particle approximation survives and when a group of any size is favored. For whole-boundary smooth convex geometry the same leading exponential cost is universal, while precise prefactors in curved domains and partial targets remain open here. Source boundary-start coefficient and modest-stock observation are retained exactly. Classical reflection principle, Gaussian tail, Cameron–Martin change and Itô/BDG are standard tools, not claims of originality. All claims currently candidate until independent mathematical audits and current prior comparison; no external acceptance or erratum.
