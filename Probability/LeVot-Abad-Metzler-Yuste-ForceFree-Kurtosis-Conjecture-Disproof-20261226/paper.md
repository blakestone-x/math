# Force-free subdiffusion on uniformly evolving domains: sharp kurtosis bounds, an elasticity monotonicity theorem, smooth oscillatory counterexamples and power-law limiting distributions

Mathematical manuscript, December 26, 2026; two independent cold mathematical and source audits passed internally. Priority remains provisional; no external peer review.

## Source and precise claim

F. Le Vot, E. Abad, R. Metzler, S. B. Yuste, *Continuous time random walk in a velocity field: role of domain growth, Galilei-invariant advection-diffusion, and kinetics of particle mixing*, New J Phys 22 (2020) 073048, DOI10.1088/1367-2630/ab9ae2, https://iopscience.iop.org/article/10.1088/1367-2630/ab9ae2 ; https://arxiv.org/pdf/2004.08605. The end of §2.3.3 (published PDF p11 / host index12 at https://www.agnld.uni-potsdam.de/~rmetzler/papers/2020_VotAbaMeYus_NJP22.pdf#page=12 ; preprint p15 index14) explicitly conjectures that for α<1, beyond exponential and power-law examples, kurtosis decreases with time on any uniformly growing infinite domain and increases with time on any uniformly shrinking infinite domain. This is the symmetric force-free separable CTRW scaling model of §2, not the later advection/pulse problem or the harmonic restoring force model of Le Vot–Yuste–Abad PRE2019 (β>0), which is addressed by separate companion results. We set β=0 throughout. Uniformly growing means spatially uniform scale factor a(t), not necessarily constant Hubble rate. Our counterexamples have a smooth strictly increasing a(t)→∞ or strictly decreasing a(t)→0, thereby satisfy even robust interpretations of uniform monotone growth/contraction. No source simulation is contradicted: its exponential and power-law monotonicity is true, proved here under a sufficient elasticity condition.

Source §2.2/2.3 defines Lagrangian x, physical y=a(t)x; finite-variance symmetric jump model limiting equation preprint Eq25 = published Eq30 with temporal scalar factor 1/a(t)^2 outside RL derivative. Source Lagrangian variance and fourth-moment formulas, preprint Eq27,33 and published corresponding sections, are credited; source exact kurtosis Eq43,44 and asymptotic Eq45 (preprint Eq39,40) credited. Its critical power law γ=α/2 yields limiting kurtosis 3 and numerical Gaussian-like behavior (Fig2); we give actual standardized Gaussian limit with convergence of every positive moment. No novelty claimed for prior variance/kurtosis constants, or for general inverse-stable representations. Classical coupled CTRW priors Henry–Langlands–Straka arXiv1004.4053, Straka–Henry arXiv1005.2369 as in the two PRE2019 OU companions. The earlier force-free growing-domain work Le Vot–Abad–Yuste PRE96,032117 (2017), arXiv1706.06793, already derives second moments and qualitative freeze-out; source2020 explicitly credits it. Our complete law statements are on the exact continuum FFPE and acknowledge these prior descriptions. Exact live default-branch source ID 2004.08605 searches pre-investment and pre-freeze both zero; author/keyword search unrelated. Same-author follow-up and recent exact source/title + kurtosis conjecture/counterexample, normalized Gaussian critical limit, and indexed aiXiv searches found no exact general theorem/disproof. Direct specialty archive not independently available, priority provisional. Do not assert first claim or accepted external resolution.

## 1. Exact representation, moment integrals and theorem statements

Fix 0<α<1, D=Kα>0. Let a:[0,∞)→(0,∞) be continuously differentiable with a(0)=1, write w=a^{-2}, let S be standard α-stable subordinator (E exp(-λS_s)=exp(-s λ^α)), E_t=inf{s:S_s>t}, B independent standard Brownian motion. Define
    X_s=√(2D)∫_0^s √w(S_{r-}) dB_r,
    Z_t=X_{E_t}, Y_t=a(t)Z_t,
    J_t=∫_0^{E_t} w(S_{r-})dr.
