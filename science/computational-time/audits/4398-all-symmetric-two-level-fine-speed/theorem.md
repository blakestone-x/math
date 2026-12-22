# Exact fine speed throughout the bounded nonempty symmetric two-level boundary class

Dec22 generalization from the completed two-twin speed proof. This is a dependency-transfer theorem with explicit recalculation of the local waveform and every base-dependent constant. It is NOT a claim about nonzero ballistic boundary drift, unbounded families, nonlattice increments, general multilevel laws, branching Brownian motion, or external priority.

## Theorem and maximal class covered

Fix β>1. Each particle independently has a random finite family with counts (B,D) of children at integer displacements +1,−1, satisfying
 \[
 1\le B+D\le M<\infty,\qquad
 EB=\frac1{2β},\qquad ED=\fracβ2 .
 \tag{A}
 \]
Retain N rightmost children each generation. Put \(d=\ln β,\ L=\log_βN,\ l=\log_βL,\ κ=π²/2\). Let \(v_N\) be the speed in physical positions d times integer coordinates (so \(v_N=d\,v_N^\mathrm{int}\)). Define the unrestricted integer derivative martingale limit \(\mathscr D=\lim_n\sum(-X_v)\beta^{X_v}\) with this normalization. Its microscopic single-entrant log reward has expansion
 \[
 E\ln(1+s\mathscr D)=s\log_β(1/s)+s\gamma(\log_β(1/s))
       +O(s²(1+\log_β(1/s))²),\quad s\downarrow0,
 \]
for continuous period-one γ, and \(\barγ=\int_0^1γ\).

Define the explicit base-dependent constants
 \[
 C_β=\frac{π² β²}{(\beta-1)^2(\beta+1)},\qquad
 g_β=\frac{\beta²+1}{\beta²-1}-\frac12-\frac1{\lnβ}.
 \]
Then the exact fine speed formula is
 \[
 \boxed{\ v_N=-\fracκ{L²}+\frac{6κ l}{L³}
     +\frac{2κ}{L³}[\barγ-\log_β(4C_β)-g_β]+o(L^{-3}).\ }
 \tag{G}
 \]
Equivalently \(\sqrt{κ/(-v_N)}=L+3l+\barγ-\log_β(4C_β)-g_β+o(1)\).

In particular for β=2, **any** bounded nonempty ±1 law with EB=1/4, ED=1 has the exact formula established for the twins (C_2=4π²/3, g_2=7/6−1/ln2). No additional sibling-correlation, common raw-mark law, extra bright child, finite reachable state, or nonzero higher-moment condition is required. For comparing two laws at the same fixed β, actual scaled speed difference equals \(2κ(\barγ_1-\barγ_2)\); strict sign/certified gap is a separate microscopic comparison (proved for the explicit twins only).

This class is exactly the bounded nonempty two-level integer ±1 laws whose right-going boundary tilt has zero ballistic velocity and centered tilted step, with a positive tilt: for means b=EB,d_-=ED>0, log moment ψ(s)=ln(b e^s+d_-e^{-s}), centered positive tilt at s=lnβ requires bβ=d_-/β, and ψ(s)=0 requires both equal 1/2, equivalent to (A), or b d_-=1/4 and d_->b. For other means the centered physical tilted walk after subtracting ballistic drift is asymmetric and this proof does not address it. β>1 fixed, no assertion of uniformity as β→1 or M→∞.

## 1. Generic boundary, stationarity and microscopic periodic coefficient

From (A), expected tilted additive weight is 1, step counts after β^X weighting have probabilities 1/2 each, tilted SSRW in integer coordinates, physical variance d², expected family size cosh d>1. Nonempty bounded offspring imply all moments required in Mallein terminal upper/lower (arXiv:1605.08292, Lemma 4.2 and Theorem 4.1) and speed leading/finite third moment width criterion (Mallein 1503.03762; repo 4285) hold. In particular
 \(v_N=-κ/(L+3l+O(1))²=-κ/L²+6κ l/L³+O(L^-3)\).
Natural-log width conversion uses lnN=dL and 3lnlnN=3d l+O(1). This is input bounded remainder, not the final constant.

