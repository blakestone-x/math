# A heavy-tailed arithmetic cycle law for direct products of random permutations

Internally audited theorem, 28 December 2026. Two independent mathematical cold audits, source verification and director reconstruction passed. Natural substantial source extension, not a named conjecture resolution.

## 1. Source and theorem

Persi Diaconis and Nathan Tung, *Poisson approximation for large permutation groups*, Adv Appl Math167 (2025), 102883, DOI10.1016/j.aam.2025.102883, arXiv2408.06611v2 final published version (April28 2025), direct https://arxiv.org/abs/2408.06611 and https://arxiv.org/pdf/2408.06611. §5.3 pp18–20 studies coordinatewise direct-product action S_k×S_n, attributed to Kingman; Proposition5 is classical Pólya cycle-index gcd/lcm formula; Theorem13–14 gives fixed-length joint cycle count limits and total variation. The present result concerns **total number of cycles**, with a moving rare gcd point process not determined by fixed-length convergence. This is a natural substantial new distributional direction from that source, not a numbered conjecture resolution. Classical Feller coupling, independent Poisson cycle approximation and cycle factorial moments fully credited; source Thm8 for Γ=S1 gives TV≤2B/n, and §5.3 credits Pólya. No new gcd identity or general Poisson-process theorem claimed.

Exact live repo query 2408.06611 zero at index 47e85b9096944524384b25b3fc813d3c760f0868; direct title, product action gcd total cycle count limit/variance asymptotic and indexed WRS/Diderot searches returned source, classical identity and algebraic cycle indices, no exact asymptotic theorem verified. Direct WRS/Diderot source and alias checks completed 28 December 2026: prior related AttractorState work concerns wreath-product fixed windows, not Cartesian total gcd. External priority provisional.

Let σ,τ be independent uniform permutations on n,k symbols and let T_{n,k} be the number of cycles in (σ,τ) acting coordinatewise on [n]×[k], NOT the product στ acting on a single set and not the wreath action. Write a=log n, b=log k, A=ab, m=min(a,b), M=max(a,b), assume both n,k→∞. Let c=1/ζ(2)=6/π² and γ_E Euler constant.

**(i) Mean, all sequences:** E T_{n,k} ~ c (m² M/2−m³/6).

**(ii) Typical law:** Whenever log A=o(m),
```
 T_{n,k}/[c A log A] -> 1 in probability.
```
This allows highly disparate dimensions, e.g. b=exp(a^θ), θ<1. No typical-law claim for all arbitrary rates outside this regime.

**(iii) Marked rare pair process:** With same condition log A=o(m), let Π_{n,k} place one atom (gcd(i,j)/A, log i/a, log j/b) for each pair consisting of an actual cycle of σ of length i and an actual cycle of τ of length j, including all repeated-length multiplicities. Then, on (0,∞)×[0,1]² with vague topology, Π converges to Poisson point process of intensity
```
 c x^−2 dx du dv.
```
The largest pair gcd divided by A therefore converges to Fréchet(1) with CDF exp(−c/x), x>0. Note a pair creates gcd(i,j) product cycles, not one product cycle; this is the marked count of contributing cycle pairs.

**(iv) Full 1-stable fluctuation:** Under the stronger condition (log A)^3=o(m),
```
 [T_{n,k} − c A (log A+γ_E)]/A -> S in distribution,
 E exp(it S)= exp{c∫_0^∞ (exp(itx)−1−itx 1_{x≤1}) x^−2 dx}.
```
This is the totally right-skewed index-one stable law with the displayed cutoff convention (so no ambiguous additive drift). The same limit holds if centered by the exact deterministic mean of contributions from pairs with gcd≤A, and that truncated mean equals c A(log A+γ_E)+o(A). No actual full-mean centering: full mean is much larger. No moment convergence assertion for S or untruncated count.

**(v) Equal dimensions exact variance:** For n=k→∞, Var T_{n,n}~3n. In this case typical count ~2c(log n)² log log n, mean ~c(log n)³/3, fluctuation scale (log n)², and variance enormous due to genuinely rare large gcd events.

## 2. Exact finite formulas and expectation

