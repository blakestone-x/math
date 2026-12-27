# Infinite-mean nonneutral Moran genealogy: exact stationary deficit scaling, Urbanik limit, and regular-variation iff criterion

Candidate distinct companion, same source/program as the frozen proof manuscript (15491 B). No external acceptance, historical priority, or new underlying moment semigroup claim.

## 1. Exact source gap and theorem

Huillet–Möhle, J Appl Prob46 (2009)866–893 DOI10.1239/jap/1253279856, direct journal PDF in parent. Example6.4 printed p892 specifically studies p(x)=x^γ, 0<γ<1 (Sibuya η), notes p'(0+)=∞, source Proposition5.1 gives Z_N/N→1 in probability and all positive moments, and explicitly asks for a nondegenerate weak law after appropriate scaling f_N of Z_N. We answer this exact question and more generally classify mean-normalized deficit for every admissible infinite-mean selection law. The source finite-second stationary Gaussian conjecture is unrelated to this infinite-mean scope.

Let p continuous [0,1]→[0,1], p(0)=0,p(1)=1, q=1−p completely monotone, p'(0+)=∞. As in original Thm3.1, p(x)=1−E[(1−x)^η] with η positive integer and Eη=∞. Let Z_N have the stationary law of the source's backward count Y on {1,…,N}. Define D_N=N−Z_N and a_N=1/p(1/N), so a_N→∞ and a_N=o(N). 

**Theorem.** E D_N∼a_N. The scaled stationary deficit D_N/a_N is tight and its every positive real moment is uniformly bounded along N→∞. Its subsequential laws are exactly in one-to-one correspondence with joint subsequential ratio vectors
r_k=lim_{N∈subseq} p(k/N)/p(1/N), k=1,2,…,
where 1≤r_k≤k, r₁=1. For each such vector the corresponding law W≥0 is uniquely specified by
E W^j=prod_{k=1}^j k/r_k, j=0,1,…,
and along any ratio-convergent subsequence D_N/a_N⇒W with convergence of all positive real moments. It follows that the full sequence D_N/a_N converges weakly iff p is regularly varying at 0, with index γ∈[0,1]. In that case
E W_γ^j=(j!)^{1−γ},
the law is exponential1 if γ=0, the constant1 if γ=1, and the known nondegenerate Urbanik product-convolution law of parameter c=1−γ∈(0,1) otherwise, with Mellin transform E W_γ^z=Γ(1+z)^{1−γ} for real z≥0 (and on the corresponding complex Mellin domain). In particular source p(x)=x^γ gives (N−Z_N)/N^γ⇒W_γ with all positive moments, nondegenerate nonnormal. This fully answers the source scaling request. No assertion about smaller centered fluctuations when γ=1.

## 2. Exact factorial moments from source duality

Write h(t)=t(1−p(t))/[(1−t)p(t)], source Eq5.10. Source extinction formula Eq5.1–5.2 and duality identity Eq5.7 printed p883 give
φ_N(i)=sum_{j=0}^{i−1} P_{N,j}, P_{N,j}=prod_{k=1}^j h(k/N),
β_{i,N}=1−φ_N(i)/φ_N(N)=sum_{j=i}^{N−1}P_{N,j}/φ_N(N),
β_{i,N}=E[binom(D_N,i)]/binom(N,i).
Thus E[(D_N)_i]=(N)_i β_{i,N} exactly, where falling factorial (x)_i=x(x−1)…(x−i+1). These identities are primary prior, not new.

As p'(0+)=∞, concavity gives p(t)/t→∞ at0. Since p(0)=0 continuous, h(t)~t/p(t)→0. Also p(t)>t on (0,1) since η≥1 a.s. and P(η≥2)>0. Consequently h(t)<1 there, extending continuously to h(0)=0 and h(1)=P(η=1)<1. Thus κ:=max_{t∈[0,1]} h(t)<1 (source Proposition5.1 also makes this observation). For each fixed i≥1 and N>i+1,
sum_{j=i}^{N−1} P_{N,j}
=P_{N,i}[1+sum_{ℓ=1}^{N−1−i}prod_{k=i+1}^{i+ℓ}h(k/N)]
=P_{N,i}(1+o(1)),
since the extra sum≤h((i+1)/N)/(1−κ)→0. The same argument with i=0 gives φ_N(N)=1+o(1). Hence for fixed i,
β_{i,N}∼prod_{k=1}^i h(k/N).
No uniform growing-i assertion needed.

