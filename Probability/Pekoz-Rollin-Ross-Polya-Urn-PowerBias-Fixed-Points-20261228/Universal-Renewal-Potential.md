# Reciprocal renewal reward: exact deterministic centering with almost-sure and L² remainder, and full deterministic urn norm for all interarrivals
28 December 2026. Two independent cold internal mathematical/source audits passed. No new named source resolution count. Strong complement to the earlier finite-mean deterministic and infinite-mean iff PRR manuscript.

## 1. Source and prior
Peköz–Röllin–Ross, arXiv:1607.03211v2 https://arxiv.org/pdf/1607.03211v2, Bernoulli 25(1) 2019 189–220 DOI10.3150/17-BEJ983. Lemma4.2 Eqs(4.2,4.3), PDF pp10–11 lines981–1001, already conditional rising factorial product and exact arrival-epoch decomposition. Lemma4.3 Eq(4.4), pp11–12 lines1103–1127, proves a.s. positive normalization product under finite (1+ε) moment or power lower bound on τ tail. Question3.7 p8 asks martingale a.s./Lp strengthening. He WRS-P009553-v1 https://worldresearchstate.com/research/papers/WRS-P009553/v/1/ Dec14 2026 exact deterministic calendar normalization and positive martingale limit prior, as documented in antecedent Q3.7 manuscript. Our antecedent extends to repeated zero interarrivals, all laws, exact LlogL criterion and infinite-mean reciprocal iff, deterministic correction only finite mean. Probability-lane author explicitly confirmed no current overlap with our full infinite-mean deterministic norm.

**Mandatory classical prior:** Charles M. Newman (1990), *Convergence of the sum of reciprocal renewal times*, Statistics & Probability Letters 10(3),185–187, https://ideas.repec.org/a/eee/stapro/v10y1990i3p185-187.html, publisher PII016771529090071E, author publication list https://math.nyu.edu/~newman/publications.html [98]. Direct publisher-supplied RePEc abstract states necessary and sufficient conditions for almost-sure convergence/divergence of Σ1/(Y1+...+Yj) for iid positive Y; therefore that dichotomy is known and no novelty for its standalone assertion. Full paper not accessible through current publisher fetch and no author-hosted full text seen; exact formula and whether it includes centered limit beyond iff remain unverified, so this stronger manuscript's priority contingent on full prior review. Conventional targeted exact title/author, reciprocal partial sums centered/L²/martingale, renewal harmonic potential, and PRR deterministic infinite-mean normalization searches find Newman and ordinary renewal theory but no precise centered deterministic limit. Earlier live WRS exact source ID and broad urn aliases find deterministic calendar P009553 only; Targeted live WRS broad reciprocal renewal, renewal harmonic potential and log-moment aliases and direct Diderot queries found no matching centered theorem. Newman’s full paper remains unavailable to us, so novelty of the stronger centered limit is explicitly contingent. No absolute novelty certification.

## 2. Main renewal theorem, independent of urn application
Let Y_i iid real-valued random variables satisfying Y_i≥1 a.s., finite a.s. (no first moment condition). Put A_j=Σ_(i=1)^j Y_i, m=E Y∈[1,∞], φ(t)=Ee^{-tY}, d(t)=1−φ(t). Define positive nondecreasing smooth potential
 F(x)=∫_0∞ (e^{-t}−e^{-x t})/d(t) dt, x≥1.
Let H(x)=Σ_{j:A_j≤x} 1/A_j, x≥1. Then there exists a finite random C∈L² such that
                     H(x)−F(x)→C                  (R)
almost surely and in L² as x→∞. Also E C=−E F(Y), so centered reward H(x)−EH(x) converges a.s. and L² to C+E F(Y). The discrete-epoch counterpart Σ_{j≤N}1/A_j−F(A_N) converges to same C a.s. and L². The support lower bound is convenient and exact for urn application τ+1; can scale arbitrary fixed positive lower bound. No claim for general Y approaching 0 with no lower bound.

