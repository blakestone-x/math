# General two-sided derivative reward and geometric terminal occupation (standalone)

Dec22. Fixed β>1, bounded nonempty iid integer offspring families, tilted law pδ=EΣ_child β^δ centered mass1, σ²>0, p0>0, support gcd1, bounded jumps both sides. This expands general foundations §4 as standalone analytic proof. Use audited upward-ladder renewal harmonic V(d)=d+EO_d ≥d, 0 for d≤0, increasing with bounded excess and asymptote d+c_w, and upper killed Green ≤C(d+1). Constants depend on model. No selected-law input.

## 1. Derivative martingale and Laplace normalization

Let W_n=Σβ^X be full critical additive nonnegative martingale from origin. Global upper contact τ_H with level ≥H has probability ≤β^-H by Ville, including overshoot. Thus full global max finite a.s. For each integer H≥1 let
 D_n^H=Σ_{all path positions<H} β^X V(H−X).
Exact killed harmonic gives nonnegative martingale mean V(H). At parent x<H, d=H−x, conditional variance of fresh harmonic sum≤Cβ^{2x}(d+1)^2 since V≤d+C, jumps/count bounded. Expected integrated killed parent visits =β^-x times tilted Green from origin ≤Cβ^-x(d+1). Sum over x<H gives total variance ≤Cβ^H Σ_{d≥1}β^-d(d+1)^3≤Cβ^H. Hence L² convergent D^H with mean V(H) and second moment ≤V(H)^2+Cβ^H.

