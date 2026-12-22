# Exact large depth-two trees with arbitrary pendant bunches, all graphons and q bounded below
Dec 22. **Candidate theorem (fresh cold audit requested):** Fix q0>0. For every sufficiently large m, every m-edge tree whose nonleaf induced core is a star, every graphon W, and q=1-p >=q0, the ZWW gain is at most Λ_m(p), with equality iff W is rho_m(p)-regular. Child pendant bunch sizes have NO bound, may vary independently and exceed the core size; direct root leaves arbitrary. One-child/bounded core cases already audited 1656. This extends Tree's mixed length-two spider and bounded-child results by a signed, oriented scalar proxy; not yet a theorem for arbitrary giant hubs with deep attached branches. Primary ZWW arXiv:2612.25514v1 Conjecture 6.1 remains the target. No external novelty claim until audit.

## 1. Setup, near-optimal input and uniform variance notation
Contradiction sequence m→∞, q≥q0, nonoptimal W with Ψ≥Λ. Core star h with J children (J→∞ by bounded-core case), k=J+1. Root has l0 direct leaves and b=l0+J total degree; child i has l_i≥1 pendant leaves. m=b+Σl_i. Let U=1-W, u=∫U, δ=Eu, D=D_s=1-su, s∈[q0,1]. Use audited all-tree asymptotic 1624 and count stability 1625: missing-edge law is uniformly TV-close to Poisson λ*(q), λ*=−log q/(1−q) in a compact positive interval, and t1 bounded below. Hence δk=O(1) by matching; sum of deficits of independent pendant moments ≤C since t1≤E d^{l0} ∏ E d^{l_i}. Define μ_h=E D^b, μ_i=E D^{l_i}; all these and their product P_s bounded below c>0 by association μ_h≥E d^{l0}(1−δ)^J. Their summed absolute logarithmic derivatives bounded, by n u D^{n−1}≤q0^-1(1−D^n). Throughout, σ=Var D^{b−1}+Σ_i Var D^{l_i}→0 uniformly by audited aggregate variance theorem 1730. Use notation V_h=Var D^{b−1}, V_i=Var D^{l_i}, original σ. Constants depend only q0 and near-opt bounds. A term o(σ) means bounded by ε_m σ(s), ε_m→0 uniformly s. All arguments also for s=1 as one-sided derivatives, setting ratios on zero D where appropriate.

Let u0 be a median of u, and Bmax=max(b−1,l_i)≥J−1. All powers at u0 bounded below since expectation bounded and variance→0. Thus Bmax u0=O(1). For every relevant exponent a≥1 with mean bounded below, and s uniform, E(D^a−D_s(u0)^a)^2≈Var D^a (standard median inequality, upper factor ≤3). Also |u−u0|≤C |D^a−D_s(u0)^a| since D0^a≥c and comparing ratios with exponent ≥1: for D≤D0, 1−(D/D0)^a≥1−D/D0; reverse case analogous. Hence k E(u−u0)^2≤Cσ, k E u²→0. (This replaces the generally false naive inequality Var D^a≥Var D.) Fix C0 large enough, define A={u≤C0/k}, B complement. u0≤C0/(2k); because (b−1)≈≥k and D0^{b−1} bounded below, a fixed gap in root power on B gives |B|≤C V_h. Also Hτ={u>τ} has measure ≤Cσ/(kτ²) for fixed τ>0 and sufficiently large k.
A sharper first-moment estimate using top exponent n=Bmax: on r=(D/D0)^n∈[1/2,3/2], |u−u0|≤C |r−1|/n; complement measure O(V_n), where V_n=Var D^n. Cauchy there gives
 E|u−u0|≤C sqrt(V_n)(1/n+sqrt(Eu²)+u0).
Thus sqrt(k) E|u−u0|=o(sqrt(V_n)), uniformly, since n≥ck and kEu²→0. This estimate also holds with any n≥ck whose normalized power median bounded below.

