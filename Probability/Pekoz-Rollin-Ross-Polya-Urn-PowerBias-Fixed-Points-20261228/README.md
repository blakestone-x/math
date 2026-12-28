# Pólya urn power-bias fixed points: existence for every mixture, scale uniqueness, and inverse urn limit

28 December 2026. Two separate internal cold mathematical/source audits passed. This resolves the exact fixed-point question and equivalent parameter-identification question from Peköz–Röllin–Ross, and the proposed inversion under the original urn convergence hypotheses. It also identifies a necessary endpoint correction to the printed UL normalization. No assertion of first priority absent review.

## 1. Primary source and precise claims

Erol Peköz, Adrian Röllin, Nathan Ross, *Pólya urns with immigration at random times*, arXiv:1607.03211v2 (4 Sep 2017), https://arxiv.org/pdf/1607.03211v2, Bernoulli 25(1) (2019), 189–220, DOI10.3150/17-BEJ983. Actual arXiv PDF pp1–3 defines UL family (1.1),(1.2), asserts moment identity (1.3), scaling (1.4), and Theorems1.2–1.3. PDF pp5–6 Definition2.1 nonnegative-integer power bias (Proposition2.2(ii) explicitly uses positive-integer mixtures), Proposition2.2 and fixed equation (2.3), Remark2.3 explicitly leaves existence for arbitrary mixture unresolved. PDF p7 Question3.1 asks uniqueness up to scaling for fixed equation (explicitly called most pressing), Conjecture3.2 proposes inverse urn limit with possibly further conditions, Question3.3 asks for two nonscaled UL laws with identical products a_k E X^k. Published Bernoulli bibliographic source directly verified, source queries return same question; exact printed equations reviewed from arXiv v2 PDF. The correction below is pinned to exact arXiv v2; one audit checked the published journal text as well, but this packet does not rely on journal typesetting or claim a new journal-version erratum.

Let w>0 arbitrary real, ψ a probability distribution on positive integers (not assumed any moments). For X>0 a.s., with finite moments E X^k whenever ψ_k>0, define ψ-power bias X^(ψ) by expectation E f(X^(ψ))=Σ ψ_k E[X^k f(X)]/E X^k. Let V independent Beta(w,1), supported (0,1). 

**Theorem A:** Equation X =d V X^(ψ) has a strictly positive solution for every positive-integer ψ mixture and every real w>0, as established by the finite-support argument and the compactness passage below. Among all positive solutions, it is unique up to positive deterministic scaling. The existence argument below uses positive integer w source Theorem1.3; a separate elementary finite-support variational argument extends all real w>0 as shown in §5. All solutions have all positive integer moments, and normalized E X=1 yields moment upper bound μ_{k+1}≤(1+k/w) μ_k, k≥1.

**Theorem B:** For any w>0, two UL(w,a), UL(w,b) distributions with equal coordinate products a_k E X^k=b_k E Y^k for all positive k are scaled versions. This holds even for the full literally printed UL class where the coordinate mass sum may be less than one. Thus exact Q3.1 yes and Q3.3 no.

**Theorem C:** For any coefficient sequence as source with proper normalization ψ_k=a_k E X^k summing to1, such that shifted π_j=ψ_{j+1} meets source Theorem1.3 hypotheses (in particular appropriate positive mean and all finite moments, or its superheavy tail lower condition), the inverse urn law Conj3.2 follows exactly with scaling θ=m_1(1,w,π)/E X. Conj3.2 explicitly permits further conditions; our result removes the identified uniqueness barrier under the source convergence regime, not a source-wide deterministic power normalization outside that regime. The π=δ0 case excluded by urn model is not claimed.

## 2. Density and exact endpoint identity (normalization correction)

For sequence a_k≥0 not identically zero let R∈(0,∞] be radius of power series A(x)=Σ_{k≥1}a_k x^k, Φ(x)=Σ a_k x^k/k. Source UL(w,a) density proportional to x^(w−1) exp(−w Φ(x)), 0<x<R. All moments finite: if R finite bounded support; otherwise at least one positive a_k gives stretched exponential tail. The density of X_log=log X on (−∞,r), r=log R, is
 g_a(y)=C_a exp[w y−w Σ a_k e^{ky}/k].
