# Universal logarithmic extreme-correlation law for all infinite-rank Gaussian covariances

Private candidate Dec29 2026. Source Unnikrishna Pillai, *The Density of Yule's Nonsense Correlation*, arXiv2612.27038v1 §2 rotational scatter representation, Eq8, §4 Wiener endpoint law Eq27, §10 lines866–868 explains tail law specific Wiener eigenvalues. Here use source rotational mechanism and elementary Gaussian quadratic-form Laplace transform to give a universal spectral endpoint law for all trace-class infinite-rank covariances, no regular variation required, including exact constant for polynomial eigenvalue decay. The source Wiener law is sharper (full prefactor), so not a novelty claim in that specialization. Classical Gaussian small-deviation / Laplace transform and angular invariance credited; new scoped conclusion is the universal endpoint reduction. Own source ID0, topical priority direct pending. No public edits.

## Theorem
Let H be real separable Hilbert space, X,Y independent centered Gaussian H-valued elements with common trace-class covariance C of infinite rank, positive eigenvalues λ_j>0 indexed with multiplicity and maximum λ_*=max_j λ_j>0, Σλ_j<∞. Gaussian coordinates in corresponding eigenbasis independent, zero eigenspace irrelevant. Define sample cosine/correlation
 ρ=⟨X,Y⟩/(||X|| ||Y||),
scatter eccentricity κ=(μ_1−μ_2)/(μ_1+μ_2) where μ_1≥μ_2 are eigenvalues of Gram matrix [[||X||²,⟨X,Y⟩],[⟨X,Y⟩,||Y||²]], and
 B=(||X||²−||Y||²)/(||X||²+||Y||²).
Let Ψ(t)=−log E exp(−t||X||²)=½Σ_j log(1+2tλ_j).
Then as ε↓0, for each of the three probabilities P(B>1−ε), P(κ>1−ε), P(|ρ|>1−ε), its logarithm is asymptotic to
 −Ψ(1/(λ_* ε)).
In particular if λ_j~c j^{-α} with c>0, α>1, then
 lim_{ε↓0} ε^{1/α} log P(|ρ|>1−ε)
 = −[π/(2 sin(π/α))] (2c/λ_*)^{1/α},
and the same limits hold for B and κ. For the source centered Wiener process λ_j=1/(πj)², this gives −π/√2, precisely the exponential constant of source Eq27, while source provides finer prefactors. No finite-rank formula (angular penalties comparable to log scale there), no assertion pointwise density or exact endpoint prefactor.

## 1. Laplace determinant and elementary scaling
Writing U=||X||²=Σ λ_j ξ_j² for iid standard real normals ξ_j, monotone convergence of nonnegative sum gives finiteness a.s. since trace finite, and dominated convergence of e^{-tU} yields product formula
 E e^{-tU}=∏_j(1+2tλ_j)^−1/2=e^{-Ψ(t)}, t≥0.
The sum finite for finite t (log(1+x)≤x), increasing and concave (sum of increasing concave terms), Ψ(0)=0. Hence for fixed b>0
 min(1,b) Ψ(t) ≤ Ψ(bt) ≤ max(1,b) Ψ(t),
by concavity/monotonicity. These inequalities also hold for variable b=b(t). Infinite rank implies Ψ(t)/log t→∞: for every fixed positive M retain first M positive eigenvalues, yielding liminf≥M/2; M arbitrary. Thus Ψ(t)→∞, and angular losses O(log t) are negligible.

## 2. Tail ratio from Laplace transform, no Gaussian small-ball asymptotic needed
Let V=||Y||² independent copy, and a=1/(2λ_*). For any fixed 0<δ<a there exist c_δ,C_δ>0 such that for all u≥0
 c_δ e^{−(a+δ)u} ≤ P(U>u) ≤ C_δ e^{−(a−δ)u}.
Upper bound Chernoff since E e^{(a−δ) U}=∏(1−2(a−δ)λ_j)^−1/2 finite (factors positive, log series bounded by constant times λ_j using fixed denominator bounded below). Lower bound from U≥λ_* ξ_1² and elementary normal tail asymptotic or integrating Gaussian density over [sqrt(u/λ_*),sqrt(u/λ_*)+1/(1+sqrt(u/λ_*))], which bounds log tail below by −a u−O(log(2+u)); enlarge constants on bounded interval. For clarity strict inequality at u=0 U>0 a.s., no atom.

