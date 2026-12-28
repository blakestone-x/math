# Full almost-sure sharp Brownian torus transport concentration: all source exponents

Two independent mathematical audits passed; direct current literature/registry screening found no matching full high-dimensional almost-sure result. Historical priority remains provisional. Mauro Mariani and Dario Trevisan, *Wasserstein Asymptotics for Brownian Motion on the Flat Torus and Brownian Interlacements*, SPA 183 (2025) 104595, arXiv2307.10325v2 https://arxiv.org/html/2307.10325v2 §1.3(4), Eq1.11 and Prop6.1/Eq6.2 asks extension of concentration from printed restricted range to every p>0 if d≥5. The exact source Thm1.2 upper expectation, source thermodynamic interlacement constant, source existing a.s. range, and preceding Q1 sharp equality candidates are dependencies, not new first claims. This manuscript adds the missing almost-sure upper bound for d≥5,p≥1. Together with prior a.s. lower (all p), it fully establishes the source Q4 high-dimensional assertion, not merely L^r convergence. For low-dimensional concave source admissible powers outside Prop6.1, retain earlier a.s. liminf and convergence in probability, not full a.s. upper.

Antecedents:
- Q1 concave and convex/linear candidates establishing stationary infimum e_p=c(I,d,p); mandatory Goldman–Huesmann–Trevisan–Wachtel Hexagon2611.01214v1 Cor8.10 convex stationary-to-cube equality and HGT arXiv2409.08612v2 p=2 explicitly prior.
- Energy-lane Q4 a.s. sharp lower exact13343B Mariani-Trevisan-BrownianTorus-Question4-AllAdmissibleP-AlmostSure-SharpLower-Quantitative-Multiwell-Green-Capacity-SpatialLaplace-BorelCantelli-Companion-20261229.md. In particular its fixed-well Green resolvent and pathwise empirical local interlacement field law. I independently reconstructed weaker cutoff estimate and cold-audited exact stronger note, not author. Here extend its Green comparison to uniformly growing low-amplitude wells and derive new block density moment/covariance estimates and a.s. upper via explicit multiscale transport. Prior Q4 L^r candidate exact13326B separately cold passed.

## 1. Statement

On unit torus let B stationary Brownian generator Δ/2, μ_T=∫_0^Tδ_{B_t}dt, C_p(T)=inf transport ∫dist^p between μ_T and T dx, no pth root. Let
 X_p(T)= T^{p/(d−2)−1} C_p(T).
For each fixed dimension d≥5, on one common probability-one event,
 lim_{T→∞} X_p(T)=c(I,d,p)    simultaneously for every p>0.        (1)
Consequently normalized centered cost converges to zero almost surely, answering literal Q4, as expectation converges by Q1. Source p<1 already lies in Prop6.1's a.s. range when d≥5, so only p≥1 newly treated here. The all finite L^r convergence already proven in preceding Q4 probability companion. No quantitative transport convergence rate, manifold extension or low-dimensional a.s. upper outside source range.

Write L=T^{1/(d−2)}, side-L torus, B^L_t=L B_{t/L²}, time horizon L^d. Occupation ν_L=∫_0^{L^d}δ_{B^L_t}dt, mass L^d. Then X_p(T)=L^-d W^p_{T_L}(ν_L,dx), where W^p denotes cost, W_p its pth root (only p≥1 used in upper). Periodic lift. Antecedent a.s. lower establishes on one event that the probability law of uniformly spatially shifted ν_L converges vaguely to intensity-one Brownian interlacement occupation ν_I as T→∞ through all reals. For each realized path any shifted law has exact mean dx. This pathwise statement is the fine-scale input below.

## 2. Uniform block mass moments including maximal time

Fix side-L torus with L≥2, stationary Brownian B^L and torus cube Q_s side 1≤s≤L. Let g_s=s^-d 1_{Q_s}−L^-d, so ∫g_s=0. For any fixed real Q≥2 and all L,s as above, uniformly in the block location and initial point,
 E_x sup_{t≤2L^d}|∫_0^t g_s(B_u^L)du|^Q ≤ C_Q s^{-Qγ},  γ=(d−2)/2.     (2)
This improves the crude small-volume Sobolev bound if needed; prove directly.

