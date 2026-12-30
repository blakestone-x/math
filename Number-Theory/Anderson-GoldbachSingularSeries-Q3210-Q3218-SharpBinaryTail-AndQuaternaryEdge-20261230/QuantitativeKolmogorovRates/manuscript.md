# Unconditional Kolmogorov rates for shifted-prime Goldbach singular series, joint head total variation, and the false Fourier hypothesis
Blake Stone · Independent researcher · December 30, 2026


## Scope and primary source
Ibar Federico Anderson, *Goldbach Sums in Progressions: Almost-All Theorems, Limit Laws and Exact Supports*, actual current v15 https://www.preprints.org/manuscript/202604.0599, formerly journal DOI 10.83900/goajs1031. In v15 Q32.11 (lines 1825–26) asks type and unconditional Kolmogorov rate; Q32.20 (lines 1858–59) asks for a multivariate count rate and whether the optimal scalar rate is O_h((log x)^-1). Theorem 17.3 already proves fixed-shift limiting laws; source Theorem 17.8 mixed-moment rates prior; Section 30, especially Programme 30.6, only conditional/uncompleted rate, Remark 30.7 explicitly no rate claimed. Theorem 24.1 and Corollary 24.2 provide the count transfer and mean-square estimate used below. The type clause is addressed in a separate article.

Related work:
* D. Koukoulopoulos, *On the concentration of certain additive functions*, Acta Arith. 162.3 (2014), 223–244, DOI 10.4064/aa162-3-2, actual primary https://www.impan.pl/shop/en/publication/transaction/download/product/83030, Theorem 1.5 (PDF p4, printed226). Applies to ordinary integer additive functions. We explicitly specialize its hypotheses and transfer to Bernoulli shifted-prime probabilities; no new general concentration theorem claimed.
* K. Ford, *Poisson Approximation of Prime Divisors of Shifted Primes*, IMRN 2025, rnaf079, DOI 10.1093/imrn/rnaf079, actual author paper https://www.ford126.web.illinois.edu/wwwpapers/Kubiliusshift.pdf, Theorem 1 (p3), fixed nonzero single shift and TV of the whole small-prime valuation vector. Source Anderson expressly cites Ford. Scalar rate is an application of Ford, Koukoulopoulos, and elementary tail bounds, not a new shifted-prime sieve theorem. Our elementary multi-shift head-TV lemma uses standard CRT, weighted Bombieri–Vinogradov and truncation of the Boolean expansion of a bounded function; not first fundamental lemma or Kubilius method. Ford's stated Theorem 1 is one shifted integer, not a joint multiple-shift comparison.
* Erdős, Kátai, de la Bretèche–Tenenbaum and classical concentration/shifted-primes predecessors cited by these primaries. Source Theorem 19.4 already gives weaker Kolmogorov–Rogozin concentration. The scalar concentration lower edge follows by Mertens, same technique as ordinary additive-function concentration; no first general singularity claim.

Additional related work: O. Gorodetsky, *A Kubilius model for sieve-theoretic sequences*, Anal. Math. 52 (2026), 999–1022, DOI 10.1007/s10476-026-00178-w, provides a general positive-level sieve model, including polynomial root divisibility but not individually marked multiple-shift classes. P. D. T. A. Elliott, *The concentration function of additive functions on shifted primes*, Acta Math. (1994), DOI 10.1007/BF02392567, is close antecedent concentration work.

## Theorems and notation

Write S_0(n)=∏_{p>2,p|n} a_p for positive n, a_p=(p−1)/(p−2). Let h_i be fixed distinct nonzero integers, H=(h_1,…,h_r). For independent U_p uniform on (Z/pZ)^×, define B_{p,i}=1_{U_p=−h_i mod p}, zero if p|h_i. The joint model W_H=(log Y_{h_i}) has coordinates Σ_{p>2} B_{p,i} w_p, w_p=log a_p. Prime-centered empirical S_H(ℓ)=(S_0(ℓ+h_i)) over uniform primes ℓ≤X ignores the finitely many nonpositive arguments (any assigned convention alters the comparison by O_H(1/π(X))). For laws of r-vectors, use lower-orthant distance d_K= sup_{z∈R^r}|P(A_i≤z_i all i)−P(B_i≤z_i all i)|.