Since N h(k/N)= k(1−p(k/N))/[(1−k/N)p(k/N)], 
N h(k/N)/a_N= k [p(1/N)/p(k/N)]·[(1−p(k/N))/(1−k/N)]
= (k/r_{N,k})(1+o(1))
for every fixed k, where r_{N,k}=p(k/N)/p(1/N) for N≥k and the o(1) has no ratio problem. Concavity/monotonicity from p=1−E(1−t)^η ensure 1≤r_{N,k}≤k. Combining fixed i factorial moments,
E[(D_N)_i]/a_N^i = (1+o(1)) prod_{k=1}^i k/r_{N,k}.
In particular i=1 gives E D_N∼a_N. Since a_N→∞ and all fixed i right-hand sides between positive constants and i!, the same limits hold for ordinary integer powers: expand D_N^i in falling factorials with fixed Stirling coefficients, lower terms divided by a_N^i vanish. Thus 
E[(D_N/a_N)^i]−prod_{k=1}^i k/r_{N,k}→0,
for each i≥1, uniformly along any chosen sequence of N→∞. This proves bounded moments and tightness by Markov; higher integer bound gives uniform integrability of every fixed positive real power.

## 3. Exact all-subsequence classification

For any sequence N→∞, compactness of [1,k] for each k and diagonal extraction gives a subsequence on which all integer ratios converge. On any such subsequence D_N/a_N is tight; take a further weak limit W. Uniform integrability of every integer power gives its moments m_i=prod_{k≤i} k/r_k. These are compatible with a probability law by this construction; no abstract moment existence assumption. Moreover 1≤m_i≤i!, so Carleman holds: Σ m_{2i}^{−1/(2i)}≥Σ ((2i)!)^{−1/(2i)}=∞. Alternatively Eexp(tW)≤1/(1−t) for 0≤t<1 by monotone summation, which directly guarantees moment determinacy. The law is unique; every weak limit on that ratio-convergent subsequence therefore equals W and convergence holds on the whole subsequence, with all positive real moments by UI. Distinct ratio vectors produce distinct laws because r_i=i m_{i−1}/m_i and moments positive. Conversely any distributional subsequence admits a ratio-convergent further subsequence and is one of these laws. This proves the exact correspondence, not only existence of some limits.

Weak full convergence implies full convergence of each ordinary moment by uniform integrability, and gives all ratios convergent by the displayed moment estimate and r_{N,i}=i (prod_{k<i} k/r_{N,k})/(prod_{k≤i}k/r_{N,k}). Conversely convergence of all ratios implies a unique distributional limit. Hence the only remaining issue is characterizing integer ratio convergence.

## 4. Integer ratios iff regular variation at zero

If p is RV at0 of index γ, by definition r_{N,k}→k^γ for each k, and monotone concavity forces γ∈[0,1]. Conversely suppose all r_{N,k} converge. For any small t>0 choose N=floor(1/t), so 1/(N+1)<t≤1/N and N t→1. For any 0<x≤y≤1, concavity from p(0)=0 and monotonicity give x/y ≤ p(x)/p(y) ≤1. Thus p(t)/p(1/N)→1, and for every fixed k also p(kt)/p(k/N)→1. Therefore for all real t↓0 the integer-multiplier limits R(k)=lim p(kt)/p(t) exist and equal r_k. For positive integers j,k,
p((j/k)t)/p(t)=[p(j u)/p(u)]/[p(k u)/p(u)], u=t/k,
so each positive rational multiplier has a positive finite limit R(j/k)=r_j/r_k. This rational function is monotone in multiplier (p monotone) and multiplicative, by composing ratios at t and a t. A positive monotone multiplicative function on Q_{>0} must be R(q)=q^γ: use e.g. q^n between successive powers of 2, take nth roots and R bounds, then n→∞. For q≥1, 1≤R(q)≤q from concavity, hence 0≤γ≤1. For arbitrary λ>0 squeeze by positive rationals converging to λ from below and above, continuity of λ^γ gives full ratio limit λ^γ. Thus p is RV at0. This proves full iff with no regularity beyond source admissibility.