For 0<ε<1 put q=ε/(2−ε). Event B>1−ε iff V<q U iff U>V/q. Conditioning V gives
 c_δ e^{−Ψ((a+δ)/q)} ≤ P(B>1−ε) ≤ C_δ e^{−Ψ((a−δ)/q)}.
By scaling inequalities and Ψ(a/q)→∞, negative log divided Ψ(a/q) has liminf≥1−δ/a and limsup≤1+δ/a. Let δ↓0. Finally a/q=(1−ε/2)/(λ_* ε), so Ψ(a/q)~Ψ(1/(λ_* ε)) via scaling inequality. This proves first log law.

## 3. Rotational scatter law and transfer to κ
The centered Gaussian pair (X,Y) has the same law after any deterministic real orthogonal mixing of its two components (check all linear projections: centered jointly Gaussian, covariance blocks diagonal C, invariant under O(2)). In particular Gram matrix S has invariant law under orthogonal conjugation. Its trace and eigenvalues are invariant. Introduce independent Haar rotation angle, conjugate S, retaining same distribution. Conditionally on S, the traceless symmetric part has magnitude (μ_1−μ_2)/2 and a uniform double-angle orientation (on circle); hence can realize in law jointly with a uniform Θ∈[0,2π) independent of κ and Gram eigenvalues:
 B=κ cos Θ, ρ=κ sin Θ/√(1−κ² cos²Θ)
up to irrelevant sign of sin Θ. This is exactly source Eq8 mechanism. Valid even if κ=0 (angle can be auxiliary). Denominators positive a.s.: Gaussian infinite rank gives U,V>0 and independent X,Y not collinear, e.g. their first two nondegenerate coordinates are independent continuous bivariate and determinant nonzero a.s.; hence μ_2>0 and κ<1 a.s.

Since B≤κ, P(κ>1−ε)≥P(B>1−ε). Conversely for fixed 0<δ<1/4 and small ε, κ>1−ε and cosΘ>1−δε imply B>(1−ε)(1−δε)>1−(1+δ)ε. Angle probability P(cosΘ>1−δε)≥c_δ√ε, since arccos(1−x)≥√(2x) for x∈(0,1) by cos t≥1−t²/2. By independence
 P(κ>1−ε) ≤ (c_δ√ε)^−1 P(B>1−(1+δ)ε).
Set S_ε=Ψ(1/(λ_* ε)), S_ε/log(1/ε)→∞. Previous ratio law and scaling inequality at 1/(1+δ) squeeze limsup (−logPκ)/S_ε≤1 and liminf≥1/(1+δ). Sending δ↓0 proves κ law for arbitrary spectrum without RV.

## 4. Transfer to the actual correlation
Formula above gives |ρ|≤κ because (1−cos²Θ)/(1−κ²cos²Θ)≤1. Thus P(|ρ|>1−ε) ≤ P(κ>1−ε). For fixed 0<δ<1/4, event sin²Θ≥1−δ/2 has strictly positive probability p_δ independent of ε. Then
 1−ρ²=(1−κ²)/(1−κ²cos²Θ) ≤ (1−κ²)/(1−δ/2).
If κ>1−(1−δ)ε, numerator <2(1−δ)ε−(1−δ)² ε². For small ε this divided by 1−δ/2 is <2ε−ε² (strict inequality already in linear coefficient). Therefore |ρ|>1−ε on this independent product event, yielding
 p_δ P(κ>1−(1−δ)ε) ≤ P(|ρ|>1−ε) ≤ P(κ>1−ε).
Using κ law, scaling Ψ(1/((1−δ)λ_* ε))≤(1−δ)^{-1} S_ε, and δ↓0, proves exact log law. One-sided ρ tail would follow by symmetry up to factor1/2, but not needed. No assumptions of regular variation or monotonic spectral multiplicities beyond ordered indexing and trace class infinite rank.