Stationary common-parity relative law exists and is unique by the explicit regeneration proof in pinned 4327/general-two-level.md. For clarity: if some support family has ≥2 bright or pure ≥2 dark, prescribe that family for all parents each generation; the leading level multiplicity doubles until N. Otherwise all bright-bearing families have at most one bright, all dark-only families singleton dark. Since EB<1 there is singleton dark support; since total expected family>1 there is mixed bright+dark family. Starting top multiplicity m, prescribe mixed for tops, singleton dark for others: next top at F+1 with m, and at least min(m,N−m) siblings at F−1 (other parents initially ≤F−2 by common parity). Then prescribe singleton dark to new top, mixed to those siblings and singleton dark to remainder; next top at F with ≥min(2m,N). Repeat. This gives uniform positive probability at fixed N to all ties after O(logN), and from ties one can preserve ties over full blocks. Thus positive regenerative stationary chain even if relative state space countable. Bounded front increments give stationary mean speed. No need for finite-state rank bound of the twins.

Raw one-family multiplier Y=βB+D/β has mean1, in [β^-1,Mβ], variance σ²>0 because EB>0 and any bright child contributes β>1. Signed mark Z=βB−D/β has EZ=0, bounded. Independent-parent variance formulas hold for weighted sums; no conditional identity E[Z|Y]=Y−1 assumed.

For the derivative reward expansion, reproduce 4331 without its comparison last paragraph. For upper kill H, harmonic martingale \(D_n^H=\sum_{\rm paths<H}\beta^X(H-X)\) has mean H by centered tilted walk, uniformly bounded second moment ≤H²+Cβ^H: parent variance of harmonic child sum ≤C β^{2x}(1+H−x)², expected integrated visits at x<H ≤2(H−x)β^{-x}, sum geometric in H−x. Hence L² limit for fixed H. These killed limits increase in H. Full additive martingale W_n→0 a.s. even by elementary argument: for each fixed upper barrier H, killed raw mass is nonnegative supermart whose expectation is tilted survival→0, hence tends0 a.s.; full global max finite a.s. by P(ever hits H)≤β^-H. On no contact H, killed raw equals full. Likewise on that event harmonic killed derivative limit is limit of H W_n+∑(−X)β^X, hence equals full derivative limit. Thus positive finite \(\mathscr D\) a.s. from monotonicity and no sufficiently high contact. Positivity at least positive probability because E D_\infty^H=H>0; branch decomposition after time1, nonempty family and P(B+D≥2)>0, give P(\mathscr D=0)=p=Ep^{B+D}, hence p=0. Recursive decomposition holds because each child's full additive martingale vanishes and there are finitely many families.

Upper tail \(P(\mathscr D>x)≤C/x\) by choosing H=floor(log_β x), comparing killed martingale 2nd moment and global hit probability. For φ(s)=E e^-s\mathscr D, choose H=floor(log_β(1/s)); inequalities 1−exp(−z)≥z−z²/2 and ≤z and equality to killed limit on no hit yield
 \((1-\phi(s))/s-\log_β(1/s)=O(1)\).
Fixed-point child union recursion
 \(p(s)=\frac1{2β}p(\beta s)+\fracβ2 p(s/\beta)-e(s)\), \(p=1-\phi\), \(0≤e≤Cs²(1+\log_β(1/s))²\),
 by bounded-family pair products. Dividing by s and removing affine log_β(1/s) yields simple symmetric dyadic (now β-adic) second difference. At s=β^{-n-z}, z∈[0,1], second difference O((n+1)²β^-n), uniform. Boundedness forces limiting first difference zero, summing twice gives uniform limiting continuous period-one β_fun(z) with remainder O((n+1)²β^-n). Integral \(\ln(1+x)=\int e^{-u}(1-e^{-ux})du/u\) and dominated expansion gives \(\gamma(z)=\int e^{-u}[\beta_\mathrm{fun}(z-\log_βu)-\log_βu]du\), error stated in theorem. This proof needs no family-operator order except for twin comparison.

## 2. Terminal packet and entropy identities transfer with explicit constants

The leading sine/raw ratio/Haar/mass tightness and general reach theorem have already been proved for (A) in 4327/general-two-level.md. Stationary participation \(E P_2=O(L^-2)\) and raw trim expectation O(L^-2) follow from bounded ratio \(\beta^{-1}≤R≤U≤Mβ\), Var(U|cloud)=σ²P2 and curvature of −log, exact speed identity: \(D=-E\ln U≥cP2\) and log trim≥c raw trim. Constants may depend on law. The stronger stationary tail \(P(\log_β Wrel>C l)≤O(l L^{-p})\) for any fixed p follows exactly the 4318 short-block contraction proof using (A): high mass success (thinned bin, pair estimate, tilted kernel) and uniform top amplification lower displacement −O(l) hold with β weights and family M, as explicitly reconstructed in 4327. Iterate conditional \(Y_\mathrm{next}≤(3/4)Y+C l\) over O(l) blocks from Y≤L, increasing amplification constants to achieve arbitrary polynomial-failure exponent. This is the strong Y input for uniform adaptive windows.