Additionally F′ satisfies
                     x F′(x)→1/m                  (S)
with 1/∞=0. In particular F(tx)−F(x)→(log t)/m for each fixed t>0, and x exp(−F(x)) is regularly varying of index 1−1/m. This deterministic centering is defined directly by Laplace law, even at infinite mean and no RV assumptions, unlike replacing reciprocal time by truncated expectation in an uncontrolled series.

## 3. Potential identity and centered martingale
For t>0, d(t)>0 smooth increasing concave, d(t)≥1−e^{-t} by Y≥1. Thus at zero difference e^{-t}−e^{-x t}=O_xt, and at infinity exponential decay; F finite for each x≥1 and smooth by dominated differentiation on compact subsets of x>0. Its derivative F′(x)=∫ t e^{-xt}/d(t) dt is positive decreasing. For fixed a≥1,
 Δ(a,Y)=F(a+Y)−F(a)=∫ e^{-at}(1−e^{-tY})/d(t) dt≥0.
Tonelli gives exactly E Δ(a,Y)=1/a. With natural arrival filtration and j≥1 let Δ_j=Δ(A_j,Y_(j+1)) and
 M_N=Σ_{j=1}^{N−1}(Δ_j−1/A_j).
These are centered martingale increments. We prove total second moment of the uncentered increments is finite, without E Y moment assumption.

## 4. Universal quadratic-variation bound
Define N(t,s)=E[(1−e^{-tY})(1−e^{-sY})]=d(t)+d(s)−d(t+s)≥0. By Tonelli and A_j independent of Y_(j+1),
 Σ_{j≥1} EΔ_j²
  =∫_0∞∫_0∞ [N(t,s)/(d(t)d(s))]·[φ(t+s)/d(t+s)] dt ds.      (V)
This identity does not presume sum finite. Symmetrize restrict t≤s. For s≥1, N≤d(t), d(t+s)≥d(s)≥d(1)>0 and φ(t+s)≤e^{−t−s}; so that portion at most constant ∫∫ e^-t-s finite. For 0<t≤s≤1, bound φ≤1 and d(t+s)≥d(s); need show
 I=∫_0^1 [1/d(s)²] ∫_0^s [N(t,s)/d(t)]dt ds <∞.
Since d increasing concave, d(s+t)−d(s)≥t d′(2s) (interval contained in [s,2s]), so
             N(t,s)/d(t) ≤ 1−d′(2s)/G(t), G(t)=d(t)/t.
G positive nonincreasing as d(0)=0, and d′(2s)≥0. Write s=e^-x (x≥0), t=s e^-k (k≥0), c=log 2, m_*(x)=G(e^-x), smooth nondecreasing on R. Chain rule d′(u)=G(u)+uG′(u) implies
 d′(2s)=m_*(x−c)−m_*′(x−c).
Changing variables exactly (dt=s e^-k dk with reversed orientation, ds=s dx reversed) yields
 I ≤ ∫_0∞ dx/m_*(x)² ∫_0∞ e^-k[
       1−m_*(x−c)/m_*(x+k)+m_*′(x−c)/m_*(x+k)] dk.      (B)
Both bracket terms nonnegative. No dyadic discretization needed. For first term let g(x)=1/m_*(x), nonincreasing positive. Since m_*(x−c)≤m_*(x) and m_*(x)≥m_*(−c)>0 for x≥0,
 [1−m_*(x−c)/m_*(x+k)]/m_*(x)²
     = [m_*(x−c)/m_*(x)²] [g(x−c)−g(x+k)]
     ≤ [g(x−c)−g(x+k)] /m_*(−c).
For each k≥0, integral in x is finite and ≤(k+c)g(−c), by writing finite-R difference as integral on initial interval [−c,k] minus terminal interval [R−c,R+k]. This works even if g not integrable individually. Then integrate e^-k(k+c) finite.

