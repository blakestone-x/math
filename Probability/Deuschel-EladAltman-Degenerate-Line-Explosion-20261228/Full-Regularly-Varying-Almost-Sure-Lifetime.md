# Full almost-sure lifetime classification for arbitrary regularly varying line conductances

Mathematical candidate 2026-12-28. No public edits. Same source program, not another named conjecture count. This upgrades the pure-power critical conservativeness proof and probability-lane finite-mean criterion to a **necessary and sufficient almost-sure explosion criterion** for every regularly varying tail allowed by the stated model. Divergent mean alone is not the argument; a heat-kernel correlation estimate, second moment and quenched coupling zero-one theorem are essential. Independent cold audits requested.

## 1. Source, precise statement, prior and dependencies

Deuschel–Elad Altman, *Scaling Limits of Line Models in Degenerate Environment*, arXiv:2512.01483v2 (24 Dec 2025) https://arxiv.org/abs/2512.01483; https://arxiv.org/html/2512.01483v2 §1.1 explicitly expects strict explosion ε_1 ε_2>1 and establishes strict subcritical conservativeness in Proposition3.1. Assumption2.1 H1 line conductances bounded below by common c>0. Their introductory ε_i=((1/α_i−1)/2)_+ (printed Eq3.1/3.3 min-sign typo as earlier note). Their introductory displayed tails c L^{−α(1+o(1))} and H2 specify logarithmic tail exponents, a broader class than genuine regular variation. Our theorem covers the full RV subclass and the separate strict proof covers the source’s entire strict log-exponent supercritical regime. We distinguish pure-power critical answer from log-enhanced examples. Their fully degenerate functional limit question Eq1.4–1.5 is separate and not resolved here.

Consider two independent iid line families H(y),V(x), each finite positive with common lower bound c>0. Suppose marginal tails ̅F_i(u)=u^{-α_i}ℓ_i(u), α_i>0 and slowly varying ℓ_i positive eventually, with no other restrictions. Original chain has per-neighbor rates H(y) horizontal and V(x) vertical. Minimal lifetime ζ. For generic marginal τ define φ(s)=−log E exp(−sτ), and unique A(t)>0 by
        √A(t) φ(√A(t)/t)=1.
Define (Q(t)=A_H(t)A_V(t)/t²) for t≥1. Then

**Theorem.** 
- If (int_1^infty Q(t)dt<∞), original line process explodes in finite time almost surely for almost every environment from every lattice start, with finite annealed lifetime mean.
- If (int_1^infty Q(t)dt=∞), process is conservative (ζ=∞) almost surely for almost every environment from every lattice start.
Thus finite annealed mean and quenched-a.s. finite lifetime are exactly equivalent within this class. No intermediate survival probability or a.s.-finite infinite-mean lifetime in this class. The quenched statement is on one common full-measure set of environments for all countably many starts.

In terms of tail exponents: if ε_1 ε_2>1, explosion; if <1, conservative. The strict subcritical direction is source Proposition 3.1; strict supercritical is the companion theorem. At critical ε_1 ε_2=1, exact integrability criterion above resolves arbitrary slowly varying corrections. In particular pure power comparable tails give conservation. If both α_i∈(0,1) and ℓ_i(u)∼c_i(log u)^{b_i}, then at ε_1 ε_2=1 explosion iff
       2b_1/(1+α_1)+2b_2/(1+α_2)>1,
conservative when ≤1 (equality also, given stated asymptotic log powers). Thus loose log-tail-exponent assumption alone cannot determine boundary; log-enhanced critical examples explode. They are not counterexamples to strict source prediction or pure-power subclass.

Dependencies and credit:
- Deuschel-EladAltman-Degenerate-Line-Model-Full-Strict-Explosion-Threshold-Conjecture-Independent-Product-Trap-TimeChange-Reversible-Rate-Estimate-Review-20261228.md exact13250B: independent slow-trap time-change identity original lifetime ζ=∫_0∞ [V(U_s)H(W_s)]^{-1}ds, and reciprocal rate q(t) monotonicity.
- Probability-lane Deuschel-EladAltman-LineModel-AllRegularlyVarying-Tails-Exact-MeanLifetime-CriticalLog-Explosion-TrapClockSelfIntersection-AllMoment-Editorial-20261228.md exact14129B SHA38f98fcbb8865bc2aa465a2a717b23b951ac8094f7f17620ad366d1a54f43ef8, parent independently audited including narrow α=1 log coefficient editorial (not used in present proof): A(t) above regularly varying with exponent 2a/(1+a), a=min(α,1); for 1D slow trap with per-neighbor rates1/τ_x, every p>0 EN(t)^p≍A(t)^p and q(t)=E τ_{U_t}^{−1}≍A(t)/t as t→∞. It already proves exact finite-mean criterion and log-power formula, not a.s. converse. Here those estimates are used rather than rederived; see their rigorous proof and author/editorial corrections. Classical one-dimensional FIN trap scaling (Fontes–Isopi–Newman 2002; Ben Arous–Černý 2005), Karamata/Potter, jump return clocks prior credited.
- Deuschel-EladAltman-Degenerate-Line-Model-Critical-PurePower-AlmostSure-Conservativeness-Full-Phase-HeatKernel-PaleyZygmund-Coupling-Review-20261228.md exact13775B: diagonal resistance bound, midpoint hit/bridge reversal, two-time correlation, PZ and coalescent-ergodic 0–1. Present proof generalizes all these with A(t) norm, especially inverse-volume moments. Probability lane independently suggested meeting coupling credited. Andres–Croydon–Kumagai arXiv2310.11115 and Croydon–Hambly–Kumagai arXiv1711.09506 prior trap/FIN heat kernel scales and resistance methods, not new general mechanism. No prior matching full a.s. line lifetime criterion surfaced in source/title/ID, latest current author and indexed specialty checks; parent exact live repository gates. No first-priority or external acceptance claim.