**Theorem 1.** Uniform for fixed H as X→∞,
  d_K(S_H,Y_H) ≪_H loglog X/log X.
For a single nonzero shift h the stronger bound
  c_h/log X ≤ d_K(S_0(ℓ+h),Y_h) ≪_h loglog X/(log X logloglog X)
holds for all sufficiently large X (all logs natural; eventual positive triple log). The lower bound also applies to joint singular-series distance by letting all other threshold coordinates tend +∞. Thus near-logarithmic optimality but not the precise O_h(1/log X) target.

**Theorem 2.** For fixed q=1 or a power of two, fixed admissible (a_i,q) and distinct odd h_i, use exactly the source Z_i(p)=φ(q)R_{a_i,q}(p+h_i)/(2 C_2(p+h_i)). Then
  d_K(Z_H,q,Y_H) ≪_{H,q,a} 1/loglog X.
This is a quantitative joint count law, a weaker rate than Theorem 1 because the currently available representation-count approximation is only inverse-polylogarithmic in its error scale. No near-optimal count rate asserted. Constants inherited from BV and source mean square may be ineffective.

**Theorem 3.** Source Hypothesis 30.3 is false in its literal form, by the reciprocal-prime sum alone. No conditional estimate based on that impossible assumption is needed here.

## 1. Sharp-order concentration of the scalar model (prior theorem application)

Let P_h be the odd primes not dividing h. Define strongly additive f by f(p)=w_p on P_h and zero outside, f(p^k)=f(p) for k≥1. Let W_ord=Σ_{p∈P_h} I_p w_p with mutually independent Bernoulli P(I_p=1)=1/p. Absolute convergence follows from Σ w_p/p<∞. Its law is precisely the ordinary integer limiting distribution for f by Erdős–Wintner, and also the limit of the finite independent sums used in Koukoulopoulos Theorem 1.5 (their F_y uses all geometric valuations; strong additivity reduces them to Bernoulli indicators).

Check every hypothesis of that theorem. Choose its c=2 and allowed prime set P=P_h after discarding finitely many small primes if desired (these can instead remain; constants depend on h). The sum of reciprocal primes outside P is finite. For p∈P, w_p=log(1+1/(p−2))≈1/p≪1/(log p)^2. The function g(t)=sup_{p≥t,p∈P} w_p(log p)^2/(log t)^2 satisfies g(t)≈_h 1/t for t≥2 large: the upper bound uses that (log p)^2/p eventually decreases, and the lower uses a prime in [t,2t] for t large, not an excluded prime. For p_1<p_2 in P,
  w_{p_1}−w_{p_2}=∫_{p_1}^{p_2} du/[(u−1)(u−2)] ≥ (p_2−p_1)/p_2².
Thus it dominates a positive constant times g(p_2)(p_2−p_1)/(p_2 log p_2), and hence the minimum of this quantity and g(p_2^A) as required in Theorem 1.5; take A=1, adjusting constants for finitely many small primes. Its K(ε)=min{p prime:g(p)≤ε} is comparable to ε^-1 for small ε because g(t)≈1/t and Bertrand's postulate bounds the next prime. (Any discarded finite primes can be convolved back; take P=P_h literally to avoid this.) The theorem with c=2 gives
  Q_{W_ord}(ε)≪_h 1/log K(ε)≪_h 1/log(1/ε),       (1)
for small ε, where Q is supremum interval mass of length ε. One can apply the finite F_y upper bound with y≥K(ε), and convolving their independent tail cannot increase concentration. Endpoint conventions (open/closed) may be handled using length 2ε and the same bound.

To transfer (1) to the shifted Bernoulli law W_h, represent B_p=I_p OR J_p where J_p are independent Bernoulli of mean r_p=(p−1)^−2 independent also of I. Indeed 1/p+(1−1/p)r_p=1/(p−1). The extra set T={p:J_p=1} is finite a.s. by Σ r_p<∞. Conditional on T, the distribution of W_h is deterministic shift Σ_{p∈T} w_p plus W_rest=Σ_{p∉T,p∈P_h} I_p w_p. For each fixed T, W_rest equals W_ord conditioned on all I_p=0 for p∈T. Conditioning therefore gives interval concentration at most Q_{W_ord}(ε)/∏_{p∈T}(1−1/p). Average over T; by independence and monotone finite products,
  E∏_{p∈T}(1−1/p)^−1=∏_{p∈P_h}[1+r_p((1−1/p)^−1−1)]
                    =∏_{p∈P_h}(1+(p−1)^−3)<∞.
