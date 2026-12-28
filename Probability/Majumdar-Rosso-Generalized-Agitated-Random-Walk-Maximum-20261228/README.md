# Generalized agitated random walks: exact maximum distribution at every time, complete clock and explosion phase diagram

Two independent mathematical/source audits passed; direct current specialty prior search found no matching all-exponent maximum law. Novelty remains provisional. This is a theorem about the generalized nearest-neighbor random walk, not a branching-process representation for arbitrary exponent and not an assumption that explosive paths remain finite.

## 1. Source and known tools

Satya N. Majumdar and Alberto Rosso, *Extreme value statistics in a continuous time branching process: a pedagogical primer*, J. Phys. A 58 (2025) 475001, DOI 10.1088/1751-8121/ae1c7e, arXiv:2505.19142v1, https://arxiv.org/html/2505.19142v1. Eq. (26) is the nearest-neighbor walk with upward rate bn and downward rate an, absorbing state 0, initial state 1. The conclusion lines 520–521 explicitly asks for the maximum distribution when leaving rate instead grows like n^γ, γ>0. We use the natural fixed directional bias extension, rates b n^γ and a n^γ. Source computes γ=1, including critical Bessel scaling and sub/supercritical behavior; these cases are prior. The finite birth-death passage-time representation as independent exponential sums is classical Karlin–McGregor/Keilson, see James Allen Fill, arXiv:0707.4042, Theorem 1.1, https://www.ams.jhu.edu/~fill/papers/passage.pdf#page=2. The Bessel passage transform and Bessel-zero representation themselves are classical; e.g. Hamana–Matsumoto first hitting time distributions, Japanese workshop source https://www.math.kyoto-u.ac.jp/~kusuoka/workshop/sa2011/hamana.pdf. Discrete Hardy inequality used below is classical. The candidate's additional content is a unified exact maximum law and complete cutoff-clock asymptotics at all powers and both biases, including critical γ=2 and biased γ=1/2, centered finite random delay and genuine explosion phases.

Initial current GitHub repository search “agitated random walk” returned zero. Direct WRS full search (13,927 PDF versions, 101,137 pages) for source 2505.19142, “agitated random walk maximum”, and “Majumdar Rosso arbitrary gamma” returned zero. Diderot 330 papers and Luminary 807 records source-ID, author-pair and “agitated random walk” searches all zero. Conventional targeted source and generalized maximum searches returned original source and adjacent first passage work, not the exact all-regime theorem. No guarantee of first novelty; repeated broad terminology and exact journal status gate before release. No first exponential-spectral or Bessel hitting law claim.

## 2. Model and exact finite law

Fix a,b>0, γ>0. On positive integers let X have up rate b i^γ, down rate a i^γ, state 0 absorbing and X_0=1. Use the minimal continuous-time Markov chain, with cemetery after an explosion. Define the extended maximum M_t from its pre-explosion path up to time t, assigning M_t=+∞ when explosion has occurred. Write T_m first hit of m, T_0 absorption. For m≥2,
 p_m=P_1(T_m<T_0)=
  1/m if a=b;
  (1−a/b)/(1−(a/b)^m) otherwise.
p_1=1. This follows from the embedded fixed-bias walk, which has no dependence on the holding rates. The exact law at every finite m,t is
 P(M_t≥m)=p_m P(H_m≤t),
 P(M_t=m)=p_m P(H_m≤t)−p_{m+1}P(H_{m+1}≤t),                  (1)
with H_1=0 and a nonnegative random clock H_m specified below. No assumption of nonexplosion is needed for (1), since reaching a finite level occurs before any explosion and the process must pass all intermediate levels.

Define polynomials φ_0(s)=0, φ_1(s)=1 and recursively
 b φ_{i+1}(s)=(a+b+s i^{−γ}) φ_i(s)−a φ_{i−1}(s).            (2)
Then
 E e^{−sH_m}=φ_m(0)/φ_m(s) for s≥0.                            (3)