Let C_i,D_j be respective cycle counts. A pair of cycles of lengths i,j splits into gcd(i,j) cycles of length lcm(i,j), so exactly
```
 T=Σ_{i≤n,j≤k} g_{ij} C_i D_j, g_{ij}=gcd(i,j)
  = Σ_{d≤min(n,k)} φ(d) W_d Z_d,
 W_d=Σ_{d|i} C_i, Z_d=Σ_{d|j} D_j,
```
using Σ_{d|g} φ(d)=g. Different permutations independent. Classical factorial moments E C_i=1/i and
```
 E C_i C_{i'} ≤ 1/(ii')+1_{i=i'}/i              (1)
```
because selecting specified distinct marked cycles of total length ≤n gives exact product of reciprocal lengths for the falling factorial moment, else zero by impossibility. Same D. These inequalities need no Poisson approximation and allow arbitrarily large cycle lengths.

Write H_N=Σ_{j≤N}1/j, H_0=0. Then
```
 ET=Σ_{d≤min(n,k)} φ(d)/d² H_floor(n/d) H_floor(k/d).
```
Classical elementary arithmetic via φ(d)/d=Σ_{l|d} μ(l)/l gives
```
 Σ_{d≤R} φ(d)/d² = Σ_{l≤R} μ(l)/l² H_floor(R/l)
                 = c log R+O(1), R≥2.            (2)
```
Indeed H_floor(R/l)=log(R/l)+O(1) uniformly 1≤l≤R, Σ |μ(l)| log l/l² finite, and Σ μ(l)/l²=1/ζ(2). Suppose a≤b, let N0=n. Replacing harmonic factors by (a−log d),(b−log d) changes ET by O((a+b+1) log n)=O(ab) because a≤b, and both factors nonnegative. Partial summation of (2) with decreasing polynomial (a−t)(b−t) on t∈[0,a] gives
```
 ET=c ∫_0^a (a−t)(b−t)dt + O(ab)
   =c(a² b/2−a³/6)+O(ab).
```
The O(1) counting-function error contributes O(ab) by total variation of that polynomial and endpoint; no assumption log comparability. Exchange n,k if b≤a. This proves (i).

## 3. Variance inequalities and typical law

For an arbitrary nonnegative deterministic kernel h_{ij}, let U=Σ h_{ij} C_i D_j. Expanding second moment and using (1) on both independent permutations, cancel the product-of-means term to get
```
 Var U ≤ Σ h_{ij}²/(ij)
       + Σ_i 1/i (Σ_j h_{ij}/j)²
       + Σ_j 1/j (Σ_i h_{ij}/i)².              (3)
```
This direct factorial-moment argument is valid even though real permutation cycles are dependent; no unproved independent approximation in moments.

We need two elementary sums for K≥2:
```
 Σ_{d,e≤K} gcd(d,e)²/(de) ≤ C K,
 Σ_{d,e≤K} gcd(d,e)/(de) ≤ C (1+log K)^3.
```
Group by g=gcd(d,e), write d=g u,e=g v and drop coprimality for upper. First sum≤Σ_{g≤K} H_floor(K/g)^2=O(K) by monotone comparison with ∫_0^1(1+log(1/x))²dx (or dyadic blocks). Second≤Σ_{g≤K} H_floor(K/g)^2/g=O(log³K).

For divisor-truncated kernel h_{ij}=Σ_{d≤K,d|i,j}φ(d), first term in (3) is at most C A Σ_{d,e≤K} gcd(d,e)²/(de)≤C A K, since both cycle harmonic multiples of lcm(d,e) give ≤(a+1)(b+1)/lcm² and φ(d)φ(e)≤de. Next,
```
 Σ_j h_{ij}/j ≤ (b+1) Σ_{d≤K,d|i} φ(d)/d
              ≤ (b+1) Σ_{d≤K,d|i} 1.
```
Squared sum over i with weight1/i ≤C a b² Σ_{d,e≤K}1/lcm(d,e)≤C a b² log³(2K). Symmetric term ≤C a² b log³(2K). Thus
```
 Var U ≤ C [A K + A(a+b) log³(2K)].             (4)
```
All logs a,b assumed≥1 as asymptotic.

Choose K=floor(A log A), then log K~log A=o(m). Probability T≠U is at most probability some pair gcd>K, at most
```
 Σ_{d>K} E W_d E Z_d ≤ C A Σ_{d>K}1/d² ≤ C A/K →0,
```
because a gcd>K is itself a common divisor above K. Meanwhile uniformly d≤K,
H_floor(n/d)=a(1+o(1)), H_floor(k/d)=b(1+o(1)) under log K=o(m). Hence E U~c A log K~c A log A by (2). Divide (4) by (A log A)²: first term O(1/log A), second O(log A/m), both vanish. Chebyshev plus equality event proves (ii). The much larger full mean is due rare large gcd, not contradicting concentration in probability.

