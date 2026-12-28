# Typical cycle count in direct products for every diverging pair of dimensions: complete extreme-aspect crossover

Internally audited theorem, 28 December 2026. Companion to the [marked gcd and stable-law theorem](README.md). Source Diaconis–Tung, arXiv:2408.06611v2, §5.3 and prior Feller coupling; see parent for source details. Two independent mathematical cold audits, direct prior checks and director reconstruction passed. Not a named conjecture resolution, no all-rate stable claim.

## Theorem

Let σ∈S_n, τ∈S_k independent uniform, act coordinatewise on Cartesian product. As n,k→∞ arbitrarily, put a=min(log n,log k), b=max(log n,log k), A=ab, λ=min(a,log A), c=1/ζ(2). Then for C equal total number of cycles of the product action,
```
 C / { c [ab λ − (a+b) λ²/2 + λ³/3] } -> 1 in probability.      (1)
```
No aspect restriction. Thus the parent typical ~c ab log(ab) is the small-aspect-end λ=o(a). Full expected mean from parent is asymptotic c(a² b/2−a³/6); define t_n=λ/a∈[0,1]. If t_n→t∈[0,1], then
```
 C/EC -> 2t−t² in probability.                                 (2)
```
For t=0 this follows because λ/a→0 and denominator order a²b; if t>0, then b/a→∞, and computed ratio →2t−t². In particular if log log(larger dimension)/log(smaller dimension)→t∈[0,1], the typical-to-mean ratio is 2t−t², and if liminf ≥1, ratio tends 1. Extreme aspect ratios remove the typical/mean discrepancy. If desired (2) can be stated without existence of t limit as C/EC−(2t_n−t_n²)→0 by subsequence argument. No general all-rate stable or Gaussian fluctuations, no change to parent fluctuation conditions.

## Proof

Relabel n≤k so a=log n,b=log k. Use parent identities with C_i,D_j lengths, W_d=Σ_{d|i}C_i and Z_d=Σ_{d|j}D_j:
```
 C=Σ_{d≤n} φ(d) W_d Z_d.
```
Let K=min(n,floor(A log A)), and U truncate displayed sum at d≤K. If K=n then U=C. Otherwise common-divisor union bound gives P(U≠C)≤C A/K=O(1/log A), using E W_d≤(a+1)/d, E Z_d≤(b+1)/d. This holds uniformly all sequences. Set q=log K; q=λ+O(log log A) when log A≤a and otherwise q=λ=a (if capped even earlier the difference a−log A≤log log A). More precisely q/λ→1 because λ→∞ and if log A<a the difference≤log log A=o(log A); if log A≥a then cap exact. The parent totient summatory estimate (2) and integral computation, now truncated at K, give
```
 EU=c[ab q−(a+b)q²/2+q³/3]+O(ab).                  (3)
```
Indeed both harmonic factors replaced by a−log d,b−log d with O(1) errors; total error ≤C(a+b+1)log K≤C ab since q≤a≤b. Partial summation smooth polynomial as parent, counting-function error O(ab). The integral ∫_0^q (a−s)(b−s)ds ≥ab q/3 and ≤ab q for 0≤q≤a≤b, since integrand ≥ab(1−s/a)^2 and normalized average ≥1/3. Thus leading scale Θ(ab q), and changing q to λ affects integral by ≤ab|q−λ|=o(ab λ). It remains to prove (U−EU)/(ab q)→0 in probability.

Work along arbitrary subsequences, extracting a subsubsequence where q/a converges in [0,1]. If q/a→0, then q≈log A and parent variance proof applies verbatim: K≈A log A, divide VarU≤C[A K+A(a+b)log³(2K)] by (A q)²; ratios O(1/log A)+O(q/a)→0. Here K cannot equal n since q/a→0. This covers every subsequence in this regime.

