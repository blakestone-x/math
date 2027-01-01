# Exact extreme-value laws for Erdős's successive prime-factor product ratios

Blake Stone — January 1, 2027 — manuscript for independent verification

## 1. Source and statements

For n>1 write n=∏_{v=1}^{ω(n)}p_v(n)^{α_v(n)}, with distinct primes increasingly ordered. Define, for 2≤v≤ω(n),
` R_v(n)=log(∏_{i<v}p_i(n)^{α_i(n)})/log p_v(n). `
P. Erdős, *On some properties of prime factors of integers*, Nagoya Math. J. (1966), DOI 10.1017/S002776300002643X, printed pp.617–618, Theorems 1–3, directly states the normal order of max R_v as log_3 n/log_4 n and announces an empirical marginal and a minimum limiting distribution in terms of unspecified functions φ(c), ψ(c). The actual primary PDF is https://www.cambridge.org/core/services/aop-cambridge-core/content/view/FB2162E62017678A64C6E3BA5D1655BE/S002776300002643Xa.pdf/div-class-title-on-some-properties-of-prime-factors-of-integers-div.pdf ; also https://combinatorica.hu/~p_erdos/1966-11.pdf . The exponent-weighted numerator is important; we use that exact convention. Bovey's 1977 follow-up [4], Theorems 2–3 (actual printed pp.66–67), already obtains the identical center b_{log log n} with additive o(1) error and a uniform empirical Dickman tail. De Koninck–Kátai–Mercier [5], Theorem 9, already obtains the ordinary-integer minimum limit in the unweighted distinct-prime convention. We refine to shrinking-scale Gumbel fluctuations and joint upper/lower Poisson processes, with unconditional shifted-prime transfer.

Let ρ denote the classical Dickman function, zero on negative inputs, 1 on [0,1], and satisfying uρ'(u)=−ρ(u−1) for u>1. Set
` F_D(t)=e^{-γ}∫_0^t ρ(s)ds, bar F_D(t)=1−F_D(t) `
for t≥0, where γ is Euler's constant. This is the Dickman probability law (not the smooth-number CDF ρ(1/t)). For L>1 choose the unique positive b_L with
` L bar F_D(b_L)=1, `
and, for b>1, let ξ(b)>0 be the unique solution to exp ξ=1+bξ. In the limits below L=log log x; in particular b_L>1 eventually.

We use either uniform integers 1≤n≤x or uniform primes p with |a|+1<p≤x, where n=p+a for any fixed nonzero integer a. The latter sampling theorem is unconditional.

**Theorem 1 (joint extremes).** In both sampling laws, with the arbitrary conventions max \(\varnothing\)=0 and min \(\varnothing\)=+∞,
` ( ξ(b_L)(max_{v≥2} R_v(n)−b_L), L min_{v≥2}R_v(n) )
    ⇒ (G,E), ` (1)
where G has standard Gumbel CDF exp(−e^{-z}), E is exponential of rate e^{-γ}, and G,E are independent. Moreover b_L∼log L/log log L, so this implies the earlier max normal order and gives its exact nondegenerate fluctuations. The source minimum function is ψ(c)=1−exp(−e^{-γ}c) for c≥0; the ordinary marginal is not a novelty claim. The maximum statement identifies its nondegenerate fluctuations on the scale 1/ξ(b_L), finer than the additive o(1) accuracy in [4].

**Theorem 2 (joint extreme point processes).** The two point measures
` Σ_{v=2}^{ω(n)} δ_{(v/L, ξ(b_L)(R_v(n)−b_L))}
 and
 Σ_{v=2}^{ω(n)} δ_{(v/L,L R_v(n))} ` (2)
converge jointly to independent Poisson point processes with intensities dt e^{-z}dz on [0,1]×R and e^{-γ}dt ds on [0,1]×[0,∞), respectively. For the upper process one may work on every mark region z≥z_0 fixed, including the unbounded upper tail; for the lower process use every bounded nonnegative mark region. Equivalently all finite collections of counts in disjoint such rectangles have the corresponding independent Poisson limits, jointly between the two processes. No claim is made about extreme moments under arithmetic sampling.