## 4. Removal of large cycles and independent Poisson input for rare gcd pairs

For point processes only (not moment transfer), use the classical Feller coupling, source Theorem8 with Γ=S1: vector of cycle counts up to B≤n has TV distance from independent Poisson means1/i at most 2B/n. Take n0=floor(n/log n), k0=floor(k/log k), both →∞. Coupling error ≤2/log n+2/log k→0. Remove all larger cycle lengths. Rare gcd pairs above ε A which use a removed cycle occur with vanishing probability: for any d≤n,
```
 Σ_{i>n0,i≤n,d|i}1/i ≤ C (1+log(n/n0))/d ≤ C(1+log a)/d.
```
To check, if d>n0 the harmonic sum over 1≤l≤n/d≤n/n0 gives this; otherwise integral comparison for l>n0/d≥1 also gives this. Therefore expected number of rare pairs using σ's removed cycle ≤
```
 Σ_{d≥ε A} [C(1+log a)/d][(b+1)/d]
 = O_ε((1+log a)/a)→0.
```
Use union bound over possible common divisors d (the actual gcd qualifies), symmetry for τ. This proves that the rare marked pair process on x≥ε can be replaced with independent Poisson length counts restricted to n0,k0, with mismatch probability→0. Finite actual permutations and Poisson point multisets retain all cycle multiplicities.

## 5. Exact mean intensity and negligible shared-cycle incidence

For any positive N,K≥2, the coprime harmonic double sum satisfies
```
 H_cop(N,K)=Σ_{u≤N,v≤K,gcd(u,v)=1}1/(uv)
           = (log N log K)/ζ(2)+O(log N+log K+1).
```
Möbius inversion gives Σ_{d≤min(N,K)} μ(d)/d² H_floor(N/d) H_floor(K/d); expanding as (log N−log d+O(1))(log K−log d+O(1)), summability Σ(log d)^2/d² and tail coefficient O(log N log K/min(N,K))≤O(log N+log K+1) prove it.

For exact gcd g, total expected contributing pairs within truncations is
```
 g^−2 H_cop(n0/g,k0/g)
   = (c+o(1)) A/g²
```
uniformly g/A in any fixed compact subset of (0,∞), since log g=O(log A)=o(m), log n0=a−O(log a), similarly k0. Consequently mean measure in first coordinate converges on compact positive intervals to c x^-2 dx by Riemann sums. For marks log i/a and log j/b, restrict each to a fixed interval [u1,u2], [v1,v2] in [0,1]. After factoring gcd and Möbius inversion, for each fixed divisor d the respective normalized harmonic sums tend to u2−u1 and v2−v1 uniformly in g/A compact. Indeed i=g d q in the specified interval becomes a range of q with log endpoints a u−log(gd), clipped at 1 and n0/(gd); all shifts log g+log d=o(a) and truncation log n0=a+o(a). Endpoint choices equality alter normalized sums by at most O(1/a). Domination by (a+1)(b+1)/d² permits dominated sum over d, giving
```
 (A/g²)[c(u2−u1)(v2−v1)+o(1)].
```
Thus full mean measures converge vaguely on (0,∞)×[0,1]² to c x^-2 dx du dv. Uniform tail beyond R A bounded by C A Σ_{d>R A}d^-2≤C/R, using common-divisor union expectations, both actual and Poisson counts.

We next control dependencies of rare pair edges on sharing a cycle. For the independent Poisson inputs, let λ_i=1/i, μ_j=1/j on truncated length ranges. Fix K≥ε A and any edge acceptance probability r_ij∈[0,1] vanishing unless gcd(i,j)≥K. Then total expected ordered edge overlap via a common σ cycle is bounded by
```
 O_1=Σ_i λ_i (Σ_j μ_j r_ij)^2
    ≤ C a b² Σ_{d,e≥K} gcd(d,e)/(d² e²)
    ≤ C a b² (1+log K)/K².
```
Indeed Σ_j μ_j 1_{gcd(i,j)≥K} ≤(b+1)Σ_{d|i,d≥K}1/d; expand square and sum multiples of lcm(d,e) weighted by1/i. For the final bound set h=gcd(d,e), d=h u,e=h v and drop coprimality; if h≤K, sums over u,v≥K/h of inverse squares each ≤C h/K, yielding h^-3 (h/K)²; sum over h≤K gives log K/K². For h>K both sums bounded and Σh^-3=O(K^-2). Symmetric overlap O_2≤C a² b(1+log K)/K². At K≈ε A total O((log A)/m)→0 by rate hypothesis. No unsupported independence of pairs sharing cycles.

