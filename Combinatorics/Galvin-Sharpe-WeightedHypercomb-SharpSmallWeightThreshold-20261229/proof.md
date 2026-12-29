# Sharp small-equal-weight asymptotic threshold for strict log-concavity of weighted linear hypercombs

Private candidate, 29 December 2026. Source OPENAI Codex GPT-6-Astra, *Eventual Strict Log-Concavity of Weighted Linear Hypercombs*, aiXiv.260910.000002v1.0, September 10, 2026, https://aixiv.science/pdf/aixiv.260910.000002v1.0.pdf. Theorem1 gives eventual strict LC at every fixed positive pair, Proposition3 proves lower bound liminf_{u↓0}uN*(u)≥ζ, Theorem6 gives fixed-deficit boundary scaling, Theorem7 proves threshold ζ for that limiting infinite sequence. Section9 p18 explicitly asks whether uN*(u)→ζ, and identifies growing indices as the remaining obstacle. We give matching upper bound, hence full affirmative resolution of that question. The constants and limiting sequence are entirely prior; new ingredient is a uniform growing-index estimate including a two-peak angular regime. Uses exact Fibonacci factorization from Galvin–Sharpe AJC94(1), 2026, and the prior aiXiv J0/J2 Fourier interpolation technique, fully credited. No all-length unweighted claim, no independently formalized proof, no external priority claim before direct gates and two hard cold audits.

## 1. Statement

Use exact source recurrence for equal weights s=t=u>0:
 C_n=a C_{n−1}+b C_{n−2}, a=(1+ux)^2, b=x(1+ux),
 C_0=1+(u+1)x, C_1=(1+ux)(a+2x).
All coefficients c_{n,k} positive 0≤k≤2n+1. Let N*(u) be least eventual length threshold for strict adjacent-square inequalities at every k=1..2n, as in aiXiv Proposition3 (exists by their Thm1). Define ζ as unique positive zero of
 Ξ(z)=−1350+4275z+11475z²+18810z³+12120z⁴+3840z⁵+560z⁶+32z⁷.
The exact bracket 18797019/10^8<ζ<18797020/10^8 is prior Eq39. The theorem is
 lim_{u↓0} u N*(u)=ζ.
In fact for every α>ζ there exists u_α>0 such that all 0<u<u_α and all n with nu≥α have strict full LC. The lower liminf is prior Proposition3, recalled in §7 below. We prove the upper claim by ruling out every violation sequence u→0, n u≥α.

## 2. Characteristic root and variance estimates uniform through small u

Fix r>0 and let p=ur/(1+ur)∈(0,1), v=p(1−p), h=b/a²=r/(1+ur)^3=p(1−p)^2/u, H=h/(1+4h)^{3/2}, V=v+H. Positive characteristic roots with sign are λ=a f(h), μ=a(1−f(h)), f(h)=(1+sqrt(1+4h))/2. Exact amplitude G=(C1−μ C0)/(λ−μ), G_-=C0−G; C_n=G λ^n+G_- μ^n, G(r)>0. Note h≤4/(27u), V≤absolute constant. Put w=log r, K(w)=log λ(e^w). Then
 W=h f'(h)/f(h)=(1−(1+4h)^−1/2)/2, 0<W<1/2;
 dW/d(log h)=H.
Since d(log h)/dw=1−3p, direct differentiation gives
 K' =2p+W(1−3p),
 K''=(2−3W)v+H(1−3p)^2.
There are absolute 0<c<C such that c V≤K''≤C V. Upper clear; lower coefficient 2−3W≥1/2, and when |1−3p|≥1/4 second term ≥H/16; otherwise p stays in a compact subinterval of (0,1) and v bounded below, while H bounded above. Thus K''>0, and K' limits 0 and 2 as r→0,∞ for each u>0. Unique real saddle exists for 0<k/n<2.