## 5. Polynomial spectral asymptotic
If λ_j~c j^{-α}, α>1, set L=(2ct)^{1/α}. For exact λ_j=c j^{-α}, Ψ(t)=½Σ_{j≥1} f(j/L) where f(x)=log(1+x^{-α}). This positive decreasing integrable function has logarithmic growth at0 and O(x^-α) decay at infinity. Lower and upper Riemann bounds via monotonicity (∫_{1/L}∞ f≤L^{-1}Σ f(j/L)≤∫_0∞ f) prove sum ~L∫f. Integration by parts gives
 ∫_0∞ log(1+x^{-α})dx = α∫_0∞(1+x^α)^{-1}dx = π/sin(π/α),
using Beta integral Euler reflection. Boundary x f(x)→0 at both endpoints. For asymptotic weights, fix δ∈(0,1), squeeze all sufficiently large j between (1±δ)c j^{-α}; discarded finite head O(log t) negligible compared t^{1/α}; send δ↓0. Consequently Ψ(t)~[π/(2sin(π/α))] (2ct)^{1/α}. Evaluate t=1/(λ_* ε) to obtain constant. This is valid for covariance eigenvalues indexed with multiplicity, even with a finite number of outlier top eigenvalues, which affect λ_* while the bulk decay controls Ψ. No small-ball density or Tauberian theorem needed; classical small-ball precedents naturally relate but the elementary ratio identity exploits independence and exponential upper-tail rate.

## 6. Scope
General tail result is separate from exact Wiener cosine coefficient asymptotic. It extends source endpoint mechanism to any infinite-rank covariance, including irregular decays not of power form, with sharp log law and all-three-observable equivalence; no claim source Wiener result itself new. Does not assert fractional Brownian covariance eigenvalue constants without checking them, density asymptotics, or finite-rank cases. Direct prior gate and two fresh cold audits required.

# Exact extreme-correlation tail prefactors for arbitrary infinite-rank Gaussian covariances

Private candidate Dec29 2026, strengthening dual-cold-passed exact8438B /agent_notes/Pillai-YuleNonsenseCorrelation-AllInfiniteRankGaussianCovariances-UniversalSpectralEndpointLaw-20261229.md. Source Pillai arXiv2612.27038v1 §2 Eq8 same rotational scatter, §4 Eq27 exact Wiener endpoint laws, §10 source dependence. The exact Wiener model prefactor is prior; broader all-spectra formula appears distinct but fresh prior and two cold audits required. Source's density formulas not needed here. Classical Gamma tail and Gaussian quadratic-form exponential tilting credited. This note makes stronger exact probability asymptotic, not density.

## Theorem
Same real separable Hilbert Gaussian assumptions as previous note: independent centered X,Y with common trace-class infinite-rank covariance C; λ_j>0, largest λ_*>0 attained with multiplicity m finite. Define k=m/2, a=1/(2λ_*), W=Σ_{λ_j<λ_*}λ_j ξ_j² independent of the top m coordinates, and
 C_*=a^{k−1} E e^{aW}/Γ(k)∈(0,∞),
 Ψ(t)=½Σ_j log(1+2tλ_j), b(t)=t Ψ'(t)=Σ_j tλ_j/(1+2tλ_j).
For ε∈(0,1), q=ε/(2−ε), t=a/q, r=1−ε. With ρ and B as previous theorem, then as ε↓0,
 P(B>r) ~ C_* (b(t)/a)^{k−1} exp(−Ψ(t)),
 P(|ρ|>r) ~ [2/√(2ε−ε²)] C_* (b(t)/a)^{k−1} exp(−Ψ(t)).
Both exact multiplicative equivalences hold without regular variation, even for irregular eigenvalue decay. Previous log law for κ remains valid; no exact κ prefactor claimed here. In Wiener case k=1/2 and spectrum λ_j=1/(π j)², the same formula reproduces source endpoint exponential and prefactor for correlation survival (source states density prefactor; integrate to compare). No finite rank, density asymptotic or new Wiener priority claim.

## 1. Gamma convolution upper tail
Let U=||X||²=G+W. G Gamma(shape k, rate a), independent W. Since λ_* has finite multiplicity and trace-class compact covariance, second-largest distinct positive eigenvalue λ_{**}<λ_*; choose β>a with β<1/(2λ_{**}). Then E e^{β W}<∞ by Gaussian product and trace. Gamma survival satisfies
 S_G(u) ~ (a^{k−1}/Γ(k))u^{k−1}e^{−au}, u→∞,