Let G_L be mean-zero Green inverse of −Δ/2. As in preceding a.s. lower, |G_L(z)|≤C(dist_T(z,0)^{2−d}+L^{2−d}); also
 |∇G_L(z)|≤C(dist_T(z,0)^{1−d}+L^{1−d}).                   (3)
Derivative bound follows by the same heat kernel split used for G: on unit torus |z|≤1/4 integrate derivative of k=0 Gaussian (bounded by derivative absolute t^-d/2−1 |z| e^{−|z|²/(2t)}), nonzero periods bounded on t≤1 by Gaussian derivative summability, t≥1 torus nonconstant derivative exp decays by Fourier and Euclidean derivative tail integrable. Away from 0 smooth bounded. Rescale L. Local singularities integrable.

Set u=G_L g_s=G_L(s^-d1_Q), mean-zero. Integrating kernels over any cube of volume s^d yields
 ||u||∞≤Cs^{2−d}, ||∇u||∞≤Cs^{1−d},
 ∫_{T_L}|∇u|²=2∫u g_s≤C s^{2−d}.                        (4)
For the sup bounds integrate dist powers by radial layer cake: volume of ball∩Q≤min(Cr^d,s^d), integral singular factor ≤Cs² or Cs respectively; divide by s^d, add harmless L powers since s≤L. Energy identity weak Poisson equation and ||g_s||1≤2. If s=L, g=0.

Let w=|∇u|². For any x, heat kernel bound p_t^L(x,y)≤C(t^-d/2+L^-d), by periodized Gaussian and scaling/Fourier. Thus
 sup_x E_x∫_0^{2L^d} w(B_t)dt≤ C s^{2−d}.                (5)
Indeed on t≤s² use sup w≤Cs^{2−2d}, giving Cs^{4−2d}; on s²<t≤L² use C t^-d/2 ||w||1 and integrate, giving Cs^{2−d}||w||1≤Cs^{4−2d}; on L²<t≤2L^d use CL^-d ||w||1, giving C||w||1≤Cs^{2−d}. Since s≥1,d>2, first two are smaller. For s=L or t cuts touching, omit empty pieces. By iterated Markov/Kac moment formula over ordered time simplices of horizon 2L^d, E_x(∫w)^k ≤k! (sup_x E_x∫w)^k for integers k≥1, hence bound C_q s^{-q(d−2)/2} for bracket power q/2 by Lyapunov if fractional.

Itô for u gives ∫_0^t g_s(B_v)dv=u(B_0)−u(B_t)+∫_0^t∇u(B_v)dB_v. For nonsmooth indicator, mollify on torus; convolution preserves sup u, sup gradient, energy upper, and (5) uniformly. Under stationary start, additive functions converge uniformly in t in L¹ via ∫|g_s^ε−g_s| times horizon; for arbitrary start, use heat bound for t≥δ and sup g finite on t≤δ to get same convergence, then δ↓0. Thus apply bound for mollified processes and Fatou along subsequence. BDG maximal plus (4),(5), with bounded deterministic endpoint less than scale s^-γ, yields (2). No assumption independent visits. In particular for stationary start at t=L^d,
 ρ_s(a)=ν_L(Q_s+a)/s^d,   E |ρ_s(a)−1|^Q ≤ C_Q s^{-Qγ}.      (6)
Uniform moments E ρ_s^Q≤C_Q for all Q≥1. These inequalities also apply on fixed torus L to all observation horizons t∈[L^d,2L^d], with density relative to t/L^d: ρ_{s,t}=(L^d/t) μ_t(Q_s)/s^d, so ρ_{s,t}−1=(L^d/t)∫g_s and maximal bound (2).

## 3. Uniform spatial covariance of block moments at smaller scales

For any even integer q≥2 define
 Z_{L,s}=L^-d∫_{T_L} (ρ_s(a)−1)^q da.
Then for every fixed such q, there is κ>0 and C_q finite so that
 Var Z_{L,s}≤C_q L^-κ uniformly 1≤s≤2 L^η, for any fixed 0<η<1/2 and large enough L,                       (7)
with constant independent of s (η-dependent start). This is not direct mixing of independent Brownian paths; same path and deterministic spatial averaging.