Consequently
  Q_{W_h}(ε)≪_h 1/log(1/ε).                          (2)
No bounded likelihood ratio for the entire Bernoulli law is assumed. For Y_h=e^{W_h}≥1, any interval of length ε≤1/2 meeting [1,∞) has preimage within that range of log-length at most ε (log derivative ≤1 there); hence same concentration bound for Y_h.

For matching-order lower concentration at zero, let z=K/ε with K large enough; EΣ_{p>z} B_p w_p≪Σ_{n>z}n^-2≪1/z, so model tail ≤ε with probability ≥1/2 for K fixed sufficiently large. Independently every eligible p≤z is inactive with probability
  ∏_{p∈P_h,p≤z}(1−1/(p−1)) = ∏ (p−2)/(p−1) ≍_h 1/log z
by ordinary Mertens and the convergent correction ∏_{p>2}(1−(p−1)^−2). Thus P(W_h≤ε)≫_h1/log(1/ε). In particular (2) has sharp order, and no positive Hölder exponent for its CDF is possible.

## 2. Scalar near-optimal rate via Ford

Actual Ford Theorem 1 p3 defines U_{X,y}=(v_p(ℓ+h):p≤y) under uniform primes |h|+1<ℓ≤X, and independent W_p valuation vector with P(W_p=0)=1 if p|h, else 1−1/(p−1) (and P(W_p=v)=1/p^v for v≥1). For nonzero fixed h and 0<α<1/2, it states
  d_TV(U_{X,y},W_y)≪_{h,A,α} exp(−α u log u)+(log X)^−A,
  u=log X/log y, 2≤y≤X,
unconditionally by Z(1/2) from BV. Its later proof uses stronger unconditional smooth-moduli results of Maynard; the stated result with α=1/4 is within actual valid range. Push forward by taking indicators of positive valuation and log weights w_p, omitting p=2. Ignoring the finite excluded primes changes TV by O_h(1/π(X)). This gives head sum TV with the exact W_h model. Choose
  u=16 loglog X/logloglog X,qquad y=exp(log X/u).
Then u→∞, u logu∼16 loglog X, and with α=1/4,A=3 the bound is O_h((log X)^−3) for sufficiently large X (since αu logu≈4 loglog X). Also y→∞ faster than every fixed log power, y≤X.

For arithmetic log S_0(ℓ+h), deterministic tail from prime factors p>y is ≤C log(X+|h|)/(y log y), since at most log(X+|h|)/log y such distinct prime factors, each weight O(1/y). This is o(y^-1/2). Model tail has expectation O(1/y), so exceeds δ=y^-1/2 with probability O(y^-1/2). On coupling the two head vectors with mismatch probability TV, both full values differ by at most 2δ except probability TV+O(y^-1/2); alternatively sandwich CDFs by head CDF inequalities. It follows
  d_K(log S_0,W_h)≤TV+O(y^-1/2)+Q_{W_h}(4δ)
                  ≪_h 1/log y.
Exponentiating is a strictly monotone transformation of the scalar CDF, giving upper Theorem 1.

Lower bound: for every sampled prime with ℓ+h>0, W_ar=log S_0(ℓ+h) is either zero or at least 1/(X+|h|), since any contributing p≤X+|h| has w_p≥1/(p−1). Hence its CDF takes the same value at 0 and at ε=1/[2(X+|h|)]. The model is non-atomic by source Theorem 19.4, so F_model(0)=0 and by Section 1 lower edge F_model(ε)≫_h1/log X. For any two values a,b, max(|c−a|,|c−b|)≥|a−b|/2, so d_K≥F_model(ε)/2. Finite exceptional primes may be removed from sampling; retaining an arbitrary convention changes distance by O_h(log X/X), negligible. This proves the lower bound and explains why no better than logarithmic scale is possible. Joint d_K dominates its scalar marginal distances by thresholds→∞.

## 3. Joint small-prime total variation (elementary multi-shift extension)