Conditional on S, Z_t is centered Gaussian with variance 2D J_t. The potential density u(y)=y^{α−1}/Γ(α) follows by integrating the Laplace transform in s. Write
    A(t)=∫_0^t w(y)u(y)dy,
    C(t)=∫_{0<x<y<t} w(x)w(y)u(x)u(y−x)dxdy.
Then E J_t=A(t), E J_t²=2C(t). Hence the actual source's kurtosis of either Z_t or Y_t is
    K(t)=3 E J_t²/(E J_t)^2 = 6 C(t)/A(t)^2.
Define K0=3 Γ(α)Γ(1+α)/Γ(2α)=3α B(α,α)>3, the source static value.

The assertions:
(A) For any positive smooth w, K(t)>3 at every t>0. If a is nondecreasing, K≤K0; if a nonincreasing, K≥K0. If a strictly monotone on [0,t], the respective inequality with K0 is strict. These are sharp universal side-of-static bounds, not time monotonicity.
(B) If a is positive C¹ and logarithmic elasticity e(t)=t a'(t)/a(t) is nondecreasing on (0,∞), then K is nonincreasing in t. If e(t) is nonincreasing, K is nondecreasing. No assumption merely on sign of e suffices. This condition covers the source exponential and power-law schedules exactly, including contraction. We do not assert it is necessary.
(C) For each fixed α∈(0,1) there exists smooth a with a(0)=1, a'(t)>0 everywhere, a(t)→∞ and
    liminf_{t→∞} K(t)=3, limsup_{t→∞} K(t)=K0.
There also exists smooth a with a'(t)<0 everywhere, a(t)→0 and
    liminf K(t)=K0, limsup K(t)=∞.
Thus both literal source monotonicity conjectures fail with infinitely many reversals, while the sharp universal bounds survive. By continuity every intermediate value belongs to the corresponding subsequential limiting range (finite values for contraction).
(D) For source power-law a(t)=(1+t/t0)^γ (t0>0):
- If γ<α/2, then Y_t/t^{α/2} converges in law and all positive absolute moments to √(2D J_{−2γ})N, where J_r=∫_0^{E_1} S_s^r ds and N standard normal independent of S. Its integer clock moments are given below.
- Critical γ=α/2: Y_t/[√(2D/Γ(α)) t^{α/2}√log(t/t0)]⇒N(0,1), with convergence of every positive absolute moment. In Lagrangian coordinates the corresponding scale is √(2D t0^α/Γ(α))√log(t/t0). No assertion the finite-time law is exactly Gaussian.
- If γ>α/2, then Z_t=Y_t/a(t) converges almost surely and in all finite absolute-moment senses to X∞ conditional Gaussian with variance 2D ∫_0∞ (1+S_s/t0)^−2γ ds, strictly positive finite. Source freeze-out and variance are prior; exact limiting clock representation/moment convergence refine them.

## 2. Matching the source PDE and all moment identities

For completeness derive the canonical realization. Driftless stable S crosses deterministic t by a jump almost surely: expected number of strictly straddling jumps is ∫_0^t u(y)(t−y)^−α dy/Γ(1−α)=1, and count≤1. The spatial X is continuous in operational time. For joint occupation Q(dy,dz)=E∫_0∞ δ_(S_s,X_s)(dy,dz)ds, crossing compensation yields Law(Z_t)=I_t^{1−α}Q with integration in time variable y, where I^b denotes Riemann–Liouville fractional integral of order b. The fractional derivative D_t^{1−α} Law(Z_t)=Q in distributions by semigroup identity. Ito conditional on S up to E_t gives for smooth compact test f
    E f(Z_t)−f(0)=∫_0^t∫ D w(y) f''(z) Q(dy,dz).
Indeed for fixed physical t, w bounded on [0,t], E E_t=t^α/Γ(1+α); stop excludes any post-crossing times and path X continuous at crossing. This is source ∂_t P_t=D w(t) ∂zz D_t^{1−α}P_t, exactly the noncommuted time coefficient, δ0 initial data. Fixed-time conditional moments finite because J_t≤(sup_[0,t]w)E_t, whose exponential moments all finite by its known moment sequence (can derive by ordered potential integral w≡1 below). The source moment recursion with zero initial lower moments therefore agrees by induction, moments determine fixed-time law by finite Gaussian mixture mgf (E exp(c J_t) finite). No assertion uniqueness of arbitrary distributional solutions outside this moment-determinate class.