4324 single-root terminal constant generalizes by replacing 2 with β: \(g_{r,n}=\beta^rP(M_n≥r)\), parity sum \(V_r=\sum_{n≡r}g_{r,n}\). Mallein gives upper \(g≤C(1+r+\ln(n+1))/(n+1)^{3/2}\), lower for n∈[C r²,2Cr²] compatible parity, hence \(\liminf V_r>0\); tilt Chernoff and early split imply V_r=o(r). Independent union recursion \(g_{r,n}=(g_{r-1,n-1}+g_{r+1,n-1})/2-e,\ e≥0,\ e≤C\beta^{-r}(g_{r-1,n-1}+g_{r+1,n-1})\) follows from (A), bounded children and each g≤1. Convexity after time summation gives finite D=\(\lim V_r>0\), and \(V_r-D=O((r+1)\beta^{-r})\). Terminal seam marking, parity exit coefficient \(2/L²\), conditional success intensity and exact-grid extraction use unchanged SSRW kernels and β^{-j-K} factors, yielding \(Q=Wrel/L²⇒E β^U\), E Exp(κD), U uniform[0,2], independent. This statement is for each law; no general D ordering.

4351 terminal weighted packet convergence and stronger-gap lemma transfer: stopping-line count expectation β^{-height}; MRCA pair bound with β^{-gap} geometric sums; \(\mathcal W_\mathrm{gap}\le C_q[(1+r)\beta^{-r}+(1+r)^q\beta^{-qr}]\). Uniform fractional moment of unrestricted weighted absolute displacement relies only on upper-kill harmonic \(H-S_n\), with probability global hit ≤β^-H, giving uniform \(P(Z_n>y)≤C(1+\ln y)/y\). All tail truncation and packet power-tail proofs same. Limiting overshoot J even with \(P(J≥2k)=β^{-2k}\), independent tip-centered decoration μ; exact-tip occupation \(m_h=\beta^{-h}(V_h-\beta^{-2}V_{h+2})\), \(\beta^h m_h→(1-\beta^{-2})D\).

Entropy identity 4355/dyadic-identity.md generic with Y above, \(H(P)=E[\tilde A\ln\tilde A]-A\ln A\) conditional difference, bounded by C Var(tilde A)/A≤C, independent of EA. Unrestricted additive martingale telescope \(B\ln(1+1/B)\) grouped by exact tip and B=β^{H+u}, H→∞, gives
 \[
 (1-\beta^{-2})D \sum_{k\in\mathbb Z}\beta^{u-k}E j(P,\beta^{u-k})=1 .
 \]
Uniform occupation raw tail proof unchanged (time truncate ≤y^{2/3}, Mallein delay tail, weighted packet β^{-r} coupling). Negative-height occupation \(\sum P(M_n≥h)≤C(1+|h|)\beta^{-2h/3}\) by same terminal bound after n≈β^{-2h/3}. Therefore dominated convergence and periodic integration yield
 \(EH=\lnβ/[(1-\beta^{-2})D]\).
Define adaptive intensity \(c=(1-\beta^{-2})κ D/(2\lnβ)\), so c EH=κ/2. Peano entropy phase neutrality proof periodizes \(\sigma((u-m)\lnβ)\), whose Fourier coefficients \(\pi\xi/(\lnβ\sinh π\xi)\), \(\xi=2π n/\lnβ\), nonzero; thus same Haar for background entropy measure and its derivative-weighted counterpart. These generic identities replace constants 3D/4 and 3κD/(8ln2) everywhere.

## 3. Recalculate the exact local two-cycle and phase-weighted trim (base-dependent essential)

The raw weighted-tail summation-by-parts trim functional has factor 1−β⁻¹ instead of 1/2; this changes bounds by a fixed positive factor, while the exact centroid is recalculated below. The deterministic mean count obstacle is now
 \( \mathcal F H(x)=\min(1,H(x-1)/(2β)+β H(x+1)/2)\).