Indeed solving the killed two-boundary difference equation for E_i[e^{−sT_m};T_m<T_0], with boundary values 0 and 1, gives φ_i(s)/φ_m(s). Uniqueness follows from the finite positive killed resolvent (or the maximum principle). φ_m(0) is the geometric sum Σ_{j=0}^{m−1}(a/b)^j. The successful hitting-time conditioning gives (3).

There is an entirely explicit spectral version. Let D_m=diag(i^γ)_{1≤i≤m−1}. Let C_m be the real symmetric tridiagonal matrix with diagonal a+b and upper/lower diagonal −sqrt(ab), indexed by 1,…,m−1. The negative generator killed at 0 and m is similar to
 A_m=D_m^{1/2} C_m D_m^{1/2}.
In fact first diagonally symmetrize the nonsymmetric constant-rate Toeplitz factor by the geometric gauge, giving D_m C_m, then use the D_m square-root similarity. It is positive definite (Dirichlet form, or the Toeplitz eigenvalues a+b−2sqrt(ab)cos(kπ/m)>0). Its subdiagonal entries are nonzero and hence its eigenvalues λ_{m,1},…,λ_{m,m−1} are simple: a tridiagonal eigenvector is uniquely determined by its first coordinate and symmetry makes geometric and algebraic multiplicities equal. Continuant induction in (2) gives
 det(sI+A_m)=(∏_{i=1}^{m−1} b i^γ) φ_m(s).
Thus (3) equals ∏_j λ_{m,j}/(λ_{m,j}+s). This is the classical conditional birth-death passage-time factorization, here derived directly, and gives H_m in distribution as the sum of independent Exp(λ_{m,j}). In particular its CDF for t≥0 is obtained from partial fractions:
 P(H_m>t)=Σ_{j=1}^{m−1} [∏_{h≠j} λ_{m,h}/(λ_{m,h}−λ_{m,j})] e^{−λ_{m,j}t}.              (4)
The coefficients need not be nonnegative individually. Formula (4) follows by the elementary decomposition of the rational transform or convolution and is also valid when there is just one term. Equations (1)–(4) are exact at all γ, all finite times and levels, and are one literal answer to the requested distribution. They do not rely on asymptotic continuum approximation.

We will use H_m on one canonical probability space. Let h(i)=φ_i(0), increasing and positive for i≥1, h(0)=0. Its Doob transform has transition rates b i^γ h(i+1)/h(i) and a i^γ h(i−1)/h(i), with no move from 1 down to 0; the total holding rate remains (a+b)i^γ by harmonicity. Up to level m it is exactly the walk conditioned on success T_m<T_0, since the success function is h(i)/h(m) below m. Under its minimal law, H_m is the first hitting time of m from 1, finite a.s. for every m by finite irreducibility below the absorbing target (explosion below m impossible), with independent nonnegative successive increments H_{i+1}−H_i by strong Markov. Therefore H_m increases to H_∞∈(0,∞], independent of choice of a finite truncation. An exact independent-level transform is
 E e^{−s(H_{i+1}−H_i)}=φ_{i+1}(0)φ_i(s)/[φ_i(0)φ_{i+1}(s)],  s≥0.          (5)
This is the ratio of (3) for consecutive m.

For later use, the spectral product gives exact cumulants
 κ_r(H_m)=(r−1)! tr(A_m^{−r}), r≥1.                                    (6)
Here r=1,2 are the mean and variance. Let K_m=A_m^{-1}. If sup_m||K_m||≤C and Var H_m=V_m, for any real or complex z with |z|≤1/(2C),
 log E exp[z(H_m−E H_m)] = Σ_{r≥2} z^r tr(K_m^r)/r,
 |Σ_{r≥3}…|≤C' |z|³ V_m.                                               (7)
This uniform cumulant bound follows from tr(K_m^r)≤||K_m||^{r−2} tr(K_m²). In particular if V_m→∞, (7) with z/√V_m proves a standard Gaussian limit with mgf convergence on any fixed compact set and convergence of all absolute/ordinary moments; if V_m bounded it proves a common neighborhood of zero of bounded exponential moments of the centered variables, yielding uniform integrability of every finite power. If max eigenmean is only bounded by a scale S_m, apply the same argument to K_m/S_m. No independence of the spectral variables for different m is asserted; (5) supplies actual cross-level independence in the h process.