For each integer k≥1, ordered-time integration and independent increments yield the exact identity
    E J_t^k = k! ∫_{0<y1<...<yk<t} ∏_{j=1}^k w(y_j)u(y_j−y_{j−1}) dy1...dyk, y0=0.       (1)
Proof: expand k-fold operational time integral into strict ordered simplex (diagonals Lebesgue-null); all y_j<S crossing constraint equivalent to y_k<t, integrate the independent increment densities over lengths of operational intervals to their potentials, using Tonelli. S_{s-} versus S_s agrees Lebesgue-a.e. in s. Formula for w=1 yields E E_t^k=k! t^{kα}/Γ(1+kα), so all exponential moments finite by Gamma growth. In particular A,C expressions follow. When w is nonincreasing, w(y_j)≤w(y_j−y_{j−1}); relaxing sum of gaps<t to each gap<t gives
    E J_t^k ≤ k! A(t)^k.                        (2)
This will supply uniform integrability for every power in the growing-domain regimes.

## 3. Exact differential formula and sharp bound

For t>0 write
    F(t)= C'(t)/(A'(t)A(t))
        = ∫_0^t w(x)u(x)(1−x/t)^{α−1}dx / A(t).
The second equality uses u(t−x)/u(t)=(1−x/t)^{α−1}. Differentiation of C is ordinary fundamental theorem after its inner integral, continuous for t>0 via x=tv and locally bounded w, endpoint singularities integrable because α>0. A'>0. Thus K/3=2C/A² equals weighted mean of F(s) over 0<s<t, weight 2A(s)A'(s)/A(t)^2. Its derivative is
    K'(t) = 6 A'(t)/A(t) [F(t)−K(t)/3].        (3)
This is also exact necessary/sufficient instantaneous sign criterion. Probability density for V=x/t on (0,1) in the quotient F is proportional to w(tv)v^{α−1}. Its tested function g(v)=(1−v)^{α−1} strictly increasing, >1 at v>0, integrable after multiplying v^{α−1} and bounded w; hence F>1 at every t and K>3. Reference density α v^{α−1} corresponds to static w=1 and expectation α B(α,α)=F0.