In tilted tails u(x)=β^x H(x) it is \(\min(β^x,Pu(x))\) with the SAME averaging P. Its invariant period-two classification / no escape / slope proof transfers as follows. Stationary local limits have finite expected curvature from E raw trim O(L^-2), exactly as 4345 with weighted geometric factor β; Liouville d(x) sublinear proof uses only simple walk and clipping. Nonzero tails proper; zero escape excluded by 4348 strip rank killed forest and quantile growth, all geometric β tails and family bounds generalize (4327 growth already). Minimum upper tightness from raw trim lower \(Er_\mathrm{trim}|cloud ≥Nβ^{m-1}(EJ-1)/W\) (EJ=cosh d). No finite width moment needed for quantile argument: one-sided width increment≤2 and truncated stationary equality proves integrable min increments, as 4345.

Compute exact proper parity two-cycle explicitly. Let even phase min0, odd min1 (min can fall at most1 in either direction of two-cycle, so parity forces gap1; translate and phase swap). Put q=β^-2, b=1/(2β), \(\delta=\beta/2\). Nonminimum count equations \(E_j=b O_{j-1}+\delta O_j\), \(O_j=b E_j+\delta E_{j+1}\) for j≥1, elimination repeated root q since 2bδ=1/2. Therefore, with parameters A_0,B_0 (not packet mass),
 \[
 E_j=(A_0+B_0j)q^j\ (j\ge1),\quad
 O_j=\beta^{-1}(A_0+B_0j+B_0/2)q^j\ (j\ge0),
 \]
 \(O_0\) determined by E1 equation. Normalize odd sum:
 \(A_0=\beta(1-q)-B_0(1+q)/[2(1-q)]\).
Normalize even sum:
 \(E_0=1-\beta^{-1}-B_0/[2(\beta²-1)]\).
Odd min1 retention requires after eliminating dark children of E0 at −1, available remaining mass \(\cosh d-\delta E_0≥1\), i.e. \(0<E_0≤(1-\beta^{-1})²\). Conversely these bounds make all nonminimum masses positive and exactly sufficient clipped mass at each minimum; even entering min0 clips \(\cosh d-1\) at0, odd entering min1 discards all lower dark at−1 then clips residue \(\cosh d-1-\delta E_0\) at1. Thus every such parameter is an orbit. Writing interior tilted point count slope s_w=B_0/2 and affine zero −r with r=A_0/s_w, admissible slopes after min0 translation:
 \(s_\min=(\beta²-1)(\beta-1)/\beta²,\quad s_\min≤s_w<\beta s_\min\).
Translated slopes multiply by β^m.

Slope matching 4349: with c=floor(log_β(W/(NL²))), ξ=W/(Nβ^c L²), parity-resolved weighted initial tails have limiting total factors \(C_e=1/(1-\beta^{-2})\), \(C_o=\beta^{-1}/(1-\beta^{-2})\) multiplying stationary sine density. This follows by summing geometric β^{x-y} over even/odd offsets. In upper and lower short diffusive heat comparisons, parity-resolved exit kernel still factor2, pair average initial factors have sum \(C_e+C_o\). Limiting pair-averaged tails of a proper affine point wave likewise have slope \(s_w(C_e+C_o)/2\). Thus ratio of the two multiplicative factors cancels exactly in 4349 upper/lower slope matching, yielding \(s_w=\pi²\xi\) for every subsequential limit. The safe lower subsolution uses clipping threshold β^x instead of 2^x, still dominates any linear bound at large x; Hoeffding noise magnified β^{L/4}=N^{1/4}, vanishes. All other killed heat and frame mismatch estimates same. This fixes entire local wave law. Haar log_β ξ in [0,1], and phase equiprobability conditional ξ from deterministic swapping map and one-step raw ratio→1.

Therefore \(m=\lfloor\log_β(C_β\xi)\rfloor,\ f=\{\log_β(C_β\xi)\}\), smaller min c+m, effective slope s_w=β^m s_min β^f with \(C_β=π²/s_\min\). Extrapolated zero relative c+m is −r(f), where
 \(r(f)=\beta/(\beta-1)\,\beta^{-f}-(\beta²+1)/(\beta²-1)\).
Old linear mass center \(h=\log_β(C_β W/(NL²))=c+m+f\).
The two-phase weighted trim flux in min0 frame, even→odd, is
 \(T_e=\beta(\cosh d-1)+(1-\beta²)E_0/2\),
 and odd→even \(T_o=\cosh d-1\). Substitute E0 to get total \(T_e+T_o=B_0/4=s_w/2\). Total position-weighted trim moment in min0 frame:
 \(M_e=\beta(\cosh d-1)-(1+\beta²)E_0/2\), because at−1 negative weighted E0/2 and at+1 positive residue; M_o=0. Substitution gives \(M_e/(B_0/4)=-r\) (evaluate \(−2\beta(1-q)/B_0+(\beta²+1)/(\beta²-1)\)). Therefore centroid relative original linear h is
 \(g(f)=(\beta²+1)/(\beta²-1)-[\beta/(\beta-1)]\beta^{-f}-f\).