It is strictly positive C^∞ on open interval, log-concave, derivative
 g_a'(y)=−V_a'(y)g_a(y), V_a'(y)=w(Σ a_k e^{ky}−1).
At −∞ g_a→0. At +∞ when r=∞ g_a→0 (single nonzero term dominates); for finite r the left endpoint value d_a=lim_{y↑r}g_a(y)=C_a R^w exp(−w Φ(R−))≥0, convention exp(−∞)=0. Derivative changes sign at most once since A increasing. It is absolutely integrable, bounded variation; integration over full support and monotone convergence gives the exact identity
  Σ a_k μ_k=1−d_a/w.                       (E0)
More generally integrating derivative of e^{k y}g_a(y), with nonnegative real k, gives
  w Σ a_l μ_{k+l}=(w+k) μ_k−R^k d_a         (E1)
where boundary term zero for r∞ (not indeterminate product); finite R ordinary. Thus ∑a_k μ_k≤1, equality exactly if R∞ or Φ(R−)=∞. In that case source (1.3) holds. This need not follow from finite nonzero radius: a_k=1/k² has R=1, A(1−)=Σ1/k² finite and Φ(1−)=Σ1/k³ finite. Even a_k=1/k gives A divergent at1 but Φ finite. Consequently literal arXiv v2 Lemma1.1 assertion for all nonnegative coefficient sequences omits boundary term; its appeal to Titchmarsh claiming A(R−) and hence Φ(R−) divergent is not valid. This does not invalidate source urn limit family whose coefficients come from actual fixed points; it does require adding (E0) normalization condition when forming an immigration law from arbitrary coefficients.

Source Proposition2.2(ii) says every positive fixed point must have UL density with a_k=ψ_k/μ_k if ψ_k>0, zero otherwise. We can derive directly, making endpoint conditions unambiguous. The independent multiplier V with density w v^(w−1) gives X absolutely continuous with density
 u(x)=w x^(w−1) ∫_{(x,∞)} t^(−w) Law(X^(ψ))(dt).
As mixture power bias has density A(t) u(t), this gives u(x)/x^(w−1)=w ∫_x∞ t^(−w) A(t)u(t)dt. Positive X has support essential supremum R0∈(0,∞]; for x<R0, every ψ moment finite and choose b>x with positive P(X≥b), to bound a_k x^k≤ψ_k (x/b)^k /P(X≥b), so A(x) finite. The displayed integral is positive and finite for x>0 inside support (≤w x^−w since X^(ψ) probability). Differentiate a.e. to derive (log [u(x)/x^(w−1)])' = −w A(x)/x; solution has stated density, positive on 0<x<R0. If R0 finite, the integral tends0 as x↑R0 because X^(ψ) has no atom (already X AC), so Φ(R0−)=∞; A's radius exactly R0 (at least R0 by moment bound, cannot exceed if Φ divergent). If R0∞ radius infinite. Thus all moments finite from the density; converse via (E0) with zero endpoint and the same integral identity yields fixed point. This reproduces the characterization credited to source Proposition2.2 and Pakes–Navarro 2007, adding explicit boundary care.

## 3. Scale uniqueness by clipped quantile transport (all countable mixtures)

It suffices to prove Theorem B, since two fixed points have equal products a_k μ_k=ψ_k. Let g_a,g_b denote log densities on intervals as in §2. Assume common weights m_k=a_k μ_k=b_k ν_k, k≥1. Since all moments positive finite, active coefficient sets equal. Let M0=Σ m_k≤1, positive, and d_a=d_b=w(1−M0) by (E0). Let H_a,H_b distribution functions of log variables; their increasing quantile transport T=H_b^-1∘H_a is a C^1 diffeomorphism onto target interval, T'>0, with T transported law g_b and derivative T'=g_a/g_b(T). Denote Y∼g_a and D(y)=T(y)−y. For any integer L≥1 put h_L(y)=clip_[−L,L](D(y)), continuous locally absolutely continuous. For every active k, write U_k=a_k e^{kY}, W_k=b_k e^{kT(Y)}; E U_k=E W_k=m_k. Their difference W_k−U_k has sign of D(Y)−c_k, c_k=(log a_k−log b_k)/k. Since clip is nondecreasing,
 E[(W_k−U_k) h_L(Y)]
 = E[(W_k−U_k)(clip_L(D(Y))−clip_L(c_k))] ≥0.