If w nonincreasing then the likelihood tilt w(tv) is nonincreasing in v, so E_ref[w(tv)g(v)]≤E_ref w(tv) E_ref g(v): the covariance identity with two independent V,V' is 1/2 E[(w(tV)−w(tV'))(g(V)−g(V'))]≤0. Reverse for w nondecreasing. Applying weighted mean K/3 gives A. Strict if w strictly monotone on [0,t], since covariance strictly signed for all s≤t. K0 is attained at constant a; sharp boundary for strictly monotone a follows examples below. This proof also shows the corrected inequalities for arbitrary monotone scales without differentiating them, if w continuous or locally bounded positive.

## 4. Elasticity restores time monotonicity

For t2>t1>0 the likelihood ratio of the V densities is proportional w(t2 v)/w(t1 v). Its log derivative with respect to log v equals
    t2 v w'(t2v)/w(t2v) − t1 v w'(t1v)/w(t1v)
    = −2[e(t2v)−e(t1v)].
Thus if e(t) nondecreasing this ratio decreases in v, and applying the same covariance argument with t1 tilted density as reference gives F(t2)≤F(t1). Equation (3) implies K'(t)≤0 because F(t)≤its prior weighted mean. Reverse signs for e nonincreasing. No unproved differentiation of distribution densities needed. If e strictly monotone, counterpart strict. Source a(t)=exp(Ht) has e(t)=Ht and source a(t)=(1+t/t0)^γ has e(t)=γt/(t+t0), monotonic with correct sign; H=γ=0 static. Hence no source plots are refuted; rather the general conjecture omitted this quantitative history condition. The exact sign test (3) also applies whenever e fluctuates.

## 5. Exact tail schedules and infinite smooth reversals

We first prove two tail replacement lemmas allowing arbitrary finite past. Suppose for y≥T fixed, w(y)=c y^r with c>0,r>−α. Then A(t)~ c t^{α+r}/[Γ(α)(α+r)]→∞. For numerator of F, substitution y=tv gives the asymptotic c t^{α+r} B(α+r,α)/Γ(α): early y≤T contributes O(1) for t≥2T, and on tail v≥T/t integrable v^{α+r−1}(1−v)^{α−1}. Hence
    F(t)→L(r)=(α+r)B(α+r,α),  K(t)→3L(r).   (4)
The last inference follows from weighted-mean formula and A(t)^2→∞ (bounded contribution from finite prefix). This is independent of every finite part of history and the positive amplitude c. L(r) continuous for r>−α, strictly increasing in r by likelihood ratios v^{r2−r1} and strictly increasing test g. L(0)=F0, L(r)→1 as r↓−α by Gamma asymptotics (or concentration at v=0), and L(r)→∞ as r→∞ since L(r)~Γ(α)(α+r)^{1−α}. Formula includes the source's prior Eq45 for power schedules.

If instead w(y)∼c y^-α, not merely exactly at tail, then A(t)~(c/Γα)log t→∞. Numerator of F minus A is ∫ w(y)u(y)[(1−y/t)^{α−1}−1]dy. Early bounded y≤T contributes O(1/t); higher y use w(y)u(y)≤C/y and change variables to bound by C ∫_0^1 v^-1[(1−v)^{α−1}−1]dv<∞. At zero integrand bounded, at one integrable. Thus F=1+O(1/log t) and K→3 by same weighted averaging. In fact K−3=O(1/log t) since numerator difference bounded and integrate 2A' A(F−1)≤C A(t); not needed. Again source already knows K→3 for critical power, but this direct proof allows arbitrary finite history/more general tails.

Construct an increasing smooth a, equivalently decreasing w. Begin with w(t)=(1+t)^r0, some r0∈(−α,0), for 0≤t≤1 and a neighborhood of1. Let q(t)=t w'(t)/w(t)<0 (t>0). At each stage suppose schedule defined through T>0 and smooth with q<0 and a right neighborhood available from previous exact power extension. Choose target slope r∈[−α,0) and interpolate q from existing continuation to r with a smooth cutoff in (T,2T), flat at both endpoints. Since both slopes negative, q remains strictly negative. For t≥2T set q=r; integrate log w(t)=log w(T)+∫_T^t q(s)/s ds to obtain smooth continuation agreeing with all previous values/derivatives. It is eventually exactly c t^r. By (4) or critical lemma, choose finite T'>2T+1 (as large as needed) so its K(T') is arbitrarily close to target limit and w(T')≤2^{-j} at stage j; possible since every r<0. Freeze that prefix and repeat at T'. Alternating critical r=−α (target3) with small negative r_j↑0 (target approaches K0), ensuring approximation error≤1/j, produces a single C∞ schedule on every compact interval because T_j→∞. Strict w'<0 for all t>0 (also at0 from initial function), w(0)=1, w(t)→0 by checkpoints and monotonicity. Thus a=w^-1/2 smooth strictly increasing unbounded. The weighted bounds in §3 force its liminf/limsup exactly as claimed. No later schedule change modifies earlier K, since integral definitions causal.

For contraction begin r0>0 and interpolate positive q between slopes exactly likewise. Alternate small positive r_j↓0 and large positive r_j→∞, use (4) to approach K0 and grow K without bound, choose T' increasing with w(T')≥2^j. Then a strictly decreases to0 and exact liminf/limsup as claimed; no piecewise constant plateaux violate strictness. Continuity of K(t) and alternating checkpoints gives all intermediate values as subsequential limits; finite values ≥K0 for contraction and extended infinite limit. This proves both literal conjecture negatives on the entire source monotone class, uniformly for each fixed α∈(0,1).

## 6. Power-law full limiting laws and all moments

Scale stable process by S_(t^α s)/t, equal in law to S_s; inverse duration equal in law to t^α E1. Put r=−2γ. If r>−α, then
    J_t/t^{α+r} =_d ∫_0^{E1} (t^{-1}+S_s/t0)^r ds
          → t0^{−r} J_r := t0^{−r}∫_0^{E1} S_s^r ds
on common stable path. For r≥0 and t≥1, S_s≤1 for s<E1, integrand≤constant, integrable since E1 finite and all moments; pointwise limit including r=0. For r∈(−α,0), integrand ≤(S_s/t0)^r; potential integral expectation ∫_0^1 y^r u(y)dy finite (r>−α). Dominated convergence pathwise. Uniform integrability of every power in negative r case follows (2) and A(t)~t0^{−r} t^{α+r}/[Γα(α+r)]; for positive r direct domination by E1 suffices. Thus positive clock moments converge all orders. Since a(t)^2∼ (t/t0)^{-r}, conditional normal representative gives
    Y_t/t^{α/2}⇒√(2D J_r)N
with all positive absolute moments, constant t0 cancels. For fixed initial position x0 nonzero, an additional deterministic a(t)x0 is negligible on this normalization since r>−α (we only require source centered initial condition). Conditional independence N independent S suffices for mixtures, no trajectory claim from scaling.

Clock integer moments explicit: b=α+r>0, ordered potential formula (1) with weight y^r on (0,1] (integrable at 0 in potential sense). Let H_k(y) be ordered k-fold potential density by last level y. H1(y)=y^{b−1}/Γα. Recursion H_k(y)=y^r∫_0^y H_{k−1}(x)u(y−x)dx gives H_k(y)=c_k y^{k b−1}, c1=1/Γα, c_k=c_{k−1} Γ((k−1)b)/Γ((k−1)b+α) by beta integral. Therefore
    E J_r^k = k! /[k b Γ(α)] × ∏_{j=1}^{k−1} Γ(j b)/Γ(j b+α).
For k=1 and2 it reproduces source exact prior leading variance and kurtosis ratio 3L(r). All higher finite moments determine the positive law (exponential moment near zero via (2) for negative r or dominated E1 for nonnegative r); all real positive moments given by stable functional. At r=0 classical inverse-stable M-Wright mixture, explicitly prior.

Critical r=−α: A(t)~t0^α/Γα log(t/t0), K→3. Thus E(J_t/A−1)²=K/3−1→0. Bound (2) provides uniformly bounded arbitrary integer moments, hence convergence in every finite L^p to 1 by uniform integrability. Conditional normal law gives normalized true Gaussian limit; physical factor a(t)^2 A(t)~t^α/Γα log(t/t0), obtaining theorem. Lagrangian variance normalization analogous. This uses the source's prior limiting kurtosis 3 but proves distributional normality specific to Gaussian conditional mixtures, which does not follow from kurtosis shrinkage alone for generic distributions. Source finite-time law remains non-Gaussian (K>3) as discussed; true normalized limit Gaussian resolves their missing asymptotic explanation, no claim source simulations wrong.

If r<−α then A(∞)=∫_0∞ w(y)u(y)dy=t0^α Γ(−r−α)/Γ(−r)<∞. Since J_t monotone in t and E_t→∞, J_t→J∞=∫_0∞w(S_s)ds finite a.s. and positive. By (2), every ordinary moment finite globally. Conditional Brownian martingale X_s has bounded total quadratic variation for almost every S; hence converges a.s. conditionally in L², thus unconditional almost surely. For moment convergence, conditional Gaussian difference at terminal E_t versus ∞ variance 2D(J∞−J_t), so E|Z_t−X∞|^p equals Gaussian p moment times E[2D(J∞−J_t)]^{p/2}; dominated convergence using moments of J∞. Thus actual pathwise convergence in Lagrangian variables and all moments; physical scaling a(t) exact. Source freeze-out and limiting variance prior; no claim exact explicit distribution already known from its moment formula, but current gate not exhaustive.

All statements treat the symmetric force-free continuum scaling limit under specified positive deterministic scales. No experimental claims, no unrestricted β>0 theorem here, no claim of a distinct first result for previously published second/fourth moments, critical kurtosis or freeze-out alone.