In stationary phase mixture, total two scaled raw trim weights sum κ, each phase probability1/2 conditional f, so phase mean trim \(κ/2\); weighted first position moment phase mean \((κ/2)g(f)\). Haar average gives \(g_β\) as stated (∫β^-f df=(1−β^-1)/lnβ). This replaces every explicit base2 waveform constant in the final trim and frame. Leading trim half, marked Jensen half by speed identity, UI from 4350 transfer, remain identical κ/2. Boundary parameter seams Haar-null; strict clipping at nonjunctions gives actual cutoff convergence (not just measure convergence).

## 4. Genericity of quantitative finite-N transfer estimates

Here is the proof-substitution ledger for all actual constant-order component arguments, to avoid assuming a generic model solely by analogy.

* **Positive sine/ratios and variance lower.** In any of narrow h(W)=log_β(C_βW/(NL²)), θ=π/(L+αl) and broad h_P=log_β W−L−P, θ_P=π/(L+2P), candidate locations ≤log_β W+1, raw ratio in [β^-1,Mβ]. Weighted mass below h0 relative W bounded by Nβ^{h0}/W, geometric negative sine ≤C θ Nβ^{h}/W. All weighted sine floor/positive ratio/derivative arguments unchanged with constants depending β,M. Actual moving projection derivative is \(\sin(\theta(x-h))-(\theta/\lnβ)C\). Uniform variance lower at high sine σ=s_i≥c l/L uses **no conditional mark relation**:
 \[
 \sqrt{\operatorname{Var}(Yσ\cosθ+Z\cos_i\sinθ)}
 \ge σ\cosθ \sqrt{\operatorname{Var}Y}-|\sinθ|\sqrt{\operatorname{Var}Z}
 \ge c_\mathrm{law} σ
 \]
for sufficiently large L since σ/θ≥c l and VarY>0. Likewise for broad σ≥cP/L with P≥A l. Low-location squared raw weights ≤Cβ^{-Kl}=CL^-K or exponentially N-small. Thus every use of E[Z|Y]=Y−1 in projected mark lower (positive log projection §§3,8, intermediate/deep rare saturation, etc.) is replaced verbatim by this variance bound. Other uses of EY=1,EZ=0 and bounded marks hold. No numerical twin family probability enters these inequalities. 

* **Self-consistent weighted tails and small-horizon inverse-G UI.** Positive log projection bounds survive with changed constants: \(ED_\theta\) broad stieltjes bootstrap depends on high-sine variance above, compact ratio log curvature, \(\theta\asymp1/L\), speed bounded width, and negative trim derivative \(O(\beta^{-P}/P)\). The exact inequality \(F(t)≤Ct+C/L \int dF(s)/(s+t)\), \(F=L²E[P2 1_{G≤t}]\), remains; choosing A0 large absorbs log term because l=(lnL)/lnβ. Thus F(t)≤Ct for t≥A0a, a=l/L, ED, EM, E|Q|=O(a/L²), E1/G=O(l), and variable small lookback improves inverse-log UI. In latter choose upper H=ceil(log_βW+log_β(1/t)+l/2), giving β^H/W≤C L^.5/t and hit probability tL^-.5, lower penalty W L^{2-A0}, upper halfline variance \(C(β^H/W)\ln L/(bL²)\), projection log martingale failure C b a. Choosing b=t^ρ yields P(G≤t)≤C a t^ρ+C L^-.5 t^{1-ρ}; deterministic floor ca leads all inverse-log UI by layer cake. All steps use unchanged tilted SSRW kernels. 

