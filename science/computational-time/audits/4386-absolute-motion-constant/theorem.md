# Weighted tail at constant speed order and exact absolute log-center-motion finite part

Dec22. Inputs: actual broad projected-log order estimates (move §8), weighted-tail estimate, quantitative adaptive kernels (including stronger weighted-gap metric of 4351 extension), direct static central lower bound / J-sensitive terminal upper, small-start recovery, and stationary mass/profile rates. We prove exact candidate-frame-motion finite part; this is one component of the log speed identity, not full next-order speed separation.

## Theorem

For each fixed α>2 and either lattice twin, let M_α be actual one-generation unselected candidate logarithmic sine motion from old linear center to its own raw center, with \(h(W)=\log_2(C_0W/(NL^2)), C_0=4π²/3,\ θ=π/(L+α l), l=\log_2L,\ a=l/L,\ κ=π²/2.\)
Let \(\mu_i\) be tip-centered terminal packet, \(A=\sum 2^{-d}P(d)\), \(t=\widetilde A=\sum 2^{-d}P\text{-particle fresh iid }Y\), \(Y\in[1/2,4]\), \(Et=A\) conditional packet; \(H(P)=E[t\ln(t/A)|P]\), \(c_i=3κD_i/(8\ln2)\) and \(c_i EH=κ/2\).
Then
 \[
 L³ E M_α=2κ l-2κ\log_2 l-2κ\log_2[4(α-2)]
 -\frac{2 c_i}{\ln2}\,E_{\mu_i}E[t(\ln(t/A))^2\mid P]+o(1).
 \tag{Mconst}
 \]
In particular the logloglog term \(−2κ\log₂ l\) is universal; the last bounded-expectation packet term may differ between models (no sign claim here). α−β difference agrees with earlier exact variation.

## 1. Weighted large-relative-mass tail via stopping projection anchors

Take fixed broad P=A_0 l from move §8, normalized sine G_P≥ca, raw positive sine S_t=W_t G_P(C_t), θ_P=π/(L+2P). G_P and G_α comparable both ways by angle comparison and floors; E G_P^-1=O(l) by §8. We prove for any r0≥1
 \[
 L² E[P_2/G_α\,1_{\{Wrel>r0\}}] \le C\,\frac{l²(l+\ln r0)}{r0}.
 \tag{Tail}
 \]
Use actual telescope \(Z_t=\ln S_t-t\ln\cosθ_P\) over T=floor(bL²) fixed b. One-step increment decomposes into martingale difference \((\ln U_P-\ln\cosθ_P+D_P)+(M_P-E[M_P|\mathcal F_t])\), plus realized finite variation increment \(-D_P+E[M_P|\mathcal F_t]-Q_P\). Thus Z_t−Z_0=\mathcal M_t+\mathcal V_t, with square integrable martingale and E \mathcal M_T²≤C a, expected total variation E TV(\mathcal V)≤C a, by broad ED_P, E|Q_P|, E|E(M_P|\mathcal F)|=O(l/L³) and conditional log ratio / frame variance bounds of §8. Variation need not be predictable. 

Define stopping anchors τ_0=0, next τ=min(T, first t>τ_current with |Z_t−Z_τcurrent|≥1), iterate, keeping anchors τ<T. Every completed crossing before T has either variation ≥1/2 on that interval or squared martingale increment ≥1/4. Therefore number of extra anchors bounded pathwise by 2 TV +4 sum of squared martingale stopping increments. Optional sampling and martingale orthogonality for disjoint bounded stopping intervals (pad remaining anchors by T, at most T) give expected sum squared ≤E \mathcal M_T². Hence E #extra=O(a). Since deterministic G≥ca,
 E∑_{anchors} G_P(C_τ)^-1 ≤E G_P(C0)^-1 + C a^-1 E#extra = O(l).
Crucially center the deterministic t lncos drift before stopping; without centering extra anchors could O(1) and spoil inverse-weight bound.