We prove for each fixed H and A>0 that there exists C=C(H,A) such that with L=ceil(C loglog X), y=X^(1/(4L)), the full joint prime-activation pattern for p≤y has total variation O_{H,A}((log X)^-A) from the exact independent-per-prime model. This is about residue indicators, not prime powers or consecutive primes.

For each odd p≤y, let R_p be the set of distinct nonzero residues −h_i mod p, |R_p|≤r. Let J be the finite set of labels (p,b), b∈R_p. Empirical activation is the random subset S={ (p,b):ℓ≡b mod p}, for sampled prime ℓ≤X. Model S′ activates at most one label per p, each probability 1/(p−1), independently across p. These are the full relevant patterns; even p=2 excluded, and shifts divisible by p have no model activation. Actual prime ℓ=p dividing a shift can cause the actual p-divisibility of ℓ+h_i without a reduced-residue label; this only affects the finitely many center primes dividing at least one fixed h_i. Ignore them in transfer, cost O_H(1/π(X)). No restriction on ℓ being larger than y is necessary.

For T⊆J, incompatible patterns using two different residues at the same prime have P(T⊆S)=P(T⊆S′)=0. For a compatible T of size k, CRT supplies a reduced residue b_T mod d(T)=∏p over its primes. Thus
  P(T⊆S)=π(X;d(T),b_T)/π(X),quad P(T⊆S′)=1/φ(d(T)).
For |T|≤L one has d(T)≤y^L=X^1/4. Let E(d)=max_{(b,d)=1}|π(X;d,b)−π(X)/φ(d)| for d≥2 (E(1)=0). Standard prime-counting Bombieri–Vinogradov gives Σ_{d≤X^1/4} E(d)≪_B X/(log X)^B for any fixed B (via its usual uniform maximum-over-residue, partial summation if using ψ). Also for d≤X^1/4, elementary progression cardinality π(X;d,b)≤X/d+1 and π(X)≤X imply E(d)≤3X/φ(d).

For any fixed K≥1, weighted BV follows by Cauchy–Schwarz:
 Σ_{squarefree d≤X^1/4} K^{ω(d)} E(d)
 ≤ (Σ E(d))^{1/2} (3X Σ_{squarefree d≤X^1/4} K^{2ω(d)}/φ(d))^{1/2}.
The second sum is bounded by ∏_{p≤X}(1+K²/(p−1))≪_K(log X)^{O_K(1)} by Mertens (constant primes absorbed). Taking B sufficiently large gives the following weighted relative pattern discrepancy for any fixed D,A:
  Δ_D:=Σ_{compatible T:|T|≤L} D^{|T|}|P(T⊆S)−P(T⊆S′)|
       ≤π(X)^−1 Σ_{squarefree d≤X^1/4}(Dr)^{ω(d)}E(d)
       ≪_{D,H,A}(log X)^−A.                         (3)
Multiplicity per modulus is at most r^{ω(d)}, no missing combinatorial factor.

For any bounded function g:2^J→[0,1] (in particular indicator of any activation-pattern event), set its Möbius coefficient c_T=Σ_{U⊆T}(-1)^{|T|−|U|}g(U). Then g(S)=Σ_{T⊆S}c_T and |c_T|≤2^{|T|}. Define truncated g_L(S)=Σ_{T⊆S:|T|≤L}c_T. Equation (3) with D=2 shows |E g_L(S)−E g_L(S′)|≪(log X)^−A uniformly g. If N=|S|≤L truncation is exact. If N>L, then
 |g(S)−g_L(S)| ≤1+Σ_{k≤L}2^k binom(N,k)
                 ≤(1+3^L) binom(N,L),
because binom(N,k)≤binom(N,L)binom(L,k) for k≤L≤N. The same holds for N′=|S′|. Thus expectation errors bounded by (1+3^L) E binom(N,L) and model analog.

Under model N′ is the sum of independent Bernoulli with means |R_p|/(p−1); its mean μ≪_H loglog X by Mertens, since y≤X. The factorial expansion gives E binom(N′,L)≤μ^L/L!≤(e μ/L)^L. Under empirical,
 |E binom(N,L)−E binom(N′,L)|≤Δ_1