## 3. Critical bias a=b: exact full γ-phase

Put c=a=b. The constant-rate Dirichlet inverse is
 (C_m^{-1})_{ij}=(1/c) min(i,j)(1−max(i,j)/m).
This elementary linear Green function has zero endpoint values and second-difference unit jump, verified separately at i=j. Therefore
 E H_m=(1/c) Σ_{j=1}^{m−1} j^{1−γ}(1−j/m).                              (8)
### (i) 0<γ<2: Bessel clock
Let ρ=2−γ>0 and B_ρ denote the positive random variable with Laplace transform
 E e^{−θ B_ρ} = [ {}_0F_1(;1+1/ρ;θ/ρ²) ]^{−1}, θ≥0.                    (9)
Here the function is the convergent series Σ_{k≥0} (θ/ρ²)^k/[k!(1+1/ρ)_k]. Equivalently B_ρ is the sum of independent exponential variables with respective rates ρ² j_{1/ρ,k}²/4, where j_{ν,k} are positive zeros of the ordinary Bessel J_ν; this is the classical Bessel product for I_ν and ∑j^{-2}<∞. One may omit this equivalent representation and define the law by the Laplace limit below. B_ρ has continuous CDF (one independent nondegenerate exponential term suffices), strictly between zero and one for every positive finite t. To see positivity, finitely many terms may all be small with positive probability, and the independent tail has arbitrarily small expected sum; for strict CDF<1 retain first exponential. Then
 c H_m/m^ρ ⇒ B_ρ,
 with convergence of all positive moments (including all absolute moments). In particular for any t_m ≥0 with c t_m/m^ρ→x∈[0,∞],
 m P(M_{t_m}≥m)→P(B_ρ≤x),                                           (10)
where limits at x=0,∞ are 0 and 1. This provides the critical maximum cutoff scaling for every 0<γ<2 (the γ=1 case is source prior). The mean is E B_ρ=1/[ρ(1+ρ)], also directly from (8).

Proof of the transform limit without requiring diffusion convergence. The unbiased version of (2) yields
 φ_i(s)=i+(s/c) Σ_{1≤j<i}(i−j)j^{-γ}φ_j(s).
Set s=c θ m^{-ρ}, u_i=φ_i(s)/i. Divide by i:
 u_i=1+θ Σ_{j<i} (1−j/i) m^{-1}(j/m)^{1−γ} u_j.                       (11)
The iterated Volterra series is finite for finite i; its k-th coefficient in θ is bounded by S_m^k/k!, where S_m=m^{-ρ}Σ_{j<m} j^{1−γ} is bounded, using ordered distinct j and dropping factors in [0,1]. It therefore has a locally uniform bound in complex θ. For each fixed k the iterated coefficient at i=m converges to the corresponding nested integral with measure y^{1−γ}dy and factors (1−y/x): away from y=0 it is a Riemann sum of bounded piecewise continuous functions; the total term from any y<δ is bounded by k times the small-mass sum, O(δ^ρ) uniformly as m→∞. This proves convergence on compact θ. Equivalently G(x)=x u(x) satisfies
 G(x)=x+θ∫_0^x (x−y)y^{−γ}G(y)dy, 0≤x≤1.
It has the convergent series
 G(x)=x Σ_{k≥0} θ^k x^{kρ}/∏_{l=1}^k (lρ)(lρ+1):
the integral of (x−y)y^{kρ+1−γ} is x^{1+(k+1)ρ}/[((k+1)ρ)((k+1)ρ+1)]. Thus G(1) equals the denominator in (9), and (3), φ_m(0)=m, gives the Laplace limit. It is continuous at θ=0 and hence identifies weak convergence. For all-moment convergence, trace bound (8) gives tr(K_m)≤C m^ρ/c uniformly; the nonnegative spectral mean parameters of c H_m/m^ρ have total≤C and each≤C. Hence their mgfs are uniformly bounded at a small positive argument by summing −log(1−s μ_j)≤2s μ_j. This gives uniform integrability of every power and proves the claim. In particular H_m→∞ a.s. in the canonical increasing coupling, because its probability of staying below any fixed constant tends to zero by (10) and absence of an atom of B_ρ at zero.

