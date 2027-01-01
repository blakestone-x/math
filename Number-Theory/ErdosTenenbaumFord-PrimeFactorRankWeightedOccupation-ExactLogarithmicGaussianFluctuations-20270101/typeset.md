# Weighted prime-factor rank occupation: an exact Gaussian fluctuation law at the logarithmic scale

Blake Stone • 1 January 2027 • research manuscript for independent verification

## 1. Historical statement and theorem

For a positive integer n let p_v(n) denote its v-th smallest distinct prime factor. Erdős, *Some unconventional problems in number theory*, Astérisque 61 (1979), printed p.77, immediately above Eq.(4), states without giving the constant or proof that
` Σ_{v: v<log log p_v(n)<v+1} v^{-1/2} ∼ c log log log n `
outside an exceptional set of density zero. The actual rendered source page has footer 77, see https://www.numdam.org/item/AST_1979__61__73_0.pdf (PDF page 6 counting from one); also https://static.renyi.hu/~p_erdos/1979-21.pdf. His following unweighted question Eq.(4) was addressed by the companion *Prime-factor rank occupation: the Erdős–Tenenbaum local-time question and shrinking-window dichotomy* (1 January 2027). This manuscript concerns the different weighted logarithmic statistic; its fluctuation law is Gaussian rather than the half-normal unweighted law.

Use either uniform integers 1≤n≤x or uniform primes p with |a|+1<p≤x, where n=p+a for a fixed nonzero integer a. Write L=log log x and J=log L. For a bounded interval I (endpoints individually included or excluded) put
` A_I(n)=Σ_{v≤ω(n)} v^{-1/2} 1_{log log p_v(n)−v∈I}. `

**Theorem 1.** For every finite collection of bounded intervals I_i, in either sampling convention,
` ( A_{I_i}(n)− |I_i| J/sqrt(2π) )/sqrt J
   ⇒ ( |I_i| sqrt(2 log 2/π) Z )_i, ` (1)
where Z is a single standard normal random variable. Consequently the original Erdős weighted normal order holds with exact constant c=1/sqrt(2π). Both the centering J and scaling sqrt J can equivalently use log log log n in probability, as n>sqrt x with probability tending to one. We assert the joint weak Gaussian limit in the arithmetic sampling laws, not convergence of their centered moments or a pointwise almost-sure assertion on arithmetic n.

The core renewal statistic has an exact asymptotic variance and additionally an almost-sure logarithmic normal order (Theorem 2 below). The variance coefficient in (1) is the variance of the limiting normal, not an unproved assertion about interchange of arithmetic second moments. The shifted-prime extension is unconditional, via Ford's 2025 total variation theorem.

## 2. Weighted renewal mean and covariance

Let E_i be independent rate-one exponentials and S_j=Σ_{i≤j}(E_i−1). Fix a deterministic starting displacement d∈R. For a bounded compactly supported measurable real function g, set
` W_N(g,d)=Σ_{j=1}^N j^{-1/2} g(S_j+d),
B(g)=∫_R g(s) ds, c=(2π)^{-1/2}. `
All integrals here are Lebesgue integrals. We will prove:

**Theorem 2.** For fixed g,d as above,
` E W_N=c B(g) log N+O_{g,d}(1), ` (2)
` Var W_N=(4c² log 2) B(g)^2 log N+o(log N), ` (3)
and
` (W_N−c B(g)log N)/sqrt(log N)⇒N(0,(4c² log2)B(g)^2). ` (4)
When B(g)=0 the limiting distribution is the point mass at zero and in fact Var W_N=O_{g,d}(1). If g≥0, W_N/log N→c B(g) almost surely. More generally the almost-sure statement holds for real g by its positive and negative parts. None of these claims assumes the discrete renewal process is stationary.

The density of S_j is the centered gamma density
` f_j(s)=1_{s>−j} exp(−j−s)(j+s)^{j−1}/(j−1)!. `
By Stirling and Taylor expansion, for each fixed B<∞,
` sup_s f_j(s)≤C/sqrt j,
 f_j(s)=c j^{-1/2}+O_B(j^{-3/2}), (|s|≤B). ` (5)
Indeed the maximum is at s=−1 for j≥2 and the bounded-s expansion follows by expanding (j−1)log(1+s/j)−s, with O_B(1/j) relative error; finitely many small j are absorbed in C_B. The j=1 density has the same uniform bound. Every f_j is unimodal (as an integrable function on R), with total variation as a function at most 2sup f_j. Therefore for all real u,v
` ∫ |f_j(s−u)−f_j(s−v)| ds≤C |u−v|/sqrt j. ` (6)
This is the standard variation bound on translates, proved by integrating the finite variation measure of f_j over the intervals of length |u−v|. It also covers the jump in f_1.