by expansion over compatible patterns of size L and (3). Choose constant C=C(H,A) sufficiently large that L≥C loglog X gives (1+3^L)(e μ/L)^L≤(log X)^−A. For example ensure 3e μ/L≤1/2 and C log2>A+1 after fixed constants. Since 3^L≤3(log X)^{C log3}, use (3) with a larger exponent A+C log3+2 to bound (1+3^L)Δ_1 by O((log X)^−A). Therefore
  |E g(S)−E g(S′)|≪_{H,A}(log X)^−A
uniformly all bounded g in [0,1], proving claimed total variation. All constants and chosen C depend only on the fixed shift list and desired error power. We do not claim y=X^constant, or a comparison of consecutive primes.

## 4. Joint arithmetic rate and count transfer

Push forward the activation patterns in Section 3 to truncated log vectors (each CRT label may activate several coincident shift coordinates at small primes; sum the appropriate weights). Finite center exceptions cost O_H(π(X)^−1). As in scalar proof the arithmetic tail in every coordinate is deterministically ≤C_H logX/(y log y)=o(y^-1/2). For the model the probability any coordinate has tail >δ=y^-1/2 is O_H(y^-1/2) by expectation and union bound. Couple the head vectors exactly except probability TV, and retain respective conditional tails (the model tail independent of head; empirical is its true conditional distribution). The max-norm difference is at most 2δ except probability TV+O_H(y^-1/2). For a rectangular CDF at z, the difference under a deterministic coordinatewise ε displacement is controlled by union of at most r marginal intervals of length 2ε: any point lost between nested lower orthants lies in at least one such marginal slab. Equation (2) therefore gives
  d_K(log S_H,W_H)≪_H TV+y^-1/2+1/log y
                    ≪_H loglog X/log X,
taking A≥2 and L=O_H(loglog X). Coordinatewise exponentiation preserves lower-orthant distance for positive vectors. This proves joint Theorem 1.

For normalized count vectors in Theorem 2, cite the actual source Corollary 24.2 proof: on admissible q=1 or q power2 and odd fixed h, dyadic application of Theorem 6.1 yields E_X |Z_i−S_0(ℓ+h_i)|²≪_{H,q,A} (log X)^−A for each fixed A>0 (choose its exponent A′ arbitrarily large). In particular at threshold δ=(log X)^−1, Markov with e.g. A=4 and finite union lower-orthant approximation gives P(max_i |Z_i−S_i|>δ)≪(log X)^−2. No log transformation of Z_i is needed, which may be zero. Sandwich CDFs at z±δ and use Theorem 1 plus model Y marginal interval bound from Section 1. The error is bounded by
 O_H(loglog X/log X) + O_H(1/log(1/δ)) + O_H((log X)^−2)
 = O_H(1/loglog X),
as claimed. Constants include fixed admissible progression parameters. Source's stronger all moments remain prior. The near-optimal scalar singular-series rate does NOT transfer to counts from this mean-square technology, because arbitrarily small fixed log powers still have loglog-scale concentration. No assertion for odd-prime-factor q or consecutive primes.

## 5. Source Hypothesis 30.3 is impossible

In its literal current v15 statement, for all sufficiently large y and 10≤|t|≤y it requires (with c_8>0 independent t)
 Σ_{2<p≤y,p∤h} [1−cos(t log a_p)]/(p−1) ≥ c_8 log|t|−O_h(1).
Set y=|t|→∞. Left hand side ≤2Σ_{p≤|t|}1/(p−1)=O(loglog|t|) by Mertens; right hand side is of order log|t|. Contradiction. Its proposed per-dyadic-block contribution bounded by a positive constant is also inconsistent with total reciprocal weight O(loglog|t|). Our sharp model concentration at the lower support edge is independently incompatible with the claimed Hölder consequence. This is a mathematical obstruction to that literal hypothesis, not a general impossibility of stronger arithmetic convergence rates.

## Scope
Answers Q32.11 with explicit unconditional quantitative rate and Q32.20 with a quantitative multi-shift series/count rate. The exact optimal scalar O(1/log X) remains open between our lower and upper by a loglog/logloglog factor. The type clause is addressed separately. Source Goldbach pointwise, odd moduli, consecutive primes and all other questions remain outside scope. Prior classical concentration, Ford TV and source arithmetic count comparison explicitly credited. No first general sieve or additive distribution claim.


The proof was developed using OpenAI reasoning-model assistance and independently reconstructed by two mathematical reviewers. Prior-art checks remain provisional; no full machine formalization or external peer review is asserted.