### (ii) γ=2: logarithmic Gaussian clock
The exact mean and variance satisfy
 E H_m=(1/c)[Harm_{m−1}−(m−1)/m]=(log m+γ_E−1+o(1))/c,
 Var H_m=(1/c²)[2 Σ_{j<m}(1−j/m)²/j−Σ_{j<m}(1−j/m)²/j²]
          ~ (2/c²)log m.                                               (12)
Here γ_E is Euler's constant, not the exponent. The trace-square formula follows because for i≤j the square of (C_m^{-1})_{ij} divided by i²j² is (1/c²)(1−j/m)²/j², with j possible i; double and subtract the diagonal. For bounded operator norm, write the quadratic form with f=D_m^{1/2}g. It is c Σ_{i=1}^{m}(f_i−f_{i−1})² with f_0=f_m=0, while ||g||²=Σ_{i<m} f_i²/i². The classical discrete Hardy inequality
 Σ_{i≥1}[(a_1+…+a_i)/i]²≤4 Σ_i a_i²
applied to the zero-extended increments of f shows λ_min(A_m)≥c/4. Therefore (7) proves
 (c H_m−log m)/sqrt(2 log m) ⇒ N(0,1)                                 (13)
with convergence of all finite absolute moments. In particular for any real z and t_m such that (c t_m−log m)/sqrt(2 log m)→z,
 m P(M_{t_m}≥m)→Φ(z),                                                 (14)
also at ±∞ by tightness. This is a genuine different cutoff scale from (10); H_∞=∞ a.s. by (13) and monotonicity.

### (iii) γ>2: finite conditioned explosion clock
Equation (8) and monotone convergence give
 E H_∞=ζ(γ−1)/c<∞,
 H_m↑H_∞ a.s. and in every finite L^p.                                (15)
The moment assertion follows from uniformly bounded trace and the uniform positive mgf bound as in (i). It has explicit Laplace transform
 E e^{−sH_∞} = [1+(s/c)Σ_{j≥1} j^{−γ}φ_j(s)]^{−1}.                    (16)
Indeed u_i=φ_i(s)/i in (11) without scaling now has majorant exp((|s|/c)Σ j^{1−γ}); all sums converge, giving φ_m(s)/m→the denominator in (16) by dominated convergence. The law has continuous CDF since its first level increment is Exp(2c) and is independent of the rest; for every t>0 its CDF is strictly between zero and one: H_∞−H_m has expectation tending to zero and is independent of H_m, so choose m with positive probability the residual fits in t/2, and H_m≤t/2 has positive probability by (4) or the finite all-up path. The first exponential gives the upper bound. Thus for every fixed t≥0,
 m P(M_t≥m)→P(H_∞≤t).                                                (17)
The same holds for moving t_m→t by continuity. In the original unbiased chain, however, the embedded simple symmetric walk from 1 hits 0 in finitely many jumps a.s. Hence it does NOT explode. The finite H_∞ is the conditioned-to-hit-arbitrarily-high-level clock and gives a genuinely heavy finite-time tail, not actual explosions. In particular for every t>0 the original maximum has infinite mean by (17), despite a.s. finiteness.

## 4. Noncritical bias a≠b: exact drift, fluctuations, and explosion threshold

Let d=|a−b|>0 and q=sqrt(min{a,b}/max{a,b})∈(0,1). Use a single symbol q only here, unrelated to the source maximum CDF notation. The infinite Toeplitz Green kernel on positive integers killed at zero is
 G(i,j)= [q^{|i−j|}−q^{i+j}]/d.                                      (18)
Verification: for i≠j the terms solve the two-sided recurrence with roots q,1/q; at i=j the first term gives unit defect since (a+b)−2 sqrt(ab) q = d; the reflected term is homogeneous on positive i and ensures value zero at i=0. The finite killed Green function is
 G_m(i,j)=G(i,j)−G(i,m)G(m,j)/G(m,m), 1≤i,j≤m−1.                     (19)