For fixed g,d,
` m_i=E g(S_i+d)=c B(g)/sqrt i+O_{g,d}(i^{-3/2}). `
Thus (2) follows. For i<j, conditioning on S_i+d=z gives the exact covariance identity
` Cov(g(S_i+d),g(S_j+d))
  = ∫ g(z) f_i(z−d)
      [∫ g(w) f_{j−i}(w−z)dw − m_j] dz. ` (7)
It is important to keep this difference before expanding: expanding the two joint probabilities separately with unrelated errors would be insufficient for the logarithmic variance.

By (5), the bracket in (7) equals
` c B(g)[(j−i)^{-1/2}−j^{-1/2}]
  +O_{g,d}((j−i)^{-3/2}+j^{-3/2}) `
uniformly for z in the support of g. Using the exact integral m_i for the leading term and then its approximation gives
` Cov = c²B(g)^2 i^{-1/2}[(j−i)^{-1/2}−j^{-1/2}] + R_{ij}, `
with
` |R_{ij}|≤C_{g,d}[
 i^{-3/2}((j−i)^{-1/2}−j^{-1/2})
 +i^{-1/2}((j−i)^{-3/2}+j^{-3/2})]. ` (8)
This uses the nonnegative difference of the two inverse square roots and the uniform bound for the absolute integral against |g(z)| f_i(z−d).

All weighted errors are summable over i<j:
` Σ_{i<j} (ij)^{-1/2}|R_{ij}|<∞. ` (9)
For the first term in (8), after weighting, the summand is i^{-2} j^{-1}[(1−i/j)^{-1/2}−1]. For fixed i, the sum over j≥2i is O(1) before the i^{-2} factor, since the bracket is O(i/j); the sum over i<j<2i is also O(1), since it is at most C i^{-1/2} Σ_{h≤i}h^{-1/2}. The second error term after weighting is at most C i^{-1}j^{-1/2}[(j−i)^{-3/2}+j^{-3/2}]. For j≥2i the summation is O(i^{-2}) after summing over j for fixed i; for i<j<2i it is O(i^{-3/2}), using summability of h^{-3/2}. These are summable over i. Finally the weighted diagonal variance terms sum to O(1), since E g(S_i+d)^2≤C_g i^{-1/2}.

It follows that
` Var W_N =2c² B(g)^2 Σ_{j=2}^N (1/j)
    Σ_{i=1}^{j−1} (1/i)[(1−i/j)^{-1/2}−1] +O_{g,d}(1). ` (10)
The inner sum is the Riemann sum with mesh 1/j of
` F(u)=((1−u)^{-1/2}−1)/u, 0<u<1. `
It converges to the integral: F has a finite limit 1/2 at zero and its endpoint at one is bounded by C(1−u)^−1/2, for which the last ηj grid terms contribute O(sqrt η). The integral is exactly
` ∫_0^1 F(u)du = ∫_0^1 2/(1+t)dt =2 log2 `
by t=sqrt(1−u). Logarithmic averaging of a convergent bounded sequence yields (3), including the O(1) case B(g)=0.

The almost-sure conclusion for g≥0 now follows by Chebyshev along N_m=floor(exp(m²)): the variances divided by (log N_m)² are O(m^-2), so Borel–Cantelli proves the normal order along this sequence. Since W_N is nondecreasing and log N_{m+1}/log N_m→1, squeeze all N between successive terms. Split real g into positive/negative parts for its version.

## 3. Central limit via nonstationary logarithmic blocks

For each integer k≥0 let the k-th index block be the integers j with ceil(e^k)≤j<ceil(e^{k+1}). Define
` Y_k=Σ_{ceil(e^k)≤j<ceil(e^{k+1})} j^{-1/2} g(S_j+d),
 X_k=Y_k−E Y_k. `
Any truncated sub-block has uniformly bounded absolute moments of every fixed order m, independent of k. To check this, replace |g| by its bound times the indicator of a bounded interval containing its support. At r distinct ordered hit times j_1<...<j_r the joint density integrals are bounded by C_g^r ∏_{l=1}^r (j_l−j_{l-1})^{-1/2}, j_0=0, using the Markov increments and the uniform density bound (5). Summing up to ceil(e^{k+1}) gives O_m(e^{kr/2}); repeated indices give the same form for r≤m. Multiplying by the maximal m-fold block weight e^{-km/2} leaves a uniform bound. The same holds for X_k by the triangle inequality. In particular
` sup_k E|X_k|^4<∞. ` (11)