**Theorem 3 (marginal and mean).** For fixed c≥0,
` (1/L) #{2≤v≤ω(n): R_v(n)≤c}→F_D(c),
 ; (1/L)Σ_{v=2}^{ω(n)}R_v(n)→1 `
in probability. This recovers the marginal law previously determined by Bovey [4], with the exact mean, and extends the convergence to shifted-prime sampling; no new ordinary empirical-law or normal-order claim is made. The new main scope is the joint extreme fluctuation law and full Poisson time-mark statistics with the shifted-prime transfer.

## 2. Classical Dickman inputs and exact tail scaling

We use the actual formulas in A. Hildebrand and G. Tenenbaum, *Integers without large prime factors*, J. Théorie Nombres Bordeaux 5 (1993), author text https://tenenb.perso.math.cnrs.fr/PPP/Survey_friables.pdf , Theorem 2.1, Lemma 2.2, Corollary 2.4 and Lemma 2.6. The saddle-point formula, due in its leading version to de Bruijn (1951) and quantitative version to Alladi (1982), is

(3) ` ρ(u) = (1+O(1/u)) sqrt(ξ'(u)/(2π)) exp(γ−∫_1^u ξ(t)dt). `

The estimates ξ(u)=log u+log log(u+2)+O(log log(u+2)/log(u+2)), ξ'(u)∼1/u (indeed 1/u≤ξ'≤4/u), and
` ρ(u−v)/ρ(u)=exp(v ξ(u)+O((1+v²)/u)); (|v|≤u/2) ` (4)
are those same primary source formulas. They imply uniform domination for w≥0 and u large:
` ρ(u+w)/ρ(u)≤C exp(−w ξ(u)), `
since the prefactor ratio in (3) is bounded by C sqrt(u/(u+w)) and ξ is increasing. Substituting w=t/ξ(u), using (4) and dominated convergence, gives the tail equivalence
` bar F_D(u) ∼ e^{-γ}ρ(u)/ξ(u). ` (5)
Consequently, for every fixed z∈R,
` L bar F_D(b_L+z/ξ(b_L))→e^{-z}. ` (6)
The same formulas imply ` b_L∼log L/log log L `, since -log bar F_D(u)∼u log u. For a positive constant C fixed, the upper tail ratio at shift C is O(exp(−C ξ(u))) by (3)–(5), and the tail ratio at a shift δ=o(1/ξ(u)) tends to 1. We will use these precise ratios, not just the first-order logarithm of the tail.