## 6. Elementary Poisson Laplace functional via Palm insertion

Fix nonnegative continuous test f compactly supported in (0,∞)×[0,1]², thus support first coordinate≥ε. For independent Poisson inputs, independently retain each actual cycle-pair edge with probability
```
 r_ij=1−exp(−f(gcd(i,j)/A,log i/a,log j/b)).
```
Write W for number retained and μ=E W=Σ λ_i μ_j r_ij (the symbol μ_j here is the inner Poisson mean, μ without index total). Conditional probability W=0 given all cycle multiset equals exp(−∫ f dΠ). Mean μ converges to ∫(1−e^-f)c x^-2 dx du dv by §5. Need P(W=0)≈e^-μ despite shared cycles.

If μ=0 trivial. Otherwise use elementary size bias/Palm: choose length pair (i,j) with probability λ_i μ_j r_ij/μ. Add one extra independent outside and one inside cycle of these types to the existing independent Poisson multisets, force the edge between the two added cycles retained, and sample all new edges to existing cycles independently with probabilities r. Keep old edges unchanged. By the Poisson identity E[N g(N)]=λ E[g(N+1)] and exchangeability of repeated-length vertices, this constructed W^s has size-biased law E[W F(W)]=μ E[F(W^s)] for all bounded F. More explicitly, sum over which existing retained edge is distinguished, apply the two Poisson size-bias identities to its endpoints, condition that selected edge retained, leaving all other Bernoulli edges independent. Coupling gives W^s=W+1+U, U number of retained edges joining a new endpoint to an old opposite endpoint. Its expected number in the tilted mixture satisfies
```
 μ E U = O_1+O_2
```
by summing the new-edge mean for each (i,j), exactly the overlap expressions above (including duplicates of length types but distinct Poisson vertices).

Let G(s)=E s^W for 0≤s≤1. Finite μ implies left derivative continuous up to 1 and right derivative at 0. Size bias gives
```
 G'(s)=μ E[s^{W^s−1}]=μ E[s^{W+U}].
```
Since |s^{W+U}−s^W|≤ U(1−s)≤U, we have |G'(s)−μ G(s)|≤O_1+O_2=o(1). Solve first-order equation backwards from G(1)=1 (variation of constants, integrating interval≤1, homogeneous kernel e^{μ(s−t)}≤1 for t≥s). Uniformly |G(s)−exp(μ(s−1))|≤O_1+O_2. Thus P(W=0)→exp(−lim μ). This directly proves convergence of Laplace functionals to those of PPP with intensity c x^-2 dx du dv. Local finiteness and vague convergence follow by standard point-process Laplace characterization; no general new Poisson approximation principle claimed. Transfer to original cycles by §4 mismatch bound for first coordinate≥ε. Tail beyond R uniformly ≤C/R from §5 allows max-gcd CDF to converge to void probability above x, exp(−c/x); boundaries have zero intensity. This completes (iii).

## 7. Stable limit with exact centering

Now assume (log A)^3=o(m). Let T_≤K=Σ g_{ij} 1_{g_{ij}≤K} C_iD_j. For its kernel first term of (3) is
```
 Σ_{g≤K} H_cop(n/g,k/g) ≤ C A K,
```
where for g>min(n,k) treat zero. Shared terms bounded exactly as in §3 since g 1_{g≤K}≤Σ_{d≤K,d|i,j}φ(d). Thus Var(T_≤K)≤C[A K+A(a+b)log³(2K)]. At K=floor(ε A), for each fixed ε>0,
```
 limsup Var(T_≤K)/A² ≤ C ε.                      (7)
```
No moments of the full stable limit presumed.