It vanishes at m and 0, preserves the same unit defect, and is the unique Dirichlet inverse. In particular 0≤G_m(i,j)≤q^{|i−j|}/d, its boundary error is bounded by C q^{2m−i−j}, and G_m(i,j)→G(i,j) as m→∞ fixed i,j. Equation (19) shows
 m_m:=E H_m
 = (1/d)[Σ_{i<m} i^{-γ}−Li_γ(q²)] + O(m^{-γ}),                      (20)
where Li_γ(q²)=Σ_{i≥1} q^{2i}/i^γ. The omitted geometric lower-boundary tail is exponentially small; the upper-boundary sum Σ_{i<m} i^{-γ}q^{2(m−i)} is O(m^{-γ}) by splitting i<m/2 versus i≥m/2. This is an exact deterministic centering to a vanishing error, with correct lower-boundary constant.

The variance is
 V_m=Σ_{i,j<m} i^{-γ}j^{-γ} G_m(i,j)^2.                               (21)
For 0<γ≤1/2,
 V_m ~ [(a+b)/d³] Σ_{i<m} i^{-2γ},
 i.e. (a+b)m^{1−2γ}/[d³(1−2γ)] for γ<1/2 and (a+b)log m/d³ for γ=1/2. (22)
To prove this, group pairs by h=j−i. For fixed h≥0, the sum of i^{-γ}(i+h)^{-γ} divided by Σ_{i<m} i^{-2γ} tends to 1 (large i ratio→1, last h terms negligible), and the bulk G_m(i,i+h) tends to q^h/d uniformly once i and m−i−h exceed any large fixed R by (18),(19). The excluded finite left and right boundary terms are negligible against the divergent denominator. Dominate the h-th normalized contribution by q^{2h}/d², using (19) and (i+h)^−γ≤i^−γ; sum all positive and negative h. The coefficient is d^-2(1+q²)/(1−q²)=(a+b)/d³. For γ>1/2 domination by the same geometrically summable shifts and the convergent i-sum instead gives
 V_m → V_∞=Σ_{i,j≥1} i^{-γ}j^{-γ}G(i,j)^2∈(0,∞).                     (23)
Positivity follows from G(1,1)>0.

Uniform spectral norm for K_m follows from C_m≥(sqrt a−sqrt b)² I and D_m≥I; thus K_m≤(sqrt a−sqrt b)^{-2}I. Equation (7) proves for 0<γ≤1/2
 (H_m−m_m)/sqrt(V_m) ⇒ N(0,1),                                      (24)
with all finite absolute moments. The center may equivalently be (20) or d^-1Σ_{i<m}i^-γ, since the difference is bounded; precise center (20) is especially useful in the next regime. The exact physical maximum cutoff is
 P(M_{t_m}≥m)/p_m → Φ(z) if (t_m−m_m)/sqrt(V_m)→z∈[-∞,∞].             (25)
In particular the logarithmic γ=1/2 fluctuation window is not the critical unbiased γ=2 window.

For γ>1/2, there is a nondegenerate centered finite random delay
 Z_γ=Σ_{i≥1}[(H_{i+1}−H_i)−E(H_{i+1}−H_i)],
 with H_m−m_m→Z_γ a.s., in L² and in every finite L^p.                 (26)
In the canonical h process the increments are independent, and their variances sum to V_∞ by (21),(23). Thus the centered partial sums converge by the elementary independent centered-series theorem or L² martingale convergence. Uniform exponential integrability in a neighborhood of zero follows from (7), bounded operator norm and V_m≤C, proving all positive moment convergence. Variance V_∞>0 and the limit is centered. The first level increment is the holding time at 1, Exp(a+b), independent of the rest even after centering. Consequently Z_γ has a continuous CDF; explicitly its Laplace transform near zero is the limit
 E e^{−s Z_γ} = lim_m e^{s m_m} φ_m(0)/φ_m(s),                       (27)
and equivalently a convergent product of the independent-increment factors (5) multiplied by e^{s E(H_{i+1}−H_i)}. Analytic convergence near zero also follows from uniform exponential integrability. Formula (26) is stronger than specifying a variance: it gives an actual common-clock centered limit, with exact computable product. No assertion it is universally Gaussian or one universal shifted Gumbel for varying γ. For every z∈R,
 P(M_{t_m}≥m)/p_m → P(Z_γ≤z) if t_m−m_m→z                           (28)
