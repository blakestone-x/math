# Exact Brownian first-passage simulation from positive images: universal square-root envelope and cost split for logarithmic vs square-root boundaries

Two independent mathematical audits passed; direct specialty prior searches found no matching theorem. Historical priority is provisional. Sören Christensen, Oskar Hallmann, Maike Klein, arXiv2404.16615v1 https://arxiv.org/html/2404.16615v1, Eq(2.2) and immediately following exact FPT density, §5.3 numerical inverse-image examples b(t)=√(1+t), b(t)=log(2+t). Separate audited parent constructs their exact positive image measure μ by first parabolic crossing of explicit compound Poisson subordinators, and broader Bernstein reciprocal class. Here we obtain an exact FPT rejection sampler using μ, with universal dimensionless outer proposal bound, and rigorous inner computational mean cost split for the two explicit examples. No physical, financial, engineering or hardware claim.

Classical exact FPT simulators for curved boundaries exist (e.g. Deaconu–Herrmann walk-on-moving-spheres methods, *Exact Simulation of the First-Passage Time of Diffusions to Time-Dependent Thresholds*, SIAM DOI10.1137/24M1718093, direct prior; no claim first exact FPT sampling). Source image density and elementary Gaussian hitting-time law are prior. Distinct proposed result is direct sampling from positive-image law by globally bounded rejection factor under square-root growth condition, exact finite expected work for this specific logarithmic CP-image construction, and proof of infinite expected inner work for direct square-root CP-image construction. No claim the latter precludes other more efficient square-root samplers. Scope of conditional real-valued random variates standard idealized exact random-number model; no bit complexity or benchmark timing. Indexed exact source and source examples earlier gate; direct specialist and generic simulator overlap check required independently.

## 1. General rejection theorem

Let b:[0,∞)→(0,∞) be a continuous positive boundary with a=b(0)>0, represented on entire horizon by positive σ-finite measure μ via
 ∫ exp(−θ²/(2t)+θ b(t)/t) μ(dθ)=1, t>0,
and suppose
 b(t)≤a+C√t, C≥0.
Then μ is a probability measure supported on [2a,∞); Brownian first crossing time τ of b, starting0, is finite a.s. and has density (source Eq2.2 derivative)
 f(t)=∫ k_θ(t) μ(dθ),
 k_θ(t)= θ/(2√(2π)t^{3/2}) exp(−(θ−b(t))²/(2t)).
Fix c∈(0,1), define ℓ(θ)=θ√c/2 and
 M(c,C)=c^−1/2 exp[C² c/(2(1−c))].
Propose θ∼μ then t=ℓ(θ)²/Z², Z standard normal independent. Accept with probability
 A(θ,t)=exp[− C² c/(2(1−c)) −(θ−b(t))²/(2t)+c θ²/(8t)].
Repeat iid until accepted. Then accepted t has exactly law of τ. Acceptance probability is 1/M(c,C), so expected number of outer proposals exactly M(c,C) (not merely ≤). The acceptance probability formula lies in [0,1] for all admissible θ,t, no unknown normalization. For C>0 choose c_*∈(0,1) uniquely determined by √c_*=(√(C²+4)−C)/2 to minimize M. For C=1 choose φ=(1+√5)/2, c_*=φ^−2, M=φ exp(1/(2φ))≈2.204. For C=0 optimal limiting c=1 gives M=1, with formula interpreted limiting (represented positive globally bounded by a forces constant by concavity, or envelope argument directly).

The theorem requires exact sampling of μ as subroutine; does not universally guarantee finite mean inner cost. For our two specific source examples μ sampler is explicit CP parabola stopping. Logarithmic b gives finite expected total number of primitive draws, square-root b gives almost-sure finite execution but infinite expected draws with that direct inner sampler. These two cost conclusions are proved below, no runtime extrapolation.

## 2. Probability normalization and exact envelope