We will use uniform comparability σ(s)≈σ(t), s,t∈[q0,1]. For each D_s^a median c_a(s)≥c, the transformation D_s^a→D_t^a has uniformly bounded derivative near its median (e.g. on [c_a(s)/2, 3c_a(s)/2]∩[0,1], use derivative (t/s)(D_t/D_s)^{a−1}, bounded by constants since D_s^a bounded below). Outside this interval both differences bounded and denominator |D_s^a−c_a(s)| bounded below. Hence pointwise median-centered difference Lipschitz uniform, reverse roles, variance comparison. Same argument for exponents b, b−2 and b−1 (when b≥4), and a−1 vs a with a≥2.

## 2. Scalar oriented product margin
The proxy is P_s=E D^b ∏ E D^{l_i}; each oriented core edge counted at root, not child. For raw translate y=d+t, e=Ey, ν density y/e, each exponent c_i∈{b,l_i}, a_i=c_i−1≥0, total m=k+Σ a_i. Let M_i=(Eν y^{a_i})^{1/a_i} for positive a_i, Y_i=y^{a_i}/M_i^{a_i}, z_i=1−e/M_i, R_i=EνY_i^{1−1/a_i}; a_i=1 gives R_i=1. Z=(e^k∏ M_i^{a_i})^{1/m}=P(raw)^{1/m}. Exact derivative (differentiate raw moments):
 1−Z'=Z/(me)[Σ a_i>0 z_i−m(AM−GM)+Σ_{a_i>0}(a_i+1)(1−R_i)(1−z_i)].
AM=1−Σ a_i z_i/m, GM=e/Z, weights a_i/m and k/m at zero. This is 1722 identity with k zero atoms instead of one. Need absorb extra k zmax². Let a*=max a_i≥b−1≥ck, V*=Var D^{a*}. M_*=median(y)+O(sqrt(V*)/a*) since normalized size-biased power expectation differs from median power by O(sqrt(V*)); inverse root derivative bounded at median and normalized ratio c>0. Also e differs from median by ≤E|u−u0|. Sharper first-moment estimate §1 with a* gives k zmax²=o(V*).
For other spread, audited k-free Jensen bound 1722 §2 applies verbatim: for Y_*=normalized max power (bounded and variance→0 under ν), Jθ=1−EνY_*^θ obeys Jθ²≤C Varν(Y_*) Varν(Y_*^θ). Thus a_i(zmax−z_i)^2≤o(1) VarνY_i. Taylor log gives m(AM−GM)≤C[k zmax²+Σ a_i(zmax−z_i)^2]=o(V*+ΣVarνY_i). As in 1722, positive term Σ z_i+Σ(a_i+1)(1−R_i)(1−z_i)≥c Σ Var_uniform D^{a_i}; for a_i≥2 use strong concavity and size-bias control, a_i=1 use z_i≈Var(d). Here V* is one retained variance; no need absorb using lost child variance. Integration as 1722 yields
 P_q−P_1≤Λ_m−c∫_q^1 S(s)ds,
 S=V_h+Σ_{i:l_i≥2} V_i,
since Var D^{l_i}≤4 Var D^{l_i−1} for l_i≥2. Thus missing only n1 Var D, n1=#children l_i=1, in σ=S+n1 Var D.

## 3. Exact giant star correction and quadratic error
Let f_i=D^{l_i}−μ_i and ν_h density D^b/μ_h. Integrate each child label and leaves, giving exact
 t_s/P_s=E_{ν_h}∏_{i=1}^J(1+B_i), B_i=−s U f_i/(D μ_i).
For D=0 branches vanish (b≥1), irrelevant under ν_h. The sum of centered L1 norms of f_i and f_i' bounded C by summed pendant deficit, and each ||f_i'||2≤C sqrt(V_i): write r_i=(D/D0)^{l_i}, H_i=−r_i'=l_i/(sD0)(r_i^{1−1/l_i}−r_i), sign(u−u0), |H_i|≤C|r_i−1| by concavity for r≤1 and derivative on bounded r≥1, then differentiate D0^{l_i}r_i, using l_i u0 bounded. Also μ_i, μ_h denominators bounded and derivatives bounded.