and S_G(u)≤C(1+u)^{k−1}e^{−au} for all u≥0 (integrate Gamma density or standard incomplete gamma asymptotic and compact interval). Conditioning W shows
 S_U(u) ~ C_* u^{k−1}e^{−au}.
Proof: on W≤u/2, divide S_G(u−W) by u^{k−1}e^{−au}; bounded by C e^{aW} because ratio (1+u−W)/u lies between 1/2 and2 for large u, including k<1. For each fixed W this tends to a^{k−1} e^{aW}/Γ(k), dominated convergence. On u/2<W≤u the same ratio is bounded by C(1+u)^{|k−1|}e^{aW}, whose expectation on W>u/2 is exponentially small by higher moment at β. On W>u the survival conditional=1 and probability ≤E e^{β W}e^{−βu}, negligible. This handles half-integer k=1/2 without any assumption of a density of W. Also for all u>0
 S_U(u) e^{au} ≤ C (1+u)^{k−1},
by asymptotic at infinity and continuity/boundedness on bounded interval. C_* positive finite.

## 2. Tilted all-real moment concentration
Let V independent copy U. Tilt law by dP_t/dP=e^{−tV+Ψ(t)}. Under P_t, Gaussian coordinates still independent with reduced variances, and
 Z_t=t V = Σ_j c_j(t) ξ_j², c_j=tλ_j/(1+2tλ_j)∈(0,1/2).
This follows from finite-dimensional Gaussian tilt and independence/product, with trace finite; each fixed t series converges a.s. Mean b(t)=Σ c_j(t) finite for fixed t, increases to∞ by infinite rank and each c_j→1/2; Var(Z_t)=2Σ c_j²≤b(t), yielding Z_t/b(t)→1 in probability. For any fixed real p,
 E_t[(Z_t/b(t))^p]→1,
and the powers are uniformly integrable as t→∞. Proof: for |u|≤1/2 the centered log-MGF is
 log E_t exp[u(Z_t−b)]=Σ_j[−½ log(1−2u c_j)−u c_j] ≤ C u² Σ c_j² ≤ C u² b
from Taylor remainder uniform |2u c|≤1/2. Thus P_t(Z_t<b/2)≤e^{−c b} choosing a fixed small negative u. For positive powers, log E_t exp(Z_t/b) ≤C for b large by same MGF estimate, giving all normalized positive power uniform integrability. For negative power p<0 choose integer M>4|p|; for all t sufficiently large the first M coefficients c_j≥1/4, so Z_t≥¼χ²_M in a coupling, hence E_t Z_t^{−2|p|}≤C. On Z_t<b/2, Cauchy–Schwarz gives E_t[(Z_t/b)^p;Z_t<b/2]≤C b^{|p|} e^{−c b/2}→0. On Z_t≥b/2 negative powers bounded, convergence in probability gives expectation limit. Uniform integrability for negative powers follows by same argument at exponent 2p (choose larger M), then moment bound, or by direct bad-tail estimate. Positive/negative no restriction beyond fixed p.

## 3. Exact B tail under tilted law
B>1−ε iff U>V/q. With t=a/q,
 P(B>1−ε)=E S_U(V/q)=e^{−Ψ(t)} E_t[e^{a V/q} S_U(V/q)].
Under P_t put u=V/q=Z_t/a. Then u/(b/a)→1 in probability and u→∞. By §1
 e^{au}S_U(u)/(C_* u^{k−1})→1 as u→∞. For k−1<0 the global bound in §1 gives e^{au}S_U(u)≤C u^{k−1}; if k−1≥0 it gives ≤C'(1+u^{k−1}). After normalizing by (b/a)^{k−1}, both cases uniformly integrable by §2 (k=1 trivial bounded). The ratio normalized by C_* (b/a)^{k−1} tends in probability to1, hence expectation→1. This proves exact B tail.

