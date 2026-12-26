# Ranked lemniscate lengths for all positive polynomial variance-growth exponents

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 74f2f324670183fec4ad383227b55e6a8601198841bebcdb6ae40c452be86e4a.

26 December 2026. Mathematical companion to exact20988B SHAa8a138e4fcfc23081a608490c628c8f3efef729c3c5cedafb2a1fce6a3038e86 parent manuscript on Gaussian Kac lemniscates (Lundberg–Ramachandran arXiv1610.09791 §1.4). Two independent cold mathematical audits passed. The proof below extends substantially beyond exact hyperbolic covariance: erratic deterministic positive variance sequences and every positive power growth exponent, including regular variation with arbitrary positive slowly varying factor. No separate named conjecture count or priority guarantee.

**Prior credit:** The original Lundberg–Ramachandran Theorem 6 (Eq. 9) already establishes the expected-length formula for finite polynomials with unequal independent Gaussian coefficient variances, also at arbitrary levels by scaling. The present contribution concerns compact level components and robust global ranked L¹ convergence for the entire specified family, not a new first-moment formula.

## 1. Setting and theorem

Let independent standard circular complex Gaussian a_j have E|a_j|²=1. Fix deterministic positive real c_j satisfying, for some fixed λ>0,
    log c_j / log(j+1) → λ−1 as j→∞.                         (A)
