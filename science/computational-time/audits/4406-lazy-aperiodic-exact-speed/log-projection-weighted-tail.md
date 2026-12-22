# Lazy actual log projection, weighted stopping tails and inverse-log UI

December 22, 2026. Assumptions: fixed \(\beta>1\), \(0<\lambda<1\); singleton hold at 0 with probability \(1-\lambda\), independently otherwise original nonempty bounded symmetric two-level family of means \(1/(2\beta),\beta/2\). Set \(d=\ln\beta,L=\log_\beta N,l=\log_\beta L,a=l/L,\kappa=\pi^2/2,K=\lambda\kappa\). Assume separate stationary shape/regeneration and bounded-width speed \(v_N=-K/L^2+O(l/L^3)\). Lazy kernel subordination and spectral corrections in [quantitative-profile-phase.md](quantitative-profile-phase.md). No use of a local wave classification to obtain the following broad projection estimates.

## 1. Actual uncut sine positivity and conditional marks

Use narrow \(h=\log_\beta(C_*W/(NL^2)),\theta=\pi/(L+\alpha l)\), fixed \(C_*>0,\alpha>2\); broad \(h_P=\log_\beta W-L-P,\theta_P=\pi/(L+2P)\). \(G=\sum p_x \sin[\theta(x-h)]\), \(S=WG\), \(p_x=\beta^x/W\). For broad Pad \(P\in[A_0l,L]\), \(G_P\ge cP/L\), narrow \(G_n\ge c a\). Indeed weight below narrow h+l ≤\(C_*/L\), all remaining x≤log_\beta W have sine lower gap \(\min(l,(\alpha-2)l+\log_\beta C_*)\theta\), and negative sine weighted mass ≤\(C N\beta^h\theta/W=C/L³\). Broad low tail ≤\(\beta^{-P/2}\), positive margin P/2 and negative ≤\(C\beta^{-P}\theta\). Same for candidate clouds ≤MN in own frame. Holding children move by at most one, so truncated positive weighted sine \(\beta^x\sin(\theta(x-h))\) monotone up to candidate max (upper margin≫1), and selecting top N gives at least one child per parent in rank comparison. Therefore old-frame candidate and selected projection ratios in \([c,C]\) uniformly; own center shift bounded because raw ratios in \([\beta^{-1},M\beta]\) and \(|\delta h|\le C\), changing raw sine by O(Wθ)=o(WG). This also covers intermediate clouds during trim (sandwich between candidate/selected positive truncated sums, own shifts bounded). All logs integrable at fixed N.

For each parent let \(Y=\sum_c\beta^{\delta_c}\), \(Z=\sum_c\delta_c\beta^{\delta_c}\), \(I=1\) for the hold family. Exact old-frame fresh sine mark is
 \[
 Y s\cos\theta+Z c\sin\theta+I s(1-\cos\theta),\quad s=\sin(\theta(x-h)),\quad c=\cos(\theta(x-h)).
 \]
The cosine mark is \(Y c\cos\theta-Z s\sin\theta+I c(1-\cos\theta)\). Expectations are \(\rho s,\rho c\), \(\rho=1-\lambda+\lambda\cos\theta\). Here \(EY=1,EZ=0,\operatorname{Var}Y>0\), since bright family occurs positively and has Y≥β. At high positive sine \(s\gg\theta\), reverse L² triangle gives
 \[
 \sqrt{\operatorname{Var}(\text{sine mark})}
 \ge s\cos\theta\sqrt{\operatorname{Var}Y}-|\sin\theta|\sqrt{\operatorname{Var}Z}
       -s|1-\cos\theta|\sqrt{\operatorname{Var}I}\ge c s.
 \]
Upper variance ≤\(C(s^2+\theta^2)\). Thus all conditional variance bounds of positive projection hold without any twin covariance or parity assumption. In particular with \(P_2=\sum p_x^2\) and \(D_\theta=\ln\rho-E\ln U_\theta\), \(D_\theta\asymp \operatorname{Var}(U_\theta)\) for candidate old sine ratio \(U_\theta\); broad
 \[
 V_P:=\sum p_x²s_x²/G_P²\le C(D_P+\eta_N),\qquad
 P_2/G_P²\le C(L/P)^2(D_P+\eta_N)
 \]
