# Exact all-scale finite-time Lyapunov fluctuations for the Ulam and Chebyshev maps

Independent internal mathematical and source audits passed; external priority provisional. Abstract deterministic dynamical system only.

## 1. Source and careful priority

Prasad–Ramaswamy, Characteristic distributions of finite-time Lyapunov exponents, PRE60 (1999)2761–2766 DOI10.1103/PhysRevE.60.2761, arXiv:chao-dyn/9906022, Eq17 p7 proposed scaled square-root cusp density e^{−|y|}/[π sqrt(1−e^{−2|y|})]. Already superseded: Anteneodo, PRE69 (2004)016207 DOI10.1103/PhysRevE.69.016207, arXiv:nlin/0309065v2, Eq20 exact sine-ratio identity, Eqs24,30 correct log-coth central density as smooth large-time approximation, Eq15 exact finite-N variance. No new claim for these formulas. Defaveri–Smith, Remarkable similarities in distributions of dynamical observables in chaotic systems, PRE113 (2026)014202 DOI10.1103/2j32-wxjz, arXiv2505.09225v2 §VII (actual printed Eq68–71), directly derives same typical limit by coboundary endpoint independence and gives known SCGF and large-deviation rate credited to Grassberger–Badii–Politi J Stat Phys51 (1988)135. Thus neither central law, exponential tail exponent, nor SCGF leading exponential phase is claimed novel.

The present distinct quantitative companion gives uniform distribution distance, exact relative tail constants through every threshold scale including the upper hard edge, exact exponential moment prefactors, and the critical q-window crossover. The hard-edge profile is not captured by central smoothing or a leading exponential rate. Exact current repo queries 9906022 and 0309065 returned zero, direct LTS 0309065 issues/PR zero. Current title/mechanism searches found above priors, no exact uniform distances or hard-edge profile and moment prefactors identified. Full specialist registry coverage not certified; no first-priority claim.

## 2. Model and assertions

For Z uniform on (0,1) and integer m≥2 define

  Y_m=log |sin(mπ Z)|−log sin(π Z).

For Ulam x→4x(1−x), x=sin²(π Z/2) has invariant arcsine distribution and m=2^N gives Y_m=N(λ_N−log2), by conjugacy (Anteneodo Eq20). More generally T_b on [−1,1] with T_b(cos θ)=cos(bθ), invariant arcsine, integer b≥2 and m=b^N gives identical Y_m=N(λ_N−log b), by differentiating T_m. Measure-zero endpoint/critical inputs can be discarded.

Let U,V independent uniform(0,1) and Y=log sin πU−log sin πV. Define A(q)=Γ((1+q)/2)/(√π Γ(1+q/2)) for q>−1; define sinc(w)=sin(π w)/(π w) and sinc(0)=1.

The exact results:

(i) Y_m→Y with Kolmogorov distance≤2/m and total variation O(m^−1/2). Its known density is 2π^−2 log coth(|y|/2), y≠0, and mgf M(q)=A(q)A(−q)=tan(π q/2)/(π q/2) for |q|<1. Thus all ordinary moments converge and finite-m exponential mgfs converge on |q|<1 (not a finite-m product identity).

(ii) Uniform negative tail: for m≥2, x→∞,

 P(Y_m≤−x) = [2/(π m) cot(π/(2m))] e^{−x}(1+O(e^{−x})),

with absolute uniform O constant. Hence for any x_m→∞ the relative asymptotic constant tends 4/π² as m→∞, even x_m grows arbitrarily faster than log m. Positive moderate tail: for x_m→∞ and m e^−x_m→∞,

 P(Y_m≥x_m)∼(4/π²)e^−x_m.

(iii) Support Y_m≤log m. Upper edge at any fixed x≥0,

 m P(Y_m≥log m−x)→2 Leb{w≥0:|sinc(w)|≥e^−x}.

For x<0 probability zero. Same limit for x_m→x≥0. On finer vanishing gap x_m>0, x_m→0,

 m P(Y_m≥log m−x_m)∼(2√6/π)√x_m.

Consequently all diverging positive thresholds are classified by the gap log m−x_m, including moderate gap→∞ (and positive threshold→∞), bounded gap, vanishing gap, and outside support. The profile is nontrivial, compactly integrated and not the pure exponential extrapolation of central density.

(iv) Actual exponential moments: for q≤−1, E e^{qY_m}=∞ for every m≥2. For |q|<1, convergence to M(q) above. For q=1, E e^{Y_m}∼(4/π²)log m. For fixed q>1,

 E e^{qY_m}∼2 m^{q−1} ∫_0^∞ |sinc(w)|^q dw.

For every real α and q_m=1+α/log m (more generally (q_m−1)log m→α),

 (log m)^−1 E e^{q_m Y_m}→(4/π²)(e^α−1)/α,