For a given anchor, until but excluding its next exit, S_t∈[c_b S_τ,C_b S_τ] because centered log changes <1 and deterministic drift over whole T is bounded. Hence W_t=S_t/G_t∈[c_b S_τ,C_b S_τ/a]. Set initial-measurable integer upper H=ceil(log₂(C'_b S_τ/a))+2 with C' large; all actual selected labels along this interval remain below H, so are subsets of full upper-killed forest from anchor (same genealogy), regardless conditional interval length. Partition W_t into O(l) dyadic bins [W_k,2W_k] from W_0bin=c_b S_τ to cover this range. If Wrel_t>r0 on a bin, every particle x≤K_k=floor(log₂(2W_k/r0)). Choose H large enough K_k≤H−1 for r0≥1. Then
 P2_t/G_t=Σ4^x/(W_t S_t) ≤Σ_{killed labels,x≤K_k}4^x/(c_b W_k S_τ).
Conditional initial expected visits to x<H over all future times in upper-killed forest ≤2(H−x)W_τ2^-x, by tilted halfline Green, uniform in starting shape. Therefore expected integrated contribution of this bin on anchor interval is ≤C W_τ/(W_k S_τ) Σ_{x≤K_k}2^x(H−x) ≤C W_τ/S_τ * (l+ln r0)/r0. Here geometric sum =2^{K_k+1}(H−K_k+1), 2^{K_k}≤2W_k/r0, H−K_k≤C(l+ln r0). Sum bins O(l), then conditional expectations over anchors (strong Markov at stopping times, upper bound used all future visits; no independence of exit events needed). E sum over all times ≤ C l(l+ln r0)/r0 * EΣ G_τ^-1 =C l²(l+ln r0)/r0. Stationarity and T∼bL² yield Tail, with narrow via pointwise G comparability. Unlike earlier good-path truncation proof, no uncontrolled UI complement. This gives arbitrary polylog decay for r0=l^C with sufficiently large C.

## 2. Remove upper and lower adaptive tails at L^-3 scale

At deterministic observation T=bL² (even), initial W=W_0, terminal old-scale adaptive B_old=W2^-F_T. Fresh center motion at terminal C_T uses independent subsequent families. Uniform signed conditional estimate from (6) and high-location sine variance:
 \[
 |E[M_α|\mathcal F_T]|\le C L^{-1} P2_T/G_α(C_T)+O(L^{-A})
 \tag{Signed}
 \]
for arbitrarily large fixed A. Explanation mixed term in (6): D_α≤Ca²P2/G²+η (high-parent sine O(a), low P2 negligible), so sqrt(P2D)≤Ca P2/G+η≤CP2+η using G≥ca. Taylor quadratic remainder θ²P2/G²≤ C L^-1 P2/G /l, or globally expected O(L^-3/l). Pointwise |M_α|≤C/l by compact positive sine ratios and raw log shift.

Take w0=l^C (C>large), d_min=a/l^B, d_max=l^D (D≫C,B), constants selected as below. Tail lemma removes w=Wrel_T>w0 in signed expectation even after multiplying L³, error ≤C l²(l+ln w0)/w0=o(1). The lower B_old<d_min event has probability ≤C d_min/L² by uniform adaptive maximum upper bound (valid even for polynomial log windows as previous generalization); pointwise |M|≤C/l gives scaled contribution C L d_min/l =O(l^-B).

For upper B_old>d_max with w≤2w0, use direct central lower and sensitive terminal upper. Uniform conditional probability bounds for any s∈[ca,1]:
 \[
 P(w≤2w0,G_α≤s\mid \mathcal F_0)
 \le C w0 s/L² +L^{-A}\quad\text{if }J_0≥K_0a,
 \tag{4}
 \]
and same with factor l for tiny J or small initial Wrel (using recovery). Proof direct static argument, now d=s as threshold; static positive sine upper ≤2w0 s+Cw0/L²≤Cw0 s. For moderate J central raw Y≥cWJ outside tiny failure; implies B_old≤Cw0 s/J; sensitive terminal intensity C W2^-z(J+a)/L² for z parity-rounded log WJ/(Cw0 s) gives (4), J≥K0 a. Here z−logW∈[−2l,2l] since w0 polylog and s≥ca. For tiny J with Wrel≥L^ε the exponential cap/rank lower central Y≥cW/L instead implies B_old≤Cw0 s L; sensitive terminal intensity bracket J+a≤Ca gives Cw0 s l/L². For small mass starts recover in o(L²) with failure L^-A and condition same terminal bounds for remaining time. Thus integration in s (layer cake/Stieltjes, G≥ca and ≤1) gives
 E[(P2/G_α)1_{w≤2w0}|\mathcal F_0] ≤ C w0 l/L²+O(L^{-A}/a) in moderate J case, and C w0 l²/L²+O(L^-A/a) in remaining cases. P2≤1 suffices.

Further on moderate J good central event W_T≥c W_0 J and w≤2w0, B_old=w W_0/W_T≤Cw0/J, so upper-tail event implies J≤Cw0/d_max or rare central failure O(L^-A). Initial J lower tail from §8 gives P(J≤Cw0/dmax)≤C(w0/dmax+a). Tiny J probability O(a), small starting Wrel probability O(L^-2+2ε) by P2. Conditional moment bounds then give
 L² E[P2/G_α; w≤2w0,B_old>dmax]
 ≤ C w0 l(w0/dmax+a)+C w0 l²(a+L^-2+2ε)+O(L^{2-A}/a)=o(1)
for D>2C+3 (and A large). This uses signed conditional tail not a population absolute expectation of M. The same conditional bounds show all initial GoodBulk^c contributions on w≤2w0 are o(1) after L³ multiplying signed expectation: moderate J times P(GoodBulk^c)=O(L^-3/5 polylog), tiny J/small-start terms as above.

## 3. Quantitative adaptive ideal-kernel integration on the remaining range

Replace M by its first-order actual linear term −θ u C_cand/(ln2 S_cand), conditional and global error O(L^-3/l) from E P2/G²=O(1/(aL²)), exact Taylor (signed ratios retained). Here S,C denote candidate sine/cosine weighted sums in any common units, u=ln U additive ratio. Tail removals above apply to this linear term by same signed bound and pointwise ≤C/l. Use smooth cutoff χ(w/w0) equal 1 on w≤w0 and zero on w≥2w0; large-w tail negligible. Retain old B_old∈[d_min,d_max] and good initial bulk. Partition into O(l+ln l)=O(l) dyadic bins d_j≤B_old<2d_j, with truncated end bins (allowed half-open adaptive u-window [1,2), or smaller endpoints). The quantitative uniform adaptive kernel theorem at d_j∈[a/l^B,polylog], now with stronger weighted-gap metric (move terminal weighted-gap theorem), gives error O(l^-p) after scaling L²/d_j for bounded tests of polynomial polylog Lipschitz norms. Constants can be uniform over this range. 

For each bin, normalize linear M by (a+d_j)/θ, so contribution to L³ expectation = L³*d_j/L²* θ/(a+d_j)=O(1) times bounded normalized test. The **actual normalized** test is bounded by polynomial l on the high-probability GoodBulk central-floor event, not just on ideal packet states: genuine retained central raw Y≥c W0 with global conditional failure O(L^-A), implies actual projected sine in tip units ≥c d_j−Cw/L² ≥c' d_j when w≤2w0, d_j≥d_min≫w0/L²; deterministic G≥ca also gives ≥ca w≥ca. Candidate sine comparable (compact projected ratios). Hence true denominator≥c(a+d_j). Current frame shift O(l) except global Ville failure L^-A (raw ≥Y on this event); all these global failures times pointwise M≤C/l and L³ vanish. Bad initial bulk already removed by signed conditional bound above. Thus even rare-kernel approximation exceptional events of normalized probability l^-p can be discarded for normalized test without hidden d_j/a factor.

On packet and mark cutoffs A, gap norm ≤polylog (chosen high powers), w≤2w0, the quantitative kernel and angular expansion yield ideal quantities with arbitrary polynomial-log accuracy:
 B=d_j v, where under adaptive u=B_old/d_j, v=e^-κb u; w*=A+B; t fresh marked packet sum, t_1 marked first weighted gap, Z signed family mark sum.
 U*=(t+B)/(A+B);
 C*=-t;
 S*=(π/4) B+θ[t((α−2)l+\log₂(C_0(A+B)))+t_1−Z].
These are in tip units; candidate cosine background negligible and fresh background sine/raw deterministic as earlier. Winner sine replacement error in units max(a,d_j) arbitrarily polylog small by first-gap tail/Taylor from uniform angular kernel. Lower bound S*≥c(a t+B)≥c(a+d_j) on u∈[1,2] (mark t≥A/2≥1/2; |Z|≤t, positive gap moment, log₂C0(A+B)>0, l large). Ideal normalized linear test \((a+d_j)t\ln U*/[(\ln2)S*]\times χ((A+B)/w0)\) bounded and Lipschitz with polynomial l constants on cutoffs: normalized denominator bounded below, gap/mark mass linear in stronger metric, log U ratio compact, cutoff Lipschitz; truncate outside support by bounded Lipschitz extension or cutoff. Fresh marks coupled by matching counts at depths; stronger metric controls marked gap and mass differences by constant. Power-tail stronger packet norm and adaptive rate allow any desired polynomial probability truncation (actual via strong Wasserstein and mark coupling), as normalized test polynomial bounded on good bulk; choose cutoff powers sufficiently large. 

The ideal kernel uniform rates multiplied by O(1) per bin and O(l) bins give o(1) total L³ error. Removing GoodBulk restriction in ideal kernel costs o(1): per-bin bounded normalized test on w≤2w0 polynomial l times initial bad bulk probability polynomial L-small (the adaptive kernel integrated over all initial starts; alternatively reinsert using C S rare bound and ideal bounded normalized test). The terminal adaptive exact law \(c_i e^-κb du\,\mu_i\) after change of variable B=d_j e^-κb u gives a common measure \(c_i L^{-2}dB\,\mu_i\), bins partition B interval [e^-κb d_min,e^-κb d_max]. Thus
 \[
 L³ E M_α=\frac{c_i Lθ}{\ln2}
 \int_{\mathcal I_N}E\!\left[
 \frac{t\ln[(t+B)/(A+B)]}{c B+θ[t((α-2)l+\log₂(C_0(A+B)))+t_1-Z]}
 \,χ((A+B)/w0)\right]dB+o(1),
 \tag{5}
 \]
where c=π/4, \(\mathcal I_N=[e^{-κb}d_{\min},e^{-κb}d_{\max}]\). Packet strong norm cutoffs may be omitted on this compact B,w support at o(1) by conditional integral estimates next (or polynomial tails with bounded normalized per-bin test). This formula does not equate individual actual rare event log motion to its limit without rate; uses the uniform quantitative kernel and bounded scaled test.

## 4. Conditional signed integral domination and remove cutoffs/angular denominator perturbation

Let x=B/A, y=t/A, m'=t_1/A, z'=Z/A, m0=A1/A with \(A1=\sum d\,2^{-d}P(d)\). All fresh y∈[1/2,4], m'≥0, |z'|≤y. Their conditional means 1,m0,0, respectively (EY=1, EZ per parent =0). Conditional variance sum of normalized deviations is ≤C/A: bounded independent marks imply Var y,z'≤C∑w_j²/A²≤C/A; Var m'≤C∑ d_j² w_j²/A²≤C/A using sup_{d≥0} d²2^-d finite, w_j=2^-d. Same bounds along interpolation; no mean M1 assumption. Strong packet norm power tail implies \(E_\mu \ln(1+\ln A+m0)<∞\) since A≥1, m0≤A1; no EA or E m0 needed.

Write λ=4(α−2)a, ω=θ/c. Replacing θ(α−2)l/c by λ causes relative O(a) difference, included below. Up to 1/c and factor A from dB=A dx, integrand in (5) as function of fresh normalized marks equals
 F(y,m',z',x)= N(y,x)/D,
 N(y,x)=y ln[(y+x)/(1+x)],
 D=x+λ' y+ω[y log₂(C_0 A(1+x))+m'−z'],
 λ'=θ(α−2)l/c=λ(1+O(a)).
Compare F0=N/(x+λ y). On all marks and linear interpolations to means, y∈[.5,4], m'≥0, |z'|≤y, and C0A(1+x)>1. Therefore D≥c'(x+λ). Its derivatives D_y=λ'+ω log₂(C0 A(1+x)), D_m=ω,D_z=−ω satisfy |D_i|/D≤C uniformly: D_y≤C D because y≥.5, negative z bounded, and ω≪λ; other derivatives ≤ω/(x+λ)≤C/l. Same base-denominator ratio bounds. Both denominators linear in fresh variables. N and first two y derivatives bounded by C/(1+x) on [0.5,4] (log ratio and derivatives explicit). Hence Hessians of F,F0 bounded by C/[(1+x)(x+λ)]. At mark means N(1,x)=0, and linear Taylor averages cancel. Conditional signed expectation times A bounded by
 C/[(1+x)(x+λ)]
via variance sum ≤C/A. This bound does not require EA finite. 

It also removes packet/raw/d cutoffs: for A>l^{C/2} (or strong norm large), packet probability tail polynomial in cutoff times integral O(1+ln(1/λ))=O(l), negligible with large powers. For A≤l^{C/2}, cutoff χ((A+B)/w0) differs from 1 only if B≥w0−A≥w0/2, so x≥w0/(2A)≥(1/2)l^{C/2}; tail integral of Hessian bound is O(l^-C/2). Similarly B>dmax (fixed factors of b harmless) for A≤l^{C/2} yields vanishing tail if D≫C. B<dmin gives x≤dmin/A≤dmin, integral O(dmin/λ)=O(l^-B). These signed bounds apply directly to χ as it depends on old A,B only, not fresh marks; no cancellation lost. Packet gap norm cutoff likewise depends only on old packet. This establishes replacing cutoff integral in (5) by whole P and B∈(0,∞).

To show removing extra denominator perturbation yields o(1) integrated, put M(P,x)=C[1+ln A+ln(1+x)+m0] and
 R(P,x)=C[a+ω M(P,x)/(x+λ)].
For all marks/interpolations, |D−(x+λ y)|≤C[aλ+ω M], divided by base denomination ≤R; both denominators comparable below to x+λ. Reciprocal differences for powers j=1,2,3 are bounded by \(C(x+λ)^{-j}\min(1,R)\) (algebra or derivative when R small, trivial otherwise). Normalized denominator derivative differences also bounded by C R: D_y−λ=O(aλ+ω ln(Cw)), D_m,D_z=±ω, and base derivatives in m,z zero; after dividing by base x+λ, ≤R. When R≥1 use already uniform derivative ratios ≤C. Therefore second derivative difference of F−F0, differentiating N times reciprocal denominator, bounded by
 \[
 \frac{C}{(1+x)(x+λ)}\min(1,R(P,x)).
 \]
At mean N=0 for both and centered linear terms vanish; conditional signed difference times A bounded by same expression. Integrate x∈[0,1], M≤C(1+ln A+m0)=:M0. a part costs O(a ln1/λ)=o(1). Change t=(x+λ)/λ, using ω/λ=O(1/l); integral of t^-1 min(1,C M0/(l t)) up to ∞ ≤C ln(1+M0/l) (for M0/l<1 use integral C M0/l, comparable log; otherwise split t at C M0/l). This tends to zero for each fixed packet, dominated by C ln(1+M0) integrable by packet power tail/log moments. For x≥1 use global bound C/(1+x)(x+λ)≤C/x² and pointwise R→0 for each P,x; dominated convergence. Thus integrated conditional ideal denominator may be replaced by base x+λ y with o(1) total error. This argument is signed in conditional fresh marks, never assumes A or A1 finite expectation.

## 5. Evaluate base integral and finite part

After denominator replacement, Lθ→π with difference O(a) times total integral O(l), negligible. For each y∈[.5,4], integrated function
 \[
 \int_0^∞ \frac{y\ln[(x+y)/(x+1)]}{x+λ y}\,dx
 = y\int_1^y \frac{\ln(s/(λ y))}{s-λ y}\,ds.
 \]
This follows ln ratio =∫_1^y ds/(x+s) with orientation, integrate product reciprocals over x. For λ small denominator s−λ y positive uniformly; no singular issue. Expand 1/(s−λ y) =1/s+ λ y/[s(s−λ y)]. Main integral
 \(y\int_1^y (\ln s−\ln(λ y))/s\,ds
 = y[(\ln(1/λ))\ln y−\tfrac12(\ln y)^2].\)
Remainder \(R_λ(y)= y\int_1^y [\ln(s/(λ y))]\ λ y/[s(s−λ y)] ds\) satisfies R_λ(1)=0 and uniform sup |R_λ''(y)|≤C λ(1+|\lnλ|), by differentiating twice under finite interval [0.5,4] and endpoint terms (all denominators bounded below; derivatives of log y bounded; factor λ retained). Conditional mean y=1 gives |A E R_λ(y)|≤C λ(1+|\lnλ|) A Var y≤Cλ(1+|\lnλ|) by variance sum, uniform packet. Thus
 \[
 \int_0^∞ E\!\left[\frac{t\ln[(t+B)/(A+B)]}{c B+c λ t}\right]dB
 =\frac1c\left[\ln(1/λ) E H(P) - \frac12 E[t(\ln(t/A))²]\right]+o(1).
 \]
Here conditional expectation before packet expectation/integration is justified by the uniform Hessian integrated bound from section 4; for each fixed packet absolute fresh-mark integral finite (bounded t/A and finite A), but no global absolute uncentered mark integral assumed. The entropy H finite bounded established 4355; second log moment conditional finite and uniformly bounded: \(t(\ln(t/A))² ≤ C (t-A)²/A\) on ratio [1/2,4], so expectation ≤C Var(t)/A≤C, no ordinary packet mean needed. 

Insert Lθ→π and c_i EH=κ/2, c=π/4, λ=4(α−2)l/L. Then (5) becomes
 \(2κ\ln(1/λ)/\ln2 -(2c_i/\ln2)E[t(\ln(t/A))²]+o(1),\)
which is Mconst. This is exact absolute constant for one actual center-motion term; still need projected Jensen and trim constant to obtain next-order speed.


Audit status (22 December 2026): independently reconstructed and checked internally; not external peer review. The full speed constant is not claimed.