with exponential \(\eta_N\le CL²/N\) due to tiny squared weight below h_P+P/2. Narrow likewise \(P_2/G_n²\le C a^{-2}(D_n+\eta_N')\), threshold h+l. At stationarity raw ratio Jensen gives \(EP_2=O(L^{-2})\) because unselected \(-E\ln U\ge cP_2\), selected raw ratio R≤U, and \(E\ln R=v_N\).

## 2. Actual fine-order broad/narrow bounds and ordinary inverse tail

Use \(V_s,V_c\) candidate old sine/cosine normalized by W; \(u=\ln U\) raw candidate ratio log. The realized projected log identity is
 \[
 v_N=\ln\rho-ED_\theta+EM_\theta-EQ_\theta.
 \]
As before \(M_\theta=\ln(S_U^{new}/S_U^{old})=-\theta u V_c/(\ln\beta\,V_s)+O(\theta²u²/G²)\), uniformly by rotation. Bounded ratio moments \(E u²,|Eu|\le CP_2\), conditional variance \(V_c\le C P_2\), exact \(EV_c=\rho C\), \(E(V_s/G)=\rho\). Cauchy-Schwarz conditional signed estimate:
 \[
 |EM_\theta\mid C|\le C\theta (P_2+\sqrt{P_2 D_\theta})/G+C\theta²P_2/G².
 \]
Here notation \(|EM_\theta\mid C|\) means absolute conditional mean, not conditional mean of absolute value. Also \(E[M_\theta²\mid C]\le C\theta²P_2/G²\).
Trim derivative removing weights is exactly \(\sin[\theta(x-h(W_*))]-(\theta/\ln\beta) C_*\). Its negative part occurs only below h+constant (choose lower-margin constant >\(2/\ln\beta+2\)), bounded by \(C\theta(1+|x-h|)\). Hence \((Q_\theta)_-\le C\theta N\beta^h/(WG)\). Broad \(O(\beta^{-P}/P)\), narrow \(O(L^{-3}/G_n)\).

For all deterministic \(P=tL\in[A_0l,L]\), \(|G_n-G_P|\le Ct\) by linear angle comparison and tiny tail, so \(G_P\ge c(G_n+t)\). The eigenvalue-speed gap \(|\ln\rho_P-v_N|\le CP/L³\), constants independent of A0 above a fixed threshold. In signed M bound mixed/remainder are \(C(P^{-1}+P^{-2})ED_P+o(L^{-5})\), absorb into log identity; retain first term to obtain
 \[
 ED_P\le C[t/L²+L^{-1}E(P_2/(G_n+t))].
 \]
Set F(s)=L² E[P_2 1_{G_n\le s}], monotone, F(1)≤C. On \(G_n\le t\), \(G_P\le Ct\) makes \(P_2\le C(D_P+\eta_N)\), so
 \(F(t)\le Ct+(C/L)\int dF(s)/(s+t)\).
If \(M_N=\sup_{t\ge A_0a} F(t)/t\), Stieltjes integral ≤\(CM_N(1+\ln L)\): split integral at A0a and use F(s)≤M_N A0a below, ≤M_N s above. Divide by t; choose A0 so \(C(1+\ln L)/(A_0l)\le1/2\). Then
 \[
 F(t)\le Ct\ (t\ge A_0a),\quad E(P_2/G_n)\le C l/L²,\quad ED_{A_0l}\le C l/L³.
 \]
Floor and Stieltjes integration justify the middle inequality. For narrow high positions \(x\ge\log_\beta W-C_1l\), \(s_n\asymp a\), \(s_P\asymp A_0a\) and G_n,G_P comparable, remaining \(p_x\le L^{-C_1}\). Thus narrow variance upper transfers \(ED_n=O(l/L³)\) by \(V_n\le C V_P+\) tiny. Same signed M estimates and broad negative trim bound give \(E|E(M_P|C)|+E|Q_P|=O(l/L³)\), and \(E M_P²\le C ED_P/P²\).

Broad telescope over \(T=\lfloor bL²\rfloor\) with fixed b: \(Z_t=\ln S_t-t\ln\rho_P\) is martingale plus finite variation with summed variance and expected absolute variation ≤C b a. Chebyshev/Markov yield \(P(S_T/S_0<e^{-Kb}/2)\le C b a\), uniformly \(b\in[a^\nu,1]\) for each fixed \(\nu>0\) and sufficiently large L (rounding O(L^-2)). On no upper hit of H=ceil(log_\beta W+P), actual terminal raw ≤old killed strip raw + lower leakage. Expected upper ≤C W G_P at fixed b (spectral survival), hence \(P(G_P<s)\le C(s+a)\); transfer to narrow and ordinary by comparison O(a). Floor yields \(E G_n^{-1}=O(l)\). Narrow negative Q bound integrable \(O(l/L³)\); log identity then \(E|Q_n|=O(l/L³)\), and previous signed bound gives \(E|E(M_n|C)|=O(l/L³)\).
Ordinary profile sharpening by using cutoff \(C a\) in the integrated compact smoothing from previous note yields \(O(L^{-3/5}(\ln L)^{3/2})\). Fourier Haar discrepancy previous note valid with weaker O(L^-1/2) already. No leading local wave assumed for these estimates.

## 3. Small-time inverse-log uniform integrability (actual stationary shape)

Transfer deepest-static-saturation §4 with explicit lazy kernel bounds. Let J denote uncut broad G_P (P=A0l, so J≥ca, \(P(J<s)\le C(s+a)\)), \(|G_n-J|\le Ca\). Then \(E J^{-2}\le C/a\) by layer cake. Fix t∈[a,δ0], \(b=t^\nu,\ 0<\nu<1/2,\ T=\lfloor b L²\rfloor\). Use old lower wall near \(\log_\beta W-L-A_0l\) and upper \(H=\lceil\log_\beta W+\log_\beta(1/t)+l/2\rceil\). Probability any upper hit ≤\(tL^{-1/2}\), and expected normalized low-crossing leakage ≤\(CL^{2-A_0}\). The clipped initial sine for this strip is ≤CJ uniformly because its endpoints differ from broad by O(l), which is absorbable into J≥ca. Killed survival at time T≤C b^-1/2 times initial sine by half-line survival bound at closer wall. The mean of killed terminal raw \(Y/W\) is ≤\(C b^{-1/2}J\).
Conditional variance ≤\(C(\beta^H/W)\ln L/T\): early times s≤T/2 use remaining survival from upper gap d bounded \(C(d+1)/\sqrt T\), integrated upper-killed expected visits ≤\(2d W\beta^{-x}/\lambda\). Late times s≥T/2 use lazy reflected point bound uniformly from any initial position to endpoint gap d, ≤\(C(d+1)/T\), and remaining survival square sum ≤\(C(d+1)^2\ln L\). Summing β^-d(d+1)^3 and independent-family variance proves claimed bound. Thus \(\operatorname{Var}(Y/W)\le C \ln L/(t b L^{3/2})\).
If J_T≤t but S_T/S_0≥c_b=e^-Kb/2, then R≥c_b J_0/t. For small δ0 the killed mean ≤\(c_b J_0/(4t)\) since tb^-1/2→0. Use conditional Chebyshev and Markov on leakage to bound event, then average using \(E J^{-2}\le C/a\), \(E J^{-1}=O(l)\):
 \[
 P(J\le t)\le C b a+C t L^{-1/2}+ C t^2 E J^{-2}\ln L/(t b L^{3/2})
                  + C t L^{2-A_0}E J^{-1}
 \le C a t^\nu + C L^{-1/2}t^{1-\nu}.
 \]
Stationarity used at terminal. Constants uniform small t. Transfer to G_n and ordinary central J by O(a) compare; for s≥ca get same bound. Layer cake of \(s^{-1}(1+\ln(1/s))^m\) for any fixed m gives bound for small s of order \(C[a^\nu+L^{-1/2}a^{-\nu}](1+l)^m=o(1)\), including endpoint; deterministic floor excludes below ca. By ordinary projection probability limit π/4, these inverse-log families are UI and means converge to ordinary value. In particular tiny-initial \(J\le C a\) probability \(O(a^{1+\nu}+L^{-1/2}a^{1-\nu})=o(1/(Ll))\) at ν=1/4.

## 4. Weighted large-Wrel stopping tails (actual, conditional signed)

Take broad P=A0l and centered Z_t above, T=floor(bL²) fixed. Martingale second moment and variation budget O(a). Starting at τ=0, stop and create next anchor at first crossing \(|Z_t-Z_\tau|\ge1\), excluding T. Each extra anchor charges either variation at least 1/2 or martingale squared increment at least 1/4. Optional orthogonality over bounded stopping intervals gives \(E\#\mathrm{extra}=O(a)\); consequently \(E\sum_\tau G_P(C_\tau)^{-1}=O(l)\) (initial expectation O(1) even, each extra ≤C/a). Between anchors S bounded ratio by construction plus deterministic \(\rho_P\)-drift over T. Thus W lies in \([c_bS_\tau,C_b S_\tau/a]\). Set conditional upper kill H above log_\beta of this upper raw mass by fixed constant. All selected labels during interval lie in full killed forest launched at τ. Split W into O(l) geometric bins [W_j,β W_j). On bin and Wrel>r0, every particle x≤K_j=floor(log_\beta(β W_j/r0)), and \(P_2/G_P=\sum\beta^{2x}/(WS)\le\sum_{killed,x\le K_j}\beta^{2x}/(c W_j S_\tau)\). Integrated conditional expected visits ≤\(2(H-x)W_\tau\beta^{-x}/\lambda\). Geometric sum \(\sum_{x\le K_j}\beta^x(H-x)\le C_\beta\beta^{K_j}(H-K_j+1)\), so conditional bound per bin \(C G_P(C_\tau)^{-1}(l+\ln r0)/r0\). Sum bins, anchors, and divide by T using stationarity:
 \[
 L² E[P_2/G_n;\,Wrel>r0]\le C l²(l+\ln r0)/r0 .
 \]
Here broad/narrow comparable pointwise. No unweighted large-mass probability substituted for weighted tail; arbitrary polylog removal valid.

These arguments establish all broad projector/phase and stopping/inverse-log prerequisites for constant-order transfer. Subsequent actual M/D/Q proof uses direct central lower, sensitive terminal bound and the quantitative adaptive kernels. 

Audit wording clarification (December 22, 2026): all global inverse-log moments/UI in §3 refer only to strictly positive narrow and broad padded projections. The unpadded ordinary sine J_unpad may be negative or smaller than deterministic floor; comparison gives its tiny-J probability and tails above a fixed multiple of a, not a global inverse moment for J_unpad. All direct-central and trim arguments use only that tiny-start probability plus strictly positive narrow G.