Here is the precise mixing estimate, without assuming stationarity. For integers a<b let H_a be the sigma-field of E_1,...,E_a. Conditional on H_a the spatial state at time b has density f_{b-a}(s−S_a) (in the S coordinates). Compare with an independent S_a' having the same law as S_a: by (6), their time-b law's total variation distance is bounded by C|S_a−S_a'|/sqrt(b−a), and the same bound holds for the entire future trajectory from time b, by attaching the common independent future increments. Since E|S_a−S_a'|≤sqrt(2a), averaging proves, for any bounded complex U measurable with respect to H_a and bounded complex V measurable with respect to the future states from time b,
` |E UV−E U E V|≤C ||U||∞ ||V||∞ sqrt(a/(b−a)). ` (12)
One can see this directly by writing the conditional expectation of V as a function of S_a and subtracting its independent-copy average. Constants absorb the usual complex-valued total variation convention.

For logarithmic blocks separated by h≥2, a<e^{k+1}+1 and b≥e^{k+h}, so the last factor is at most C exp(−h/2). This estimate applies to arbitrary functions of all earlier blocks and all later blocks, not just to individual blocks. Moreover (11) allows covariance bounds for unbounded individual X_k: truncate both at height T (using clipping or zeroing), for which (12) contributes C T² exp(−h/2). Each truncation error contributes at most C/T by Cauchy–Schwarz and the fourth moment bound, including the product of means. Taking T=exp(h/8) gives
` |Cov(X_k,X_{k+h})|≤C exp(−h/8) ` (13)
for every h≥0, by separately bounding h=0,1. Consequently the variance of a sum over any finite set of K indices is at most C K, by the summable covariance bound.

For clarity we give the complete blocking proof. Let K=floor(log N). The first K full blocks cover the statistic through ceil(e^K)−1, up to possibly the final partial block, whose centered second moment is uniformly bounded by the first observation. Thus (3) also gives
` Var Σ_{k=0}^{K−1} X_k ∼ σ² K,
 σ²=4c² log 2 B(g)^2 `
when B(g)≠0; the bounded partial discrepancy contributes at most O(sqrt K)+O(1) to the variance comparison by Cauchy–Schwarz. When B(g)=0, (3) already proves (4) by Chebyshev, so assume here σ²>0.

Choose big block length \(\ell\)=floor(K^{1/5}) and separating gap length h=ceil(24 log K). Partition the first K logarithmic indices into successive big blocks of length \(\ell\) and gaps of length h; discard a trailing incomplete piece. Denote the centered sum in the j-th retained big block by Z_j. The total number of discarded indices is O(K h/\(\ell\)+\(\ell\)+h)=o(K), so the variance of their sum is o(K) by (13). Subtracting them changes the normalized sum by o_P(1). The variance of Σ Z_j is asymptotic to σ² K, since the discarded part has variance o(K). By (13), the absolute sum of cross terms between distinct big blocks is at most C K² exp(−h/8)=O(K^{-1}), so Σ Var Z_j ∼σ²K.

The characteristic function of Σ Z_j/sqrt K differs from the product of the characteristic functions of its big-block terms by at most C K exp(−h/2), tending to zero. This follows by successively separating the last big block from all earlier ones in (12), taking U,V as exponential phases of modulus one; telescoping introduces at most the number of retained blocks. Thus it suffices to consider independent copies Z_j' having the same marginals. By the uniform third absolute moments following (11), Minkowski gives E|Z_j|³≤C\(\ell\)³. There are O(K/\(\ell\)) blocks, so their total is O(K\(\ell\)²)=o(K^{3/2}). This is Lyapunov's condition for the independent centered copies, since Σ Var Z_j'∼σ²K. The independent CLT and characteristic-function comparison prove (4), after restoring the negligible gaps and partial last block. The centering by cB(g)log N rather than the exact expectation is harmless by (2). This completes Theorem 2.

For any finite collection of intervals I_i apply Theorem 2 to g=Σ_i θ_i 1_{I_i} for arbitrary real coefficients θ_i. Then B(g)=Σ_i θ_i|I_i|, so Cramér–Wold gives the joint Gaussian with rank-one covariance matrix (4c² log2)|I_i||I_j|. Zero-length intervals and choices of open/closed boundary points cause no issue for the continuous renewal state or its expectation and covariance.