## 2. General RV one-dimensional inverse-volume moments

Let τ be one marginal, with φ(s) above RV index a∈(0,1] at 0, as proved in probability-lane clock companion (all α including infinite-mean α=1 via truncated mean slowly varying). For t large write r(t)=√A(t), b(t)=t/r(t). Then r φ(1/b)=1, both r,b→∞ (A RV exponent2a/(1+a)>0 and A≤t/c), r~RV exponent a/(1+a). For integer R=max(1,floor r) set V_τ(x,R)=Σ_{|y−x|≤R} τ_y. Claim for every p>0,
       E[(b(t)/V_τ(x,R))^p] ≤ C_p,                             (10)
uniform x and t large. This is valid for α=1 and α>1 as well, with no lower-tail assumption except τ≥c.

Use deterministic gamma-integral formula for z>0,
 z^{-p}=Γ(p)^{-1}∫_0∞ u^{p−1}e^{-uz}du.
Tonelli and iid give
 E[(b/V)^p]= Γ(p)^{-1}∫_0∞ u^{p−1} exp[−(2R+1)φ(u/b)]du.
The u≤1 contribution bounded. For 1≤u≤s_0 b with s_0 small fixed, Potter at zero (both 1/b, u/b≤s_0) gives r φ(u/b)=φ(u/b)/φ(1/b)≥c_1 u^{a/2}. Here choose slack a/2>0. Since 2R+1≥r, same exponent lower bound. Beyond u>s_0 b use τ≥c ⇒ φ(u/b)≥c u/b. Also r=1/φ(1/b)≥c_2 b^{a/2} by regular variation (Potter comparing with fixed s_0). Hence
 r φ(u/b)≥c_3 b^{a/2} u/b
          =c_3 u^{a/2}(u/b)^{1−a/2} ≥c_4 u^{a/2}.
Thus whole u≥1 integrand bounded by u^{p−1} exp−c′u^{a/2}, yielding uniform all moments. No assumed pure power constants in this proof.

## 3. Diagonal and off-diagonal heat kernel in scale r/t

For slow trap U (rates1/τ_x per neighbor), define symmetric heat kernel k_t^τ(x,y)=P_x^τ(U_t=y)/τ_y relative to reversible speed τ_x. Its unit-edge Dirichlet form E(g,g)=Σ(g(j+1)−g(j))². Bounded rates by common c keep process conservative; diagonal monotonic via spectral calculus, and E(k_t(x,·),k_t(x,·))≤Ck_t(x,x)/t (λ exp−2tλ≤(C/t)exp−tλ). Resistance inequality along path |x−y|≤R gives |k_t(x,x)−k_t(x,y)|²≤C R k_t(x,x)/t. Hence either diagonal≤CR/t or entire ball k_t(x,y)≥k_t(x,x)/2 so mass1 yields k_t(x,x)≤2/V(x,R). Thus
 k_t(x,x)≤C R/t+2/V(x,R).
Using R~r and (10), for every p≥1 and large t,
 ||k_t(x,x)||_p≤C_p r(t)/t.                                     (11)
Uniform x. For t/2, this scale comparable by regular variation of r. For bounded times t≤t0, k≤1/c deterministic.

Use probability-lane all moment bound E N(t)^p≤C_p A(t)^p=C_p r(t)^{2p} from dependency. Embedded simple walk displacement: for D≥1, split N(t)≤ceil(D r²); complement Markov ≤C_p D^-p. On N≤bound large displacement≥D r implies ordinary SSRW max across deterministic n steps exceeds D r, probability ≤C_p n^p/(D r)^{2p}≤C_p D^-p by Doob. No independence between clock and skeleton. This gives annealed hitting probability at distance D r before t at most C_K D^-K for arbitrary K. All x by shift invariance.