Now suppose q/a bounded below by some fixed t0>0. In particular a,b both →∞, and since λ≈q, log A≥t0 a/2. Therefore b≥exp(t0 a/2)/a and b/a→∞. Leading scale in (3) is Θ(b a²). Use conditional variance separating the smaller permutation from the larger:
```
 U=Σ_{i≤n,j≤k} h_{ij} C_i D_j,
 h_{ij}=Σ_{d≤K,d|i,j}φ(d),
 G(C_i):=E[U|σ]=Σ_i g_i C_i,
 g_i=Σ_j h_{ij}/j
     =Σ_{d≤K,d|i} φ(d) H_floor(k/d)/d
     ≤(b+1) τ(i).
```
Here τ(i)=number of positive divisors, not the permutation symbol. For any nonnegative coefficients, the exact factorial moment bound (parent Eq1) gives Var(Σ_j a_j D_j)≤Σ_j a_j²/j. Average conditional on σ with a_j=Σ_i h_{ij} C_i, use same factorial bound on C_i:
```
 E Var(U|σ) ≤ Σ_{i,j} h_{ij}²/(ij)+Σ_j 1/j (Σ_i h_{ij}/i)^2
            ≤ C[A K+a² b log³(2K)]
```
by parent §3 sums. Dividing by b² a⁴, second ratio≤C a/b→0 since q≤a. First ratio = (K/A)/a². If K<n, then K/A≤log A and log A<a (since A log A<n), so ≤1/a. If K=n and log A≥a then K/A≤1. If K=n but log A<a, cap implies K/A≤log A≤a. Thus first ratio tends zero uniformly. Conditional-mean fluctuation remains.

Truncate smaller cycle lengths at n0=floor(n/log n). Using g_i≤(b+1)τ(i) and E C_i=1/i, expectation of discarded nonnegative sum:
```
 Σ_{i>n0} g_i/i ≤ (b+1) Σ_{d≤n} 1/d Σ_{j: n0/d<j≤n/d}1/j
                ≤ C b a (1+log a) = o(b a²).
```
Inner harmonic interval bound ≤C(1+log(n/n0)) holds uniformly d, even d>n0 (then n/d≤n/n0). Markov and same expectation centering show this part negligible in probability. For i≤n0, classical Feller coupling (source Thm8 Γ=S1, TV≤2 n0/n) replaces cycle counts by independent P_i~Poisson(1/i) with mismatch probability o(1). Exact expectation of truncated sum same in both models. To show concentration of independent Poisson additive statistic, pick p=25/16, so 1<p<2, 2p>3, and p<log_2 3. Each Poisson mean≤1 obeys E|P_i−1/i|^p≤C_p/i, for instance center triangle inequality and E P_i^p≤E P_i²≤2/i. Independent centered von Bahr–Esseen gives
```
 E|Σ_{i≤n0} g_i(P_i−1/i)|^p
 ≤ C_p b^p Σ_{i≤n0} τ(i)^p/i.
```
We prove the simple deterministic prime-power bound τ(i)^p≤d_3(i), where d_3 counts ordered triples of positive factors. For prime power p0^r, d_3=(r+1)(r+2)/2. At r=0 equality. For t=r+1≥2, show t^{p−1}≤(t+1)/2: at t=2, 2^{9/16}<3/2 exactly since 2^9<(3/2)^16; derivative (p−1)t^{p−2} decreasing for t≥2 and at2 ≤(9/16)(3/4)<1/2. Therefore RHS minus LHS increasing and positive. Multiplicativity gives desired. Then
```
 Σ_{i≤n} τ(i)^p/i ≤ Σ_{i≤n} d_3(i)/i
 = Σ_{u v w≤n}1/(u v w) ≤ H_n³ = O(a³).
```
Consequently pth central moment of truncated independent sum ≤C b^p a³ = o((b a²)^p), since 3−2p=−1/8<0. Markov, Feller probability coupling and negligible large i part imply (G−EG)/(b a²)→0 in probability. Combine conditional variance bound and Chebyshev, proving concentration of U in the second regime too. This argument handles b arbitrarily huge; no transfer of actual high moments through total variation, only convergence in probability.

Every subsequence has subsubsequence in one of two regimes, so no missing oscillatory sequence. With exact mean (3), equality probability U=C→1, and q≈λ, (1) follows. For (2), when t_n→0 ratio of leading integral to full mean≤3λ/a→0; when t_n→t>0, b/a→∞, so integral ratio tends (t−t²/2)/(1/2)=2t−t². The parent all-rate full mean is already known in current program; no independent priority claim for it. This completes every divergent dimension sequence.

## Scope

Only typical count LLN all rates here. Parent marked rare gcd PPP and stable fluctuation under log A=o(a) and log³ A=o(a) respectively are unchanged. Conditional large-cycle noise disappears in the extreme-aspect typical regime, but this does not imply an all-rate stable fluctuation law. In the equal-dimension case t→0, massive rare mean/variance inflation remains. At extreme aspects t→1 the normalized count tends full expected value in probability; no L² conclusion. Two independent mathematical audits and direct specialty registry review passed; external priority provisional.