Uniform local analytic estimates on z=re^{iθ}, |θ|≤δ for fixed small absolute δ: normalized 1+u z over 1+ur =1−p+p e^{iθ}=1+O(|θ|), denominator nonzero. Define p(z)=u z/(1+u z), v(z)=p(z)(1−p(z)); |p(z)|≤C and |v(z)|≤Cv. Further h(z)/h=e^{iθ}/(1−p+p e^{iθ})³=1+O(|θ|); discriminant 1+4h(z) divided by 1+4h equals1+O(|θ|) uniformly even h→∞. Choose square root analytic continuing positive real value, and λ nonzero. Then |W(h(z))|≤C, |H(h(z))|≤C H and |dH/d(log h)|≤C H, as logarithmic derivative (1−2h)/(1+4h) bounded on this sector. Differentiating expression for K'' with respect to log z (p'=v, v'=v(1−2p), W'=H(1−3p), H'=H·(1−2h)/(1+4h)·(1−3p)) yields
 |K'''(w+iθ)|≤C V
uniformly.

The amplitude satisfies G(z)/G(r)=1+O(|θ|) uniformly even when r,u,h vary: each positive polynomial a,C0,C1 of degree at most three satisfies relative ratio1+O(|θ|) by nonnegative coefficients. Also μ(z)/μ(r)=1+O(|θ|) from μ=−2a h/(1+sqrt(1+4h)) and the normalized discriminant above, and (λ−μ)(z)/(λ−μ)(r)=1+O(|θ|). Since numerator C1−μ C0 is sum of strictly positive terms at r, these ratios give the asserted uniform bound.

For negative-root contribution write ρ=|μ(r)|/λ(r)∈(0,1). From G(r)≥|μ(r)|C0(r)/(λ−μ)(r) obtain C0(r)/G(r)≤(1+ρ)/ρ. Thus |G_-(z)|≤C G(r)/ρ. On local arc, ratio |μ(z)|/|λ(z)|=|f(h(z))−1|/|f(h(z))|. Difference of squares |f|²−|f−1|²=2 Re f−1=Re sqrt(1+4h(z))≥c(1+sqrt h), while |f|²≤C(1+h), hence ratio≤1−c/(1+sqrt h). Also |λ(z)|≤λ(r): any eigenvalue modulus of complex companion matrix [[a(z),b(z)],[1,0]] is bounded by spectral radius of its entrywise absolute matrix, itself ≤ positive real matrix at r. Finally |μ(z)|/λ(r)≤Cρ by relative local estimate. Combining,
 |G_-(z)μ(z)^n|/[G(r)λ(r)^n] ≤ C (1−c/(1+sqrt h))^{n−1}.
Along n→∞ with nu≥α>0 and u→0, h≤4/(27u)≤Cn, so this is O(exp(−c_α sqrt n)) uniformly. In particular C_n(r)/(G(r)λ(r)^n)=1+O(exp(−c_α sqrt n)). All bounds also apply when h is arbitrarily close zero.

## 3. Full-circle bounds via Fibonacci factor mixtures (rather than complex-root phase tracking)

Use standard exact factorization with F_0=1,F_1=a,F_j=aF_{j−1}+bF_{j−2}. For even j, F_j=∏_{i=1}^{j/2}(a²+4b cos²(iπ/(j+1))); for odd j, same with floor(j/2) factors times a. This follows from roots of Fibonacci polynomial in a/sqrt b, or Galvin–Sharpe Eq28–30. Exact C_n=C1 F_{n−1}+C0 b F_{n−2}. For each of two summands, normalized tilted degree law is independent sum of its positive polynomial factors. Ignore other factors of char modulus≤1. In each basic factor a²+4b y_i, y_i=cos²(iπ/(j+1)), mixture probability of a² component is ω_i=1/(1+4h y_i) and of b component 1−ω_i. Their respective tilted degree laws are Bin(4,p) and 1+Bernoulli(p) (b=x(1+ux)). Either component has characteristic modulus≤exp(−v(1−cosθ)), by exact Bernoulli modulus sqrt(1−2v(1−cosθ)), and a² has four such factors. Thus every factor has this damping.

There is also mixture damping: for any probability law on integers, |φ(θ)|²=1−2Σ_{a<b}P(a)P(b)(1−cos((a−b)θ)), so one pair of atoms gives |φ|≤exp(−P(a)P(b)(1−cos((a−b)θ))). If p≤1/4, degree0 of a² and degree1 of b have probabilities ≥c ω_i and c(1−ω_i), so additional damping exp(−c ω_i(1−ω_i)(1−cosθ)). If p≥3/4, degree4 of a² and degree2 of b give same probabilities, hence damping exp(−c ω_i(1−ω_i)(1−cos 2θ)). Combine each with Bernoulli damping by geometric mean of both bounds (min≤geometric mean). For middle p∈[1/4,3/4], v bounded below, and no additional damping needed.

For each summand and all large n along nu≥α, the factor mixtures obey
 Σ_i ω_i(1−ω_i)≥c n H.
Indeed for 0<h≤1, select i≤(j+1)/4 (Θ(n) indices), y_i≥1/2, where 4h y_i/(1+4h y_i)^2≥c h≥c H. For h≥1 choose i with π/2−iπ/(j+1)∈[1/(4sqrt h),1/(2sqrt h)]. Such cos² are comparable to 1/h and each mixture product≥c. This interval of length 1/(4sqrt h) contains ≥c n/sqrt h grid points for all large n, because n/sqrt h≥c_α sqrt n→∞; interval lies strictly inside angle range and inverse-j spacing error at most two. Thus sum≥c n/sqrt h≥c H n. Both j=n−1 and n−2 have these counts. Exact factor number floor(j/2)≥c n as well.

Hence by product within summands and triangle inequality with their nonnegative tilted-value mixture weights,
 if p≤3/4:
   |C_n(re^{iθ})|/C_n(r) ≤ exp(−c nV θ²), −π≤θ≤π;
 if p≥3/4:
   |C_n(re^{iθ})|/C_n(r) ≤ exp(−c n v θ² − c n H sin²θ).
For p≤1/4 use first mixture phase and 1−cosθ≥2θ²/π². Middle v≥c and H bounded. For p≥3/4, 1−cos2θ=2sin²θ. These estimates cover all small u and arbitrary r, including the second possible Fourier peak near ±π. We can replace C_n(r) by G(r)λ(r)^n up to universal constant by §2.

## 4. Every growing-variance index is strictly LC

Suppose along u→0, nu≥α, n→∞, radius is the real saddle K'=k/n (1≤k≤2n−1). Set N=nV, D=nK''≈N. If N→∞, prove strict LC by prior aiXiv Lemma5 Fourier interpolation. For real t∈[k−1,k+1] put J_j(t)=∫_{−π}^π θ^j C_n(re^{iθ})e^{-itθ} dθ for j=0,2, real by conjugate symmetry. Inner |θ|≤N^{-2/5}:
 n(K(w+iθ)−K(w))−itθ=−Dθ²/2+i(k−t)θ+O(N |θ|³).
By §2 nonquadratic correction and amplitude error o(1) uniformly, while negative-root relative contribution O(exp(−c_α sqrt n)) is negligible versus Gaussian moments ≍N^{−(j+1)/2} (N≤C n). Thus J_j inner integral equals G(r)λ(r)^n times positive whole Gaussian moment times1+o(1) if outer actual contribution negligible. For p≤3/4 this is immediate by §3. For p≥3/4 and N^{-2/5}≤|θ|≤π/2, sin²θ≥c θ², so combined damping exp(−c N θ²) gives same. For π/2≤|θ|≤π use exp(−c n v). To compare this with N powers, write δ=1−p≤1/4, nδ≈nv and H≤h=pδ²/u, giving
 N=n(v+H) ≤ nδ + nδ²/u = nδ + (nδ)^2/(nu) ≤ C_α(nδ+(nδ)^2).
Thus N→∞ implies nδ→∞, and exp(−c n v)≤exp(−c' nδ)=o(N^{-A}) for any fixed A. The second peak is negligible even if N grows arbitrarily slowly. All Gaussian tails similarly negligible. Therefore J0,J2>0 on real t∈[k−1,k+1] eventually along this sequence. J0''=−J2; r^{-t}J0(t)/(2π) is a strictly log-concave interpolation of the three coefficients at integer t, proving strict adjacent-square inequality at k. This argument only needs N→∞ and no lower bound on k/n or deficit/n.

## 5. Bounded variance forces bounded endpoint index

Along a violation sequence n→∞, u→0, nu≥α, exclude k=2n temporarily (fixed deficit). If N not unbounded take subsequence N≤C. Then v=p(1−p)=O(1/n), so p→0 or1 with distance O(1/n). If p→0, h=p(1−p)^2/u≤C/(nu) bounded. On bounded h, H≥c h, so nH≤C implies h=O(1/n). W=O(h), hence k=n K'=n[2p+W(1−3p)]=O(1). If p→1, δ=1−p=O(1/n), h≤δ²/u≤C/(n²u)=O(1/n) since nu≥α; again W=O(h) and 2n−k=n[2δ+W(3p−1)]=O(1). Thus every possible violating sequence has a subsequence with fixed left index or fixed right deficit, unless growing variance already gave contradiction.

## 6. Fixed indices including the critical boundary and nu→∞

Left fixed j: u∈(0,1] gives bounded coefficients of a,b,C0,C1; λ(0)=G(0)=1, λ′(0)=1+2u≥1, μ(0)=0 and common analytic disk at zero. Fixed-index Taylor (prior Lemma4) yields c_{n,j}=(n(1+2u))^j/j!·(1+O_j(n^-1)) uniformly; gap strictly positive eventually.

Right fixed j=2n+1−k≥1: exact source reverse scaled polynomial S_{n,u}(y)=Q_n(u²y)/u^{2n+1}, Q_n(x)=x^{2n+1}C_n(1/x). Prior Eq33:
 S0=u^-1+1+uy, S1=(1+uy)^3+2y(1+uy),
 S_n=A_u S_{n−1}+B_u S_{n−2}, A_u=(1+uy)^2, B_u=u y²(1+uy).
If nu→z finite and z≥α>ζ, source Thm6 exact fixed coefficient limit p_j(z)=[y^j](1+y)^2 exp(z(2y+y²)). Need strict adjacent-square positivity, not merely weak. This follows from their Thm7 proof for ζ<z≤1/2: initial gaps j=1,2,3,4,6 strictly positive by positive-coefficient expansion at x=3/8; fifth gap positive since Ξ(z)>0. Their propagation Eq43 and strictly decreasing f_n(r)=α_n+β_n/r propagate strictness from each index n−1 to n+1 (a strict R_n<ρ_{n−1} gives R_{n+1}=f_n(R_n)>f_n(ρ_{n−1})≥ρ_{n+1}). For z≥1/2, unprefactored h_j=[y^j]exp(2zy+zy²) is LC by exact Hansen criterion credited in prior §7.2, and has full positive support. No two consecutive gaps of h can both vanish: if h_j²=h_{j−1}h_{j+1} and h_{j−1}²=h_{j−2}h_j at j≥2, three consecutive ratios R_{j−1}=R_j=R_{j+1}>0 are equal, contrary to recurrence (j+1)R_{j+1}=2z(1+1/R_j) and j R_j=2z(1+1/R_{j−1}). At j=1 the index0 gap is positive with boundary zero. Convolution by (1,2,1) yields strict LC at all j≥1: use standard Toeplitz TP2 Cauchy–Binet (nonnegative minors from LC with no internal zeros), select adjacent intermediate indices r,r+1 with r=0 or1 so h gap j−r strictly positive; binomial gap r strictly positive, hence the corresponding summand is positive. Thus p_j(z) strict for ALL z>ζ. Consequently each fixed right-deficit inequality strict eventually when nu→finite z≥α by coefficientwise limit and preservation under positive scaling/reversal.

If nu→∞, work with same S_{n,u}. On a fixed small complex disk around y=0, characteristic positive-at-zero root L(y)=1+u(2y+y²)+O(u²) uniformly analytic (discriminant near1), negative root B counterpart O(u y²), and log L=u H_u(y) with H_u analytic uniformly bounded, H_u(0)=0,H_u'(0)=2 exactly. Amplitude G_u=(S1−μ_u S0)/(L−μ_u) analytic uniformly bounded even S0 has pole in parameter u, since μ_u=O(u y²) cancels u^-1; G_u(0)=1. Exact S_n=G_u exp((nu)H_u)+(S0−G_u)μ_u^n. Second term order≥2n in y, so zero at each fixed j eventually. First term coefficient is polynomial in z=nu of degree j with uniformly bounded lower coefficients and leading 2^j/j!, giving [y^j]S_n=(2nu)^j/j!·(1+O_j((nu)^-1)). Strict Poisson factorial gaps follow. This covers all fixed right deficits when nu diverges, including j=1 corresponding to k=2n.

## 7. Final contradiction and sharp lower bound

For any α>ζ assume some u_m↓0 and n_m u_m≥α admit violating k_m. Then n_m→∞. If k or right deficit bounded on a subsequence, §6 rules it out after subsequencing nu→finite≥α or ∞. Otherwise both grow; finite saddle exists (k≤2n−1). If N=nV unbounded take subsequence→∞, §4 rules it out. If bounded, §5 forces bounded endpoint index, already excluded. No violation sequence exists. Therefore for sufficiently small u all n≥ceil(α/u) satisfy strict LC, so limsup uN*(u)≤α; let α↓ζ.

For completeness lower bound is exact prior Proposition3: for any 0<z<ζ, choose n=floor(z/u), then source Thm6 fixed-deficit limit and Eq38 show the fifth gap p_5(z)^2−p_4(z)p_6(z)=z³ Ξ(z)/2700<0. By positive scaling and reversal, actual finite sequence violates at k=2n−4 for all sufficiently small u. Thus uN*(u)>u floor(z/u)→z; let z↑ζ. Combined with matching upper bound proves exact claimed limit.

## Scope and priority

Literal source §9 question and exact prior lower/limiting threshold credited. This theorem answers the full equal-small-weight asymptotic threshold, not a general unequal small-weight limit or all-length unweighted conjecture. Uniform bounded-below theorem in separate note is distinct and does not imply this. Standard Fibonacci factorization, Fourier interpolation, Poisson and TP2 convolution methods credited. New proof hinges on actual variance v+H, two angular phases and quantitative relation N≤C(nδ+(nδ)^2), plus exact fixed-deficit strictness. Need specialized external novelty gate and two independent hard cold audits.


# Exact eventual threshold rounding and analytic correction in the small-equal-weight regime

Private companion, 29 December 2026. Depends on frozen 14747B `Galvin-Sharpe-WeightedHypercombs-SmallEqualWeights-SharpAsymptoticThreshold-Zeta-20261229.md`, exact full aiXiv §9 matching upper bound candidate (dual hard cold pending when composed). Mandatory prior aiXiv.260910.000002v1.0, September10, https://aixiv.science/pdf/aixiv.260910.000002v1.0.pdf, Theorems6–7 and Proposition3. We strengthen qualitative uN*(u)→ζ to an exact rounding rule for all sufficiently small u, and explicit first analytic correction. Only the fifth reversed coefficient gap can determine that threshold. No all-length unweighted statement, no new ζ claim, no new independent formal proof. Requires audits of both dependency and this addition before public use.

## Statement

There is a real-analytic function z_*(u) near u=0 with z_*(0)=ζ, determined uniquely by the explicit polynomial D_5(z,u)=0 below, such that, for every sufficiently small u>0, the least eventual STRICT log-concavity threshold is exactly
 N*(u)=floor(z_*(u)/u)+1.
In particular
 z_*(u)=ζ+κu+O(u²),
 κ=−5 A(ζ)/(ζ³ Ξ'(ζ)) ≈−1.783369565,
 A(z)=3240z²−9450z³−14625z⁴−29061z⁵−16128z⁶−4344z⁷−432z⁸−16z⁹.
Thus N*(u)=floor(ζ/u+κ+O(u))+1, where the analytic root formula is exact (do not ignore the O(u) near an integer). Strictness means equality at an integer root is a violation and correctly requires +1. No equality case omitted.

## 1. At critical ζ every limiting gap except fifth is strictly positive

Source aiXiv Theorem7 proof pp15–17 gives explicit recurrence ratios R_n and strictly decreasing f_n, positive root ρ_n, and propagation inequality f_n(ρ_{n−1})≥ρ_{n+1} (Eq43, n≥6). In fact on x=2z∈[3/8,1], that inequality is strict: their Eq46 shows F>0 and product E²+a_p EF−b_p F²<0 because R(n,x)>0 proved by positive coefficient table. Then (E+Fρ_{n−1})(E+F(a_p−ρ_{n−1}))<0, where first factor exceeds second (F>0, ρ_{n−1}>a_p>0), so first factor >0. Since f_n(ρ_{n−1})>0, its quadratic test against ρ_{n+1} is strictly positive and f_n(ρ_{n−1})>ρ_{n+1}. Therefore even a weak LC input gap at n−1 forces a STRICT gap at n+1. The prior initial gaps j=1,2,3,4,6 have strictly positive coefficients in expansion about x=3/8, while fifth gap equals z³ Ξ(z)/2700 and vanishes exactly at ζ. Their exact bracket implies x=2ζ>3/8. Thus at z=ζ the six initial gaps contain only j=5 equality, and strict propagation yields all j≥7 strict (including j7 propagated from fifth equality). All p_j(ζ)>0. This observation is a strict version of their proof, not a new threshold theorem for the limiting distribution.

## 2. Uniform finite-polynomial exclusion of all other gaps near criticality

The dependency's growing-variance and bounded-endpoint arguments apply with n u≥α_0 for ANY fixed α_0>0; only use of α>ζ occurred to guarantee every fixed right-deficit limit gap strict. Thus along sequences u→0, nu→ζ>0, n→∞, every potential violating coefficient whose right deficit j=2n+1−k is NOT 5 is impossible: growing N=nV gives strictness, bounded N forces bounded left index or fixed right deficit. Left factorial estimate gives strictness; right fixed j≠5 limiting gap is strictly positive by §1. This implies existence of a fixed ε>0 and u_0>0 such that whenever 0<u<u_0 and |nu−ζ|≤ε, every finite interior gap except j=5 is strict. Otherwise choose a contradiction sequence with u<1/m and |nu−ζ|≤1/m, violations at j≠5. Take ε<ζ/2.

## 3. Exact finite fifth-gap polynomial

Use source Theorem6 proof Eq33–36. For n≥2j+3, j≤6 and r=0,1, define the polynomial
 P_{j,r}(z,u)=Σ_{k=0}^{floor(j/2)}
 [ ∏_{a=0}^{k−1}(z−u(r+1+k+a)) · ∏_{b=0}^{j−2k−1}(2z−u(2r+2+3k+b)) ] / [ k!(j−2k)! ],
where an empty product equals1; P_{j,r}=0 for j<0.
This is exactly [y^j]F_{n−r} at z=nu, by falling-factorial substitution into source Eq35 (the power u^{j−k} cancels the denominator from the two binomials). Thus polynomial identity gives an extension to real z near ζ with u=0 allowed, even though originally n integer.

Write
 A_0=1, A_1=2+3u, A_2=2u+3u², A_3=u³
 for coefficients of S_1=(1+uy)^3+2y(1+uy);
 B_2=1+u, B_3=u+2u², B_4=u³
 for coefficients of B_u S_0=y²(1+uy)(1+u+u²y) (all other B_j=0).
Put
 E_j(z,u)=Σ_{l=0}^3 A_l P_{j−l,0}+Σ_{l=2}^4 B_l P_{j−l,1}, j=4,5,6,
 D_5(z,u)=E_5(z,u)^2−E_4(z,u)E_6(z,u).
Source Eq36 shows exactly E_j(nu,u)=[y^j]S_{n,u} for n≥15, so D_5 actual fifth gap (positive rescaling and reversing preserve sign). At u=0, E_j=p_j, hence D_5(z,0)=z³ Ξ(z)/2700 (prior Eq38). In particular ∂_z D_5(ζ,0)=ζ³ Ξ'(ζ)/2700>0. Implicit function theorem gives unique real-analytic z_*(u) near ζ satisfying D=0, with ∂_zD>0 on smaller product neighborhood. Thus actual fifth gap has sign of nu−z_*(u) in the fixed window of §2 after shrinking ε,u0.

## 4. Exact threshold and correction coefficient

For all sufficiently small u, L=floor(z_*(u)/u) is an integer≥15 and |Lu−ζ|≤ε. Its fifth gap is ≤0 (including zero), so strict LC fails at L. For every integer n>L, nu>z_*(u). If nu stays in ε-window, the fifth gap is positive by monotonicity and every other gap positive by §2. Otherwise, because z_*→ζ and nu>z_*(u), it must lie above ζ+ε. The dependency's theorem for α=ζ+ε supplies all gaps strictly positive there for all sufficiently small u. This proves N*=L+1 exactly. No assumption about earlier lengths needed.

For explicit derivative of D_5 at u=0, differentiate the finite product formula. The k-term of P_{j,r}(z,0) is z^k (2z)^{j−2k}/[k!(j−2k)!]; its u-derivative is that term times
 −[ k(r+1+k)+k(k−1)/2 + ((j−2k)(2r+2+3k)+(j−2k)(j−2k−1)/2)/2 ]/z.
Terms with j=0 derivative zero by empty products. Applying A'_l(0),B'_l(0) via product rule gives exact table
 ∂_u E_4(z,0)=−3−(51/2)z−15z²−(2/3)z³,
 ∂_u E_5(z,0)=−19z−(83/2)z²−14z³−(2/3)z⁴,
 ∂_u E_6(z,0)=−(9/2)z−42z²−(251/6)z³−(28/3)z⁴−(2/5)z⁵.
Combine with p4,p5,p6 source Eq37 to obtain
 ∂_u D_5(z,0)=2p5 ∂_u E5−p6 ∂_u E4−p4 ∂_u E6=A(z)/540
with A in statement. (Exact independent JavaScript BigInt convolution of the falling-factorial derivative polynomials, common denominator1440 for E_j, denominator540 for D derivative, reproduced this table and source Ξ coefficients.) Consequently implicit differentiation yields
 κ=z_*'(0)=−(A(ζ)/540)/(ζ³ Ξ'(ζ)/2700)=−5 A(ζ)/(ζ³ Ξ'(ζ)).
Numerical evaluation using prior bracket gives approximately −1.783369565; exact algebraic formula is the claim, not unvalidated rounding digits.

## Scope, prior, audit

This is a precise finite threshold rule in a whole sufficiently small-u neighborhood, with an analytically computable root and exact first correction, conditional only on the growing-index theorem dependency which must receive independent hard cold audits. Source Theorem7 and Eq35–36 credited. Direct priority gate for the stronger equal-small-weight asymptotic must clear; no new novelty assumed from prior derived polynomial coefficients alone. Separate independent audit needed especially strict propagation at ζ, uniform exclusion quantifiers, polynomial cancellation/derivative, exact floor convention. No public edits.
