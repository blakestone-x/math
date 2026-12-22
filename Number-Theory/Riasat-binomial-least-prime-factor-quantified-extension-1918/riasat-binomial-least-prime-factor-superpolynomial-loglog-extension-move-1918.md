# Quantified superpolynomial improvement to Riasat §8.1 (new candidate)
Dec22. Extends cold-passed Thin1917 via growing van der Corput depth and average divisor bounds. Fresh independent audit requested. Primary Riasat arXiv:2612.35241v1 §8.1 asked merely log G(k,k^ε)/log k→∞, with stronger log² suggestion. We prove intermediate explicit order log G(k,k^ε)≫_ε log k loglog k, not log². No GitHub writes.

## Theorem
There is an absolute a>0 (e.g. a=10^-3 suffices below) such that for each fixed integer j≥1 and all sufficiently large k (threshold j-dependent), every integer n with
 2k≤n≤ k exp[a (log X)(log log X)],  X=k^{1/j},
has a prime divisor of binom(n,k) in [(10k/9)^{1/j},(10k)^{1/j}].
Consequently for every ε>0, choose fixed j>1/ε and then k large; log G(k,k^ε)≥c_ε(log k)(log log k), for instance c_ε=a/(2j). This genuinely grows the allowed n beyond all fixed powers of k.

## 1. Uniform reciprocal exponential sum with growing amplitude
Let j fixed positive integer, δ>0 fixed. For L→∞ and real C≠0 with
 L^δ ≤ F=|C|L^-j ≤ L^{b loglog L}, b=1/10,
uniformly over all intervals I⊂[L,2L], prove
 |Σ_{t∈I∩Z} e(C t^-j)| ≤ C_j,δ L exp[-c_δ (log L)^{9/10}].
The same bound holds for fixed different positive endpoints times L by rescaling or a bounded number of dyadic pieces and reducing δ slightly/increasing amplitude exponent little; below actual dyadic domains [L,2L].

Set H=floor L^{1/4}. At depth r after forward differencings with integers 1≤h_i≤H, define g_r(t)=Δ_{h_r}...Δ_{h_1}(C t^-j) and amplitude F_r=F∏_{i=1}^r (h_i/L). The surviving correlation intervals are contiguous and all arguments t+Σ subset h_i lie in original [L,2L]. On any such interval, by iterated integral formula,
 |g_r''(t)| = |C| (j)_{r+2} ∫_{[0,h_1]×...×[0,h_r]} (t+Σ u_i)^(-j-r-2) du
 lies between (j)_{r+2} 2^(-j-r-2) F_r L^-2 and (j)_{r+2}F_r L^-2, of one sign and monotone magnitude. Here (j)_s rising factorial. As long as F_r>L^{3/2}, difference again: F_{r+1}>L^{1/2}, F_{r+1}≤F_r L^-3/4. After at most R=ceil((4/3)b loglog L)+1 levels all branches reach F_r≤L^{3/2}, with lower bound F_r≥L^{δ0}, δ0=min(δ,1/2)>0 (initial or last crossing). Since r≤R=O(loglog L), all factorial and power-of-two factors in derivative bounds are exp[O_j(R log(R+2))]=L^{o(1)}, uniformly. Partition each terminal interval into at most j+r+3 subintervals where |g_r''| varies by ratio≤2, by monotonicity and overall ratio≤2^{j+r+2}. Standard second derivative test with absolute comparison ratio2, summed over these pieces, gives normalized bound
 L^-1 |sum| ≤ C[ sqrt(max |g_r''|) +(j+r+3)/(L sqrt(min |g_r''|)) ]
 ≤ L^{-c0}
for all sufficiently large L, c0=min(1/8,δ0/4)>0. Short/empty intervals also satisfy this estimate. All constants effective and no exponential-in-r loss beyond L^{o(1)}.
Standard differencing inequality on zero-padded sequence length O(L), with absolute C0, gives normalized sum at any internal node ≤C0[ L^-1/4 + H^-1 Σ_{h=1}^H normalized child sum]^1/2 (floor H constants absorbed). Backward induction bounds any node with at most d remaining levels by A0 L^{-c0/2^d}, choosing A0≥C0 sqrt(1+A0), using c0≤1/8<1/4. Thus root ≤A0 exp[-c0 (log L)/2^R]. Now 2^R≤4 (log L)^((4/3)b log 2), exponent (4/3)b log2≈.09242<.1, so saving at least c0/4 (log L)^.9, as claimed. This explicitly handles varying stop depth and comparability constants, not the fixed-B induction used beyond its scope.