Weighted operator lemma: if G is sum of absolute values of these centered child functions and/or derivatives with bounded coefficients, G²≤C J Σ_i (f_i²+f_i'²), so E G²≤C k σ. For any fixed c'>0,
 E D^{c'b}(U G)^2=o(σ).
Indeed restrict y to u(y)≤τ. Cauchy (UG_low)^2≤u(x) U(G_low²), while sup_x D(x)^{c'b}u(x)≤C/b, so integral ≤(C/b)∫ u(y) G_low(y)^2≤Cτ σ. High y support Hτ gives pointwise (UG_high)^2≤|Hτ| E G²≤Cσ²/τ²=oσ. Let τ→0 after sequence. Uniform all s.

For D≥1/2, sum |B_i| and |B_i'| ≤C U G ≤C (bounded total L1). Finite product remainder after constant+linear, and its derivative, bounded C (UG)^2 via expansion and product rule (no dependence J). Tilt derivative included: b u D^{b−1}≤C D^{b/2} for b→∞, and μ_h' bounded. Weighted lemma makes integrated remainder and derivative oσ. For D<1/2 measure ≤Cσ/k by H_{1/2} (since u>1/2). Exact branch integral M_i=∫(1−sU)D_y^{l_i}≤D(x); |M_i'|≤u(x)+E l_i u D^{l_i−1}≤1+C(1−E d^{l_i}), so sum ≤J+C. Actual unnormalized root integrand ≤D^b, derivative ≤(b+C)D^{b−1}; product denominator P≥c, derivative bounded. Constant and linear integrands and derivatives similarly bounded poly(b) D^{b−2} (summed f_i L1 and derivative L1 bounded). Thus integral over D<1/2 negligible oσ even if b≫k. Splitting estimates at each s after taking derivatives (no moving-boundary differentiation).
Consequently t_s=P_s(1+L_s+ε_s), |ε_s|+|ε_s'|=oσ, where
 L_s/s=−Cov(g_h,F_s), g_h(y)=E_{ν_h} U(x,y)/D(x)=c_h E_{tildeν}U(x,y),
 c_h=E D^{b−1}/E D^b, tildeν density D^{b−1}/E D^{b−1}, F_s=Σ D^{l_i}/μ_i.
Here c_h≈1, c_h'=O(δ): moment difference E[D^{b−1}(1−D)]≤Cδ, its derivative Oδ since bu D^{b−2} bounded, denominator derivatives bounded.

## 4. Covariance sign, including strict low-degree child contribution
Write f_h=tildeν_density−1, centered bounded, ||f_h||2≤C sqrt(V_h), g=E_tildeν U=u+U f_h. Then ||g−Eg||2≤C sqrt(σ/k) by Var u≤Cσ/k and ||U||op≤sqrtδ≤C/sqrt k. Also |Eg−u0|=|E_tildeν(u−u0)|≤C E|u−u0|=o(sqrt(σ/k)). For A low rows defined §1,
 ||1_A U f_h||2=o(sqrt(σ/k)).
Proof: restrict x∈A, y∈A, Schur norm ≤C0/k. Restrict x∈B: pointwise |Uf_h1_B|≤C u(y)≤C/k on A, L1≤C∫_B u≤C(τ|B|+|Hτ|)≤C(τ σ+σ/(kτ²)). Thus squared L2 ≤C/k times latter. Fixed τ then τ→0 proves assertion.

For any H=Σ nonnegative bounded coefficients times H_i (defined §3), sign(u−u0), ||H||2≤C sqrt(kσ):
 Cov(g,H)=E[(g−u0)H]−(Eg−u0)EH≥−oσ.
Indeed mean term oσ. On A, (u−u0)H≥0, error from Uf_h is oσ by preceding L2. On B, H≥0 and g≥0, so lower bound −u0 E_B H≥−(C/k) sqrt(|B| kσ)=oσ.
This does NOT require each H_i to be monotone in u (it need not be).

For n1 unit children sharpen:
 n1 Cov(g,u)≥(1/2)n1 Var u−C V_h−oσ.
Expand Cov(g,u)=Var u+Cov(U f_h,u). Mean centering error after median replacement ≤n1 |E U f_h| |δ−u0|=oσ using |E Uf_h|≤sqrt(Var u) ||f_h||2 and sharper mean estimate. On y∈A error oσ after n1 factor by restricted L2 bound and ||u−u0||2≤C sqrt(σ/k). On y∈B from x∈B, |U(f_h1_B)|≤C|B|, negative error ≤C k |B| δ≤C V_h. From x∈A to y∈B, Cauchy bounds by ||f_h||2 ||1_A U[(u−u0)1_B]||2. On A, last function sup≤C/k and mean ≤∫_B u(u−u0)≤C E[(u−u0)^2 1_B]≤C Var u (since u>2u0 and median comparison), hence squared L2≤C Var u/k. Multiplying n1 gives ≤C sqrt(V_h n1 Var u), absorbed via Young by half n1 Var u+CV_h. Proven.

Derivative of F_s normalized child powers: r_i=(D/D0)^{l_i}, μ_i/D0^{l_i}=E r_i bounded. Therefore
 −F_s'=Σ H_i/E r_i−Σ r_i EH_i/(E r_i)^2.
The second sum contributes to covariance with g at most C ||g−Eg||2 Σ V_i=oσ, since |EH_i|≤C sqrt(V_i) and centered r_i norm ≤C sqrt(V_i). For unit exponents use exact derivative −(D/μ_i)'=(u−δ)/μ_i², avoiding normalization error. Generic sign applies to first sum (including unit children if desired, or use H=u−u0 for units). Combining yields both
 −Cov(g,F_s')≥−oσ,
 −Cov(g,F_s')≥c n1 Var u−C V_h−oσ.
Constants uniform since unit normalization coefficients bounded below.

## 5. Giant tilt derivative is negligible
Differentiate g_h=c_h g. c_h' O(δ) multiplied by Cov(g,F_s)=Oσ by centered L2 bounds, negligible. The derivative of tildeν has score centered from −(b−1)u/D. Its variance under tildeν ≤C V_h: subtract median score, put r=(D/D0)^{b−1}; weighted squared difference is bounded by C(r−1)^2 since (b−1)^2 r^{1−2/(b−1)}(1−r^{1/(b−1)})²≤C(r−1)^2 (near1 Taylor; r≤1/2 write t=−log r, use 1−exp(−t/(b−1))≤t/(b−1) and b−1≥4; r≥1 bounded). Exact derivative covariance with F_s uses centered score × U(F_s−EF_s) integrated under tildeν. Weighted lemma §3 with c'≈1 and Cauchy gives oσ. Thus L_s/s derivative is
 (L_s/s)'=−Cov(g_h',F_s)−Cov(g_h,F_s')
 ≥−oσ,
 also ≥c n1 Var u−C V_h−oσ.
Moreover |L_s|+|L_s'|≤Cσ using centered L2 norms for F_s,F_s' and negligible tilt derivative.

## 6. Final strict gain
Near-opt TV Poisson gives uniform s∈[q0,1] t_s=exp(−λ*s)+o1, t_s'=−λ* exp(−λ*s)+o1, since tests (1−s)^M and −M(1−s)^{M−1} uniformly bounded. Expansion §3–5 gives same for P_s and P_s'; hence log P ratio log(P_q/P_1)=λ*(1−q)+o(p)=−log q+o(p), or qP_q/P_1=1+o(p). Then
 P_q L_q−P_1 L_1 = (qP_q−P_1)L_1−qP_q∫_q^1 (L_s/s)' ds.
First term o(p σ(1))=o∫σ by uniform variance comparability. Error ε similarly via derivative product. The derivative lower bound is max(0,c n1 Var u−C V_h)−oσ. Scalar margin from §2 is c'∫S. Their sum with qP_q bounded below is ≥c''∫σ: if n1 Var u≤2C V_h/c, S already controls σ, else positive covariance derivative controls n1 Var u and scalar handles S. Var D=s²Var u comparable. Thus Ψ≤Λ−c'''∫σ, strict for irregular graphon, contradiction. Regular nonoptimal scalar strict; optimal regular equality. This establishes proposed exact arbitrary-pendant star-core family conditional on cold audit. All error estimates relative to σ and integrate over p even p→0; q→0 not covered.

## 7. Next generalization
The weighted internal giant suppression, signed derivative covariance and oriented scalar margin (extra zero atoms) are modular. They should extend to finitely many giant hubs in an otherwise sublinear-core-degree tree by replacing ordinary branch messages via row-zero residual expansion and handling overlaps. However a proof of that global approximation with relative derivative error is not yet here; do not overclaim beyond star core.