For second term,
 m_*′(x−c)/(m_*(x)^2 m_*(x+k))
      ≤m_*′(x−c)/m_*(x−c)^3.
Its integral over x≥0 is at most 1/[2m_*(−c)^2] (differentiate reciprocal square; limit may positive when finite mean). This finite bound independent k and ∫e^-k=1. Thus (B) finite. Return to (V): Σ EΔ_j²<∞. This is the substantive universal harmonic-potential estimate, including arbitrarily slowly divergent and irregular means. It also proves Σ Δ_j²<∞ a.s., so Δ_j→0 a.s.

Each martingale increment variance bounded EΔ_j², hence M_N has bounded second moment, converges a.s. and in L² to M∞, E M∞=0. By telescoping,
 Σ_{j≤N}1/A_j−F(A_N)=−F(A_1)−M_N+1/A_N.           (T)
A_1=Y_1. Its F(A_1) in L²: use
 e^-t−e^-tY ≤ e^-t(1−e^-tY)
and Tonelli, E F(Y)^2 ≤∫∫ e^{-t-s} N(t,s)/(d(t)d(s)) dt ds. For t≤s numerator≤d(t), so integrand≤e^-t-s/d(s); on s≤1 integrate inner length s and d(s)≥1−e^-s≥C s; on s≥1 exponential bound. Thus square integrable. As A_N≥N, Eq(T) yields discrete reward convergence to C=−F(Y_1)−M∞ in a.s. and L², mean stated.

## 5. Continuous physical-time reward and exact expectation centering
For x→∞, let K(x)=max{j:A_j≤x}; eventually K≥1 and tends∞ a.s. Then A_K≤x<A_(K+1) and
 0≤F(x)−F(A_K)≤Δ_K→0 a.s.
Also L² convergence follows since sup_j Δ_j²≤Σ_j Δ_j² integrable, dominate. For random-index M_K→M∞ a.s., L² domination by sup |M_j| square-integrable by Doob L² inequality. Formula(T) with N=K proves (R); on K=0 finite-x negligible, but need control of error on that event for L² convergence: then x<A1, so H(x)=0 and F(x)≤F(A1); event tends false a.s. and E F(A1)^2<∞, hence dominated. E H(x)−F(x)→E C, proving centered reward. This gives finite L² random remainder even when H(x) itself diverges. In particular H∞ finite iff F∞ finite; since F∞=∫ e^-t/d(t), this recovers Newman's known convergence/divergence dichotomy (abstract exact, formula independently derived here). The exact finite L² remainder beyond that criterion is the stronger claim.

## 6. Analytic scale of F and known threshold reductions
By positive derivative and substitution z=x t,
 x F′(x)=∫_0∞ e^-z /G(z/x) dz.
As u↓0, G(u)→EY=m by monotone convergence of (1−e^{-uY})/u. For x≥1, G(z/x)≥G(z), and 1/G(z)=z/d(z)≤C(1+z), so dominated convergence proves (S). Integrating derivative on proportional intervals yields F(tx)−F(x)→log t/m for fixed t, or same when t_x→t∈(0,∞). In latter case use derivative uniformly bounded xF′(x) by preceding integrable envelope; as convergence to constant for x→∞, uniform over proportional intervals also automatic.

When m=∞, F∞=∫ e^-t/d(t) finite iff ∫_1∞ du/[u E min(Y,u)] finite by standard 1−e^-z comparison; this is prior reciprocal-convergence criterion application. Otherwise F(x)→∞ with xF′(x)→0, giving n exp(−F(n))=n times slowly varying factor tending0.

