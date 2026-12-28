# Sharp rare returns of a strongly trained superdiffusive elephant walk: all admissible training strengths

Two independent mathematical/source audits passed; historical priority and external review remain provisional. Fix memory p in (3/4,1), a=2p−1 in (1/2,1), δ=2a−1. No planar, moving-p or conditional return-time claim.

## Source and credit

Zheng Fang, How Long does it Take to Train an Elephant Random Walk, J. Stat. Phys. 193:80 (2026), DOI 10.1007/s10955-026-03646-7, https://arxiv.org/html/2509.15049v2, https://pmc.ncbi.nlm.nih.gov/articles/PMC13282358/. The source defines conditioning on a prescribed first k steps, studies first return for p<3/4 and p=3/4 and notes persistent memory for p>3/4. This is a complementary quantitative superdiffusive phase, not a literal named Fang conjecture. Fang's state k after k steps is covered.

Mandatory recent exact prior: Hélio Trinas, The Prodigal Elephant Returns: Last-Return Laws in the Superdiffusive Regime, arXiv:2611.01279v1, https://arxiv.org/html/2611.01279v1, Theorem 4.1, Lemma 4.6, Eqs. (4.7)–(4.8), directly verified HTML lines 219–309. Exact finite-horizon and infinite-horizon reflection identities, Gaussian x/√k finite-window limit and Gaussian exponential bound are already there. No novelty claim for them. Related prior: Baur–Bertoin urn embedding; Guérin–Laulin–Raschel, arXiv:2308.14630, fixed-point approach to superdiffusive ERW limit and densities; Guérin–Laulin–Raschel–Simon, arXiv:2409.06836, fine limit law tails; the classical Cramér/Bahadur–Rao sharp large-deviation method. We use the continuous-time branching family rather than the discrete limit variable itself. The new candidate is the exact relative asymptotic for every super-√k training, including nearly maximal homogeneous training and crossover to macroscopic bias; no first embedding, reflection or tilted-sum method claim.

Searches for exact source IDs 2509.15049 and 2611.01279 in blakestone-x/math returned no code results; broad indexed exact terms including superdiffusive training return, rare large-deviation saddlepoint, WRS, Project Diderot, Luminary Archive found Fang, Trinas and the above prior but no exact sharp trained-return law. Registry gate provisional pending further direct live searches; not a priority certification.

## 1. Statement

At integer time k prescribe arbitrary first k signs whose sum is x, |x|≤k and x≡k mod 2. Conditional future transition is P(S_{n+1}=S_n+1 | S_n)=(1+a S_n/n)/2. Let τ0=inf{n≥k:S_n=0}; count initial hit at x=0.

Define real W as the L² martingale limit of e^(−at)D_t, where D_t is signed population of the following rate-one independent branching process started from one plus particle: every particle remains and produces one extra child, same sign with probability p and opposite sign otherwise. Let M(u)=E exp(uW), with symmetric domain (−b,b), 0<b<∞. Below we show M diverges at both endpoints and is analytic and strictly log-convex inside. Put for θ∈[0,1],

Λθ(u)=((1+θ)/2) log M(u)+((1−θ)/2)log M(−u).

There is a unique minimizer −tθ, tθ∈[0,b), positive for θ>0, continuous through θ=0, and uniformly bounded away from b. Put Iθ=−Λθ(−tθ), σθ²=Λθ''(−tθ)>0. The exact M equation and normalization are

a u M'(u)=pM(u)^2+(1−p)M(u)M(−u)−M(u),
M(0)=1, M'(0)=1.

For EVERY sequence of admissible initial states with k→∞, |x|/√k→∞, set θ=|x|/k. Then

P_{k,x}(τ0<∞) ~ [2/(tθ √(2π k σθ²))] exp(−k Iθ).                       (1)

In particular (i) θ→0 gives tθ~δθ, Iθ~δθ²/2 and σθ²→1/δ. Thus log return probability ~−δ x²/(2k). (ii) if √k≪|x|≪k^(3/4), then

P_{k,x}(τ0<∞) ~ (2√k/(|x|√(2πδ)))exp(−δ x²/(2k)).

(iii) if |x|=k (all identical training), exact rate I1>0 and prefactor 2/(t1√(2πσ1²k)). Formula (1) uses current θ, not its limit, in exponent and prefactor, so applies to arbitrary minority counts and oscillating strengths. (iv) if |x|/√k→z≥0 finite, return tends 2Φ(−z√δ), Trinas prior.

## 2. Exact branching/sign identity

N_t total population is Yule, no explosion, and e^(−t)N_t converges almost surely to strictly positive gamma variable (sum of k independent exponential mean one variables). This elementary law follows from geometric distribution with parameter e^(−t) for one ancestor, martingale convergence, and branching independence. Jump skeleton records the sequence of child colors: next parent uniformly chosen among current particles, waiting time rate N_t independent of parent/child marks. Thus skeleton from k prescribed colors is exactly the trained walk.