Support [2a,∞) is Lerche Lemma1.2 and source Lemma2.1(c), or direct because positive mass on compact subinterval (0,2a) would make integral diverge as t↓0. For each fixed θ>0, exponent −θ²/(2t)+θ b(t)/t→0 as t→∞ since b positive and bounded above by a+C√t. Fatou against original σ-finite μ shows total≤1. Entire kernel ≤exp(b(t)²/(2t))≤bounded for t large by completing square in θ; hence dominated convergence with finite μ yields total1. Brownian LIL at ∞ implies limsup W_t/√t=∞ a.s., so some crossing occurs, τ<∞ a.s. τ>0 by continuity and a>0. Source density formula valid under representation and analytic b on interior (source Lemma2.1), integrates to1 because actual FPT proper; no additional atom at t=0 or∞. This is exact normalization of joint weight k_θ(t) μ(dθ) dt, despite k_θ individually not necessarily normalized in t.

For g_ℓ(t)=ℓ/(√(2π)t^{3/2}) exp(−ℓ²/(2t)), standard Brownian first hit of level ℓ, τ_ℓ=_d ℓ²/Z² (reflection principle or Lévy density via change of variables):
 k_θ(t)/g_ℓ(t)=c^−1/2 exp[−(θ−b(t))²/(2t)+cθ²/(8t)].
Use θ≥2a, b(t)≤a+C√t ⇒ θ−b(t)≥θ/2−C√t. Thus
 (θ−b(t))² ≥[(θ/2−C√t)_+]².
For u,v≥0 and c∈(0,1), (u−v)_+² ≥ c u²−[c/(1−c)]v²: if u≥v this follows from (1−c)(u−v/(1−c))²≥0; if u<v RHS≤c v²−c v²/(1−c)≤0. Apply u=θ/2, v=C√t to derive
 ratio ≤c^−1/2 exp[C² c/(2(1−c))]=M.
Choice c_* minimizes logM=−(logc)/2+C² c/[2(1−c)], derivative −1/(2c)+C²/[2(1−c)²], unique zero with endpoints diverging for C>0; solve (1−c)²=C² c. Thus stated optimum within this one-parameter envelope family, not universal algorithm optimality. For C=1, c=φ^−2, 1−c=φ^−1, c/(1−c)=φ^−1. Numerically M≈2.20, exact expression as above.

Joint proposal μ(dθ)g_ℓ(t)dt probability; accepted unnormalized joint law = k_θ(t) μ(dθ)dt/M, total=1/M and accepted t density f. Independent proposals produce geometric trial count mean M; conditional draw distributions correct. For arbitrary C≥0 no unknown f(t) needed for acceptance; only b(t), sampled θ and t. Exact random-variate model with independent uniform accept.

## 3. Source two examples: same envelope C=1

Square root b_s(t)=√(1+t)≤1+√t. Logarithmic b_l(t)=log(2+t)=log2+log(1+t/2)≤log2+√t: derivative of log(1+t/2) is 1/(2+t)≤1/(2√t) because 2√t≤t+2, integrate from0. Thus both have C=1. 

Parent positive-image theorem gives:
 sqrt: μ_s=law H with S_u=u+∑_{j≤N_u}Y_j, N Poisson rate1/2, iid jump Y generated by U∼Beta(1/2,3/2), Exp(rate U) conditional;
 log: μ_l=law H with S_u=(log2)u+∑_{j≤N_u}Y_j, rate1/2, iid Y generated by U∼Uniform(0,1/2), Exp(rate U) conditional.
 H=first positive u with S_u≤u²/2, atom at 2a from no jumps. Both H finite a.s. as proved by Esscher and total μ probability. To sample H, keep accumulated jump sum J, current time u, next Exp(rate1/2) wait; candidate crossing between jumps a+√(a²+2J); if next jump later return candidate; else advance and sample Y, update. All these steps terminate a.s. because H finite and N locally finite; one normal + one uniform for outer t and acceptance. No approximate hitting-time solver. Combine with §2 to get exact first-passage laws for both, expected outer proposals M=φ exp(1/(2φ)).