for nonnegative t_m (also at ±∞ by tightness). If 1/2<γ≤1 this is a genuine bounded-width time window about a divergent deterministic center. Specifically m_m~ m^{1−γ}/[(1−γ)d] for γ<1, and m_m=(log m+γ_E−Li_1(q²)+o(1))/d for γ=1. The original source γ=1 fixed-bias scaling remains prior.

If γ>1, (20) and monotonicity give a finite H_∞ with
 E H_∞=[ζ(γ)−Li_γ(q²)]/d,
 H_m↑H_∞ a.s. and in all finite L^p.                                  (29)
It equals Z_γ+E H_∞; its transform is given by the limit of (3) or the positive independent product (5). First holding time independence and residual mean convergence prove as in §3(iii) that this finite clock has continuous CDF strictly between zero and one at every finite t>0. Hence for fixed t≥0 or t_m→t,
 P(M_{t_m}≥m)/p_m → P(H_∞≤t).                                       (30)
If a>b then p_m decays geometrically, so this is an exact exponentially rare fixed-time tail prefactor. If b>a then p_m→1−a/b and the tail instead tends to the actual explosion mass below.

## 5. Actual versus conditioned explosion and maximum at infinity

For a≤b with a=b, or a>b, the original embedded walk hits 0 in finitely many jumps a.s.; in particular it is conservative for every γ, even when the conditioned-to-climb clock explodes. (Equivalently p_m→0.) For b>a, the probability of never reaching zero is 1−a/b. From nested events {M_t≥m}, using (1), its actual explosion probability by time t is
 P(M_t=∞) = (1−a/b) P(H_∞≤t)                                      (31)
with the convention H_∞=∞ when γ≤1. Indeed finite-level crossing times increasing to a finite time imply infinitely many jumps and unbounded positions before that time; conversely explosion cannot occur in a bounded state set of finite rates, and nearest-neighbor paths must cross every intermediate level. With the increasing coupling under h, events H_m≤t decrease to H_∞≤t; for physical paths no finite exact explosion ambiguity because τ_m<τ_∞. By (20),(24),(26), for γ≤1, E H_m diverges and H_m→∞ in probability (indeed the relative fluctuations vanish, or finite centered limit), hence H_∞=∞ a.s.; for γ>1 (29) gives H_∞ finite a.s. This proves the exact original conservativeness/explosion dichotomy: only positive bias b>a and γ>1 explodes with positive probability; on eventual nonabsorption it explodes a.s. in that regime. At every finite t>0 the explosion probability lies strictly between zero and 1−a/b. Equality (1) plus (31) describes the entire extended maximum distribution including the atom at ∞.

All degenerate one-direction laws can also be read directly: if b=0, no up step, M_t=1 identically; if a=0,b>0, p_m=1 for every m and H_m is exactly Σ_{i<m} Exp(b i^γ) independently. Equations (20)–(31) extend with q=0,d=b in pure birth, verified by the repeated-rate-free diagonal spectral representation (γ>0 gives distinct rates). The two-sided positive-bias formulas above did not require these endpoints. If a=b=0, maximum is also identically 1.

## 6. Scope and checks

This gives exact finite-state CDF and point mass (including all time and level sequences), and the stated large-level clock limits. The asymptotic equations (10),(14),(25),(28),(30) are about normalized TAILS, not local point-probability asymptotics obtained by differentiating a weak limit. In particular no unproved local scaling derivative of (10) is used. At γ=1 the critical Bessel constant and original source regimes are prior. At a=b, γ>2 the finite conditioned explosion and actual finite-time infinite mean coexist, while in the original positive-bias γ>1 regime the maximum has a genuine atom at infinity. Arbitrary state-dependent directional bias, generalized branching representation, resetting, and a spatial process limit are outside this statement. The classical spectral passage representation and Bessel transform are tools, not first claims. Cold audit particularly the positive boundary recurrence, spectral norm at γ=2, finite Toeplitz Green correction, centered random delay and true explosion interpretation.