For one plus ancestor, signed population has drift aD_t and signed jumps ±1 with total rate N_t. The martingale W_t=e^(−at)D_t has mean 1, and E⟨W⟩_t=∫_0^t e^(−2as)E N_s ds=∫_0^t exp(−δs)ds. Hence W_t→W a.s. and in L², EW=1, Var W=1/δ. The minus ancestor is its reflected law. First birth time T exponential mean one, then parent and child subfamilies independent:

W =d e^(−aT)(W_1+ε W_2),              (2)

where independent copies W_i and ε has probabilities p for +1 and 1−p for −1. This proves absolute continuity outside possibly 0, by conditioning on the parenthesized value and integrating the continuous independent dilation. If q=P(W=0), sum W_1±W_2 can be zero with probability only q², by independence and nonzero values non-atomic. Thus q=q² and q≠1 by EW=1. W is absolutely continuous. Both signs have positive probability: positive mean forces positive side; if W≥0 a.s., event ε=−1 implies W_1−W_2≥0 a.s., exchangeability forces equality, contradicting Var W>0.

Starting with k_+=(k+x)/2 plus and k_-=(k−x)/2 minus, limit signed martingale equals in law

Z_k=Σ_{i=1}^{k_+}W_i − Σ_{j=1}^{k_-}W'_j,                  (3)

all independent. Since e^(−t)N_t has positive limit, discrete walk scaled by n^a has terminal sign sign Z_k; Z_k is absolutely continuous. For x>0, reflection of the future at first zero preserves law, and any ultimately negative path must hit zero. Thus P(return)=2P(Z_k<0), precisely Trinas Lemma 4.6. Reflection handles negative x.

Finally W dominates −W stochastically: couple jump skeletons started from ±1 by common uniform marks, so order preserved because P(next +1) increases with state, equal parity precludes crossing distinct states without equality. Use identical Yule clock independent of both skeletons. Order of e^(−at)D_t survives limit. Thus M(u)≥M(−u) for u>0 whenever both finite.

## 3. Exponential moments and saddle domain

For each integer r≥3 prove sup_t E|W_t|^r finite by induction from r=1,2. Conditioning on first birth before t, using |left+right|^r≤(|left|+|right|)^r and independence, gives for B_r(t)=sup_{s≤t}E|W_s|^r:

B_r(t) ≤1+[2B_r(t)+Σ_{j=1}^{r−1} binom(r,j) B_j(∞)B_{r−j}(∞)]/(1+ar).

All finite-time bounds hold since Yule has finite moments at fixed t, and ar>1. Uniform bound follows. Passing to W by Fatou and applying (2), m_r=E|W|^r satisfy

(ar−1)m_r ≤Σ_{j=1}^{r−1}binom(r,j)m_jm_{r−j}.

For m1 choose C≥m1/δ. Induction m_r≤δ C^r r! follows from δ(r−1)≤ar−1 for r≥2. Thus exponential moments in neighborhood of zero and analytic M there. Equation (2) gives M(u)=∫_0^∞ e^(−s)[pM(ue^(−as))²+(1−p)M(ue^(−as))M(−ue^(−as))]ds. On the symmetric interval of finiteness, variable x=e^(−as) yields the displayed differential equation for M by differentiation after change of integration endpoints (no external ODE prior required). Write A(t)=M(t), B(t)=M(−t), t>0; then

at A'=pA²+(1−p)AB−A,
at B'=pB²+(1−p)AB−B.

