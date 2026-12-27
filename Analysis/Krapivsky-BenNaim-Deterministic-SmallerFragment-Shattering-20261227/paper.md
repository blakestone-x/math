# Exact post-shattering deterministic smaller-fragment mass and order-parameter law
Candidate, 27 Dec 2026. Pure mathematical mean-field rate equations, not microscopic collision model, physical device or experiment. Independent two cold audits required; no public edit.

## 1. Source and prior
P. L. Krapivsky and E. Ben-Naim, Shattering Transitions in Collision-Induced Fragmentation, Phys. Rev. E 68 (2003) 021102, DOI10.1103/PhysRevE.68.021102, arXiv:cond-mat/0302525 https://arxiv.org/pdf/cond-mat/0302525; author's direct PDF https://cnls.lanl.gov/People/ebn/pubs/shatter/shatter.pdf. Printed p4 Eq18 deterministic equal-halves smaller-fragment model, B_n in source sums generations strictly below n; next paragraph explicitly derives B_n'=2B_{n−1}²−B_n², initial 1 except B0=0. Printed p5 Eq24 long-time t^-1 finite mass and discrete amplitude recursion Γ_n²−Γ_n=2Γ_{n−1}², C≈2.66084; Eq25 numerical small-mass order parameter ansatz c_n≈2^(n/2)u(t), Eq26 finite mass flux, Eq27 conditional infinite-generation flux (3+2√2)u², and source heuristic near-onset u∼t−1 hence dust ∼(t−1)^3. §V p6 explicitly leaves complete post-shattering behavior and time-dependent dust mass open. All source equations, suggested ansatz, qualitative behavior and late-time prediction are prior and credited. We rigorously establish exact all-time constructive dust mass, geometric certified truncation, genuine all-generation limit and absence/presence through critical time, exact one-sided derivative and late-time constants. No proof of proposed cubic onset exponent, no proof of traveling-wave critical exponent 1.20191 or logarithmic correction, no stochastic variable split model. Do not claim a new elementary closed form for dust.
Live repo exact cond-mat/0302525 zero at scouting; conventional current exact-title/model C/post-shattering dust searches gave original paper, author copies, later generic fragmentation/shattering literature, no exact all-time cascade limit theorem. Indexed WRS/Hexagon/aiXiv targeted queries no matching source, incomplete specialty review. Source-based formulas and prior predictions credited, no first-priority guarantee.

## 2. Main exact theorem and notation
Let c_n(t) be nonnegative density of fragments mass 2^(-n), initial c0=1,c_n=0 for n>0. Define our inclusive cumulative A_n=Σ_{j=0}^n c_j (source B_{n+1}), A_-1=0. Exact rate equation is triangular:
 A_n'=2 A_{n−1}²−A_n², A_n(0)=1 for n≥0.                         (1)
It has unique global nonnegative solution, nondecreasing in n, and c_n=A_n−A_{n−1}. Define finite mass M_m=Σ_{n≤m}2^-n c_n, infinite M, dust µ=1−M.
Put r_n=2^(n/2), τ=log(1+t), g_n(τ)=(1+t) A_n(t)/r_n and g_-1=0. Let Γ_0=1 and Γ_n=(1+sqrt(1+8Γ_{n−1}²))/2 for n≥1 (source late-time recursion), q_n=Γ_n/r_n, Q=lim q_n∈(0,∞). Then
 g_n'=g_n+r_n(g_{n−1}²−g_n²), g_n(0)=1/r_n,                    (2)
with g_0=1 (separate n=0 formula same with g_-1=0). For all τ≥0, g_n nondecreasing in τ and bounded above by q_n≤Q. The exact generation limit
 G(τ)=lim_n g_n(τ)
exists at every τ, is nondecreasing and right-continuous. It vanishes iff t≤1, and is strictly positive for all t>1, continuous at critical time. Thus exact source ansatz is rigorously interpreted as limit
 lim_n 2^(-n/2)c_n(t) = u(t)=(1−1/√2) G(log(1+t))/(1+t)          (3)
for every t≥0, and positive for t>1. 
For every t,
 M(t)=(1/2) Σ_{n≥0}2^-n A_n(t), 
 0≤M(t)−M_m(t)≤ [Q/(1+t)] 2^(-(m+1)/2)/(1−1/√2).                (4)