interpreting the ratio as 1 at α=0. At the opposite boundary, for q_m>−1 tending −1 and m→∞,

 (1+q_m) E e^{q_mY_m}→4/π².

These yield the known SCGF for λ_N at logarithmic scale but sharpen it by exact prefactors and both critical boundaries. LDP endpoint caveat: if interpreting a published rate formula as a genuine neighborhood LDP rate, at the maximum λ_N=2log b the lower-semicontinuous rate is log b (not ∞); probability at the single exact endpoint is zero. We distinguish this from pointwise density formulas.

## 3. Uniform CDF and total variation

Write Z=(j+r)/m with j uniform on {0,...,m−1}, r independent uniform(0,1). Then |sin(mπZ)|=sinπr. For each r and any y, Y_m≤y iff sinπ(j+r)/m≥e^−y sinπr. If the threshold exceeds1 this event is empty; otherwise the permitted z-values form one closed interval within [0,1]. Conditional j-grid fraction differs from its length by at most 2/m, uniformly over endpoints and r (each endpoint incurs at most one grid count). Integrating r compares to the independent endpoint Y exactly and proves Kolmogorov bound. Explicit density follows from product of the sine densities, or direct conditional density: for y<0, integral (4e^y/π)∫_0^{1/2} sinπz /sqrt(1−e^{2y}sin²πz) dz =2π^−2 log coth(−y/2); reflection gives y>0. Beta integrals for M(q) and gamma reflection give tan ratio. These limit formulas are prior, derivation included for normalization.

For total variation use elementary pushforward stability of G(r)=log sinπr. Suppose h∈C¹([0,1]), ||h||∞+||h'||∞≤δ small. Then laws of G(r)+h(r) and G(r) under uniform r differ in TV by at most C√δ. Proof: on both branches outside |r−1/2|<a with a=K√δ for fixed large K, G(r)≤−c a² and G+h<0. Let T(r) be the inverse on the same G-branch satisfying G(T)=G(r)+h(r). It is C¹ and increasing, because |G'|≥c |r−1/2| and |h'|≤δ. The exact identity G'(r)²=π²(e^−2G(r)−1) gives

 |G'(T)²/G'(r)²−1|≤Cδ/[1−e^{2G(r)}]≤Cδ/|r−1/2|².

By large K this is ≤1/2. Differentiating the matching equation yields |T'−1|≤Cδ/|r−1/2|² (the h' term also bounded by this). Integrating both truncated branches gives O(δ/a)=O(√δ). At endpoints 0/1, T tends to 0/1, respectively. At the two central truncation endpoints, G(T) is within O(a²) of zero, hence |T−1/2|≤C a by Taylor equivalence −G(s)∼c_0(s−1/2)². Thus the image omits central interval of total length O(a). For test |φ|≤1 compare ∫φ(G(T(r))) dr with ∫φ(G(r)) dr by variable change on each branch: error ≤∫|1−T'| plus omitted central masses O(a). This proves TV bound, including constant h (h'=0). If δ not small use trivial TV≤1 and enlarge C.

For cells j=1,...,m−2 let k_j=min(j,m−1−j)≥1 and h_j(r)=−log sinπ(j+r)/m. Its derivative absolute ≤C/k_j by |cot πz|≤1/[2 min(z,1−z)] up to an absolute constant. Thus h_j(r)−h_j(1/2) is C¹-small ≤C/k_j. Apply lemma to conditional cell law, compare with reference G(r)+h_j(1/2), TV O(k_j^−1/2). For the independent endpoint, condition V in the same cell and couple by its uniform position independently of r; constant shift lemma again gives same bound from h_j(Vcell)−h_j(1/2). First and last cells cost at most 2/m, and ∑_{j=1}^{m−2}k_j^−1/2=O(√m). Hence TV≤C/√m. This controls actual unsmoothed density spikes in integrated absolute error, unlike pointwise or histogram approximations.

## 4. Exact tails

Write τ=e^−x. For negative tail event |sin(mπZ)|≤τ sinπZ, assign each Z to its nearest fast zero j/m, writing Z=(j±d)/m, 0≤d≤1/2. Then sinπd≤τ and d≤τ/2 using sinπd≥2d. For interior j=1,...,m−1, S_j=sinπj/m≥2 min(j,m−j)/m, and

 |sinπ(j±d)/m−S_j|/S_j ≤ C d/min(j,m−j) ≤Cτ.