For r_k=k^γ, moments are (j!)^{1−γ}. γ=1 gives E W=E W²=1 and constant1. γ<1 yields Var W=2^{1−γ}−1>0. γ=0 exact Exp1 moments. For γ∈(0,1), this is the classical Urbanik product convolution power c=1−γ of the exponential law. Christian Berg, *On powers of Stieltjes moment sequences, I*, J Theor Prob18 (2005)871–889, DOI10.1007/s10959-005-7530-6, direct author PDF https://web.math.ku.dk/~berg/manus/potens1.pdf, §2 Theorem2.5, proves moment powers (j!)^c and Mellin transform Γ(1+z)^c (product convolution semigroup). Berg–López arXiv1310.0252 and Berg arXiv1802.00993 give exact prior density/Mellin/tail properties. Existence and identification also follow from our moment uniqueness and their prior construction; no novel law claimed, only new connection to the exact Moran scaling. 

## 5. Optional explicit irregular law showing real nonconvergence

Fix γ∈(0,1), ε_osc∈(0,1), and ω>0 with ω log 2 not an integer multiple of 2π (e.g. ω=1). Give η positive integer probabilities
P(η=k)=C k^{-1−γ}[1+ε_osc cos(ω log k)], k≥1,
where C normalizes. Nonnegative, sum finite, Eη=∞ by lower bound (1−ε_osc). Thus p(t)=1−E[(1−t)^η] satisfies all source assumptions, including complete monotonicity of q by nonnegative power series mixture.

Let s=−log(1−t)∼t. For complex exponent a with 0<Re a<1, 
sum_{k≥1} k^{-1−a}(1−e^{-sk}) 
=s^a [s sum_{k≥1} (sk)^{-1−a}(1−e^{-sk})]
=s^a[I(a)+o(1)],
where I(a)=∫_0^∞ u^{-1−a}(1−e^{-u})du=Γ(1−a)/a, nonzero. Riemann convergence on compact positive intervals and uniform tails from u^{-Re a} at0 and u^{-1−Re a} at∞ justify this complex-valued expression; the integral identity is integration by parts. Applying at a=γ and a=γ−iω yields
p(t)= C t^γ [I(γ)+ε_osc Re(I(γ−iω)t^{-iω})+o(1)].
Replacement of s by t valid as s/t→1, including complex phase. Write g(x)=I(γ)+ε_osc Re(I(γ−iω)e^{ix}), a positive nonconstant periodic function: |I(γ−iω)|≤I(γ) by absolute integrals, so g≥(1−ε_osc)I(γ)>0, and I nonzero. Ratio p(2t)/p(t) asymptotic 2^γ g(−ω log t−ω log2)/g(−ω log t). The phase ratio nonconstant: constancy plus periodic integration would make proportionality coefficient1, requiring ω log2 be period, excluded for nonconstant single sinusoid. Along t=1/N the phases have every point as subsequential limit (round exp((2πj+θ)/ω) to nearest integer), so r_{N,2} does not converge. By §3 this admissible source law produces distinct subsequential deficit distributions with different second moments, an explicit failure of full mean-normalized limit. The exact subseq moments for any phase θ are prod_{k≤j}[k^{1−γ}g(θ)/g(θ−ω log k)]. This confirms iff nonvacuous. No hidden complex analysis of pgf outside unit disk required.

## 6. Prior and scope

Source p892 Example6.4 explicitly asks nondegenerate scaling for p=x^γ; p885 Proposition5.1 only Z_N/N→1. Exact extinction/dual factorial identity and h uniform bound are prior source. Existing Urbanik law and moment determinacy are classical as credited. Parent’s finite-second OU/CLT/counterexample is a separate regime, not needed in this proof. Conventional current queries Huillet–Möhle exact title, Example6.4, Sibuya Moran stationary deficit law, log-periodic asymptotic, direct author papers and indexed specialty no exact competing theorem found. Nearby earlier and later Huillet Wright–Fisher and Sibuya branching papers concern different models. Christian Berg's product-convolution law is explicit prior, not a competing Moran application. Live main exact source DOI and authors absent at start; recheck current repo before release. No global first-priority claim, no LLT, no finite-size asymptotic error, no assertion for centered fluctuations when γ=1, no heavy finite-mean infinite-variance result here.