Consequent rapid ratio property: for fixed c∈(0,1), F_B(c ε)/F_B(ε)→0 with F_B(v)=P(B>1−v). Indeed t'=a(2−cε)/(cε) and t'/t→1/c>1. Each term in b(t) is increasing, and b(t')≤(t'/t)b(t). Thus ratio of prefactors (b(t')/b(t))^{k−1} bounded above uniformly irrespective sign. Since Ψ'(s)=b(s)/s,
 Ψ(t')−Ψ(t)=∫_t^{t'} b(s)ds/s ≥ b(t) log(t'/t)→∞.
The exact asymptotic then gives rapid ratio. No further asymptotic scale assumptions.

## 4. Exact angular endpoint transfer to correlation
Source Eq8 rotation law, independently proved in prior note, gives B=κ cos Θ and |ρ|=κ|sin Θ|/sqrt(1−κ² cos²Θ), uniform Θ independent of κ. Let r=1−ε, s=sqrt(1−r²). For κ>r define u=sqrt(1−r²/κ²)∈[0,s]. Conditional angular probabilities are precisely
 p_B(κ)=P(B>r | κ)=arcsin(u)/π,
 p_ρ(κ)=P(|ρ|>r | κ)=2 arcsin(u/s)/π;
both zero for κ≤r. First comes from cosΘ>r/κ (arccos=arcsin u); second algebra r²<κ²(1−cos²Θ)/(1−κ²cos²Θ) iff |cosΘ|<u/s, giving uniform angle probability 2 arcsin(u/s)/π. Define ratio A=s arcsin(u/s)/arcsin(u) (u>0, continuous limit1 at0). Since arcsin(x)/x monotone on [0,1], and x≤arcsin(x)≤(π/2)x, we have 1≤A≤π/2 uniformly. For κ≤r+δ ε with fixed small δ>0 and ε→0, u²/s²=(κ²−r²)/(κ²(1−r²))≤Cδ because κ≥r≈1, κ−r≤δε. Then A≤1+C'δ uniformly when δ small, by Taylor bounds arcsin(v)=v(1+O(v²)) for v≤1/2. Thus p_ρ is 2p_B/s times a uniformly near-one factor when κ extremely close to threshold.

Far region κ>r+δ ε=1−(1−δ)ε contributes negligible fraction of integrated p_B. To see, angle event cosΘ>1−δε/2 has probability ≥c_δ√ε independent of κ; on intersection with far region, B> (1−(1−δ)ε)(1−δε/2)>1−(1−δ/2)ε. Consequently
 P(κ>r+δ ε)≤c_δ^{-1} ε^{-1/2} F_B((1−δ/2)ε).
Also p_B(κ)≤arcsin(s)/π≤C√ε for all κ. Thus E[p_B;far]≤C_δ F_B((1−δ/2)ε)=o(F_B(ε)) by rapid ratio. Since globally A≤π/2 the far contribution to E[A p_B] is also negligible. On close region 1≤A≤1+Cδ; hence
 1≤ liminf [s P(|ρ|>r)/(2 F_B(ε))] ≤ limsup ≤1+Cδ.
Send δ↓0 to obtain exact P(|ρ|>1−ε) ~ 2 F_B(ε)/sqrt(2ε−ε²). Insert §3 exact B prefactor. This argument avoids source density differentiability and Abel inversion by using conditional angular tails directly.

## 5. Wiener check and scope
λ_j=(πj)^{-2}, λ_*=π^{-2}, a=π²/2, k=1/2. Product E e^{aW}=∏_{j≥2}(1−j^{-2})^{-1/2}=√2 (telescopes). Ψ(t)=½ log[sinh√(2t)/√(2t)], b(t)=¼(√(2t)coth√(2t)−1). Put t=(π²/2)(2−ε)/ε, x=√(2t)~π√(2/ε). Then C_*(b/a)^{-1/2}=√(2/π) b^{-1/2}, e^{-Ψ(t)}=(x/sinh x)^{1/2}~√(2x)e^{-x/2}, b~x/4. Thus F_B(ε)~4/√π e^{-π/√(2ε)} (x/2 differs from π/√(2ε) by o(1)). Correlation survival ~4√(2/π) ε^{-1/2}e^{-π/√(2ε)}. Check with source density fρ(1−ε)~√π ε^{-2}e^{-π/√(2ε)} from Eq27: two tails integrate to 2√π*(2√2/π) ε^{-1/2}e^- =4√(2/π)ε^-1/2 e^-. Thus exact previously known Wiener prefactor agrees.

The result for arbitrary infinite-rank spectra is stronger than previous log theorem and uses the same exact source rotational mechanism. No density asymptotic, exact κ prefactor, finite-rank extension or Gaussian non-identical-covariance angle law. Top multiplicity m appears in prefactor, full spectral determinant in exponential; all classical inputs credited, external priority provisional. Fresh two cold audits needed before release.

# Exact eccentricity endpoint and ratio-density prefactors for all infinite-rank Gaussian spectra

Private separate candidate Dec29 2026. Extends dual-cold-passed 8773B exact correlation and norm-ratio theorem /agent_notes/Pillai-YuleNonsenseCorrelation-AllInfiniteRankGaussianCovariances-ExactSpectralTailPrefactors-20261229.md. Proof lane independently suggested density-Abel route; reconstruct here with explicit arbitrary-spectrum uniform bound. Source Pillai arXiv2612.27038v1 Eq21 exact Abel identity and Wiener model Eq27 exact prior; all-spectrum scope distinct subject to additional direct gate and cold audits. No public edits, no novelty claim for Wiener.

## Statement
Same covariance and notation as previous exact theorem: a=1/(2λ_*), k=(largest eigenvalue multiplicity)/2, C_*=a^{k−1}Ee^{aW}/Γ(k), q=ε/(2−ε), t=a/q, b(t)=tΨ'(t)→∞, r=1−ε and F_B(ε)=P(B>r). Put
 A_ε=2b(t)/[ε(2−ε)].
Then there exists a density h of B on (−1,1) such that
 h(1−ε) ~ A_ε F_B(ε),
 P(κ>1−ε) ~ √(2π r A_ε) F_B(ε).
Combined with previous result P(|ρ|>r)~2F_B(ε)/√(1−r²), this supplies exact multiplicative asymptotics for all three endpoint tails under arbitrary trace-class infinite-rank covariance. No claim about pointwise density of the actual ρ unless separately derived. All finite rank excluded.

## 1. Upper norm density asymptotic
Write U=G+W with G Gamma(k,a) independent W, and choose β>a strictly below reciprocal twice largest lower eigenvalue, as previous proof. W includes at least two positive lower eigenvalues because infinite rank. Two corresponding independent scaled χ²_1 variables have densities c_i x^{−1/2}e^{−a_i x}, a_i>β. Their convolution is bounded by C e^{−β x}∫_0^x v^{−1/2}(x−v)^{−1/2}dv=Cπe^{−βx}. Convolving all other lower coordinates preserves bound up to factor E e^{β W_rest}<∞. Thus W has density f_W(w)≤Ce^{−β w}. This also bounds f_U uniformly, by convolution with G. For u→∞,
 f_U(u)=(a^k/Γ(k))e^{−au} E[e^{aW}(u−W)^{k−1}1_{W<u}]
 ~ a C_* u^{k−1}e^{−au}.
Proof: on W≤u/2 normalize (u−W)^{k−1}/u^{k−1}, bounded by C, pointwise→1, dominated by Ce^{aW}. On u/2<W<u, use f_W(w) bound: normalized integral ≤C e^{−(β−a)u/2}u^{1−k}∫_0^{u/2} y^{k−1}dy=O(u e^{−c u})→0, including k=1/2 singularity. For global bound f_U(u)e^{au}≤C u^{k−1}: for k≥1 direct convolution because (u−W)^{k−1}≤u^{k−1}; for k<1 near0 bounded f_U gives inequality since u^{k−1}≥1, moderate/large follows asymptotic and bounded density. Thus no density endpoint gap.

## 2. Exact ratio density
With V independent copy U, conditional transform B=(U−V)/(U+V) yields
 h(r)=2/(1−r)^2 E[V f_U((1+r)V/(1−r))], −1<r<1.
This is a density version by change of variables and Fubini. Finite value at each r away endpoints follows global bounded f_U and EV<∞. For r=1−ε, use exponential tilt t=a/q as previous exact theorem. Since V/q=Z_t/a and V=Z_t/t, h(r) equals (2/ε²)e^{−Ψ(t)} E_t[V e^{aV/q}f_U(V/q)]. By §1 and tilted all-real moment/UI lemma, integrand normalized by m_t a C_* (b(t)/a)^{k−1} tends in probability to1 and is uniformly integrable: m_t=b(t)/t, and global density bound reduces normalized expression to C (Z_t/b)^k (k>0). Thus
 h(r) ~ (2a m_t/ε²) F_B(ε)= A_ε F_B(ε).
Equality of coefficients since t=a(2−ε)/ε. This is exact all-spectrum endpoint density, no differentiation of F_B used.

## 3. Abel identity without derivative hypotheses
Independent uniform rotation gives B=κ cosΘ. Since κ>0 almost surely for Gaussian pair (e.g. scatter diagonal difference continuous by independent U,V densities), the B density also equals
 h(x)=∫_{κ>|x|} [π√(κ²−x²)]^{−1} P_κ(dκ)
a.e. x, from conditional arcsine density; even if κ=0 had an atom, it affects only x=0. By Tonelli for fixed r∈(0,1), use v↦√(r²+v²), absolutely continuous inverse on any interval away v=0, so a.e. versions agree under integral. Then
 2∫_0^{√(1−r²)}h(√(r²+v²))dv
 = (2/π) ∫_{κ>r} P_κ(dκ) ∫_0^{√(κ²−r²)} (κ²−r²−v²)^{−1/2} dv
 = P(κ>r).
This is the source Eq21 Abel survival formula with a direct proof not requiring h derivative.

## 4. Local saddle-free endpoint Laplace estimate
Let r=1−ε, A=A_ε. For v∈[0,√(1−r²)), define r'=√(r²+v²) and ε'=1−r'≤ε, t'=a(2−ε')/ε'. Previous exact F_B and §2 give uniformly over 0<ε'≤ε small
 h(r')/h(r) = [A_{ε'}/A_ε][b(t')/b(t)]^{k−1} exp(−[Ψ(t')−Ψ(t)])(1+o(1)),
where uniform o(1) follows ordinary asymptotic at ε'↓0, since all arguments ≤ε. (All ratios of exact positive values well-defined.)
Set v=√(r/A) z; upper z=√((1−r²)A/r)→∞ since A ε≈b→∞. For fixed z≥0,
 r'−r=v²/(r'+r) ~ z²/(2A) (z=0 exact0),
 (ε−ε')/ε~ z²(2−ε)/(4 b(t)).
Exact t'/t =[(2−ε')/(2−ε)]·(ε/ε'). Expansion gives
 t'/t=1+ z²/(2 b(t))+o(1/b(t)),
using derivative factor 2/(2−ε). As b(t)→∞, monotonicity b and upper ratio b(t')≤(t'/t)b(t) give b(t')/b(t)→1 and
 Ψ(t')−Ψ(t)=∫_t^{t'} b(w)dw/w →z²/2
by squeezing between b(t)log(t'/t) and b(t')log(t'/t). Also A_{ε'}/A_ε→1. Hence h(r')/h(r)→e^{-z²/2}.

Uniform domination on whole scaled interval is important for arbitrary slowly growing b. Write x=t'/t≥1. The prefactor ratio is at most x^{2+max(k−1,0)}: indeed b(t')/b(t)≤x, ε/ε'≤x and (2−ε)/(2−ε')≤1. Set M=2+max(k−1,0). By Ψ difference≥b(t)log x and b(t)≥2M eventually, the density ratio≤C x^{−b(t)/2}. Moreover log x≥log(ε/ε')≥(ε−ε')/ε, and ε−ε'=v²/(r'+r)≥v²/2. Thus ratio≤C exp[−b(t)v²/(4ε)] = C exp[−r(2−ε)z²/8]≤Ce^{−c z²} for small ε. Extend integrand zero outside scaled interval. Dominated convergence in Abel identity gives
 P(κ>r) ~2 h(r)√(r/A) ∫_0^∞ e^{-z²/2}dz
 =√(2π r A) F_B(ε).