## 2. Prime reciprocal monomial equidistribution on subexponential amplitude
Fix j, δ>0, fixed positive a0<b0, fixed nonzero h∈Z. Suppose X^δ ≤ Z X^-j ≤ X^{10^-3 loglog X}. Then uniformly Z (and subintervals of [a0X,b0X]),
 Σ_{a0X<p≤b0X} log p e(h Z p^-j) = o(X)
(in fact ≤X polylog X exp[-c (log X)^.9], with prime power removal negligible).
Use exactly Thin1917 Vaughan identity with U=V=floor X^.1:
 Λ=μ_{≤U}*log+Λ_{≤V}−μ_{≤U}*1*Λ_{≤V}+(μ_{>U}*1)*Λ_{>V}.
Take Y=|hZ|X^-j, so for large X lower Y≥X^{δ/2} and upper ≤X^{.002 loglog X}. In Type I, inner dyadic L≥c X^.8, phase amplitude ≍Y. In Type II, after Cauchy in m, pairwise l1,l2 distance> L X^-d, d=min(δ/4,.05), inner dyadic M≥cX^.1, amplitude ≍Y |l1−l2|/L, hence ≥c X^{δ/2-d} and ≤C X^{.002 loglog X}. For any inner length K≥cX^.1 and ≤CX, we have log X≤11 log K and loglog X≤2 loglog K for large X, so amplitude upper ≤K^{.05 loglog K}<K^{.1 loglog K} (absorbing fixed constants), and lower K^{δ'} for fixed δ'>0. Thus growing-amplitude lemma applies, gives inner normalized saving exp[-c(log X)^.9] uniformly, including contiguous subintervals from product constraints and partial summation.
Do not use pointwise divisor bound X^η (would eat this subpower saving). Instead:
 Σ_{m≤Z0} τ(m)/m ≤ Σ_{uv≤Z0}1/(uv) ≤(1+log Z0)^2.
 Σ_{m≤M} τ(m)^2 = Σ_{a,b≤M} floor(M/lcm(a,b)) ≤ M Σ_{g,u,v≤M}1/(guv) ≤ M(1+log M)^3, by a=gu,b=gv coprime u,v (discard coprime constraint and range).
Type I coefficient ≤τ(m)log X, inner log removed by partial summation, dyadic splitting constant O_{a0,b0}(1) per m, sum X times harmonic divisor bound times logarithmic factors and exp saving. Λ≤V no contribution.
Type II Cauchy outer ∑|a_m|²≤CM log³ X; |b_l|≤log X. Near l-pairs ≤C L² X^-d since L≥cX^.1,d≤.05, trivial inner M. Far inner ≤CM exp[-c(log X)^.9] by lemma above, intersection interval contiguous. So squared bound ≤C X² log^5 X [X^-d+exp(-c(log X)^.9)]; taking sqrt and summing O(log²X) dyadic ranges gives o(X). Remove prime powers ≥2 at cost O(X^.5 log²X)=o(X). PNT and fixed continuous periodic bump supported any target J⊂(0,1), Fejér polynomial uniform approximation and fixed harmonics, yields positive weighted count of primes in [a0X,b0X] with {Z/p^j}∈J, uniformly Z.

## 3. Binomial carry and conclusion
Use X=k^(1/j), y=n/k, allowed p∈[(10/9)^(1/j)X,10^(1/j)X], k/p^j∈[.1,.9]. If {n/p^j}∈[.02,.04] then floor difference at p^j=1, hence prime divides by Legendre. For 2≤y≤X^.1 Thin1917 exact interval argument: [r+.02,r+.04]⊂[.1y,.9y] for r=ceil(.1y); inverse map p=(n/u)^(1/j) gives length≫_j X/y≥cX^.9, prime exists by BHP Theorem1. If X^.1<y≤exp[a logX loglogX], choose Z=n, δ=.1, prime equidistribution proven above supplies prime with fraction in (.02,.04). This proves theorem. For fixed ε choose j>1/ε and (10k)^(1/j)≤k^ε eventually. G(k,k^ε)>k exp[a logX loglogX], and logX=(logk)/j, loglogX=loglogk−log j≥(loglogk)/2 eventually; desired c_ε lower bound follows. No claim uniform in growing j, no stronger log² bound, and no solution of full Selfridge conjecture. Standard derivative/differencing and Vaughan identity, PNT and BHP same prior citations as Thin1917; this extension independently needs audit.
## 4. Additional quantified subpower bound when A fixed (growing j)
A second strengthening follows with uniformly growing j, not assumed in §§1–3. For every fixed A>1,
 F_A(k)≤exp(C_A log k/loglog k)
for sufficiently large k. Proof: choose c_A=10^-5/(A+1), j=floor(c_A loglog k) (positive for large k), X=k^(1/j). Then loglog X=loglog k−log j, so j≤2c_A loglog X and y=n/k≤k^{A−1}=X^{j(A−1)}≤X^{.00002 loglog X}. The goal is a prime in [a_jX,b_jX], a_j=(10/9)^(1/j), b_j=10^(1/j), namely width ≥cX/j by mean value theorem on exp, and both endpoints in [X,2X] for all large j. The original carry condition unchanged.
Uniform integer lemma: its proof in §1 now permits any integer j with 1≤j≤loglog L, rather than fixed j, for fixed δ and b=.1. Indeed j,r=O(loglog L) imply log rising factorial O((loglog L) logloglog L)=o(log L) uniformly, and the derivative ratio 2^{j+r+2}, and count of ratio-2 derivative subintervals, still L^o(1) uniformly. The base saving c0=min(1/8,δ0/4) and universal recursive constant unchanged, so exp(-c(log L)^.9) uniform in admissible j.
For the large y case y>X^.1, fixed harmonic h, use Vaughan exactly §2 but check amplitude comparisons explicitly for growing j. Type I dyadic mL between X/2 and2X, so F=Y(X/(mL))^j differs from Y=|h|y by factors exp(O(j))=X^o(1). Type II dyadic ML between X/4 and2X; derivative MVT for l1,l2 in [L,2L] gives
 j 2^{-j-1}(Δ/L)L^{-j} ≤ |l1^{-j}−l2^{-j}| ≤ j(Δ/L)L^{-j}.
Thus F differs from Y(Δ/L) by factors between exp(-O(j+log j)) and exp(O(j+log j)), still X^o(1). Near pairs choose d=1/40, then far amplitudes ≥X^.05 eventually, upper ≤X^.002loglog X (meaning exp(.002 logX loglogX)). Inner scale K≥c X^.1 satisfies log X≤11log K and loglog X≤2loglog K, so F≤K^.05loglog K<K^.1loglog K and F≥K^δ' for fixed δ'>0. Also j≤2c_A loglog X≤4c_A loglog K≤loglog K. Apply uniform lemma. All coefficient average bounds and TypeII near count as before; harmonic errors O(X polylog X exp(-c(log X)^.9))=o(X/j), uniform. Prime powers negligible.
The classical quantitative PNT θ(x)=x+O(x exp(-c sqrt(log x))) gives main zero harmonic sum θ(b_jX)−θ(a_jX)=(b_j−a_j)X+O(X exp(-c' sqrt(log X)))≫X/j. (Any standard unconditional PNT error o(X/loglog X) suffices.) Thus fixed bump/trig polynomial argument yields positive count in target fractional interval uniformly; approximation error is bounded by small fixed multiple of this actual total prime weight, not by X. No short-interval PNT of power length used here.
Small y≤X^.1 inverse interval length ≥c X/(j y)≥c X^.9/j≫X^.525, so BHP handles growing j without additional assumption. Hence all n in polynomial range possess prime p≤(10k)^(1/j)≤exp(C_A logk/loglogk) with e.g. C_A=4/c_A eventually. This is an explicit decay rate for the exponent in the original F_A(k)=k^o(1); fresh audit requested separately. No j beyond O(loglog k) or log² G assertion.