First prove uniform two-well Laplace estimate for f_{s,t}=t s^-d 1_{Q_s} with 0≤t≤2q. Although supports grow, ∫f=t bounded uniformly, sup f≤2q as s≥1; supports diameter ≤C_d s. Let two centers separated by R_sep=√L with support-to-support distance≥R_sep/2 (valid uniformly s≤2L^η once L large). For one or two such wells, preceding exact Green comparison applies with uniform constants:
 λ≤2(2q)/L^d, mean-one ground φ sup≤C_q by FK, projection deficit ≤CL^{2−d}. Self support diameter≤L/4, so torus-vs-Euclid Green kernel difference ≤CL^{2−d}, multiplied ∫ f_i φ≤C; cross well contributes CL^{2−d}+C R_sep^{2−d}. λ G_L φ≤C L^{2−d}. Local equation on support
 φ_i+G_E(f_i φ_i)=1+e_i, sup|e_i|≤C_q(L^{2−d}+R_sep^{2−d}).
For Euclidean u_i+G_E(f_i u_i)=1 (soft-capacity gauge identity valid bounded Borel compact by FK and Green, identical variational proof; zero well omit), multiply difference by √f_i. K_i=√f_i G_E √f_i nonnegative self-adjoint bounded, inverse I+K_i norm≤1, no need uniform K norm. For each support finite, boundedness by Schur, PSD by Green energy. Thus |∫f_i(φ_i−u_i)|≤∫f_i sup|e_i|, uniform even growing support. Sum λL^d=∑∫ f_iφ_i, spectral projection then gives uniform error in LT versus product Euclidean interlacement LT, O_q(L^{2−d}+R_sep^{2−d}). In particular subtracting the product of the two *actual single-well torus* LT (each with O(L^{2−d}) error) yields
 |Cov(e^{-tρ_s(a)},e^{-t'ρ_s(b)})|≤C_q L^{-(d−2)/2}
for 0≤t,t'≤2q and separated centers. No smooth support boundary needed, bounded multiplication gives usual Feynman–Kac and ground regularity; all identities a.e. sufficient.

To pass from exponentials to polynomial moments quantitatively, for h∈(0,1], A_h(x)=(1−e^{-hx})/h, x≥0. Then 0≤A_h≤x, |A_h−x|≤h x²/2. Let P(x)=(x−1)^q, P_h(x)=(A_h(x)−1)^q. By polynomial differentiation,
 |P_h−P|≤C_q h(1+x)^{q+1}, |P_h|+|P|≤C_q(1+x)^q.
Hence under (6) all required L² bounds uniform, and difference in covariance of P(ρ_s) and P_h(ρ_s) ≤C_q h via Cauchy–Schwarz. P_h is degree≤q polynomial in e^{-h x} whose coefficient ℓ¹ norm ≤C_q h^{-q}. Thus separated center covariance of P_h bounded C_q h^{-2q}L^{-(d−2)/2} by two-well estimate (exponents ≤qh≤q). Nonseparated center covariance of P bounded C_q by uniform moments, and their proportion ≤C L^{-d/2}. Therefore (7) holds with for example κ=(d−2)/(4(2q+1)): choose h=L^-κ, then exponent in h^{-2q} L^{-(d−2)/2} ≤−κ. This handles all smaller scalar density moments without asserting entire growing-neighborhood field convergence.

## 4. Almost-sure scale-uniform spatial mass control, all real times

Fix any even q≥2, and choose η_0 (denoted η below) and A as specified. Let γ' strictly between1 and γ, possible d≥5. Fix A>0 such that A κ/[2(d−2)]>3. Polynomial times T_n=n^A, L_n=T_n^{1/(d−2)}, δ_n=T_{n+1}/T_n−1=O(1/n). Choose η>0 sufficiently small:
 η<1/2, 2η qγ'<κ/2, and η A γ'/(d−2)<1/2.                 (8)
Consider on side-L_n torus every dyadic scale s=L_n/2^j≥1, j=0,…,floor(log₂L_n). For T in [T_n,T_{n+1}], use the *fixed side L_n* scaled Brownian and actual duration t=L_n² T. Define normalized-to-unit-intensity occupation
 ν_{n,T}=(L_n^d/t) ∫_0^t δ_{B_u^{L_n}}du.
Total L_n^d at every time. Define Z_{n,s}(T)=L_n^-d∫ |ν_{n,T}(Q_s+a)/s^d−1|^q da. We prove, on probability-one event, eventually for all n, all listed s, and all T throughout their intervals,
 Z_{n,s}(T)^{1/q}≤C_q s^-γ'.                               (9)
The deterministic constants may depend on d,q,γ', and event-dependent finite starting n. No temporal independence used.

Small scales s≤L_n^η: at T=T_n, E Z≤C_q s^{-qγ} by (6), Var ≤C L_n^-κ by (7). By Chebyshev P(Z> C s^{-qγ}+s^{-qγ'}) ≤ C L_n^-κ s^{2qγ'}≤CL_n^-κ/2. At right endpoint T_{n+1}, same physical cubes on unit torus correspond in naturally rescaled side-L_{n+1} torus to s'=s L_{n+1}/L_n. Density normalized to unit intensity and spatial average exactly coincide (mass normalized by factor (L_n/L_{n+1})^d). s'≤2L_{n+1}^η, so same estimate by (7). Summing O(log L_n) scales and n, probabilities summable by A choice. Thus eventually (9) at both endpoints for small scales. For T inside interval, cell mass before normalization is monotone in T, while normalization relative denominator T varies by ≤1+δ_n. Pointwise
 |ρ_{n,s,T}(a)−1|≤(1+δ_n)(|ρ_{n,s,T_n}(a)−1|+|ρ_{n,s,T_{n+1}}(a)−1|)+δ_n.
Take spatial L^q norm and triangle. By (8), δ_n=o(L_n^{-ηγ'})≤o(s^-γ'), so (9) for all intermediate times at small scales. No interpolation of large s via deterministic mass variation (which would be too costly).

Large scales s>L_n^η: use maximal (2) on fixed L_n horizon 2L_n^d. For Q≥q, Jensen over uniform translations gives
 E [L_n^-d∫ sup_{T_n≤T≤T_{n+1}} |ρ_{n,s,T}(a)−1|^q da]^{Q/q} ≤ C_Q s^{-Qγ}.
Each ρ−1=(L_n^d/t)∫_0^t g_s, factor≤1. The supremum is measurable via continuity of additive occupation integrals at time t. Markov probability that spatial norm sup exceeds s^-γ' is ≤C_Q s^{-Q(γ−γ')}≤C_Q L_n^{-η Q(γ−γ')}. Choose Q large such that A η Q(γ−γ')/(d−2)>3. Then summing n and O(logL_n) scales is finite. This proves (9) on large scales as well, uniformly across the actual time intervals. All real times T covered. Choose q over countable even integers and intersect events; p≥1 below can use any q≥p, and γ' fixed independent of p. 

## 5. Deterministic dyadic repair for arbitrary p≥1

On torus side L with deterministic finite occupation ν of mass L^d, choose a randomly uniformly translated nested dyadic cube grid (all levels same origin), base side s_0=L/2^m≥1. For each shift b let ν_j^b be measure whose density is constant per level-j cube, with mass equal ν on that cube, side s_j=2^j s_0, j=0,…,m. Use half-open cubes for partition; endpoints modulo torus; Euclidean lifts within each cube; torus distance≤within-cube Euclidean. ν_m^b=dx. At finest scale, couple ν to ν_0^b independently on each cube with ordinary Euclidean local transport cost U^{(p)}_{Q_{s_0}}(ν) (balanced Lebesgue mass). Averaging over shift b gives
 L^-d avg_b W_p(ν,ν_0^b)^p ≤ s_0^-d avg_a U_{Q_{s_0}+a}^{(p)}(ν).            (10)
Indeed each local box center uniform under b and #boxes times s_0^d=L^d. No actual randomized optimal choice needed for deterministic cost inequality.

For a parent cube Q of side 2s with child densities a_i≥0, i=1,…,2^d, parent density their average a_bar, there is local transport of piecewise densities to uniform a_bar with cost
 ≤C_{d,p} s^p |Q| (2^-d Σ_i |a_i−1|^p).                  (11)
Proof: if max_i |a_i−1|≥1/2, trivial coupling cost ≤(2√d s)^p |Q| a_bar ≤C s^p|Q|(1+maxdev)≤C s^p|Q| maxdev^p (p≥1), then maxdev^p≤2^d child average. If all a_i∈[1/2,3/2], construct uniform-to-piecewise plan by successive coordinate halves. On each current rectangular region, constant density is average of descendant target cells, bisect along next coordinate and adjust to averages b_-,b_+ of the two halves. Both in [1/2,3/2]. One-dimensional increasing rearrangement in coordinate preserves transverse variables, moving splitting point of source from length ℓ b_-/(2b) to ℓ/2 with b=(b_-+b_+)/2. Map is affine on each source subinterval with maximal displacement ℓ|b_−b_-|/(2b)≤C s maxdev. Each step moves every mass particle at most that, composed d times displacement ≤C_d s maxdev, source mass a_bar |Q|≤1.5|Q|. This proves (11), reversing plan if needed. Cases with zero density included by trivial branch; no division by zero. 

Aggregate (11) over parents and average translated origin to obtain
 L^-d avg_b W_p(ν_j^b,ν_{j+1}^b)^p ≤C s_j^p avg_a |ν(Q_{s_j}+a)/s_j^d−1|^p.         (12)
Each child center uniform and weighting child volume yields average. By W_p triangle (equal finite mass) for each shift, then L^p Minkowski over uniform b,
 [L^-d W_p(ν,dx)^p]^{1/p}
 ≤[s_0^-d avg_a U_{Q_{s_0}+a}^{(p)}(ν)]^{1/p}
 + C Σ_{j=0}^{m−1} s_j [avg_a |ρ_{s_j}(a)−1|^p]^{1/p}.                 (13)
Here avg_a=L^-d∫; first L^-d outside W_p^p under mass convention exact. Let even q≥p and use spatial Lyapunov to replace p-norm by q. With ν=ν_{n,T} and any base scale s_0 in the dyadic set, (9) bounds repair sum by C_q Σ s_j^{1−γ'}≤C_{d,p,q} s_0^{1−γ'}/(1−2^{1−γ'}), uniform all n large,T in interval. This decay is why d≥5. There is no concavity triangle claim for p<1.

## 6. Fine local cost limit pathwise, completion

Fix any R≥1 (large deterministic); for large n choose dyadic s_0(n)∈[R,2R) on side L_n. On a common event from preceding Q4 a.s. lower, empirical shifted laws of naturally rescaled occupation ν_{L(T)} converge to law ν_I all real T→∞. The alternative scaling ν_{n,T} is obtained from that measure by dilation x→r_n(T)x and mass multiplication r_n(T)^d, r_n(T)=L_n/L(T)→1 uniformly T∈[T_n,T_{n+1}], since δ_n→0. Under uniform spatial shift, law is exactly pushforward by this transformation of previous shifted law. Vague weak convergence preserved under maps tending to identity on fixed compact tests, because local measure masses tight (indeed exact mean dx). Thus along every sequence n→∞ and times in interval, empirical shifted law of ν_{n,T} converges to ν_I. The exact mean of each empirical law remains dx.

For any such sequence extract subsequence s_0(n)→s_*∈[R,2R]. Local functional U_{Q_s}^{(p)}(ν) uses ν restricted to cube, equal target ν(Q_s)/s^d Lebesgue and Euclidean p-cost. For vague ν_k→ν and s_k→s_* with ν(∂Q_{s_*})=0, restricted measures converge weakly as finite measures on a fixed compact containing all cubes; their masses converge. This follows by bracketing symmetric differences between slightly smaller/larger fixed cubes and Portmanteau. Uniform balanced Lebesgue target measures likewise converge; optimal finite-measure transport cost with bounded continuous cost on common compact is continuous (normalize by mass if positive, if mass→0 cost bounded by mass times diameter). For ν_I, boundary null a.s. because Eν_I=dx. Therefore under empirical shifted laws, local cost/s_0^d converges in distribution to U_{Q_{s_*}}^{(p)}(ν_I)/s_*^d by extended continuous mapping (or Skorokhod on Polish measure space along subsequence).

Uniform integrability is essential and available *pathwise*: choose fixed compact larger cube Q_{4R}; ν_I(∂Q_{4R})=0 a.s. The variable shifted local mass ν_{n,T}(Q_{4R}) converges in law to ν_I(Q_{4R}), and both empirical and limiting expectations exactly |Q_{4R}|. Nonnegative convergence in law plus equality of first expectation limit implies UI (use min(M,x) bounded continuous then tails). Since fine cost ≤C_{R,p} ν_{n,T}(Q_{4R}), such costs UI along every considered sequence. Thus averaged fine cost/s_0^d converges along subsequence to interlacement expected balanced cube cost/s_*^d. Equivalently
 limsup_{n→∞} sup_{T∈[T_n,T_{n+1}]}
 s_0(n)^-d avg_a U_{Q_{s_0(n)}+a}^{(p)}(ν_{n,T})
 ≤ sup_{s∈[R,2R]} s^-d E U_{Q_s}^{(p)}(ν_I).                   (14)
If false choose violating deterministic-on-path sequence and extract s_* contradiction. No stochastic uniformity or moment of full transport needed.

The source thermodynamic constant identity (Thm4.4 and scaling Eq4.8/Eq4.15, Q1 antecedents exact) gives lim_{s→∞} s^-d E U_{Q_s}^{(p)}(ν_I)=c(I,d,p) (all high-d p; ordinary balanced Euclidean cube, not boundary transport). Hence right side of (14) tends c as R→∞. Cost of ν_{n,T} relative to uniform side-L_n equals L_n^p W_p^p(μ_T/T,dx), density normalized L_n^-d transport before root, whereas X_p(T)=L(T)^p W_p^p(μ_T/T,dx). Their ratio (L(T)/L_n)^p→1 uniformly in interval. Combine (13),(14),(9):
 limsup_{T→∞} X_p(T)^{1/p}
 ≤[sup_{s∈[R,2R]} s^-d E U^{(p)}_{Q_s}(ν_I)]^{1/p}
   + C_{d,p,q} R^{1−γ'}.
Let integer R→∞. This yields sharp a.s. limsup≤c, for every p≥1 on common path event (proof deterministic for each p, choose even q≥p). Pair with previous sharp a.s. liminf to establish (1) for all p≥1. For p<1, source Prop6.1 gives a.s. for each p (since d≥5, p<1≤(d−2)/3); to ensure common event uncountably, use rational p'>p arbitrarily near p and couple by Jensen X_p≤ X_{p'}^{p/p'} at each scale. Need continuity of c(I,d,p) as p'↓p: stationary infimum e_p=c, for any stationary finite q-cost plan with q>p, continuity under dominated convergence, but to approximate e_p by such plans may require repair. Simpler avoid unproved continuity by using *same* deterministic repair/fine limit method for p<1: cost |x−y|^p is metric, total-mass W^p triangle (no pth root); explicit (11) can be modified to exponent p<1 because a_bar≤1+maxdev and if maxdev≥1/2 and unbounded, 1+maxdev not ≤C maxdev^p. Use maxdev^q with q≥1 for large dev and maxdev^p small; integrated bounds ≤C[(avg |dev|^q)^{p/q}+avg |dev|^q]. Then dyadic sum of cost per unit ≤CΣ s_j^p(s_j^{-γ'p}+s_j^{-γ'q})≤C R^{p(1−γ')}; patching metric |x−y|^p gives no root. Good small-density transport same displacement bound. Fine cost convergence as before. Thus upper also p<1 on common event by direct argument, though individual a.s. was already source prior. This avoids unproved constant continuity, and yields simultaneously all p>0. 

## 7. Scope and priority

Original Question4 exactly concentration a.s. extension d≥5 all p, not different generator or target. Prop6.1 printed range prior. Q1 e_p=c and previous a.s. lower used only for lower; upper independent of stationary identity except source interlacement thermodynamic limit. Standard Green heat estimates, Kac moments, BDG, dyadic transport and shift averaging are classical ingredients. New candidate: scale-uniform quantitative same-path mass covariance via low-amplitude growing wells, maximal moments plus split scales and a.s. all-real-time construction, complete upper. Earlier Q4 in-probability and a.s. lower antecedents explicitly credited. Source-family and external threshold priority screening to be completed for exact all-p a.s. claim; no external acceptance. No public edits.