No regular variation or uniform spectral spacing used.

## 5. Wiener check
Previous theorem F_B~4/√π e^{-π/√(2ε)}, b(t)~π/(2√2) ε^{-1/2}, A_ε~π/(2√2) ε^{-3/2}. Therefore h(1−ε)~√(2π) ε^{-3/2}e^{-π/√(2ε)}, and Pκ>1−ε~2^{7/4}√π ε^{-3/4}e^{-π/√(2ε)}, exactly source Eq25/27. No novelty claimed there. All-spectrum exact density h and eccentricity tail distinct extension if priority gate and cold audits pass.

# Exact actual correlation density endpoint, arbitrary infinite-rank Gaussian spectra

Private separate supplement Dec29 2026, conditional on prior exact 8773B tail theorem and new 6340B ratio-density/κ supplement (paths same prefix). Source Pillai arXiv2612.27038v1 Eq8 rotational representation and Eq27 Wiener actual density asymptotic already prior. Here all infinite-rank covariance density version. No global continuous density assertion, no finite rank, no new Wiener priority. Direct scope gate and cold audits requested.

Same notation: r=1−ε, s=√(1−r²), t=a(2−ε)/ε, b(t)→∞, A_ε=2b(t)/[ε(2−ε)], F_B(ε)=P(B>r). The prior ratio-density supplement gives a density version h(r)~A_ε F_B(ε). Then the actual signed correlation ρ admits an even density version f_ρ with
 f_ρ(1−ε) ~ [A_ε/√(2ε−ε²)] F_B(ε)