* **Adaptive terminal laws and quantitative rare kernel.** Narrow/wide lower walls L±(2K+B l), seam r≈C log_β l or 4l, delay M=l^C, spectral time T∼bL² and parity unchanged. Adaptive d and K=2ceil(log_β(W/d)/2)+2k. All errors β^{-r}, β^{-2K}, β^{-B l}=L^{-B}, and bounds on K=O(l), so uniform over polylog d and cutoffs. Independent initial roots, bounded MRCA child pairs, absolute-gap q tail and root-deleted background variance carry constants M,β. Strong Y tail and quantitative ordinary profile from compact smoothing hold with same powers since β^{H}/W=L^δ when H=log_βW+δ l; killed variance relative O(L^-2+δ lnL), spectral damping independent β. Haar quantitative rate chooses even times T≈(lnβ)/(κ k)L² and same projected-log telescope. Exact adaptive Haar mesh now u=β^{-r_phase-2k}, du/(2lnβ), so intensity c above. Ordinary sine/cosine test remains \(\pi/4,0\). Upper all-start adaptive probability is \(C W β^{-K}/L²\) by direct Mallein entropy \(\sum p_j j≤L\); unchanged power. Strong gap kernel + marked occupation truncation remain quantitative for polylog depths; mark weights Y,Z bounded.

* **Direct static upper/conditional tail.** J-sensitive seam proof uses same upper first-exit spectral rate and expected summed occupation p_{r,n}≤Cβ^-r; early Mallein terminal bound, wide lower labels penalty \(O(Wβ^{-z}L^{2-A})\); yields \(P(F_T≥z)≤C Wβ^{-z}L^{-2}(J_++l/L)\). Good initial narrow-label central sine lower proof unchanged. For tiny-J recovered starts, exponential rank-cap lemma still valid: normalize w=β^{x-H}, take g(w)=w−ηw² for fixed small η>0; \(E\sum w'=w\) and \(E\sum(w')²=(\beta+\beta^{-1})w²/2=\cosh(d)w²>w²\), giving drift \(-η(\cosh d-1)w²\), bounded family yields exponential supermart \(\exp(λ\sum g(w))\) by Taylor for fixed λ>0. Thus cap overflow exp(-cW/β^H) when H=log_βW−ε l/2. Independent-root central lower Chernoff uses upper Green with near-top weight β^{-gap}, geometric sum unchanged. Static positive sine weighted monotonicity derivative lnβ sin+θ cos and tip slack (α−2)l+log_β(Cβ w)≫1 ensure rank transfer. Small initial Wrel recovery via upper-killed one-root additive first/second moments and front upper (Mallein shallow ≤sqrt(t ln t), deep Gaussian, weights β) gives Wrel_t≥c sqrt t/(W polylog) with positive uniform chance, retries O(logL), same arbitrary-polynomial failure. Conditional static weighted \(E[P2/G;w≤w0]\) tail uses same inverse J and central lower; no twin family support property.

* **Constant-order large w and adaptive tails.** Stopping projection anchors use centered log projected mass martingale variance O(a), expected total variation O(a), and deterministic inverse floor G≥ca, UI/mean E1/G=O(1). Upper killed Green conditional bound over dyadic W bins uses β geometric series \(\sum_{y≤K}β^y(H-y)≤C_β β^K(H-K+1)\), so same \(L² E[P2/G;w>w0]≤C l²(l+\ln w0)/w0\). Anchor mart centering logcos eigenvalue unchanged. Conditional sensitive upper and direct central mass lower remove large initial adaptive W0β^-F, uniform small adaptive probability removes low tail. These are exactly Mconst §§1–2 with β superseding 2, no countable-state moment assumed.

* **Absolute M/D actual transfer.** Fresh sine expansion at tip exact slack \(F-h=L+2l-\log_β(C_βw)\). Winner harmonic \(k(w)A+A_1\), fresh \(k(w)t+t_1-Z\), \(k=(α-2)l+\log_β(C_βw)\). Cosine tends −t, background sine c0 B with c0=π/4 independent β. Weighted-gap short mark truncation and all cutoffs work with weights β^-d instead of 2^-d (fractional omitted norm rate β^-qr). Conditional fresh other-root sine variance on high/low split uses bounded marks; centered φ Jensen and variance Taylor unchanged. Candidate center logarithmic rotation uses δ=ln U/lnβ, so M integral prefactor \(c Lθ/\lnβ\). Conditional Hessian domination of angular correction uses bounded Y,Z and \(\sum d^2\beta^{-2d}P≤C A\), packet power/log moments unchanged. No explicit twin mark relation required. Exact harmonic reference D transfer uses same derivative bound \(|∂_k j_k|≤C k A/(x+kA)^2\), entropy phase Haar log_β, and s=(α−2)l.