Equivalently, for each ε>0 there exist constants 0<c_ε≤C_ε<∞ such that for all j≥0
    c_ε(j+1)^{λ−1−ε} ≤ c_j ≤ C_ε(j+1)^{λ−1+ε}.              (A')
Here the ratio at j=0 is not used. All c_j are strictly positive. In particular c_j∼j^{λ−1} times a positive slowly varying function, or merely bounded-above/below multiples of j^{λ−1}, satisfy (A); no monotonicity assumed. The standard hyperbolic Gaussian analytic function has c_j=(λ)_j/j!, covariance (1−z conj w)^−λ, a classical family (e.g. Hough–Krishnapur–Peres–Virág, *Zeros of Gaussian Analytic Functions and Determinantal Point Processes*, AMS 2009, Eq2.3.6, and Krishnapur arXivmath/0510588 §1). Kac is λ=1,c_j=1. No novelty on the GAF family or its zeros.

Put
    F(z)=Σ_{j≥0}√c_j a_j z^j, |z|<1,
    P_n(z)=Σ_{j=0}^n√c_j a_j z^j.
Fix any deterministic level t>0. The length vector l_n(t) consists of ranked Euclidean arclengths of connected components of {|P_n|=t} in the plane, padded with zeros; l(t) uses {|F|=t} in D.

**Theorem.** For every (A) and t>0, all components of {|F|=t} are almost surely compact smooth simple loops. Their total arclength L(t) is finite a.s. and integrable, is nonconstant with unbounded support, and
    E||l_n(t)−l(t)||_1 →0.
The convergence holds jointly for any finite collection of deterministic positive levels, under the same coefficient coupling. Almost surely every bounded modulus threshold T<∞ has no crossing of all sufficiently deep dyadic annuli by {|F|≤T}: the almost sure event here is simultaneous in T, and in particular every regular positive level of this realization has compact loops. Regularity for each FIXED level is almost sure; no claim that all positive random levels are regular.

Write covariance moments A(r)=Σ c_j r^{2j}, b(r)=E[F'(z)conj F(z)], c(r)=E|F'(z)|² and σ²=c−|b|²/A (r=|z|). The exact expectation of the limit is the finite integral of
    ρ_t(r)=(2t/A)e^{-t²/A} E|t b/A+σ Z|                        (1)
over D, Z standard circular complex normal. In particular for standard hyperbolic λ,
    ρ_t(r)=2t√λ(1−r²)^{λ/2−1} e^{-t²(1−r²)^λ}
                E|Z+t r√λ (1−r²)^{λ/2}|.                    (2)
For every fixed ε∈(0,λ/3), set β=(λ−3ε)/2>0. Uniformly n sufficiently large,
    E length({|P_n|=t}∩{|z|>1}) = O(n^{-β}),
    E length({|P_n|=t}∩{r_0<|z|<1}) = O((1−r_0)^{min(β,1)})
for r_0≥1/2. The same interior bound holds for F. Constants depend on fixed variance sequence, ε, λ and t. If c_j is bounded-above/below by multiples of (j+1)^{λ−1}, one may take ε=0 in these estimates and β=λ/2. No exact tail constants or higher length moments asserted.

## 2. Uniform no-crossing: positive exponent is enough

Use the geometric annulus covering and coordinate-slice argument of parent §2 explicitly with the new scales. For dyadic δ→0, cover middle circle of annulus 1−2δ≤|z|≤1−δ by O(δ^-1) centers z_c=(1−3δ/2)e^{iθ}, spacing so every circle point within δ/100. On |w|≤1 set
    H(w)=δ^{(λ−ε)/2}F(e^{iθ}(1−3δ/2+δw)),
where fix ε∈(0,λ/3) and s=λ−ε>0. All disk points are inside D. Introduce reference coefficients u_j(s)=(s)_j/j! ≍_s(j+1)^{s−1}, by gamma ratio asymptotic, which implies c_j≥a_ε u_j(s). For any finite list of w, covariance matrices obey PSD inequality
    Cov(H(w_i)) ≥ a_ε [δ^s/(1−z_i conj z_j)^s]_{i,j}.
This is literal termwise sum of positive multiples of outer products of the monomial value vectors, using (A'); complex analytic powers are the branch given by the binomial series on |z_i conj z_j|<1. On the fixed square Q=[−1/4,1/4]+i[−1/4,1/4], reference kernel converges uniformly as δ→0 to
    (3−w_i−conj w_j)^−s
with real part of denominator positive. This follows by expansion 1−z_i conj z_j=δ(3−w_i−conj w_j)+O(δ²) uniformly, so same analytic branch. The limit is strictly positive definite on distinct points:
    (3−w−conj v)^−s = Γ(s)^−1 ∫_0∞ t^{s−1}
            e^{-(3/2−w)t} overline(e^{-(3/2−v)t}) dt.
The Gram vectors of distinct exponents independent by the Vandermonde derivative argument, and the weights strictly positive. For fixed m and minimum separation h, compactness thus gives uniform lower eigenvalue of reference Gram matrix and hence actual one. No need actual covariance to have any limit or exact shape. Therefore for any fixed C and separated w_i in Q,
    P(max_i |H(w_i)|≤C δ^{(λ−ε)/2}) ≤ C' δ^{m(λ−ε)}.        (3)
This uses the circular Gaussian density bound det Γ in denominator and Lebesgue volumes of small complex disks; correlations allowed.

For derivative, upper bound c_j≤A_ε u_j(λ+ε) in (A') similarly gives Var H(w)≤C δ^{λ−ε}(1−|z(w)|²)^−(λ+ε)≤C δ^-2ε on |w|≤1. Taylor coefficients of H at 0 are centered circular Gaussian with variance≤Cδ^-2ε by Cauchy on |w|=1, as in parent. Gaussian tail union over coefficients shows, with probability 1−O_B(δ^B) for arbitrary fixed B,
    sup_{|w|≤1/2}|H'(w)|≤C_B δ^-ε √log(1/δ).
If a path in {|F|≤T} crosses annulus, choose middle point near center and follow to first radius δ/8 exit about it, as in parent. Rescaled subpath stays |w|≤1/8, endpoint displacement>1/10, and some real coordinate varies >1/20. For any fixed integer m choose coordinate mesh h=1/(100m); path crosses at least m fixed consecutive slices with separation ≥h. At each slice |H|≤Tδ^{(λ−ε)/2}. Replace perpendicular coordinates by one-dimensional net points in Q with mesh
    ε_net= δ^{(λ+ε)/2}/(C_B√log(1/δ)).
On derivative good event the error in values ≤δ^{(λ−ε)/2}, so net values satisfy threshold (T+1)δ^{(λ−ε)/2}. Number net combinations at most C_m ε_net^-m; number slice families and orientations bounded independent δ. By (3), probability per center is at most
    C δ^{m(λ−3ε)/2}(log(1/δ))^{m/2}+C_Bδ^B.
Choose fixed m with m(λ−3ε)/2>2 and B>2. Union over centers multiplies by O(δ^-1); summable over dyadic δ. This proves eventual no crossing almost surely for each fixed T. Intersect over positive integer T to get property simultaneously for every bounded T. Thus any noncompact component of a regular positive level would cross arbitrarily deep annuli, impossible. The case of an exact hyperbolic sequence admits ε=0 in the estimates because the PSD upper/lower comparison holds with exponent λ unchanged. The proof uses only positive polynomial variance exponent, not any regular variation limit.

## 3. Weighted geometric sums and interior length density

We now justify finite truncation length control; the outer region is important because local analytic convergence alone is insufficient.

For q∈[0,1), N=n+1, M=min(N,(1−q)^−1), any fixed ν>0 and j-moment power p=0,1,2, elementary estimates are
    Σ_{j=0}^n (j+1)^{ν−1} q^j ≍_ν M^ν,
    Σ_{j=0}^n j^p(j+1)^{ν−1} q^j ≤ C_{ν,p} M^{ν+p}.        (4)
For q≤1/2, M≤2 and the first term provides lower bound, all upper sums dominated by summable powers times 2^-j. For q≥1/2, the first floor(M/2) terms include order M terms when M large, and q^j≥exp(−2(1−q)j)≥exp(−2) there; ordinary power sums give lower bound, with first term covering small M. For upper if M=N use ordinary finite power sum of (j+1)^(ν+p−1). Otherwise q^j≤exp(−j/M) and group bins j between aM and (a+1)M (or elementary integral comparison) to get C M^(ν+p) times finite exponentially weighted polynomial sum; first bin handles negative exponent ν−1 using power sums. Thus constants uniform.

For 1/2≤r<1, q=r², define A_n=Σ c_j q^j and S_p=Σ j^p c_j q^j. From (A') and (4),
    A_n≥c M^{λ−ε},  S_p≤C M^{λ+ε+p}.
With J having weights c_jq^j/A_n, E J=S_1/A_n, Var J≤S_2/A_n. Kac–Rice formula exactly as parent §4 at level t has density (1) with truncated covariances. It gives
    ρ_{n,t}(r) ≤ C_t[S_1/(r A_n²)+√S_2/(r A_n)]
        ≤ C [ M^{1−λ+3ε}+M^{1−λ/2+3ε/2} ]
        ≤ C M^{1−β}, β=(λ−3ε)/2>0.                          (5)
Last inequality since first exponent ≤second (λ>3ε) and M≥1. If β≤1, M≤(1−r²)^−1 so bound C(1−r²)^{β−1}; if β>1 bound C. For 0≤r≤1/2, A_n≥c_0 and S_p=O(r²) for p=1,2 from polynomial upper weights and geometric domination; hence both terms with 1/r remain uniformly bounded (at zero by continuity). We have an integrable uniform interior bound, and explicit near-boundary bound in theorem by integrating r dr. Fixed r<1 truncated and infinite covariances converge by absolute series convergence; hence pointwise ρ_{n,t}→ρ_t and DCT for interior expected arclength. Same estimates for F follow taking limit. Formula (1) follows radial density of |F(z)| evaluated at t, conditional derivative Gaussian and exact gradient magnitude |F'| on positive level. Smooth sample paths and nondegenerate joint F,F' on compacts follow from positive c_0,c_1; usual first-moment Kac–Rice/coarea applies, as in parent. No second moment claim.

## 4. Reversed weights outside unit disk

Let r>1, q'=r^-2, M'=min(n+1,(1−q')^-1), A'=Σ_{j=0}^n c_{n−j}(q')^j and S'_2=Σ j² c_{n−j}(q')^j. For n≥2 we prove
    A'≥c n^{λ−1−ε}M',    S'_2≤C n^{λ−1+ε}(M')³.             (6)
For j≤floor(n/2), (n−j+1) comparable n uniformly, so c_j reversed bounds imply c_{n−j}≥c n^{λ−1−ε} and ≤C n^{λ−1+ε}. Summing q'^j over j≤floor(n/2) gives ≥c M': if q'≤1/2 first term works; else first order M' indices up to n/2 have bounded-below q'^j (as in (4)). The second moment sum over these j is bounded by C n^{λ−1+ε} (M')³ by ordinary geometric sum estimate (4) with ν=1,p=2. Remaining j>n/2: j²≤n², q'^j≤q'^{n/2}, and Σ_{j>n/2}c_{n−j}≤C n^{λ+ε} by ordinary power sum since λ+ε>0. Tail ≤C n^{λ+ε+2} q'^{n/2}. Dividing by n^{λ−1+ε}(M')³ gives (n/M')³ q'^{n/2} bounded: when M'=n+1 trivial, else q'^{n/2}≤exp(−n/(2M')), dominating cubic. This proves (6) including λ<1 (when last coefficients reverse larger than first).

Now A_n(r)=r^{2n}A'. J from weights c_i r^{2i}/A_n has reversed variable J'=n−J distributed by c_{n−j}q'^j/A'. Thus EJ≤n and Var J=Var J'≤S'_2/A'. Kac–Rice bound as above, but using EJ≤n for first term instead of S1,
    ρ_{n,t}(r)≤C [n/(r A_n)+sqrt(Var J)/(r sqrt A_n)]
           ≤C [n^{2−λ+ε} r^{-2n−1}/M'
                + n^{(1−λ+3ε)/2} r^{-n−1}√M'] .             (7)
First term integrated over r dr has ∫_1∞r^-2n/M' dr ≤∫r^-2n[(1−r^-2)+1/(n+1)]dr=O(n^-2). Second integrated using M'≤n+1 gives ∫_1∞ r^-n √M' dr ≤ √(n+1)/(n−1)=O(n^-1/2). Hence exterior expectation O(n^{-λ+ε}+n^{-(λ−3ε)/2})=O(n^-β). All constants uniform r>1, not just a bounded exterior layer. This yields theorem stated outer bound. Exactly same proofs with ε=0 when coefficients comparable to pure power; all positive λ permitted. In particular exterior vanishes regardless of oscillatory variance sequence within (A).

Combining §3 and §4 establishes E L_n(t)→E L(t)<∞. For hyperbolic explicit formula use A=(1−q)^−λ and J's generating function negative binomial, mean λq/(1−q), variance λq/(1−q)² (differentiate log generating function twice). Hence |b|/A=λr/(1−q), σ²=A λ/(1−q)²=λ(1−q)^−λ−2. Substitute (1) and factor σ to get exactly (2). For λ=1,t=1 this reduces to parent/source expectation. No extra constant or renormalization.

## 5. Ranked limit and additional consequences

(A) implies absolute uniform convergence of the analytic series and derivatives on compact interior disks almost surely by Gaussian tails and polynomial coefficients. For any fixed level t>0, conditional on all coefficients except a_0, the countable critical points of F (and countably many P_n) are determined, while a_0 has continuous complex density and c_0>0. No critical value has modulus t almost surely. Thus this level is regular simultaneously for sequence and limit. Section 2's simultaneous no-crossing guarantees every regular finite level component compact; each is a simple smooth loop. In particular these conclusions hold for each fixed t and for any finite set of fixed levels together.

Parent §3's compact tubular normal graph proof applies verbatim: choose disjoint compact tubes around any finite collection of limiting loops, uniform C² convergence ensures unique nearby normal-graph component of the actual finite polynomial, C¹ convergence and length convergence. Distinct tubes correspond to distinct full components; no exterior gluing. Thus liminf L_n(t)≥L(t) a.s. By matched expectation and dominated negative part, E|L_n(t)−L(t)|→0. For ranked vectors, match first m loops in finite n, use decreasing rearrangement ℓ¹ contraction and pay residual total lengths. Parent inequality
    ||l_n(t)−l(t)||_1 ≤ |L_n(t)−L(t)|
       +2 Σ_{j>m}l_j(t)+2Σ_{j≤m}|matched_{n,j}(t)−l_j(t)|
eventually for each fixed m on full event. Limit m→∞ gives convergence in probability, UI of upper L_n+L gives L¹. A finite collection of fixed levels follows by summing expected distances; no level-process tightness asserted. Exact same full-support Runge argument as parent §6 (all c_j>0 and summable expected coefficient tail on compact radius<1) constructs m² disjoint disks of radius const/m inside D on which |F|<t in inner disk and >t on boundary, giving L(t)≥c m with positive probability. Thus integrable L(t) unbounded and nonconstant.

The positive exponent condition is essential to this method: for λ=0 normalization small-value threshold may not shrink by a fixed power and integrability/crossing bounds are not automatic. We do not claim a converse or classify λ=0 or negative growth, real coefficients, non-Gaussian coefficients, dependent coefficients, normalized conformally invariant level field, or any other model. These are actual Euclidean unnormalized modulus lemniscates. Current conventional exact searches on hyperbolic GAF level set lengths and polynomially weighted Kac lemniscates found classical invariant zero process papers, not this component-law conclusion. Parent source question is sole named source direction. No external acceptance or settled priority.