as ε↓0. Here density version means Lebesgue a.e. agreement; no assertion every version or continuous extension has this pointwise asymptotic.

## Proof
Conditional on κ=k>r, exact angular survival from previous theorem is P(|ρ|>r | κ=k)=(2/π) arcsin(u/s), u=√(1−r²/k²). Differentiating in r on (0,k) gives signed positive-half density
 f(r|k)=√(1−k²)/[π(1−r²)√(k²−r²)].
Indeed (u/s)²=(k²−r²)/(k²(1−r²)), derivative −2r(1−k²)/(k²(1−r²)²), and √(1−(u/s)²)=r√(1−k²)/(k s). Half of negative derivative of absolute survival produces formula, symmetric on negative half. At endpoints no atoms since uniform angle and k<1 a.s.; κ>0 a.s. because U,V independent continuous and κ=0 implies U=V. Fubini over κ gives a density version f*(r)=E[1_{κ>r} f(r|κ)] for almost every r. Likewise h*(r)=E[1_{κ>r}/(π√(κ²−r²))] is a version of B density by conditional arcsine. Use h*(r)=h(r) for all r outside one null set N in (0,1), h the explicit norm-ratio density version in prior note. The formula implies for such r
 f*(r)=1/s·E[1_{κ>r}(π√(κ²−r²))^{-1} √((1−κ²)/(1−r²))] ≤ h(r)/s.