When m<∞, Frullani integral ∫(e^-t−e^-x t)/t dt=log x follows by differentiation or Tonelli over interval. Therefore
 F(x)−(log x)/m=∫ (e^-t−e^-x t)[1/d(t)−1/(m t)]dt ≥0,
 increasing to ∫ e^-t[1/d−1/(m t)] by monotone convergence. Near t=0 d(t)∼m t, so integral finite iff ∫_0^1 [m t−d(t)]t^-2 dt finite; large t≥1 term finite by d≥d(1). Tonelli and u=tY yield
 ∫_0^1 [m t−d(t)]/t² dt
 = E[Y∫_0^Y (u−1+e^-u)/u² du].
For Y≥1 the bracket integral is comparable to log(1+Y): integrable near0 (u²/2 numerator), bounded below on [0,1] by positive constant, and for u≥2 numerator between u/2 and u. Thus finite exactly E Y log(1+Y)<∞, equivalent in urn to Eτ log(1+τ)<∞. This reproduces earlier base threshold by different proof with explicit Laplace correction. No independent priority assertion for the known or already-derived dichotomies.

## 7. Exact deterministic normalization under all renewal immigration laws
Let τ_i iid nonnegative integers, P(τ>0)>0, initial black b and white w positive integers. Define T_j=sum τ_i, Y_i=τ_i+1, A_j=T_j+j, μ=Eτ∈(0,∞], m=μ+1. B_n=max{j:T_j≤n} (possibly B0>0), S_n=b+w+n+B_n. Ordinary draws give white W_n, plus all black immigrations at renewal dates. Conditional calendar normalized H_n=W_n/D_n, D_n=∏_{i=0}^{n−1}(1+1/S_i), has positive finite a.s. limit by the antecedent gamma-factorial martingale result (source integer moments and He calendar prior, no new claim). Briefly f_p(x)=Γ(x+p)/Γ(x) for p>−w gives factors 1+p/S_i, square-summable product ratio versus D_n^p, positive and negative moments, positivity and a.s. convergence. Also B_n/n→1/μ by ordinary or infinite-mean LLN.

Exact telescoping total mass over draws/intermediate black additions gives
 D_n=(S_n/S_0)∏_{j=B_0+1}^{B_n} (1+1/(b+w+A_j−1))^-1.
Because A_j≥j, error replacing logarithms of factors by 1/A_j is summable, and initial terms finite; hence
 log D_n − log S_n + Σ_{j≤B_n}1/A_j → C_0 finite a.s.

Now A_(B_n)=T_(B_n)+B_n≤n+B_n<T_(B_n+1)+B_n+1=A_(B_n+1), even with zero waiting times because B_n counts last arrival at or before n. So Σ_{j≤B_n}1/A_j equals reciprocal reward H(n+B_n). By theorem (R),
 Σ_{j≤B_n}1/A_j −F(n+B_n)→C a.s.
Since (n+B_n)/n→1+1/μ∈[1,∞), by (S),
 F(n+B_n)−F(n)→(1/m)log(1+1/μ).
Also S_n/n→1+1/μ. Therefore
         log D_n −log n +F(n) → finite random constant,
         W_n / [n exp(−F(n))] → Z∈(0,∞) a.s.                (U)
The deterministic normalization is exact for **every** allowed interarrival distribution, including infinite mean with divergent reciprocal integral; no regular variation of τ tail, no extra moment. Index of this norm is μ/(μ+1) for finite μ, 1 for infinite; criterion for uncorrected power exactly as §6. At infinite μ with divergent integral, factor exp(−F(n)) tends0 slowly, completing missing actual deterministic normalization branch of previous manuscript. At finite means it is asymptotically proportional (positive deterministic constant) to previous truncated-mean correction n^λ L(n): both deterministic norms give positive finite a.s. limits of same W_n, so their ratio converges to positive finite constant (deterministic). Does not claim annealed moments at corrected norm or identify law Z by original fixed point absent source assumptions; original n scale in μ∞ already all positive Lp by antecedent.

No new count for same Q3.7. New independent reciprocal-reward structural theorem and complete deterministic expression, subject to classical Newman full-text priority check and independent audits. No external contacts or public edits.