* **Absolute trim UI and evaluation.** Old-frame heat tail bound (trim absolute constant §§1–3) uses u_t=β^x H_t(x) and same obstacle. Two-wall kernel C(x+1)(d+1)/L³ and parent weight β^{H-d}; choose upper H=log_βW0+2l+γx, variance scaled ≤C(x+1)²β^{γx}, upper-hit prob L^-2 β^-γx. Count discard implication: expected candidate normalized tail ≤cosh d times parent tail at x−1; choose parent threshold <1/cosh d with fixed gap (instead of .7). Chebyshev/Hoefdding gives same \(C(x+1)^2β^{-(2-\gamma)x}+C L^{-2}\beta^{-γx}+e^{-cN}\). Regular central projected lower, tiny-start and recovery probability bounds, inverse-log UI and negative geometric tail unchanged β powers. Thus actual absolute trim first-position moment UI. Local derivative coefficient 4 universal (Lθ→π, ordinary G→π/4); moving-center −θ/lnβ cosine term negligible since cosine→0 in ordinary probability. Apply recalculated phase mean from Section3 to get \(L³ E Q=2κ g_β+o(1)\).

This ledger identifies every substantive class of twin-specific constants in the actual fine-order proof and gives its generic replacement. The only genuinely twin-specific comparison facts omitted are generating-operator square / β gap positivity, D ratio and terminal tip-count comparison, exact integer finite-state width bound, special raw Y distribution/covariance, and small-N enumerated speeds; none enters the absolute expansion for one law. In particular no finite-state width moment needed: regeneration, bounded one-step projection ratios, stationary relative shape, and bounded log Wrel at each N suffice. 

## 5. Harmonic reference bases and exact component constants

Harmonic upper-killed derivative entropy telescope is base-independent in integer units, initial harmonic total H, expected weight β^X(H−X). Take reference background B=β^{H-r+u}, periodic derivative coefficient as above. Harmonic packet finite part proof gives
 \[
 (1-\beta^{-2})D \sum_{k≥1}\beta^{k-r+u} E j_k(P,\beta^{k-r+u})
 =r-u-\gamma(u)+o(1),
 \]
since exact-tip occupation normalization now (1−β^-2)D, and prior-contact bounds / geometric tails replace powers2 by β. Average phase u and continuum harmonic replacement \(k_\mathrm{ref}=s+\log_β(C_βA)\); derivative \(k_h=r+\lfloor\log_β x\rfloor\) differs as before, background phase Haar log_β, reciprocal integral K_log=−\(\mathcal K/(2\lnβ)\) by same natural-log calculus. Therefore
 \[
 4c\int_0^\infty E j_{k_\mathrm{ref}}(P,x)dx
 =2κ[s-\log_β s-\barγ+\log_β C_β]
       -\frac{2c}{\lnβ}\mathcal K+o(1),
 \]
where \(\mathcal K=E[t(\ln(t/A))²]\) finite by bounded log mark ratio and Var(t)/A≤C. Constants check \(4c\lnβ/[(1-\beta^{-2})D]=2κ\). All analytic integrals use natural log except explicit log_β; phase span 1 in log_β units.

Absolute candidate-motion ideal integral unchanged in real variables, with prefactor \(c Lθ/\lnβ\), denominator regularizer λ=4(α−2)a. With z=t/A, evaluate \(z\int_{1/z}^1 \ln(v/\lambda)/(v-\lambda)\,dv\) as in the base-two reference, conditional signed Taylor kills affine and controls remainder without EA. Thus actual component constants:
 \[
 L³ EM_\alpha =2κ[l-\log_β l-\log_β(4(α-2))]
       -\frac{2c}{\lnβ}\mathcal K+o(1),
 \]
 \[
 L³ ED_\alpha =2κ[(α-2)l-\log_βl-\log_β(α-2)-\barγ+\log_β C_β]
       -\frac{2c}{\lnβ}\mathcal K+o(1),
 \]
 \[
 L³ EQ_\alpha=2κ g_β+o(1).
 \]
All actual-transfer estimates from Section4 provide same o(1) scope, not just formal reference substitution. Subtract D from M, cancel log-square and logloglog, then exact projected identity
 \(v_N=\ln\cosθ-ED_\alpha+EM_\alpha-EQ_\alpha\)
and \(\ln\cosθ=-κ/L²+2κ αl/L³+o(L^-3)\) yield (G). Stationarity telescope uses log Wrel bounded [0,ln N] and log G bounded at fixed sufficiently large N; no finite-state assumption.

## Literature/status and limits