Also sinπd=πd(1+O(τ²)). Thus on each half-cell the negative tail set contains [0,τ S_j(1−Cτ)/π] and is contained in [0,τ S_j(1+Cτ)/π], uniformly (choose absolute constants sufficiently large and τ small). At endpoints j=0,m, no d>0 works when τ small because RHS≤τπd/m while sinπd≥2d. Summing all lengths gives (2τ/(π m))Σ_{j=1}^{m−1} sinπj/m (1+O(τ)); geometric sine sum is cot(π/(2m)). No requirement x≪log m, and uniform C all m. For positive moderate x_m, the central prior density p(y)∼4π^−2e^{−y}, hence its upper tail is same; Kolmogorov error O(1/m)=o(e^−x_m), proving relative asymptotic.

For hard edge use symmetry about Z=1/2 and w=mZ on first half. Since sinπw/m≥2w/m for 0≤w≤m/2, the event at threshold log m−x implies |sinπw|≥e^−x m sinπw/m≥2e^−x w, so w≤e^x/2. On that bounded range, ratio |sinπw|/[m sinπw/m]→|sinc(w)| uniformly including w=0 (use continuous extensions). The level set |sinc(w)|=e^−x has zero Lebesgue measure by analyticity on bounded set (even x=0, only zero). DCT proves edge profile for fixed or converging x≥0. Global bound |sin mθ|≤m|sinθ| follows from the finite geometric series representation of sin(mθ)/sinθ. For vanishing gap x_m>0, x_m→0, same bounded-range argument excludes w≥η for any fixed η>0 for large m, because |sinc(w)|<1 for w>0. The uniform local expansion for w→0,

 |sinπw|/[m sinπw/m]=1−(π²/6)(1−m^−2)w²+O(w⁴),

shows the allowed w-set squeezed between intervals of lengths (1±o(1))√(6x_m)/π. Multiplying 2/m gives finer edge. No lower edge cutoff.

Known large-deviation exponent for λ_N follows from tails; at maximal point λ=2log b, open neighborhoods have positive finite exponent log b by thresholds less than maximum and squeezing. Thus a true LDP good rate function on R is |λ−log b| for λ≤2log b and ∞ above, using tail estimates for intervals and exponential tightness from negative tail. This does not change exact zero probability of singleton endpoint.

## 5. Moments and critical windows

Uniform bounds P(Y_m<−x)≤Ce^−x for x≥0 follow from the negative estimate extended by enlarging C over bounded x. Positive bound also uniform: Y_m>x forces sinπZ<e^−x, whose uniform measure≤Ce^−x. These bounds prove exponential uniform integrability strictly within |q|<1 and all polynomial moments. For q≤−1 any interior zero j/m gives e^{qY_m} comparable to |z−j/m|^q, nonintegrable. Opposite near-critical q_m=−1+ε_m with ε_m↓0: split Y_m≥0 part bounded by 1, and on negative part use E exp((1−ε) (−Y_m)_+)=1+(1−ε)∫_0^∞ exp((1−ε)x)P(Y_m<−x)dx. Uniform negative-tail formula and O(e^−2x) error give ε_m E→4/π² (coefficient cot→4/π²), including arbitrary relative rate m, ε_m.

For fixed q>1 symmetry and substitution w=mZ yield exactly

 E e^{q Y_m}=2 m^{q−1} ∫_0^{m/2} |sinπw/[m sinπw/m]|^q dw.

The integrand bounded by 1 (global sine inequality) and (2w)^−q; DCT gives asserted integral.

For q_m→1, (q_m−1)log m→α, set δ∈(0,1/2) fixed. On w∈[1,δ m], m sinπw/m=π w(1+O(δ²)), uniformly. The integral over [0,1] is O(1); integral over [δm,m/2] is O_δ(1) since q_m≈1, m^{1−q_m} stays bounded, and sinπw/m≥2w/m. The exterior prefactor m^{q_m−1}→e^α. On [1,δm], approximate

 ∫ |sinπw|^{q_m} w^−q_m dw
  = A(q_m) ∫_1^{δ m} w^−q_m dw + O(1).

Indeed periodic factor of period1 has mean A(q_m) and bounded primitive of its centered oscillation uniformly q_m∈[1/2,3/2]; integration by parts against decreasing power gives O(1) uniformly. A(q_m)→2/π. Writing β_m=(q_m−1)log m, the remaining integral/log m equals ∫_0^{log(δ m)/log m} e^{−β_m u}du→(1−e^−α)/α by DCT, including zero. Multiplying 2e^α π^−q_m→2e^α/π and asymptotic mean 2/π gives limiting coefficient (4/π²)(e^α−1)/α up to a factor 1+O(δ²) from denominator approximation. Let δ↓0. This proves all critical windows, and q_m=1 gives fixed q=1. No claim for exact finite beta product.

## 6. Scope

Anteneodo's log-coth law, prior 1988/2026 SCGF and coboundary explanation explicitly credited. Main distinct progress is uniform TV/CDF control of actual densities, exact relative arbitrary-scale tails with hard edge, all real exponential-moment prefactors and critical crossovers. No generic chaotic map universality, laboratory or physical applications claimed. 