This is exact all-time computable mass via finite scalar Riccati solves, with explicit certified geometric truncation error; individual Riccati may be computed by linear ODE y_n''=2A_{n−1}²y_n, y_n(0)=y_n'(0)=1, A_n=y_n'/y_n. No assumption elementary functions. 
Dust has exact integral law
 µ(t)= (1/2) ∫_0^t G(log(1+s))²/(1+s)² ds.                       (5)
It is continuous, absolutely continuous and zero through t=1, strictly increasing afterwards, with right derivative at every t≥0 equal to integrand (and left derivative at t>0 using G's left limit). In particular a.e. derivative (3+2√2)u², matching source Eq27, now unconditional. Flux approximation from truncation has global L¹(0,∞) geometric error O(2^-m/2), explicit bound below. µ(t)<1 for finite t and tends to1; exact late-time 
 M(t)∼Q²/(2t), u(t)∼(1−1/√2)Q/t.                              (6)
Source C=Σ2^-n(Γ_n−Γ_{n−1})=Q²/2 exactly (Γ_-1=0); not new numerical constant.
A nonsharp explicit onset regularity u(1+h)=O(h^η) for positive η established below, hence µ(1+h)=O(h^(1+2η)). Not an assertion of sharp cubic exponent or equivalent. No claim G globally continuous after t=1 (right-continuity and monotonic sufficient).

## 3. Global cascade, nonnegative density, uniform bounds
Sum exact source Eq18 from n=0 to m and telescope: source gain=4 c_{n−1}B_{n−1}+2c_{n−1}² equals 2(A_{n−1}²−A_{n−2}²); loss=2c_n B_n+c_n²=A_n²−A_{n−1}². Hence inclusive (1). Conversely differencing proves exact source. Scalar ODE inductive forcing continuous and nonnegative; at zero derivative nonnegative, so positive initial values stay positive; local bounded forcing and negative square prohibit positive blow-up. Global. Induction A_n≥A_{n−1} by scalar comparison: same initial for n≥1 and forcing 2A_{n−1}²≥2A_{n−2}²; base A0≥A_-1. This gives c_n≥0. 
Scaled equation (2) follows t=e^τ−1 and r_n²=2r_{n−1}². g0=1. Equilibria q_n from source Γ recursion solve q_n+r_n(q_{n−1}²−q_n²)=0, and q0=1. q_n≥q_{n−1} and q_n²−q_{n−1}²=q_n/r_n, hence 0≤q_n−q_{n−1}≤1/r_n and Q≤1+Σ_{n≥1}1/r_n=2+√2. Initial g_n=1/r_n≤q_n because Γ_n≥1; inductively scalar comparison against q_n with g_{n−1}≤q_{n−1} proves uniform bound.
Each g_n nondecreasing in τ: g0'=0. For n≥1, derivative initial 2/r_n>0, and h_n=g_n' satisfies h_n'=(1−2r_n g_n)h_n+2r_n g_{n−1}h_{n−1}. Variation-of-constants induction gives h_n>0 for all finite τ. Therefore g_n²−g_{n−1}²≤g_n/r_n. If g_n>g_{n−1}, divide by their sum ≥g_n to get g_n−g_{n−1}≤1/r_n. If not, same inequality trivial. Consequently H_n=g_n+Σ_{j>n}1/r_j decreases in n; nonnegative, bounded. Limit G exists pointwise, equals g_n limit, and is nondecreasing in τ. Decreasing limit of continuous H_n is upper semicontinuous; combined with monotone increasing means right-continuous (including at0). This proves (3) via c_n/r_n=(g_n−g_{n−1}/√2)/(1+t).
For fixed n as τ→∞, g_n→q_n by induction: bounded monotone implies finite limit, derivative RHS converges to a constant which must be zero; unique positive equilibrium given preceding limit q_{n−1}. 
Mass formula by absolute convergence and telescoping: M=(1/2)Σ2^-n A_n since Γ bound gives summable. Tail bound (4) from c_n≤A_n≤Qr_n/(1+t). Each finite Riccati scalar transform y'_n/y_n yields given second-order linear ODE, y_n>0 since y_n''≥0 while y positive and initial positive slope, so no zeros. Thus certified computation reduces to finite recursively solved regular scalar linear equations (forcing previous solution) plus explicit geometric tail. No merely heuristic infinite system closure.

## 4. Exact flux, convergence and precritical phase
Differentiate M_m using source Eq26 or sum (1):
 −M_m'(t)=2^-m(A_m²−A_{m−1}²)
 = [g_m(τ)²−(1/2)g_{m−1}(τ)²]/(1+t)²≥0.                        (7)
The bound ≤Q²/(1+t)² global integrable and limit =G²/[2(1+t)²]. Since M_m(0)=1, dominated convergence gives exact (5). Right-continuous G and continuous t transform give right derivative by averaging; left limit analog. Note (3+2√2)(1−1/√2)²=1/2, hence source Eq27 now rigorous.
Further explicit geometric derivative convergence: from (2),
 |g_n²−g_{n−1}²|≤(g_n'+g_n)/r_n.
Multiplying by e^-τ and integrating τ∈[0,∞) gives ≤2Q/r_n because ∫e^-τg_n'≤∫g_n'≤Q and ∫e^-τg_n≤Q. Summing tail yields ∫e^-τ|g_m²−G²|≤2Q Σ_{j>m}1/r_j by telescoping and Fatou. In (7) dt/(1+t)²=e^-τ dτ, so L¹ difference from exact flux ≤2Q(Σ_{j>m}1/r_j+(1/2)Σ_{j≥m}1/r_j)=O(2^-m/2) for m≥1, explicit. No assumed uniform convergence of derivatives.
For t<1, N(t)=1/(1−t) is supersolution for all A_n by induction and scalar comparison, since N'=N²=2N²−N². As n→∞, inclusive A_n increases to A∞≤N locally. Pass limit through integral in (1) by dominated convergence on [0,T], T<1, gives A∞=1+∫A∞², unique solution N. Therefore total unscaled number diverges as t↑1. For t<1, g_n→0 from bound A_n≤N, hence G=0. Dust µ zero on [0,1] inclusive by integral, continuity. At critical t=1, A_N(1)→∞ as N→∞: monotonic g_N implies 2A_N(1)≥(1+t)A_N(t) for t<1, take N→∞ then t↑1. This uses only lower number divergence, not a traveling wave.

## 5. Rigorous order-parameter zero at t=1 and continuity
It remains to prove G(log2)=0 rather than permit upward jump there. Use time s=−log(1−t) before critical and F_n(s)=(1−t)A_n(t); F_-1=0, F_n(0)=1, 
 F_n'=2F_{n−1}²−F_n²−F_n, 0≤F_n≤1.
Set λ=log(5/4), a=18/25=2−2e^-2λ. Define U_n(s)=min(1,exp(λn−a s)), n≥0, U_-1 may be taken same exponential clipped (positive ≥F_-1; alternatively boundary zero). It is a supersolution: in U_n<1 region U_{n−1}=e^-λ U_n (unless use lower boundary, even smaller), RHS=(2e^-2λ−1)U_n²−U_n≤(2e^-2λ−2)U_n=−a U_n, because 2e^-2λ−1=7/25 positive and U_n≤1. In U_n=1 region RHS≤0. Piecewise differentiable and comparison through kink valid via scalar integral/super differential inequality and induction over n. Initial U_n=1. Thus F_n≤U_n.
Take s_n=9n/25=.36n, t_n=1−e^(-9n/25). Then
 A_n(t_n)=e^{s_n} F_n(s_n) ≤exp([log(5/4)+(1−18/25)*9/25]n)
 = exp((log(5/4)+63/625)n).
The exponent b1≈.32394355 <b*=log2/2≈.34657359 (no sharp constants intended). Uniform bound A_{n−1}≤Q r_{n−1}/(1+t) and (1) give A_n'≤2A_{n−1}²≤Q² 2^n. Therefore
 A_n(1)≤A_n(t_n)+Q² 2^n e^(-9n/25)
 ≤(1+Q²) exp(bn), b=max(b1,log2−9/25)≈.33314718 <b*.
Hence g_n(log2)=2 A_n(1)/r_n≤2(1+Q²)e^(-(b*−b)n)→0. So G(log2)=0. Right-continuity of G together with precritical zero implies continuity at t=1. This elementary bound does not use source front-selection conjecture.
Positive nonsharp Hölder onset: put δ=b*−b>0; for h≤1, A_n(1+h)≤A_n(1)+Q² 2^n h. Then g_n(log(2+h))≤C(e^-δn+h r_n). By monotone envelope G≤g_n+Σ_{j>n}r_j^-1, same bound (since δ<b*). Choose n=floor(log(1/h)/(δ+b*)) for h small, yielding G(log(2+h))≤C h^η, η=δ/(δ+b*)>0. By (3),(5), u=O(h^η), dust O(h^(1+2η)). Not evidence for linear/cubic exact exponent, only genuine vanishing quantitative bound.

## 6. Strict positivity of G immediately after t=1
Propagation lemma. If g_N(τ0)≥H>0, then for any fixed ε∈(0,1), at τ0+K_ε/(H r_N) one has G≥(1−ε)H. Proof: choose q=2^-1/4∈(2^-1/2,1), weights w_i=(1−q)q^(i−1), sum1. For i≥0 define descending target h_i=H(1−ε Σ_{j=1}^i w_j), h0=H, h_i≥(1−ε)H. Once g_{N+i−1}≥h_{i−1}, it stays so by monotonicity. Until g_{N+i} reaches h_i, (2) yields derivative ≥r_{N+i}(h_{i−1}²−h_i²)≥2r_{N+i}(1−ε)ε H² w_i. Starting nonnegative, target ≤H, thus reach in time ≤1/[2(1−ε)ε H r_{N+i}w_i]. Sum i≥1 finite equals K_ε/(H r_N) since r_{N+i}/r_N=2^(i/2) and q>2^-1/2. All descendants attain their targets by common terminal time, and remain there; taking n→∞ gives lemma. 
At τ0=log2 let H_N=g_N(τ0)>0. Then H_N r_N=2A_N(1)→∞ from §4. For any τ1>τ0 choose N large so K_(1/2)/(H_N r_N)<τ1−τ0. Propagation gives G(τ1)≥H_N/2>0. Thus exact onset of positive flux immediately after critical, not merely eventual. Combining (5) and positivity all later τ yields strict dust increase on (1,∞) and strictly positive right derivative there. M≥c0=1/(1+t)>0 finite, dust <1.
The argument also shows lower/upper approximation of G at positive τ:
 G(τ)≤g_N(τ)+Σ_{j>N}1/r_j
and if t0 chosen with τ0+K_ε/(g_N(τ0)r_N)≤τ, then G(τ)≥(1−ε)g_N(τ0). This gives constructive pointwise envelopes (with time lag for lower) and exact integral flux. No claim lower envelope converges uniformly at every possible jump; G's all-time pointwise definition and certified dust mass are independent of that.

## 7. Late-time exact limits and constant
Fixed n monotone time limit =q_n as in §3. From (4) and dominated convergence, (1+t)M(t)→(1/2)Σ2^-n Γ_n. Dividing equilibrium recurrence by 2^n gives q_n²−q_{n−1}²=2^-n Γ_n (q_-1=0 holds n0 too). Sum telescopes to Q², hence source C=Q²/2 exactly. Source's numerical series and t^-1 prediction explicitly prior, now proved with absolute tail control. Bound M≤Q/(1+t)Σ2^-n/2 etc gives µ→1.
As τ→∞, G increases to G*≤Q. For arbitrary ε>0 choose N with q_N≥(1−ε)Q, then choose τ0 so g_N(τ0)≥(1−ε)q_N. Propagation lemma gives G*≥(1−ε)^3Q. Send ε→0, G*=Q. Formula (3) gives late u as asserted. Integral total dust ∫G²/[2(1+t)²]=1 (normalization exact). Flux right derivative asymptotic Q²/(2t²). 
Conclusion: exact certified all-time mass, genuine generation limit, strict postcritical onset, flux law and late constants for deterministic equal-halves Model C, rigorously answering constructive time-dependent dust mass portion of source §V. Remaining sharp critical α, cubic/linear onset and stochastic uniform-split case are not claimed solved. External novelty provisional. Two independent audits requested.