Let m_{n,k}=E T_≤A (floor if needed). Exact gcd formula:
```
 m_{n,k}=Σ_{g≤A} (1/g) H_cop(n/g,k/g).
```
Here A≪min(n,k) under rate assumption. Use the §5 formula and log(n/g)=a−log g (floors affect O(1)). Then
```
 m_{n,k}/A
 = c H_floor(A) + O(((a+b)(1+log A)^2+(1+log A)^3)/A)
 = c(log A+γ_E)+o(1),
```
since expanding (a−log g)(b−log g) yields mixed log-square and log-cube sums, and harmonic approximation error O((a+b)log A). Strong rate more than sufficient.

For ε∈(0,1) fixed, decompose
```
 (T−m_{n,k})/A =
 (T_≤εA−E T_≤εA)/A
 + Σ_{cycle pairs:g/A>ε} (g/A)
 − E[Σ_{cycle pairs: ε<g/A≤1} g/A].
```
The first term tends to zero in the double limit ε↓0 after n,k→∞, by (7) Chebyshev. By marked point-process convergence, the second term converges in distribution to sum of x>ε PPP atoms; use compact upper truncation R, then R→∞ because probability of any atom>R ≤C/R uniformly. No unbounded-sum uniform-integrability claim, only probability control. The deterministic compensation third term tends to c ∫_ε^1 dx/x=c log(1/ε) by exact intensity Riemann sums (uniform g/A compact), not by an unsupported convergence of expectations of unbounded marks. Limit at fixed ε for the big-jump part is thus compensated compound Poisson, characteristic exponent c∫_ε∞(e^{itx}−1−itx1_{x≤1})x^-2 dx. As ε↓0, integral converges because small x Taylor remainder O(x²); big x integrable without compensation. Equivalently compensated PPP small jumps Cauchy in L² with variance c ε, giving a genuine limit random variable S. Convergence-together plus center estimate proves (iv).

In particular normalized stable limit tight but no first absolute moment guarantee: its Lévy measure x^-2 yields infinite positive large-jump mean. We do not infer asymptotic tail probabilities of T from weak convergence alone.

## 8. Exact equal-size variance

Set n=k. Let a=log n. Diagonal term in (3) for full gcd kernel:
```
 D_n=Σ_{i,j≤n} gcd(i,j)^2/(ij)
    =Σ_{u,v≥1,gcd(u,v)=1} floor(n/max(u,v))/(uv).
```
Then D_n/n→Σ_{u,v coprime}1/[uv max(u,v)] by dominated monotone-type termwise convergence: dominating summable unrestricted sum 1+2Σ_{u>v}1/(u²v) finite. Its exact coprime value is 3. Indeed
```
 Σ_{u>v≥1}1/(u²v)=ζ(3).
```
Elementary derivation: Σ_{m,n≥1}1/[mn(m+n)]=2 Σ_{u>v}1/(u²v) by splitting 1/(mn(m+n)); also equals ∫_0^1 log²(1-x)/x dx=2ζ(3) by substitution and geometric expansion (all nonnegative). Group the first double sum over u>v by common gcd to see it equals ζ(3) Σ_{u>v coprime}1/(u²v), so the coprime strict-order sum=1. Diagonal coprime u=v contributes only u=v=1, value1; two orientations give total3. Hence D_n~3n.

Upper variance bound (3) shared terms O(a³ log³ n)=O(a^6) as in §3 with K=n (full divisor identity). Therefore Var T≤D_n+o(n). Lower: E T²≥D_n because diagonal square terms include E C_i² E D_j²≥1/(ij), all other terms nonnegative. Subtract (ET)²=O(a^6)=o(n) by (i); Var T≥D_n−o(n). This proves exact leading coefficient 3, despite stable fluctuation scale a² and typical count order a² log a. No normal approximation using variance scale is possible: from (ii) and mean order a³, (T−ET)/sqrt(3n)→0 in probability (both typical T and mean negligible vs sqrt n), consistent with variance escape; no new moment convergence assertion.

## 9. Limitations

The exact expectation all increasing dimensions, typical law and full marked rare pair PPP under log A=o(m), and stable fluctuation under (log A)^3=o(m) are proved in distinct regimes. No assertion that these rate restrictions are sharp or that arbitrary exponentially disparate log dimensions share the same center/fluctuation. The source fixed product-action cycle index and Poisson coupling are explicit prior; contribution is growing global arithmetic gcd count and its rare-jump/stable law. Equal-size variance computed from actual uniform permutations. Two internal mathematical audits and direct prior screening passed. External acceptance and priority remain provisional.
[Companion: complete typical cycle-count law for all aspect ratios](All-Aspect-Typical-Count.md).
