# Actual lazy-model candidate motion and projected Jensen finite constants

December 22. Fixed \(\beta>1,\lambda\in(0,1)\), independent singleton holds with probability \(1-\lambda\), otherwise an original bounded nonempty symmetric ±1 family of means \(1/(2\beta),\beta/2\). Use \(L=\log_\beta N,l=\log_\beta L,a=l/L,K=\lambda\pi²/2\), \(\theta=\pi/(L+\alpha l)\), \(s=(\alpha-2)l\), \(\alpha>2\), \(h(W)=\log_\beta(C_*W/(NL²))\), any fixed C_*>0 (eventually actual local-wave C_lazy). Terminal packet law \(\mu\), \(A=\sum\beta^{-d}P(d),A_1=\sum d\beta^{-d}P(d)\), fresh \(t,t_1,Z\) marked by total additive and signed jump marks \(Y,Z_{\rm family}\). Write \(\mathcal H=\E[t(\ln(t/A))²]\), finite by bounded multiplier ratio and conditional variance ≤CA. \(D_*\) all-time terminal occupation constant, \(c_*=(1-\beta^{-1})KD_* /(2\ln\beta)\).
Dependencies: actual broad and narrow projection bounds, weighted anchors and inverse-log UI [log-projection-weighted-tail.md](log-projection-weighted-tail.md) (independent internal audit passed); lazy kernels/profile/phase; strong Y tail [stationary-profile-and-wave.md](stationary-profile-and-wave.md); quantitative strong-gap adaptive packet [terminal-strong-adaptive-kernel.md](terminal-strong-adaptive-kernel.md); harmonic finite-part and continuum reference [harmonic-finitepart-reference.md](harmonic-finitepart-reference.md). This note proves actual M,D transfer, not trim or full speed until independent trim proof.

## 1. Direct central lower, sensitive terminal bound and small start recovery

The proofs of 0852 static-shrinking-sine-upper §§2–5 transfer as follows, with all estimates uniform arbitrary deterministic starts and remaining times t in [.9bL²,1.1bL²] for fixed sufficiently large b. Old raw W, \(h_0=\log_\beta(W/(NL²))\), ordinary initial J=weighted sine in width L. No parity rounding, all-time terminal occupation \(V_r\) uniformly bounded. For any integer z with |z−log_\beta W|≤2l+O(log l), 
 \[
 P(F_t\ge z|C_0)\le C W\beta^{-z} L^{-2}(J_++a).
 \tag{A}
 \]
Expose first upper seam z−r, r=ceil(10l), in wide strip with lower wall log_\beta(W/N)−Al. Low selected ancestry charge ≤\(CW\beta^{-z}L^{2-A}\). Shallow roots already at/above seam cost ≤\(CW\beta^{-z}l/L³\) by unrestricted terminal bound. For other roots, late seam exits have tilted kernel ≤\(CL^{-2}\sin(\pi(x-\mathrm{lower})/\mathrm{width})\) by lazy positive principal spectral envelope (exit last step λ/2); sum terminal success over all n gives ≤\(C\beta^{-r}\). Early seam exits have total expected count bounded by critical martingale, and remaining t/2 terminal bound gives factor \(C\beta^{-r}l/L³\). Initial strip sine average differs from unpadded J by O(a), after geometric lower tails. The stated threshold range with O(log l) still yields nonnegative Mallein shift \((z-x)\ln\beta+(3/2)\ln t\ge\ln L-O(\ln l)>0\). All estimates conditional, no typical-start assumption.