## 4. Logarithmic image H has finite mean: deterministic tail estimate from representation

Let Θ∼μ_l. For t large, b=b_l(t)=O(log t) and b/√t→0. Put z(θ)=−θ²/(2t)+θ b/t. Identity E(e^z−1)=0 implies equality of positive and negative parts. Positive part only on θ<2b. For any such θ, z≤b²/(2t), so e^z−1≤C b²/t for all large t (constant absolute because b²/t→0). Therefore negative part expectation ≤C b²/t. For θ≥√t and b/√t≤1/4, exponent z≤−θ²/(4t)≤−1/4 (since b≤θ/4). Consequently 1−e^z≥1−e^−1/4>0. Hence
 P(Θ≥√t) ≤C' b_l(t)²/t=O(log²t/t).
Setting x=√t gives P(H≥x)=O(log²x/x²), integrable at infinity, so EH<∞. This upper tail bound does not claim sharp tail constant or higher-moment criterion.

In CP sampler, H stopping time in full filtration of Poisson jump process. For bounded stopping H∧n, compensated Poisson martingale N_u−λu gives E N_{H∧n}=λ E(H∧n). Monotone convergence on both sides (càdlàg nondecreasing N and eventually H∧n=H pathwise) yields E N_H=λ EH<∞. Number of generated interarrival variates N_H+1 (terminal prospective next), jump marks proportional 2N_H, so finite expected primitive draws under idealized standard variates. Combined outer proposals geometric: proposals independent, inner work per proposal identically distributed finite mean. Stopping on first accepted proposal may correlate acceptance and current work, but event of reaching proposal j depends only earlier proposals, independent of its work. Tonelli gives expected total work E W_1∑_{j≥1}P(trial j reached)=M E W_1<∞. Thus exact logarithmic FPT sampler has finite expected primitive work.

## 5. Square-root image H has infinite mean: exact obstruction for the direct CP sampler

Let Θ∼μ_s. For t large b_s(t)/√t→1. Assume for contradiction EΘ<∞. Define z=Θ/√t≥0, c_t=b_s(t)/√t bounded (say c_t≤2 for t≥1). Then
 √t[exp(−Θ²/(2t)+Θ b_s(t)/t)−1] =√t [exp(−z²/2+c_t z)−1]
tends Θ pointwise as t→∞ by first-order expansion for fixed Θ, since c_t→1. For z∈[0,1], derivative of exp(−z²/2+c z) bounded uniformly c∈[0,2], giving |exp(...)−1|≤C z by mean value theorem. For z≥1, exponent≤c²/2≤2 implies same bound enlarging constant (|exp(...)−1|≤e²+1≤(e²+1)z). Therefore scaled difference dominated by C Θ integrable under assumption. DCT would give expected limit EΘ>0 (support≥2). But expectation is identically zero by representation for all t. Contradiction, EH=∞.

The compensated Poisson stopping identity as above yields E N_H=λ EH=∞ for this direct CP sampler. Hence first outer proposal already has infinite expected inner work, and total sampler as constructed infinite mean primitive draws, even though both inner and outer terminate a.s. Expected outer count still exactly M. This is a rigorously stated limitation of this particular sampler; generic exact Brownian FPT simulators can have different cost, and no impossibility of finite expected cost for square-root distributions in general.

## 6. Scope and prior

Combines classical image density (source) and standard Lévy hitting proposal with new explicitly available positive image sampler. No claim first exact Brownian FPT simulator; recent general moving-threshold simulation literature substantial. No validated runtime advantage. The precise envelope and cost dichotomy are mathematical, and only the compound-Poisson-image implementation analyzed. Parent result exact subordinator connection awaits independent priority; if that connection is prior, appropriately credit above as direct sampler application and retain only distinct bounds. No physical or financial application asserted.