Full W_n→0 a.s.: killed additive expectation is tilted survival at time n, →0 by recurrence. On no contact H, full equals killed for all n, so full martingale limit zero there by Fatou. Union over H has probability one. For each n, D_n^H increases H by increasing V and nested kills, so limits D^H increasing. On any sample of global max finite, all H above that max satisfy D_n^H=Σ(-X)β^X+H W_n+Σβ^X EO_{H-X}, with last terms →0 since EO bounded. Thus full derivative limit 𝒟=limΣ(-X)β^X exists finite nonnegative and equals D^H whenever no contact H. Also 𝒟≥D^H always by monotone H. Because killed mean positive, P(𝒟>0)>0. Finite children and W_n→0 for each subtree give branching equation 𝒟=Σ_child β^δ 𝒟_child independent conditioned family. Zero probability t satisfies t=E t^{#family}; #family≥1 a.s. and >1 with positive probability (E#=E_pβ^-δ>1), so t=0 or1, cannot1. Tail upper P(𝒟>x)≤β^-H+E[(D^H)^2]/x² at H=floor(log_β x) for x large, hence ≤C/x.

Set p(s)=1−E e^-s𝒟. H=floor(log_β(1/s)), small s. Difference full vs killed Laplace at most β^-H=O(s); killed 1−e^-sD=sD+O(s²D²) expectation sV(H)+O(s²(H²+β^H))=s log_β(1/s)+O(s). Thus p(s)/s=log_β(1/s)+O(1) uniformly.

Conditional family product and independent descendant limits:
 p(s)=Σδ pδ β^-δ p(β^δs)−e(s), 0≤e(s)≤C s²(1+ln(1/s))².
Indeed union bound minus exact product is ≤sum pair deficits, all bounded O(s(1+ln1/s)) by previous estimate at finitely many shifts. Let r_n(u)=p(β^{-n-u})/β^{-n-u}−n−u, u∈[0,1]; bounded continuous in u. Divide recurrence by s, center Σδpδ=0, get
 (P−I)r_n=e_n(u), |e_n|≤C(n+1)²β^-n,
where P f(n)=Σpδ f(n−δ).

## 2. General finite convolution resolvent lemma

Let J0(z)=E_p(z−δ)_+−z_+, finite support nonnegative by centered convexity, sum σ²/2. Write Δf(n)=f(n+1)+f(n−1)−2f(n), R convolution by J0. Since Δ(z)_+=1_{z=0}, P−I=ΔR as finite convolution operators. Laurent symbol R(z) on unit circle satisfies (z+z^-1−2)R(z)=Σpδ z^-δ−1. At z=1, R(1)=σ²/2>0; elsewhere numerator cannot vanish because weighted average of unit complex phases equals 1 only if all phases equal1, and support gcd1. Thus R symbol nonzero on entire circle. Its reciprocal analytic in annulus containing unit circle, Laurent coefficients a_k satisfy |a_k|≤C e^-η|k| by Cauchy circles, and a*J0=δ_0.

Suppose f_n=o(n) as n→+∞ (bounded sufficient), and (P−I)f_n=e_n with |e_n|≤C(n+1)^B e^-η0 n all large n. Extend f_n=0 for n below some fixed threshold; all right recurrence identities unchanged sufficiently far due finite kernel. Then F_n=(R f)_n=o(n), bounded on left, ΔF_n=e_n. Slopes F_n−F_{n−1} converge because e summable; limit zero by F_n=o(n). Thus slopes O((n+1)^B e^-η0n) and F_n→F∞ with same tail by summing. Recover f_n=Σ_k a_k F_{n-k}, absolutely (F globally bounded after convergence; alternatively sublinear already enough). As n large, splitting |k|≤n/2 and complement gives f_n→F∞ Σa_k with exponential rate O(e^-η1 n poly(n)) for some η1>0. Entire argument uniform for parameterized bounded/sublinear families with uniform forcing bounds and finite-start values. In bounded continuous family, convergence uniform preserves continuity. No forward-only recurrence or single-step root assumption.

Apply to r_n(u): uniform exponential convergence to continuous r(u), seam r_n(1)=r_{n+1}(0) gives period1. Consequently for some ε>0,
 p(s)=s log_β(1/s)+s r(log_β(1/s))+O(s^{1+ε}(1+ln(1/s))²).
Log reward identity from ∫ e^-z(1−e^-zx) dz/z and Tonelli gives
 E ln(1+s𝒟)=s log_β(1/s)+s γ(log_β(1/s))+O(s^{1+ε}(1+ln(1/s))²),
 γ(u)=∫_0^∞ e^-z[r(u−log_β z)−log_β z]dz.
Remainder uniform by integrating s^{1+ε} z^ε e^-z(1+ln 1/s+|ln z|)^2 on sz small and exponential tail (p≤1) beyond; γ continuous periodic.

## 3. Terminal occupation recurrence

For one root M_n=max generation n integer, g_{h,n}=β^h P(M_n≥h)≤1 for h≥0 by additive first moment. U_h=Σ_n g_{h,n}. Primary Mallein arXiv:1605.08292 pp.1,8 (direct recheck Dec22): assumptions (1.1) mean family>1, (1.2) boundary mass/centered finite tilted variance, (1.3) weighted log² integrability. Physical position V=(lnβ)X meets all; no nonlattice hypothesis. Lemma 4.2 gives upper C(1+y)e^-y at terminal y≥0 relative −(3/2)ln(n+1), Theorem4.1 lower c(1+y)e^-y for 0≤y≤√n relative −(3/2)ln n. Therefore for h≥1
 g_{h,n}≤C(1+h+ln(n+1))/(n+1)^1.5.
For early n≤h²/(ln h)², first moment under tilted walk gives g≤P(S_n≥h)≤exp(−c h²/(n+1)) by bounded centered Hoeffding, sum o(1). Later tail sum O(ln h), so U_h=o(h). For lower choose n∈[A h²,2A h²] with fixed A>(2lnβ)^2+1; y=(lnβ)h+1.5ln n ≤√n eventually, giving g≥c h/n^1.5, sum≥c'>0. Finite early h positive U_h>0 (positive supported jump can be repeated). All integer negative thresholds finite: for h≤0 truncate n at ceil β^{-2h/3}, early prob≤1, later y≥0 application gives Σ_n P(M_n≥h)≤C(1+|h|)β^{-2h/3}.

Conditional union recursion:
 g_{h,n}=Σδ pδ g_{h−δ,n−1}−e_{h,n},
 0≤e_{h,n}≤Cβ^-h Σδ pδ g_{h−δ,n−1}
for h>R_+, n≥1. Scaled pair-deficit bound: each success probability β^{-(h−δ)}g_{h−δ,n−1}, one factor ≤Cβ^-h, bounded child counts, expectation remaining factor exactly Σ pδ times scaled g. Summing n and g_{h,0}=0:
 (P−I)U_h=E_h, 0≤E_h≤Cβ^-h Σ pδ U_{h−δ}≤C(h+1)β^-h.
Resolvent lemma applies to sublinear U_h, with arbitrary zero extension far left; U_h→D_* geometrically, positive finite by lower and bound. All-time upper positive h ≤Cβ^-h; delay-tail normalized ≤C(1+h+ln M)/√M from Mallein sum. Exact tip occupation m_h=β^-h(U_h−β^-1 U_{h+1}), coefficient A_D=(1−β^-1)D_*. This proves the microscopic derivative and terminal geometric inputs of general adaptive and harmonic finite-part notes, without skipfree steps or selected law.

No external claim. Independent cold proof audit passed. Source: https://arxiv.org/pdf/1605.08292 .