If J≥K0 a for sufficiently large fixed K0, kill at lower \(a_-= \lceil\log_\beta(W/N)+A l\rceil\), upper \(H=\lfloor\log_\beta W-B l\rfloor\). Narrow forest central raw Y_c (old h0+.3L to h0+.7L) mean ≥cWJ by principal kernel, no parity fold; labels retained except full raw Ville cap probability L^-A. Independent-family crude variance ≤C t Wβ^H gives relative ≤\(C L^{4-B}/l²\). Choose A,B arbitrarily large to ensure genuine central mass Y_c≥cWJ except O(L^-A') with A' as large as desired.

For tiny J (or arbitrary J) and Wrel≥L^ε, ε=1/16, choose upper \(H=\lfloor\log_\beta W-(ε/2)l\rfloor\), lower \(\lfloor\log_\beta(W/N)-C_0\rfloor\). Select subset of seeds in strip with mass U0∈[ηW/2,ηW] and ≤Nβ^lower/4, feasible as individual≤W L^-ε and removed lower mass ≤β^-C0 W. Exponential cap: each parent with normalized weight w=β^{x-H}≤β^-1 has un-killed child sum mean w and sum of squared weights mean \((1-\lambda+\lambda\cosh(\ln\beta))w²\). Take g(w)=w−η' w² with fixed small η', all child weights≤1. Then expected retained \(\sum g(w')\le g(w)-\eta'\lambda(\cosh\ln\beta-1)w²\), exponential Taylor gives \(\exp(\eta''\sum g)\) supermartingale for fixed small η''. More precisely choose η' such that g(w)≥.9w; at overflow count>N, sum≥.9 Nβ^lower/β^H, initially ≤Nβ^lower/(4β^H), so overflow probability ≤e^{-c L^{ε/2}}. Rank coupling up to cap gives virtual forest lower. Central Y_c mean μ≥cU0/L, single-root mean ≤Cβ^H/L since principal sine≤C upper gap/L and β^-gap geometric. For parent upper gap d≤L/10, future central mass/β^x ≤C(d+1)/L uniformly over remaining times by lazy reflected Gaussian tail at separation cL (binomial subordination). Integrated parent visits ≤\(2d U0\beta^{-x}/\lambda\), hence Var Y_c≤C U0 β^H/L², far parent tail exponentially small. Sum independent root second moments ≤\(C U0 β^H/L²+(Cβ^H/L)μ\le Cβ^H μ/L\). One-sided exponential Chernoff (nonnegative variables) gives \(P(Y_c<μ/2)\le e^{-cU0/β^H}\), so actual rank lower central raw ≥cW/L outside superpolynomial error.

If Wrel<L^ε, normalize top F0=0. One top root upper-killed at 1 over time \(t_0=\lfloor L^{1/2}\rfloor\) has mean \(\asymp t_0^{-1/2}\), second moment O(1/t0): reflected kernel from distance1 at parent gap d at time s bounded \(C d(s+1)^{-3/2}\), remaining survival ≤\(C(d+1)/\sqrt{t_0-s}\). Pair variance sum \(\sum_d\beta^{-d}d(d+1)^2\sum_{s<t0}(s+1)^{-3/2}(t0-s)^{-1}\le C/t0\). Paley-Zygmund gives positive probability mass≥c/√t0. Genuine label retention failure ≤\(W\beta^{t0+1}/N\) by full martingale since bounded jumps. At z rounded up from log_\beta W−log_\beta t0+2log_\beta ln(t0+2), terminal high probability o(1), splitting initial depths ≤C√(t0 ln t0) (unrestricted terminal bound yields O((ln t0)^-3/2)) and deeper (tilted Chernoff ≤exp(−c j²/t0), choose C large). Thus simultaneous Wrel_t≥c√t0/(W ln²t0)≥L^ε with probability bounded below. Retry O(ln L) blocks while Wrel small; conditional failure L^-A' for arbitrary A'; recovery τ=o(L²), condition on recovered start and use identical uniform remaining-time estimates. Initial stationary small-Wrel probability ≤O(L^-2+2ε) from P2≥Wrel^-2. This is enough for trim/UI and actual constant transfer.

On central-good event of either kind, Ville upper W_T/W≤L^A' and central lower imply current h_T shifts O(l) from old h0; rank-coupled central particles give actual positive projected sine ≥cY_c by monotonicity up to F_actual; negative part ≤CW_T/L³=o(S_T). Therefore S_T≥cWJ in regular case, ≥cW/L in tiny/recovered case. GoodBulk initial (substantial mass in [h0+L/4,h0+3L/4]) has probability 1−O(L^-1/2) by quantitative profile, and implies regular J≥c>0, S_T≥cW. All recovery claims permit using reset old mass/frame for conditional upper bounds independent of old mass, when required; no comparison of reset and original adaptive coordinates is assumed.

## 2. Remove actual weighted tails across growing adaptive windows

At fixed T≈bL², \(w=W_T\beta^{-F_T}\), \(B_{\rm old}=W_0\beta^{-F_T}\). For narrow actual conditional signed M and D,
 \[
 |E(M_\alpha|C_T)|\le C L^{-1}P_2/G+\mathrm{tiny},
 \qquad 0\le D_\alpha\le C a²P_2/G²+\mathrm{tiny}\le C a P_2/G+\mathrm{tiny}.
 \tag{B}
 \]
The second is **upper** mark variance: above log_\beta W_T−C_1 l all sine weights O(a), below p² negligible. Held-child extra O(θ²)s does not affect upper bound. In signed M estimate mixed \(\sqrt{P_2D}\le CaP_2/G+\mathrm{tiny}\le CP_2+\mathrm{tiny}\); Taylor remainder globally \(O(L^{-3}/l)\) by lower variance control \(E(P_2/G²)=O(1/(aL²))\). Pointwise \(|M|\le C/l,D\le C\).

Weighted stopping anchor bound \(L² E[P_2/G;w>w0]\le C l²(l+\ln w0)/w0\) removes large w after multiplying L³ even for D (extra l). Take w0=l^C sufficiently large, smooth cutoff χ(w/w0) equal1 on ≤w0, zero ≥2w0. Lower \(B_{\rm old}<d_{\min}=a/l^B\) probability ≤C d_min/L² by unconditional adaptive max upper; contribution ≤C l^{1-B} for D and smaller M. For upper \(B_{\rm old}>d_{\max}=l^D\), D≫C, need conditional weighted estimate not just probability. On w≤2w0 and G≤y with ca≤y≤1, central regular lower gives B_old≤C w0 y/J; threshold z=ceil(log_\beta(WJ/(Cw0 y))) fits (A), so
 \[
 P(w\le2w0,G\le y|C_0)\le C w0 y/L²+\mathrm{tiny}
 \]
on regular J≥K0a. Tiny recovered gives same with factor l by B_old≤C w0 y L and J+a≤Ca; small-start recovery can reset mass to obtain same probability (regardless original B_old). Integrate in y, use P2≤1 and floor ca. Conditional \(E[P_2/G;w≤2w0]\le Cw0 l/L²+\mathrm{tiny}/a\) regular and Cw0 l²/L²+tiny/a otherwise. On regular initial and good central, \(w≤2w0,B_old>dmax\) forces \(J≤C w0/dmax\). Initial \(P(J≤x)\le C(x+a)\); tiny J probability O(a), small Wrel O(L^-2+2ε). Therefore
 \[
 L²E[P_2/G;w≤2w0,B_old>dmax]\le Cw0l(w0/dmax+a)+Cw0l²(a+L^{-2+2ε})+o(L^{-10}).
 \]
Choose D>2C+5; multiply by l for D still o(1). Likewise GoodBulk^c costs o(1) after L³ signed M/D by these conditional bounds and polynomial-small ordinary profile bad probability. Global central lower and Ville failure O(L^-A') negligible even on bounded unweighted M,D. This retains only regular GoodBulk, central-good, current/old frame shift O(l), w≤2w0 and d_min≤B_old≤dmax, with true projected old S in tip units ≥c(a+B_old). Neither absolute uncentered M nor probability of an unrestricted exceptional cloud is substituted for signed weighted control.

## 3. Actual M transfer to reference (uniform angular bins)

Partition old adaptive B_old into O(l) bins [d_j,β d_j) and truncated endpoints, d_j∈[d_min,dmax]. Use the quantitative adaptive strong metric: after scaling L²/d_j, rare bin law is \(c_*e^{-Kb}du\,\mu\) for \(u=B_old/d_j\), independent ordinary background raw /W0≈e^-Kb, sine ≈(π/4)e^-Kb, cosine≈0; polylog test norm permitted arbitrary l^-p rate. This uses all-time terminal occupancy and span-one Haar. Background in tip units \(B=d_j e^{-Kb}u\); put \(c=\pi/4\), \(w^*=A+B\). Fresh raw candidate ratio ideal \(U^*=(t+B)/(A+B)\), candidate cosine ideal −t, candidate sine ideal
 \[
 S^*=cB+\theta[t(s+\log_\beta(C_*w^*))+t_1-Z].
 \]
Held children have δ=0, so using exact child position linearization \(\sin[\theta(k+d-\delta)]\) gives the same expression; no spurious cos factor. True and ideal denominators ≥c'(a+d_j). For ideal uses k≥s+\log_\beta C_*≫1 and t≥β^-1A≥β^-1. On polylog bounded packet and gap norm cutoffs, errors arbitrary l^-p after normalizing winner sine by a, background by d_j; ordinary background fresh marks average with polynomial-small error by other-root max/W0≤L^-1. For deep gap tail, choose seam r=C_r log_\beta l and short time M=l^B' so long occupation error O(l^-p'); weighted MRCA tail coupling makes omitted gap norm ≤l^-p' except relative l^-p'. Short packet support d≤M+r, so cubic sine Taylor errors polynomial L-small times fixed polylog; beyond use global sine Lipschitz θ(k+d). Same quantitative depth-tail statement for limiting μ. Thus all normalized ideal tests have polynomial Lipschitz constants in stronger gap metric (matching independent fresh marks) and probability errors absorbable by selecting exponent p as high as needed.

Taylor M as above, global remainder o(L^-3). The normalized linear test on bin \((a+d_j) M/\theta\) is polynomial bounded on central-good actual clouds (including rare-kernel exception, since w polylog). Ideal same, Lipschitz after packet cutoffs. Per-bin multiplier \(L³(d_j/L²)\theta/(a+d_j)\le C\), so O(l) bins with arbitrary polylog error vanish. Bad initial GoodBulk^c removed via signed tail; reinserting ideal GoodBulk^c costs o(1) by uniform rare probability, polynomial normalized tests. Change variables B as above, mesh intervals partition [e^-Kb dmin,e^-Kb dmax], get
 \[
 L³ EM_\alpha=\frac{c_* L\theta}{\ln\beta}\int_{\mathcal I_N}
 E\left[\frac{t\ln[(t+B)/(A+B)]}{cB+\theta[t(s+\log_\beta(C_*(A+B)))+t_1-Z]}
       \chi((A+B)/w0)\right]dB+o(1).
 \tag{M}
 \]
Conditional signed Hessian bound as in the earlier center-motion estimate: set x=B/A,y=t/A,m'=t1/A,z'=Z/A, means (1,A1/A,0), squared variance sum ≤C/A. Numerator y ln[(x+y)/(x+1)] and first two derivatives ≤C/(1+x); denominator in A units ≥c'(x+a) with normalized derivatives bounded (bounded negative log offset log_\beta C_* absorbed by s≫1). Hessian ≤C/[(1+x)(x+a)], conditional signed mean times A bounded by same because numerator vanishes at mean and first Taylor terms center. Total integral O(l), no EA or E A1 needed. Power tails of packet norm permit removal of large A/gap cutoff, cost O(l times tail); remove B lower via x≤dmin, upper via x≥dmax/A after A≤l^{C/2}, same Hessian. For denominator replacement use base \(x+\delta y,\ \delta=4s/L\). Difference Hessian bound gains factor \(\min(1,a+C\theta(1+\ln A+\ln(1+x)+A1/A)/(x+\delta))\). Integrated x≤1 conditional bound ≤\(Ca\ln(1/a)+C\ln(1+(1+\ln A+A1/A)/l)\), tending to zero dominated by logarithmic packet norm moment; x≥1 bound by C/x² and pointwise conv. Hence reference denominator c(B+δ t) gives same integral o(1), and Lθ→π. Apply lazy harmonic/reference note center-motion integral:
 \[
 \boxed{L³ EM_\alpha=2K[l-\log_\beta l-\log_\beta(4(\alpha-2))]
      -2c_*\mathcal H/\ln\beta+o(1).}
 \]

## 4. Actual D transfer (centered Jensen normalization essential)

Exact \(\rho=1-\lambda+\lambda\cos\theta\), \(\phi(z)=z-1-\ln z\), \(D_\alpha=E\phi(S^U/(\rho S))\). On rare bin split winner and other roots, \(S^U=\rho S+X_w+X_b\), with conditionally independent centered deviations. Uniform compact positive full ratio and averaged ratio imply 
 \[
 |D_\alpha-E_w\phi(1+X_w/(\rho S))|\le C\operatorname{Var}(X_b|C_T)/S²
 \]
by centered Taylor over independent other marks. On quantitative background good events other max weight /W0≤L^-1 and total /W0 bounded; high x≥log_\betaW0−C_1l sine child weights O(a), lower p² negligible. Exact held sine correction included in expectation \(\rho\); upper variance ≤\(C d_j²(a²L^{-1}+L^{-C_1})\). Normalize by \((a+d_j)²/a²\) and use true S≥c(a+d_j); background error polynomial L-small even for d_j≤polylog. On rare-kernel exceptions, same shape bound gives normalized conditional **D** polynomial ≤Cw0², and winner-only Jensen similarly, so truncate errors; cannot use an uncentered fresh log test at this normalization.

Ideal old/fresh pair
 \(S^*=cB+\theta[k A+A_1], T^*=cB+\theta[k t+t_1-Z]\),
 k=s+log_\beta(C_*(A+B)), ET*=S*. True centered winner \(X_w/a\) approximates \((T^*-S^*)/a\) at arbitrary polylog accuracy (exact held-child mean \(\rho S_w\), shift \(1-\rho=O(L^{-2})\) on winner O(a polylog), negligible), and S/(a+d_j) tracks ideal. Let \(z=(a+d_j)X_w/(a\rho S)\). Normalized test \((a+d_j)^2/a²\,\phi(1+(a/(a+d_j))z)\) has derivative \(z/[1+(a/(a+d_j))z]\); polynomial Lipschitz on bounded normalized z and compact ratio, avoiding exponential d_j/a blowup. Same angular depth truncation/strong metric as in §3. Per-bin multiplier \(L³(d_j/L²)a²/(a+d_j)^2\le C l\), O(l) bins with arbitrary rate vanish. Ideal harmonic Jensen \(j_k(P,x)=\ln(x+kA+A1)-E\ln(x+kt+t1-Z)\) at x=cB/θ. Thus
 \[
 L³ ED_\alpha=c_* L\int_{\mathcal I_N} E[j_{s+\log_\beta(C_*(A+B))}(P,cB/\theta)\chi((A+B)/w0)]\,dB+o(1).
 \tag{D}
 \]
Remove cutoffs: harmonic bounds \(0≤j_k≤C k²A/(x+kA)^2,\ |\partial_k j_k|\le CkA/(x+kA)^2\) as in reference, from bounded ratio and covariance of finite packet marks. With \(x=cB/\theta\), \(K_A=s+C(1+\ln A)\), integrate x≤A K_A via j≤C/A, above via \(k_x\le C(K_A+\ln(x/(AK_A)))\); conditional integral ≤C K_A. Hence large A/gap tails negligible by logarithmic moment and power tails (choose cutoffs). For A≤l^{C/2}, excluded upper B≥w0/2 or dmax gives x≥cLw0/2 or cLdmax, integral polynomial small; lower B≤dmin gives x≤C l^{1-B}, negligible. Replace k_x by \(k_{\rm ref}=s+\log_\beta(C_* A)\): put x=sAy; integrated derivative bound \(C(k/s)/(y+k/s)^2\), multiply parameter difference \(\log_\beta(1+\theta s y/c)\). This tends to zero pointwise; uniform integrable bound \(C(1+\ln A+\ln(1+y))\ln(1+y)/(1+y)^2\), since k/s bounded below and θs≤1 for large N. Thus D integral equals \(4c_*\int E j_{k_{\rm ref}}(P,x)dx+o(1)\).
Apply exact lazy harmonic finite-part reference:
 \[
 \boxed{L³ ED_\alpha=2K[(\alpha-2)l-\log_\beta l-\log_\beta(\alpha-2)-\bar\gamma+\log_\beta C_*]
      -2c_*\mathcal H/\ln\beta+o(1).}
 \]
This retains whole harmonic weighted packet; no expectation of unbounded A1 or A1/A used. Cancel M−D:
 \(L³E(M_\alpha-D_\alpha)=2K[(3-\alpha)l+\bar\gamma-\log_\beta C_*- \log_\beta4]+o(1)\).
Together with \(\ln\rho=-K/L²+2K\alpha l/L³+o(L^{-3})\), full speed only requires actual trim limit, handled independently by Thin. All transfer estimates over actual stationary shape, rather than just reference observation. Independent audit required. 