All expectations finite absolutely, bounded by 2L m_k for terms before subtracting constant, so summation justified (Σm_k≤1). Using the potential derivatives in §2 gives
  E[(V_b'(T(Y))−V_a'(Y)) h_L(Y)] ≥0.                (S)

Integrate by parts in each log density. First on finite compact subintervals, g_a' absolutely integrable globally and h_L bounded. Its derivative equals 1_{|D|<L}(T'−1) a.e. (at equality level sets derivative zero a.e., standard absolutely-continuous chain rule). Negative part bounded by1, hence negative derivative integral against g_a finite; compact integration-by-parts identity, bounded endpoint values and g_a' integrable imply positive part finite as intervals exhaust. Thus the limiting identity is rigorously valid even if T' globally unbounded. Likewise in target coordinates h_L(T^-1(z))=clip_L(z−T^-1(z)), derivative 1_{|D(T^-1(z))|<L}(1−(T^-1)'(z)), positive part ≤1. Its negative derivative integral against g_b finite by the same compact exhaustion. Boundaries at −∞ vanish because h bounded and densities vanish. At upper endpoints, if common d_a=d_b=0 no terminal term. If common d>0, both radii finite, and D(y)→r_b−r_a as y→r_a−, so upper boundary h_L value identical on both intervals and density height d identical. Consequently boundary terms cancel on subtracting the identities, **also for defective coefficient masses**.

Explicitly, E[V_a'(Y) h_L(Y)] equals E[h_L'(Y)] minus right boundary product, and the analogous target equality. Using change of variables and (T^-1)'(T)=1/T', subtraction gives
 E[(V_b'(T(Y))−V_a'(Y)) h_L(Y)]
 = E[1_{|D(Y)|<L}(1−1/T'−(T'−1))]
 = − E[1_{|D(Y)|<L}(T'+1/T'−2)] ≤0.               (I)

Combine (S),(I), so T'=1 almost everywhere on the set |D|<L, for each integer L. Union exhausts the open source support because D finite there, and g_a strictly positive. T' continuous hence T'=1 everywhere, T(y)=y+c. Exponentiation gives target law e^c times source law. This is the exact scale uniqueness claim, no differentiating infinite dimensional parameter series or assuming integrability of unbounded displacement. In particular Q3.3 literally answered negative even when both UL laws have nonnormalizable subprobability mass vector.

## 4. Finite and arbitrary mixture existence once finite-support construction known

Let ψ^(n) truncate original ψ at n and renormalize, omitting initial n with no positive mass. For positive integer w, each finite-support ψ^(n) has a fixed-point solution from source Theorem1.3 using π_j=ψ^(n)_{j+1}, which has finite moments all orders and positive mean unless ψ^(n)=δ_1 (gamma solution direct). In finite-support case the UL radius is infinite, so source endpoint omission irrelevant. Normalize each solution X_n to mean1 (scaling invariance). For arbitrary real w>0 finite-support existence can be proved independently by §5.

For normalized fixed point with all moments finite, (E1) and d=0 give for integer k≥1
  (w+k) μ_k/w = Σ ψ_l μ_{k+l}/μ_l.
The moment sequence is log-convex by Hölder, so μ_{k+l}/μ_l≥μ_{k+1}/μ_1=μ_{k+1} for l≥1, multiplying increasing consecutive ratios or convexity of log moments. Thus μ_{k+1}≤(1+k/w) μ_k. By induction the gamma moment majorant (shape w rate w, mean1) bounds all integer moments uniformly in ψ. This gives tightness and strong moment UI at every fixed order. Every subsequential weak limit has mean1 and all moments.