Let b be radius of convergence of E cosh(tW), i.e. minimum of positive/negative mgf radii by monotone convergence of nonnegative even terms. For 0<t<b, A≥B, A≥exp(t), and A strictly increasing by EW=1 and convexity. If b=∞, at A'≥pA²−A implies finite-time blowup: after A≥2/p, (1/A)'≤−p/(2at) integrates negatively. Thus b<∞. If A bounded at b, B also bounded and convex B has finite limit there; analytic ODE at positive b gives local analytic extension beyond b of both A and B. The even Taylor series with nonnegative coefficients of E cosh(tW) must be singular at its positive radius (Pringsheim's theorem), contradiction. Hence A→∞. Since at A'≤A², integrate (1/A)'≥−1/(at) from t to b to get 1/A(t)≤(1/a)log(b/t)≤C(b−t) near b. Then (log B)'≥[(1−p)A−1]/(at) has nonintegrable positive lower bound, hence B→∞ too. Both mgfs diverge at b, and neither has larger one-sided domain. All derivatives analytic on interior via exponential margins.

Strict log-convexity of M follows from nondegenerate tilted W. Λθ is strictly convex, Λθ'(0)=θ; for θ>0 derivative at a unique negative minimizer is zero since Λθ blows up at −b. For θ=0 symmetry gives t0=0. Uniform lower bound on Λθ(u) near −b follows from min(log A,log B)→∞; hence all minimizers lie in compact interior. Implicit function and strict Hessian give smooth dependence, bounded positive σθ². At θ=0, Λθ''(0)=1/δ, yielding tθ=δθ+O(θ³) and Iθ=δθ²/2+O(θ⁴) by analyticity and even symmetry I_{−θ}=Iθ (extend θ to [−1,1], t odd). Var limit immediate. This proves the stated moderate window expansions.

## 4. Exact uniform sharp tilted tail

For x>0 let θ=x/k, t=tθ. Tilt every summand Y in (3) by dP_t/dP=e^(−tY)/E e^(−tY). Under the product tilt the signed family sum Z has mean kΛθ'(−t)=0, variance kσθ², and bounded third centered absolute moments uniformly over θ and either sign: all t lie in fixed compact within common exponential domain. Exact identity

P(Z<0)=exp(−k Iθ) E_t[exp(tZ) 1_{Z<0}].               (4)

We prove the last expectation ~[t√(2πkσθ²)]^−1 whenever t√k→∞. This condition is equivalent to x/√k→∞ under compact minimizer and positive linear derivative at zero.

Case t→0. For standardized Y=Z/(σθ√k), Berry–Esseen for independent non-identical centered summands gives uniform CDF error O(k^−1/2) since total variance bounded below and third moments uniformly bounded. Apply to bounded-variation function e^(λ y)1_{y<0}, λ=tσθ√k→∞, total variation 2. Hence its expectation differs from Gaussian expectation by O(k^−1/2). The Gaussian integral is ∫_{−∞}^0 e^(λ y)e^(−y²/2)dy/√(2π)~1/(λ√(2π)), by s=−λy and dominated convergence. Relative error O(λ/√k)=O(t)→0.

Case t→t*>0 along any subsequence (t* strictly below b). Here use a local limit proof requiring only absolute continuity of W, not bounded density. For either sign and compact tilt range, tilted densities vary continuously in L¹ by dominated convergence with an exponential margin. Therefore their characteristic functions vanish uniformly at infinity by finite L¹ net and Riemann–Lebesgue. For each frequency u≠0, abs characteristic <1 by absolute continuity, uniformly <1 on every fixed region |u|≥ε by compactness and uniform decay. At small u, uniform expansion of centered characteristic has log =−variance×u²/2+O(|u|³) by third moments, and absolute product ≤exp(−c k u²) for |u|≤ε. Individual centering only contributes phases, total center zero. Thus for smooth compactly supported φ (Fourier transform integrable), Fourier inversion and dominated convergence with u=v/√k give

√k E_t φ(Z) → (2π σ_*²)^−1/2 ∫φ(z) dz,

where σ_*² is the subsequential σθ² limit (θ may first be sent along convergent subsequence). High frequencies contribute O(√k ρ^k ∫|φhat|); near zero product converges exp(−σ_*²v²/2). We extend to φ=e^(tz)1_{z<0} by a concentration bound. For an interval length ℓ fixed positive, use translated gℓ(z)=C(sin(z/ℓ)/(z/ℓ))² centered at interval midpoint; gℓ≥1 on that interval, L¹ norm O(ℓ), Fourier transform supported in |u|≤2/ℓ and bounded O(ℓ). The same low/high estimates imply limsup √k sup_y P_t(Z∈[y,y+ℓ])≤Cℓ, absolute C independent of ℓ (for each fixed ℓ before k→∞). In particular bound at ℓ=1 uniform for all intervals and sufficiently large k. Remove z∈(−h,h) at cost O(h)/√k, and z<−R by summing length-one intervals each weight ≤exp(−t*(R+j)/2), cost O(exp(−t*R/2))/√k. On remaining compact region, t→t* uniform exponential convergence and approximation by smooth functions with bounded-support errors (also use interval concentration). Let h→0 and R→∞. This yields

√k E_t[e^(tZ)1_{Z<0}]→ (2πσ_*²)^−1/2 ∫_{−∞}^0 e^(t*z)dz
=1/(t*√(2πσ_*²)).

Every sequence has subsequences in these two cases including θ→1, because parameters compact. Therefore exact relative asymptotic (1) follows from (4) and reflection.

Finite central window already prior: from independent family sums, variance k/δ and mean x, the standardized CLT yields 2Φ(−z√δ), no atom at zero issue; x=0 initial hit exactly one. For θ→0, log-prefactor O(log(t√k))=o(k t²), justifying logarithmic equivalent even very slowly beyond central window. Exponential rate and coefficient are determined by actual M, not an approximation replacing the limit law with Gaussian at macroscopic θ.

## 5. Scope and checks

- For p=1, positive trained state never returns; excluded. p=3/4 has unbounded martingale quadratic variation and is Fang's different exponential clock phase, excluded.
- No assumption on order of the prescribed initial signs; transition sufficient statistics k,x prove exact scope.
- Both one-sided Laplace divergences matter to include all-positive states; positive finite radius alone would not establish its saddle.
- No inference about conditional return time, path, last-return law, planar training, p varying with k or multidimensional urns.
- Classical tilted-sum theorem is prior; new source application and exact crossover rate candidate only. Need independent source and math review, direct specialty gate before release.


[Conditional return clock](Conditional-First-Return.md) · [Unit factor editorial](Unit-Clock-Factor.md) · [Energy audit](Audit-Energy.md) · [Geometry audit](Audit-Geometry.md).