## 4. Arithmetic transfer at the weighted scale

We detail this step because an unweighted approximation after division by sqrt L does not imply the weighted CLT at scale sqrt(log L).

Use the same independent positive-divisibility model as in the companion rank-occupation theorem, from Kubilius–Tenenbaum and Ford, 2025 [3], Theorem A and Theorem 1 respectively. The indicators X_q at primes q are mutually independent with b_q=1/q for uniform integers, and b_q=0 when q divides a, b_q=1/(q−1) otherwise for the shifted-prime sample. Put u=L^{1/8}, y=x^{1/u}. The actual indicator vector up to y is within total variation o(1) of the independent model; indeed the source estimates give errors smaller than every fixed negative power of L. No prime distribution conjecture is used. For any hit q>y in a bounded I⊆[−D,D], the rank v is necessarily ≥L−log u−D and at most L+D+1 when n≤2x. There are at most 2u distinct factors above y, so their total weighted count is at most C_D u/sqrt L=o(1), deterministically. Thus both centered and scaled arithmetic variables may be computed using primes up to y only. Total variation passes this statistic's weak law regardless of centering or scaling.

To approximate the weighted independent prime count, choose a *fixed* large cutoff P beyond the deterministic indicators, if any. Define λ_q=−log(1−b_q) for nondeterministic q (zero if b_q=0), and A(z)=Σ_{q≤z,b_q<1} λ_q. Mertens implies
` A(z)=log log z+C_a+O_a(1/log z). ` (14)
Use a rate-one Poisson process on (A(P),∞), independent of selected indicators up to P. Each bin (A(q^-),A(q)] determines X_q by its nonemptiness. Independently for all these bins, this is exactly the Bernoulli model. The probability of at least one bin above P containing multiple points is at most Σ_{q>P} λ_q²/2=O_a(1/P), even on the infinite half-line. Let K_0 be the number of selected primes up to P, and d=A(P)−C_a−K_0. Conditional on the finitely many early indicators, the exponential increments generating the Poisson process remain independent. On the event of no multiple bin, the j-th event corresponds to v=K_0+j and to a selected prime q with
` |log log q−v−(S_j+d)|≤C_a/log q. ` (15)
This follows immediately from the length of its bin and (14).

For a bounded interval I, a discrepancy between the actual indicator and the renewal indicator can occur on this event only within O_a(exp(−v)) of an interval endpoint: if either hit is present, log log q≥v−D−C_a/log P, hence (15) gives this exponentially decaying error. For each fixed K_0,d the probability that S_j+d lies in these endpoint neighborhoods is at most C_{a,P,I} exp(−j)/sqrt j, by (5), summable in j. By Borel–Cantelli there are almost surely only finitely many such discrepancies on the no-multiple event. This argument uses the unconditional exponential increments given the early indicators; there is no assertion that conditioning on no multiple bins preserves their law. The rank-weight replacement is also uniformly summable for fixed K_0:
` Σ_{j≥1}|(K_0+j)^{-1/2}−j^{-1/2}|<∞, `
by the mean value theorem and the summability of j^{-3/2}. The original early weighted contribution is at most Σ_{v≤K_0}v^{-1/2}, finite. Consequently on the no-multiple event the difference between the independent prime weighted count up to y and W_M(1_I,d) stays bounded (by an almost surely finite random quantity independent of y), where M is the number of Poisson events through A(y).

For fixed P, M is Poisson with mean A(y)−A(P)=L−log u+O_{a,P}(1). With probability tending to one it lies in [L−L^{3/4}, L+L^{3/4}] by a standard Poisson variance bound. For fixed d the expected absolute weighted renewal count over the deterministic shell of these indices is O_{I}(L^{-1/4}), uniformly in d, by the density upper bound (5) and weight j^{-1/2}, each giving O(L^{-1/2}) per index. Hence replacing W_M by W_floor(L) has error o_P(1); no independence of M from increments is needed. Theorem 2 applies for every possible value of the finite random initial d, so conditionally and unconditionally the renewal weighted vector has the claimed joint normal limit.

For each fixed P, on the no-multiple event all the differences above divided by sqrt J tend to zero in probability (indeed the bounded discrepancy part almost surely). On the complementary event we bound the error in any testing bounded continuous characteristic function by twice its supremum times O_a(1/P). Let x→∞ first and P→∞ second. This proves the joint weak law for the independent prime model. The total variation transfer to the arithmetic model, with the explicit above-y error, proves Theorem 1.