For fixed small δ>0 and r<κ≤r+δε, (κ²−r²)/(1−r²)≤Cδ uniformly for ε small, so multiplier ≥√(1−Cδ) (choose δ small). On far region κ>r+δε, denominator √(κ²−r²)≥c_δ√ε. Previous angular bound at B threshold gives P(κ>r+δε)≤C_δ ε^{-1/2} F_B((1−δ/2)ε); thus contribution of far region to h*≤C_δ ε^{-1} F_B((1−δ/2)ε). But h(r)~ A_ε F_B(ε)~(b(t)/ε)F_B(ε) and rapid ratio F_B(c ε)/F_B(ε)→0 for every fixed c<1, so far contribution is o(h(r)). Hence f*(r) s/h(r) bounded between √(1−Cδ)(1−o(1)) and1 uniformly over r outside N approaching1. Send δ↓0 for equivalence. On null set N define f_ρ(r)=h(r)/s, otherwise f_ρ(r)=f*(r); reflect even to negative half and arbitrary value at0 (single point). This does not change density distribution and supplies all r endpoint equivalence. No conditional-density continuity hypothesis needed.

Wiener case A_ε F_B(ε)~√(2π) ε^{-3/2}e^{-π/√(2ε)}, divide √(2ε) gives √π ε^{-2}e^{-π/√(2ε)}, matching source Eq27 exact prior. Broader all-spectral density version only. All source rotational and Wiener endpoint facts credited.