To exclude an atom at zero, source fixed-point coefficients a_{n,k}=ψ^(n)_k/μ_{n,k}≤ψ^(n)_k by Jensen. Thus at x≤1/2, Φ_n(x)=Σ a_{n,k}x^k/k≤1 (even ≤x), and radius at least1. The density c_n x^{w−1}exp(−wΦ_n(x)) gives c_n≤[e^−w ∫_{1/4}^{1/2}x^(w−1)dx]^−1. Consequently P(X_n<ε)≤C ε^w for 0<ε≤1/2, uniform. Any limit X positive a.s. (Portmanteau on open [0,ε) within [0,∞)). For each fixed k, moment UI and strictly positive limiting μ_k imply convergence of k-power-biased laws. Then ψ^(n)→ψ in total variation and finite-coordinate convergence of biased laws imply convergence of the mixtures X_n^(ψ^n)→X^(ψ); bound discarded tails by ψ mass. Multiplication by independent V continuous, preserves equation in limit. Existence all ψ and uniqueness mean-normalized from §3, so all subsequences same limit. No moment restriction on ψ itself.

## 5. Finite-support existence for all real w>0

Let active set K be finite nonempty, all ψ_k>0. For a_k=e^{u_k}>0 on K and log density, define Z(u)=∫_R exp(w y−w Σ_{k∈K}e^{u_k+ky}/k)dy, finite. Set objective
  J(u)=log Z(u)+(w Σ_{k∈K} ψ_k u_k/k).
Adding c k to u_k shifts y by c and multiplies Z by e^(-w c), cancels linear term because Σψ=1. Therefore optimize over gauge max_k u_k/k=0 (every u≤0 and at least one u_k=0). There Z(u) has uniform finite upper bound: some active k coefficient1, then Z≤∫ exp(w y−w e^{k y}/k)dy, finite maximum over finite K; also positive lower bound from all a≤1 (not essential). If gauge coordinates escape to −∞, some u_j→−∞ and linear term tends−∞ since ψ_j>0 and each u_k≤0. Hence J attains maximum by continuity on gauge set, using compactness of superlevel sets. Gauge invariance makes this a global maximum over all real u. Z differentiable by locally uniform stretched exponential domination, so at maximizer ∂_{u_k} log Z=−w a_k μ_k/k and critical J implies a_k μ_k=ψ_k for each k. Since finite polynomial radius∞ and boundary vanishes, (E0) and converse §2 give fixed point. Includes singleton ψ by same gauge and explicit gamma-root if desired. No external urn theorem needed; all real w allowable. This completes §4 existence without real-parameter restrictions.

## 6. Conj3.2 inversion and correction scope

For any sequence a as source whose ψ products sum to1 (exact criterion §2), positive mean π_j=ψ_{j+1}, and original Theorem1.3 assumptions (all moments of interarrival finite or lower bound P(τ>n)≥C n^{−(1−ε)} with ε>0 as printed), apply Theorem1.3 to initial black b=1 white w positive integer. The limit Y=UL(w,ψ_k/m_k) has moments m_k and same ψ products. By Theorem B, Y=θX in law, θ=m_1/E X as requested. This proves inversion for precisely stated source moment regimes, without extra unknown identifiability. It also yields convergence under any future distinct urn theorem proving a subsequential fixed point with the same mixture and a fixed limiting first moment. It does not claim deterministic power normalization for all finite-mean π; Q3.7 almost sure and weaker moment hypotheses separate. Existence of a unique fixed point for every mixture does not imply actual urn convergence under arbitrary calendars.

## 7. Prior and status

- Original source 1607.03211v2 arXiv exact pp5–7 reviewed, original Lemma1.1 endpoint assertion lines135–137 checked and explicit counterexample. The source already establishes UL characterization and convergence in prescribed regimes; Pakes–Navarro 2007 Thm3.1 credited by source, characterization not claimed new.
- Current GitHub code search repository main 9b7f660591216d2453c44baefcbe9e23080f3de8 for exact 1607.03211 zero; Pekoz only Cai–Devroye unary reference on unrelated compound Poisson; broader Polya urn immigration terms did not locate same program. Internal source-folder aliases should still be checked by root.
- Direct live WRS 13,837 PDF versions: exact 1607.03211 and Pekoz Rollin Ross immigration return WRS-P009553-v1 (14 Dec 2026), https://worldresearchstate.com/research/papers/WRS-P009553/v/1/, directly reviewed. It addresses Kuba arXiv2406.19110 deterministic immigration calendars, full normalized martingale law/identifiability and growth criteria, not random power-bias mixture uniqueness. Credit this exact prior if extending martingale Q3.7, not claim novelty of calendar martingale. Power bias urn fixed point matched unrelated preferential attachment and finite-memory network urn work; Pólya immigration UL uniqueness zero. Conventional exact authors, title, unique power bias and question number searches returned original paper and related/general material, no exact uniqueness proof identified. Direct Diderot/Luminary new source gate still needed before release. 
- This is proof candidate, no public edits, no human acceptance or first-priority guarantee. Theorem A/B full existence+unique scale all arbitrary countable positive-integer mixture; inversion only correct source hypotheses. 