Primary Mallein terminal tail Theorem 4.1 / Lemma 4.2 verified (arXiv:1605.08292), no nonlattice condition in stated hypotheses; previous general two-level theorem 4327 established regeneration, stationary leading sine and raw ratio, scale and phase for all (A), with explicit countable chain proof. Fine bounded-width input 4285 applies to bounded nonempty families in open exponential neighborhood. Arithmetic periodic derivative remainder has established context Buraczewski–Iksanov–Mallein arXiv:2002.05215; no priority claimed for periodicity. Independent cold audits reconstructed the base-dependent waveform, parity-tail cancellation, entropy phase, harmonic reference, actual projection and trim bounds, and all constant-order substitutions. Internal audits passed; not external peer review. The stated symmetric zero-boundary class appears maximal for the unchanged simple-walk/period-two method; extensions to nonzero drift or other jumps need new spectral and microscopic wave arguments.


## Explicit base-dependent sign and normalization cautions

1. \(C_β\) can be smaller than one for large β. In the narrow sine upper slack and harmonic denominator use \(\log_β(C_β w)\ge\log_β C_β\) (finite fixed lower bound), not nonnegativity. Since \((α-2)l\to∞\), all positive-ratio and k≥2 statements still hold for sufficiently large L depending β,Cβ,α. The ideal denominator perturbation may have bounded negative old log offset in addition to signed mark Z; both absorbed by s≫1. 
2. In the derivative one-sided negative-trim bound, the base-2 lower positional threshold literal 3 need not work for β near1: choose a fixed \(K_β>2/\lnβ+2\) so \(\sin(K_β θ)>\theta/\lnβ\) for large L. Own-center shift lies in a fixed β,M-dependent interval. All possibly negative derivative sites thus below h(W)+fixed constant, and weighted geometric bound \(Nβ^{h}\theta/(WG)\) unchanged.
3. If one chooses to retain the terminal tilted transition invariance, its exact weights are β^Δ, and \(P_\mu(\Delta=+1)=1/(\beta+1)\) (solve βp+β^-1(1−p)=1); not 1/3 except β2. This tip-shift identity isn't otherwise needed for speed; entropy prefactor and overshoot are already β-adjusted.
4. General countable reachable class has no need of finite width moment for speed. If extending actual mean/variance span results, replace finite-state width bound by uniform conditional O(L) top takeover (all nonempty bounded families), failure as small as N^-p. Width increases ≤2 per step; stationarity gives for x>C L, P(width>x)≤N^-p P(width>x−2T0) with T0=O(L), iterate into geometric tail to control all fixed moments beyond CL even without bounded support. This width corollary is separate from (G).
5. The broader β transfer passed independent full ledger cold checks; the base-two theorem and explicit twins remain separate special cases. All constants are allowed to depend on fixed β and the offspring law. 

## Proof dependencies and literature screen

- [General two-level leading sine and regeneration](../4327-seeded-breakouts-and-two-level-laws/general-two-level.md), [microscopic reward](../4331-microscopic-small-reward/theorem.md), [terminal packet and entropy](../4355-terminal-entropy-normalization/dyadic-identity.md).
- [Strong packet and angular transfer](../4385-strong-packet-angular-kernel/theorem.md), [actual motion](../4386-absolute-motion-constant/theorem.md), [actual trim](../4387-absolute-trim-constant/theorem.md) and [inverse-log UI](../4387-absolute-trim-constant/inverse-log.md).
- [Actual Jensen](../4388-exact-stationary-fine-speed/actual-jensen.md), [harmonic finite part](../4388-exact-stationary-fine-speed/harmonic-entropy.md), [continuum comparison](../4388-exact-stationary-fine-speed/harmonic-continuum.md), [two-law synthesis](../4388-exact-stationary-fine-speed/theorem.md) and [base-two transfer ledger with independent audit](../4395-all-bounded-base-two-fine-speed/theorem.md).

Primary-source search on 22 December 2026 distinguished the classical leading laws (Bérard–Gouéré arXiv:0811.2782, Mallein arXiv:1503.03762), Mallein's habilitation §5.1 equation (5.2) and the Brunet–Derrida–Mueller–Munier phenomenological prediction, arithmetic derivative-martingale asymptotics (Buraczewski–Iksanov–Mallein arXiv:2002.05215), and different random-selection/mean-field and continuous-time systems. No matching full symmetric two-level absolute coefficient formula was located in that targeted search; no exhaustive literature claim. The [ten-page review](../../manuscripts/exact-fine-speed-review/fine-speed-review.pdf) is for the original explicit examples; the present scope extension is a linked proof, not an external publication or claim of a general arbitrary-jump solution.