For d=|x−y|≥2 take integer z midpoint; all paths x→y pass z, hence hit z by t/2 forward or reversed. Reversible bridge path reversal after division by speed at ending point, then strong Markov at T_z and semigroup Cauchy–Schwarz give
 k_t(x,y)≤P_x(T_z≤t/2)√(k_{t/2}(z,z) k_{t/2}(y,y))
          +P_y(T_z≤t/2)√(k_{t/2}(z,z) k_{t/2}(x,x)).
Proof fully expanded in pure-power parent; only diagonal scale and hitting tail change. For d≤1 use ordinary Cauchy–Schwarz. Hölder L^p (hit factor L^{2p} ≤annealed probability^{1/(2p)}, square-root diag L^{4p}) and choose arbitrary large hitting exponent, gives for all large t
 ||k_t(x,y)||_p ≤ C_{p,K} [r(t)/t] [1+d/r(t)]^{-K}.
Sum y with p=2,K>1:
             Σ_y ||k_t(x,y)||₂ ≤ C A(t)/t.                     (12)
For t in bounded interval including0, deterministic bounded rate Poisson domination gives uniform summable kernel as in pure-power parent. Let W_i(t)=1 for 0≤t<t0 (large fixed t0) and W_i(t)=A_i(t)/t for t≥t0. Define with same t0 both marginal laws; bounded interval reciprocal q_i≥some positive lower bound if needed, e.g. since q_i(t)>0 monotone and q_i(t0)>0. Thus q_i(t)≍W_i(t) for all t≥0 with constants.

Let q_τ^x(t)=Σ_y k_t(x,y). Minkowski (12) gives ||q_τ^x(t)||₂≤C W(t). Two-time annealed rate correlation by Markov and τ cancellation:
 E E_0^τ[τ_{U_s}^{−1} τ_{U_{s+r}}^{−1}]
 = E Σ_x k_s(0,x) q_τ^x(r)
 ≤ Σ_x ||k_s(0,x)||₂ ||q_τ^x(r)||₂
 ≤ C W(s) W(r).                                               (13)
This is the needed correlation estimate in arbitrary RV, no independence over time or stationary annealed probability at nonintegrable speed measure assumed.

## 4. Product second moment and full lifetime alternative

Original physical clock F(T)=∫_0^T V(U_s)^{-1}H(W_s)^{-1} ds, exact independent-coordinate representation from strict parent. Original ζ=F(∞). Define D(T)=∫_0^T W_H(s) W_V(s)ds, comparable to 1+∫_1^T Q(s)ds for large T (bounded origin). Since annealed coordinate paths independent, mean E F(T)≍D(T) uniformly for t large by q comparability. Correlation (13) in both coordinates gives
 E F(T)^2
 =2∫_{s+r≤T,s,r≥0} C_H(s,r) C_V(s,r) dsdr
 ≤C∫_{s+r≤T} W_H(s)W_V(s) W_H(r)W_V(r) dsdr
 ≤C D(T)^2.
If ∫Q infinite, D(T)→∞, Paley–Zygmund gives a uniform positive probability of F(T)≥(1/2) E F(T); for any threshold M choose T with E F(T)≥2M, so P(F∞≥M)≥c>0; let M→∞ to obtain P(ζ=∞)≥c. If ∫Q finite, Eζ<∞ directly Tonelli (already probability-lane result), so a.s. finite.

In divergent branch, quenched 0–1 as pure-power parent, not needing any tail assumptions: for fixed environment, couple each slow trap walk from two starting points independently until meeting then synchronize. Their difference at union jump times SSRW (directions unbiased independent of which copy jumps). Each copy conservative bounded positive local rates, infinitely many jumps over infinite time. SSRW meeting finite a.s.; coordinate couplings separately independent so product chain pairs coalesce after max of two meeting times. Integrand bounded c^-2, finiteness event invariant under finite prefix, hence quenched probability h(x,y) constant in initial point. Conditional expectation of tail finiteness indicator at operational integer times equals h(Y_n)=constant; martingale convergence gives h∈{0,1}. Spatial shift covariance and ergodicity of line families make h deterministic a.s.; positive annealed P(ζ=∞) forces h=0. Thus full a.s. equivalence.

No assertion general ergodic dependent line families, no lower ellipticity removal, no variable-speed postexplosion continuation, no fully degenerate scaling limit. Exact integral criterion requires genuine regular variation for both marginals, not arbitrary log-asymptotic exponent when slowly varying structure missing. Strict supercritical parent works more generally under log exponent. Together with source Proposition 3.1, the strict supercritical companion resolves the original strict log-exponent conjecture. The critical boundary is classified throughout the RV subclass, not for arbitrary non-RV tails with only logarithmic exponent. Independent cold audit requested.