Priority follow-up: direct Diderot and Luminary exact and author/topic queries found no matching fixed-point resolution. He WRS-P009553 treats deterministic immigration calendars, not this fixed-point identification; separate calendar results must credit it. Direct WRS exact and broad queries found no corresponding fixed-point theorem. Historical priority remains provisional. Definition 2.1 admits a zero index, but the positive-integer mixture class in Proposition 2.2(ii) and the question itself is the stated scope of this packet.


## All-renewal Q3.7 follow-up

   [Q3.7 all-renewal almost-sure normalization](Probability/Pekoz-Rollin-Ross-Polya-Urn-PowerBias-Fixed-Points-20261228/All-Renewal-Normalization.md): exact finite-mean LlogL threshold and deterministic slowly varying correction, all real conditional moments in admissible range; infinite-mean reciprocal criterion prior Newman 1990 credited, source PRR integer/epoch formulas and He deterministic calendar prior. Two cold audits, no general fixed-point law identification outside source.


## Arbitrary real power mixtures

   [Every Borel nonnegative real exponent law except pure zero](Probability/Pekoz-Rollin-Ross-Polya-Urn-PowerBias-Fixed-Points-20261228/All-Borel-Real-Exponent-Mixtures.md): exact existence, scale uniqueness, all moments and weak normalized continuity, including collapse to δ₀ with higher moments escaping as exponents tend to zero. Two cold audits; earlier single-exponent generalized gamma result credited. Abstract extension, not an actual noninteger urn model.


## Conjectural Example 3.10

   [Complete phase answer to Conjectural Example 3.10](Probability/Pekoz-Rollin-Ross-Polya-Urn-PowerBias-Fixed-Points-20261228/Conjectural-Example-3-10-Exact-Phase.md): exact unscaled Beta(w,r+1) for r=wβ<1, original scale collapses at r=1 with exact log correction, and positive but unbounded limit for r>1 (scaled Beta false) with quantified lower tail. Two cold audits; no full finite-mean limiting law claim.


## Universal deterministic renewal normalization

   [Universal deterministic reciprocal-renewal potential](Probability/Pekoz-Rollin-Ross-Polya-Urn-PowerBias-Fixed-Points-20261228/Universal-Renewal-Potential.md): every iid interarrival law bounded below by 1, exact deterministic centering H(x)−F(x) converges a.s. and in L²; explicit positive a.s. urn normalization n exp(−F(n)) for all means. Two cold audits. Newman 1990 exact reciprocal criterion known; stronger centering priority contingent on unavailable full prior text.


## Supporting actual finite-mixture Lean proof

   [44 Lean declarations establish actual normalized finite-positive-real-power mixture existence](Probability/Pekoz-Rollin-Ross-Polya-Urn-PowerBias-Fixed-Points-20261228/FinitePowerBias-Lean/README.md), including continuous log-density variational maximum, coefficient identities, density normalization and exact power-biased convolution. Independent replay passed; unrestricted Borel extension remains prose. [18 Lean declarations prove countable positive-real exponent scale uniqueness of actual probability laws](CountablePowerBiasUniqueness-Lean/README.md) under explicit analytic hypotheses; [34 integrated Lean declarations](LogDensityRealization-Lean/README.md) now derive the quantile, inverse-CDF and endpoint hypotheses from actual normalized positive log densities and the score ODE; [Full 88-declaration Lean proof](FullPowerBiasFixedPoint-Lean/README.md) now establishes actual arbitrary positive probability fixed-point law scale uniqueness (all active positive real powers), deriving the density and score ODE rather than assuming them. Includes preceding 34 declarations, not additional count. Countable existence and inverse urn convergence remain separate prose.