Since J→∞, (1) implies the exact logarithmic normal order in probability, i.e. for every δ>0 the fraction of the designated arithmetic sample on which |A_I(n)/J−|I|/sqrt(2π)|>δ tends to zero. In the natural integer sample this is equivalent to the usual assertion of normal order outside a set of density zero, by choosing a decreasing deterministic tolerance along a sequence of cutoffs. We do not claim that arithmetic n's sampled values form a sample-path process with the almost-sure convergence of Theorem 2.

## 5. References and novelty scope

[1] P. Erdős, *Some unconventional problems in number theory*, Astérisque 61 (1979), 73ff., printed p.77 (direct rendered footer checked), https://www.numdam.org/item/AST_1979__61__73_0.pdf . Original weighted normal-order assertion with unspecified c directly above Eq.(4); the latter is a distinct unweighted statistic. The normal order is credited as announced in [1], not a first conception.

[2] G. Tenenbaum, *Some of Erdős' unconventional problems in number theory, thirty-four years later*, Bolyai Society Mathematical Studies 25 (2013), 651–681, https://tenenb.perso.math.cnrs.fr/PPP/Erdos-100.pdf , actual author manuscript pp.9–13: prior Gaussian laws for individual rank positions and the explicitly not fully detailed shrinking-window theorem. The rank occupation results are distinct from the individual prime-factor distribution and modes.

[3] Kevin Ford, *Poisson Approximation of Prime Divisors of Shifted Primes*, IMRN 2025(7), rnaf079, DOI 10.1093/imrn/rnaf079, https://www.ford126.web.illinois.edu/wwwpapers/Kubiliusshift.pdf , Theorem A (classical Kubilius–Tenenbaum total variation estimate) and Theorem 1 (unconditional shifted-prime estimate). These full-vector positivity approximations are the arithmetic input and credited as prior.

[4] A. Granville, *Prime divisors are Poisson distributed*, Int. J. Number Theory 3 (2007), 1–18, https://dms.umontreal.ca/~andrew/PDF/primedivisors.pdf , Theorem 1, empirical sliding-window Poisson gap law, distinct statistic.

[5] B. Stone, *Prime-factor rank occupation: the Erdős–Tenenbaum local-time question and shrinking-window dichotomy* (1 January 2027), [immutable companion proof](https://github.com/blakestone-x/math/blob/e3732d3e15a5cf1406d1aa5f3b394eab9a4610f1/Number-Theory/ErdosTenenbaumFord-PrimeFactorRankOccupation-ExactBrownianLocalTime-ShrinkingWindowDichotomy-20270101/paper.md) of the unweighted half-normal law, Brownian local-time finite-dimensional process, and shrinking-window recurrence dichotomy. Its prime indicator coupling technique is reused here with fixed rather than moving initial cutoff and explicit weighted error control; the covariance cancellation and logarithmic-block CLT above are new mathematical steps.

Current prior search (1 January 2027): exact historical [1] rendered page and [2] author text checked; recent title/topic searches for prime-factor rank weighted occupation, logloglog weighted sums, Gaussian/local-time fluctuation, and Erdős author variants found classical individual Erdős–Kac and unrelated weighted sampling of arithmetic functions, not the statistic (1). In particular Khan–Milinovich–Subedi, J. Number Theory 239 (2022), DOI10.1016/j.jnt.2021.10.010, weights the sampling by a divisor function while studying the ordinary count ω(n), not rank occupation weights on each integer. Raw WRS (14,045) and AIRR (5,212) records semantic title/abstract/source-ID regex for prime factor/divisor near rank occupation, local time, weighted occupation, logarithmic weight and rank window, returned zero matches. The companion's broad own untruncated category search at 5165e926 checked Algebra3445, Combinatorics3286, Number-Theory2755, Probability14061 paths and found no rank-occupation duplicate. Fresh own untruncated category gate at 173e5cb3 (Algebra 3450, Combinatorics 3296, Number-Theory 2765, Probability 14061 paths) found only unrelated Yankovskiy logarithmic occupation in Thompson sampling and no matching result. This is a scoped search, not a claim of first general logarithmic-block CLT. Independent full cold proof audits by root and discovery reviewer passed: covariance cancellation and every weighted error sum, logarithmic block mixing and explicit Lyapunov proof, fixed-cutoff Poisson comparison and arithmetic weighted tail. Scope is arithmetic weak convergence, not arithmetic moment convergence.