The probability density e^{-γ}ρ is the stationary distribution D of the uniform affine recursion
` D_j=U_j(1+D_{j−1}),; U_j {iid Unif}(0,1). ` (7)
Here is a direct verification of the classical identity. Take iid exponential E_j, put U_j=e^{-E_j}. The infinite sum D=Σ_{k≥1}exp(−Σ_{i=1}^k E_i) converges almost surely by the strong law, has mean 1 and finite variance 1/2 (the points are a rate-one Poisson process on positive time, and the variance of their weighted sum is ∫_0∞ e^{-2t}dt). Splitting off E_1 gives the fixed-point equation D=d U(1+D'), D' independent copy. Its Laplace transform is exp(∫_0^1(e^{-s w}−1)dw/w), by the Poisson process formula. This is exactly the Laplace transform of e^{-γ}ρ by Hildebrand–Tenenbaum Lemma 2.6 (2.16). The same normalization gives ∫_0∞ρ=e^γ. Thus (7) with initial law D and independent future U_j is stationary, and
` P(D≤t)=e^{-γ}t, (0≤t≤1). ` (8)
This marginal perpetuity identification is entirely classical.

## 3. Quantitative mixing and anti-clustering of the Dickman chain

We prove the exact two-ended extremes, rather than applying a maximum theorem without checking its cluster assumption.

For states x,y≥0, run (7) with the same uniforms for j−1 steps. Their distance then is |x−y|∏_{i=1}^{j−1}U_i. At the next step their transition distributions are uniform on [0,1+x_{j−1}] and [0,1+y_{j−1}], whose total variation is at most |x_{j−1}−y_{j−1}|. Integrating the common-uniform coupling and using the Markov property proves that the whole future trajectory from step j has total variation distance at most 2^{-(j−1)}|x−y| between the two initial states. For the stationary chain compare its state at the last past site with an independent D'_0 having law D. Averaging, E|D_0−D'_0|≤2, shows that the covariance of any bounded functions of the entire past and the future separated by h≥1 is bounded by
` C 2^{-h}||f||_∞||g||_∞ . ` (9)
This also applies to complex exponential phases, with an absolute constant. This proof provides the mixing bound used below.

Now consider a high threshold u=u_L=b_L+z_0/ξ(b_L) for fixed z_0, and a low threshold t_0/L with fixed t_0>0. Write H_j={D_j>u} and B_j={D_j≤t_0/L}, and C_j=H_j∪B_j. Equations (6),(8) show P(C_0)=O(1/L). We claim the strong short-range estimate, for m_L=ceil(20 log L),
` Σ_{h=1}^{m_L} P(C_0∩C_h) = o(1/L). ` (10)
For the low event, conditional on the preceding state, the next state is uniform on [0,1+D_{h−1}], so its chance of lying in B_h is at most t_0/L. In particular Σ P(C_0∩B_h)≤P(C_0)m_L t_0/L=o(1/L). If B_0 holds, couple the future with an independent stationary chain initialized at D'_0≥0 using the same uniforms. Then D_h≤D'_h+t_0/L for every h, irrespective of the value of D'_0. The independent auxiliary starting state and future uniforms are independent of B_0, so
` P(H_h|B_0)≤bar F_D(u−t_0/L)=O(1/L) `
uniformly, by (5),(6). Therefore its summed contribution is also o(1/L).

For upper–upper clustering, condition on H_0. The chance of D_0>u+3 under this conditioning is O(exp(−3ξ(u))), and m_L exp(−3ξ(u))→0 since m_L=O(u log u), by (3)–(6). It remains to consider D_0≤u+3. Write
` D_h = e^{−Γ_h}D_0+V_h,; Γ_h=Σ_{i=1}^h E_i,; V_h≤h. ` (11)
The first identity is the repeated affine recursion and the uniform deterministic bound on the innovation sum follows since each product of uniforms is at most one. If 1≤h≤u/4, then D_h>u forces
` Γ_h≤log((u+3)/(u−h))≤C(h+3)/u. `
The gamma lower-tail bound P(Γ_h≤s)≤s^h/h! (integrate the density, ignoring exp(−s)) implies a probability at most (C'/u)^h, since (h+3)/h≤4 and h!≥(h/e)^h. The sum over these h tends to zero.

For u/4<h≤m_L, P(Γ_h<h/2)≤exp(−c h) by Chernoff (E exp(−Γ_h)=2^{-h}, for example). The sum of these exceptional probabilities tends to zero. On Γ_h≥h/2 the initial term in (11) is at most δ_u=(u+3)exp(−u/8)=o(1/ξ(u)). The innovation V_h is bounded above by D'_h in the same independent-start stationary coupling, hence the conditional probability of D_h>u in this case is at most bar F_D(u−δ_u)=O(1/L). This costs O(m_L/L)=o(1) after summing. Combining the three estimates yields Σ_{h≤m_L}P(H_h|H_0)=o(1), completing (10).

The dependence cutoffs and all small probabilities above are uniform for a fixed finite collection of upper thresholds z_0,z_1,... and lower thresholds t_0,t_1,...: use the smallest upper and largest lower threshold as the encompassing event C_j. In particular each type of rare event is protected by the same no-cluster estimate.

## 4. Joint Poisson processes for the stationary chain

Consider D_1,...,D_N with N=floor L and its upper and lower transformed coordinates as in (2), using time j/L. Marginally, for any fixed z_1<z_2 (also z_2=∞),
` L P(ξ(b_L)(D_j−b_L)∈(z_1,z_2])→e^{-z_1}−e^{-z_2}. ` (12)
For 0≤s_1<s_2<∞,
` L P(L D_j∈(s_1,s_2])=e^{-γ}(s_2−s_1) `
eventually, by (8). To prove joint rectangle counts it suffices to partition the time interval into finitely many interval cells and the mark coordinate into finitely many disjoint intervals for each of the two types. All upper cells are bounded below by a fixed z_0, all lower cells bounded above by a fixed t_0. The two rare regions are disjoint for large L.

Divide the N time indices into big blocks of length b= floor(sqrt L) separated by omitted gaps of length m_L. Omit any incomplete final block and big blocks intersecting a chosen time-cell boundary, at most finitely many. The omitted indices are o(L) in number and their total probability of any rare event is o(1) by the per-index bound O(1/L). Within a big block, the number of unordered time pairs both in C is bounded in expectation by
` b Σ_{h≤m_L}P(C_0∩C_h)
  + b Σ_{m_L<h≤b}(P(C_0)^2+C2^{-h})
 = o(b/L)+O(b²/L²+b2^{-m_L}). `
The first estimate is (10), the second (9). Summing this bound over O(L/b) big blocks gives o(1), because b/L→0 and L2^{-m_L}→0. Consequently with probability tending to one every retained block contains at most one rare event. More quantitatively, in a block contained in one time cell the probability of exactly one event of mark type s differs from b times its one-site probability by at most twice the expected pair count of that block. Thus the total errors across all blocks vanish.

For each block let Z denote its vector of mark-type counts. Its probability generating function on [0,1]^r equals
` 1+Σ_s (w_s−1) b p_{s,L}+O(expected rare pair count), `
uniformly over w_s∈[0,1], where p_{s,L} is the one-site probability of its type. The block functions are bounded by one. Using (9) and telescoping, their joint generating function differs from the product of their generating functions by at most C(L/b)2^{-m_L}=o(1). Thus independent Poisson limits follow from (12),(8) and the convergence of the corresponding products: each bp_{s,L}=O(b/L) vanishes and their sums within each time cell converge to the length times its mark intensity. This proves joint convergence of all finite collections of counts in the specified disjoint rectangles, including the high tail to ∞. It also gives the two independent Poisson point processes via standard point-process characterization by counts; on each bounded-lower/upper mark region the expected total count is uniformly bounded, so no tightness issue arises. Endpoint conventions do not matter because the limiting intensities have no boundary atoms.

In particular absence of a high mark >z in the full time interval and a low mark ≤t occurs with limiting probability
` exp(−e^{-z}−e^{-γ}t). ` (13)
This identifies the independent Gumbel and exponential pair. This proof has explicitly ruled out clusters at both ends and between ends.

The empirical marginal for the stationary chain follows directly from (9): averages of bounded indicator functions have variance O(1/N), expectation F_D(c). Its mean average also converges in L² to 1 since
` Cov(D_i,D_{i+h})=2^{-h} Var(D_i)=2^{-h}/2, `
by iterating conditional expectations in (7). No high-tail moment claim for the arithmetic extreme statistics is implied.

## 5. Transfer to increasing prime-factor ratios

We now prove the arithmetic result, including the small-ratio error near zero, whose required accuracy is much finer than that for the maximum.

As in the prime-factor occupation companion, use the full independent exponent vector model of Kubilius–Tenenbaum and Ford [3]. Let W_q be the independent multiplicity at prime q, and b_q=P(W_q≥1). In the ordinary sample P(W_q≥k)=q^{-k}; in the shifted-prime sample it is 0 when q divides a and otherwise 1/[q^{k−1}(q−1)] for k≥1. This includes the possible deterministic presence at q=2. The total variation errors for the actual exponent vector up to y are O_ε(u_0^{-u_0}+x^{-1+ε}) and O_{a,A,c}(exp(−c u_0 log u_0)+(log x)^{-A}) respectively, where u_0=log x/log y and fixed 0<c<1/2 in the shifted-prime case. These are the actual Ford Theorem A and Theorem 1 and elementary positivity consequence, not conditional smooth-prime estimates. In this proof take
` u_0=(log L)^{1/4},; y=x^{1/u_0}. ` (14)
Then both errors tend to zero. This slower-growing u_0 is essential for the max transfer: every ratio whose prime q>y obeys the deterministic bound
` R_v(n)≤log n/log q≤2u_0=o(b_L), `
since n≤2x, and hence cannot contribute to any fixed upper extreme mark for sufficiently large x. There are at most 2u_0 such prime factors, so they do not alter the empirical CDF average either; their total ratio sum divided by L is at most 4u_0²/L=o(1).

For lower extreme marks, a different argument is required. Fix t>0. If q>y has rank v≥2 and R_v(n)≤t/L, the product of all smaller prime factors, with multiplicity, is at most q^{t/L}≤(2x)^{t/L}=:z. Thus there is no prime factor in the interval (z,y], which lies below q and is nonempty for all large x by (14). In the independent model the probability of avoiding that interval is
` ∏_{z<q≤y}(1−b_q)=O_a(log z/log y)=O_a(t u_0/L)=o(1) `
by Mertens; the arithmetic probability differs by at most o(1) from total variation. For t=0 a positive ratio cannot be counted, so the conclusion is immediate. This proves uniformly for any fixed bounded lower mark region that factors beyond y contribute none with probability tending to one. The argument works for shifted primes unchanged and does not require the law of their large prime factors.

It remains to handle the ratios formed from the independent exponent vector up to y. Choose a fixed large cutoff P, above deterministic indicators and the finitely many primes dividing a. Put λ_q=−log(1−b_q) for nondeterministic q; deterministic and zero probabilities are skipped. Cumulative A(z)=Σ_{q≤z,b_q<1} λ_q satisfies
` A(z)=log log z+C_a+O_a(1/log z) ` (15)
by Mertens. On (A(P),∞) use the rate-one Poisson process with disjoint q-bins (A(q^-),A(q)], taking presence if the bin is nonempty, independently of early exponents q≤P. Conditional on the indicators, draw the positive multiplicities with their prescribed independent conditional laws; this realizes exactly the infinite independent exponent vector. The probability of any multiple Poisson bin beyond P is bounded by Σ λ_q²/2=O_a(1/P); the probability of any W_q≥2 beyond P is at most Σ_{q>P}P(W_q≥2)=O_a(1/P). Let A_good denote the event that neither occurs. This is a single event over the entire infinite tail, whose probability is 1−O_a(1/P). We will not condition the Poisson increments on this event.

Let K_0 be the number of selected primes up to P and C_0 the sum of their logarithms with multiplicity; both are finite random variables, independent of the future Poisson process. For the j-th event after A(P), write t_j=A(P)+Σ_{i=1}^j E_i. On A_good the corresponding selected prime q_j has rank v=K_0+j, exponent one, and
` log q_j=e^{t_j−C_a}+O_a(1). ` (16)
Indeed the bin endpoint and (15) give |log log q_j−(t_j−C_a)|≤C_a/log q_j. Exponentiating yields a bounded error on the logarithm scale. For sufficiently large fixed P the two positive terms log q_j and e^{t_j−C_a} are comparable within a factor, say, 2.

Put
` Q_j=Σ_{i<j} e^{t_i−t_j},; Q_1=0. `
Then Q_j=U_j(1+Q_{j−1}) for j≥2 with U_j=e^{-E_j} iid uniform, the same recursion as (7) but started at zero. Couple it with a stationary chain D_1 having classical Dickman law, independent of all the future increments (and of E_1 and early variables), using the same U_j for j≥2. On A_good, for each K_0+j≥2 the prime ratio is exactly
` R_{K_0+j}=(C_0+Σ_{i<j}log q_i)/log q_j. `
Using (16) and Q_j≤j, we obtain
` |R_{K_0+j}−Q_j|≤C_{a,P,C_0}(j+1)e^{−t_j},;
 |D_j−Q_j|=D_1 e^{−(t_j−t_1)}. ` (17)
The constants are finite random variables not depending on x. In particular the sum over j≥1 of the displayed errors (ignoring the excluded rank1) is almost surely finite, because t_j/j→1. More strongly, with j≥ceil(12 log L), the maximum of these errors is o(1/L) almost surely as L→∞: eventually t_j≥j/2, so a constant times (j+1)e^{-j/2} is O(log L L^{-6}) in that range. This is stronger than required for the upper extreme mark and sufficient for the lower one.

The omitted first ceil(12 log L) tail event ranks do not carry extremes with probability tending to one on A_good. For the maximum, the crude multiplicative comparison in (16) gives R_{K_0+j}≤4 Q_j+C_0/log P. As Q_j≤D_j and C_0 is a fixed finite random variable, a union bound plus bar F_D(b_L/8)=L^{-1/8+o(1)} shows that the probability of any early upper hit tends to zero. For instance restrict to C_0/log P≤b_L/4, of probability tending to one, then an early hit requires D_j>b_L/8 for large L. For the minimum at j≥2, the same comparability gives R_{K_0+j}≥Q_j/4≥U_j/4, so the union of early low hits has probability O(t log L/L); this bound is on A_good without any independence conditional on that event. All actual ranks among the early primes and the first Poisson tail event are fixed finite in number and their ratios, when defined, are strictly positive finite random variables independent of the sample horizon. Their chances of an extreme therefore tend to zero. For the stationary comparison chain the early indices also carry no extremes with probability tending to one by the one-site O(1/L) bound.

Let M be the number of Poisson events between A(P) and A(y). It is Poisson with mean L−log u_0+O_{a,P}(1). Thus M is within L^{3/4} of L with probability tending to one. In comparing the stationary chain up to M with its first floor L terms, the deterministic shell of width O(L^{3/4}) has probability O(L^{-1/4}) of containing an extreme, by a union bound with its one-site O(1/L) probability; independence of the random horizon from the chain is not assumed. The earlier error bound (17) shows that all remaining actual and stationary ratios agree to o(1/L), and their transformed marks differ by o(1) in both coordinates, uniformly over this range. To justify ignoring mark classification changes rigorously, for any fixed ε>0 put ε-neighborhoods around the finitely many chosen mark endpoints. The expected number of stationary points in these neighborhoods is O(ε)+o(1) by (6),(8). The probability that any classification changes outside them tends to zero on A_good since the uniform mark discrepancy tends to zero. Let ε↓0. Their time coordinates also differ uniformly by K_0/L→0; each time-cell boundary neighborhood of width ε has expected O(ε)+o(1) many extreme points. This establishes matching of all rectangle counts except on an event of limiting probability at most O_a(1/P). For the ordinary and shifted samples the ranks v/L of omitted high prime factors cause no other contribution as already proved. Since P was arbitrary, let P→∞ after L→∞. The exact total variation transfer up to y now proves Theorems 1 and 2.

For Theorem 3 on the independent model, the error summability in (17) and the negligible random shell establish the ratio mean average: the expectation of the stationary sum over the deterministic shell is O(L^{3/4}), negligible after division by L; a fixed finite initial prefix contributes negligibly. For a marginal cutoff c, for any fixed ε>0 all but finitely many ratios on A_good are within ε of their stationary counterparts by (17); difference of the CDF averages is at most the stationary fraction in [c−ε,c+ε] plus a vanishing term. The stationary LLN and continuity of F_D show this tends to zero as ε↓0. The stationary count shell is deterministically O(L^{3/4}); high arithmetic factors are negligible by (14). Let P→∞ and use the same TV transfer. All assertions of Theorem 3 follow. Replacing L by log log n in the normal-order assertions is harmless since n>sqrt x with probability tending to one; we keep the deterministic sampling L in the fine extreme laws.

## 6. Historical and prior-art scope

[1] P. Erdős, *On some properties of prime factors of integers*, Nagoya Math. J. (1966), DOI 10.1017/S002776300002643X, printed pp.617–618, actual Theorems 1–3 (normal order of max; continuous empirical and min functions). The source states the full exponent-weighted product ratio and the max normal order; no first claim for those. Its final paragraph (printed p.623) asks for finer normal order; Bovey's later theorem below already answers that request more strongly than a two-term expansion.

[2] A. Hildebrand and G. Tenenbaum, *Integers without large prime factors*, J. Théorie Nombres Bordeaux 5 (1993), 411–484, https://tenenb.perso.math.cnrs.fr/PPP/Survey_friables.pdf , Theorem 2.1 (quantitative de Bruijn–Alladi saddle-point), Eq.(2.1)', Lemma 2.2, Corollary 2.4 (local tail ratios), Lemma 2.6 (Laplace transform); all credited. The Dickman perpetuity and Poisson-sum law are classical (also discussed in the simulation/perpetuity literature, e.g. https://perso.ens-lyon.fr/omar.fawzi/pubs/dickman.pdf). The marginal identity and general Poisson blocking methods are not claimed newly invented.

[3] K. Ford, *Poisson approximation of prime divisors of shifted primes*, IMRN 2025(7), rnaf079, DOI 10.1093/imrn/rnaf079, https://www.ford126.web.illinois.edu/wwwpapers/Kubiliusshift.pdf , actual Theorem A and Theorem 1. Independent exponent-vector approximation and its unconditional shifted-prime scope are prior. This manuscript only needs error tending to zero at the slower moving cutoff (14).

[4] J. D. Bovey, *On the size of prime factors of integers*, Acta Arith. 33 (1977), 65–80, DOI 10.4064/aa-33-1-65-80, actual scanned primary https://matwbn.icm.edu.pl/ksiazki/aa/aa33/aa3316.pdf , printed p.66 Theorem 2, p.67 Theorem 3. Its notation τ(u)=e^{-γ}∫_u^∞ρ(v)dv agrees with our upper tail. Theorem 2 proves P(n)=ξ_B(n)+o(1) on a density-one sequence, with τ(ξ_B(n))log₂ n=1; thus its centering is exactly our b, at additive o(1) accuracy. Theorem 3 proves uniform convergence of the empirical tail, already with exponent-weighted preceding products. These exact earlier accomplishments are not claimed new here. As a consequence of the earlier centering plus the classical saddle estimate, set J=log L and K=log J; then b_L=J/K+J/K²+o(J/K²). Indeed −log τ(b)=b(log b+log log b−1+o(1)), hence J/b_L=K−1+o(1). This second term is a consequence of Bovey, not a new answer to Erdős's final paragraph.

[5] J.-M. De Koninck, I. Kátai and A. Mercier, *On the normal growth of prime factors of integers*, Canad. J. Math. 44 (1992), 1121–1154, DOI 10.4153/CJM-1992-068-6, actual primary https://www.cambridge.org/core/services/aop-cambridge-core/content/view/43C3FDBCDDBD1E9FDBEED094E3F7CBDD/S0008414X00011962a.pdf/div-class-title-on-the-normal-growth-of-prime-factors-of-integers-div.pdf , §§5 and 7, especially Theorem 9, printed p.1152. Their ordinary lower-extreme law for distinct unweighted prime factors includes the present h(u)=u exponential marginal; the printed reciprocal in its exponential is inconsistent with monotonicity and the preceding factorial-moment calculation (7.16)–(7.17), which has the positive power of the threshold. We independently prove the correct lower law for the original exponent-weighted ratio, jointly with the upper process and for shifted primes. No priority claim for the lower marginal itself.

Related work on extrema of shot-noise/affine recursions and Markov chains includes O'Brien's *Extreme Values for Stationary and Markov Sequences* (Ann. Probab. 1987), https://www2.stat.duke.edu/~scs/Projects/Stable/Conditions/OBrien1987.pdf , and heavy-tailed shot-noise cluster-extreme results. The latter concern regular variation/cluster behavior, not the light-tailed fixed-amplitude Dickman recursion estimates used here. General Markov extreme theory is credited; the exact upper anti-clustering and lower/cross bounds are verified directly so we do not import an unverified extremal index.

Current pre-release source gate: actual Erdős 1966 Theorems 1–3, HT survey quantitative formulas, Ford exponent-vector model checked. Broad current prior searches (1 January 2027) under prime-factor product ratio, r_j maximum/minimum, Erdős 1965/1966, Dickman perpetuity/shot noise extremes, Gumbel and joint extreme process found the source, the Bovey and De Koninck–Kátai–Mercier antecedents just credited, classical Dickman marginal/saddle-point works, general extreme theory and heavy-tail shot-noise work but no matching shrinking-scale arithmetic Gumbel and joint extreme-process law. Raw WRS14,045 and AIRR5,212 entries (title/abstract/source URL; Erdős original DOI, 1966-11.pdf, Dickman/Vervaat+extreme/perpetuity/shot-noise/Gumbel and prime-factor rank/previous product ratio semantics) returned zero matches. Own untruncated category gate requested separately. This is scoped current clearance only. The root and independent combinatorics reviewer each reconstructed the full proof of the mathematical core (24,777 bytes before editorial/attribution corrections) and reported no blocking gap.
