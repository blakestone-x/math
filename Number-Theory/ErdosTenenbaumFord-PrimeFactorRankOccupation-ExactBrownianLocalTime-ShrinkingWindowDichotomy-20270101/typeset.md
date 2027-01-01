# Prime-factor rank occupation: the Erdős–Tenenbaum local-time question and shrinking-window dichotomy

Blake Stone • 1 January 2027 • research manuscript for independent verification

## 1. Statements and historical scope

Let p_v(n) be the v-th distinct prime divisor in increasing order. Put L=log log x. We use either uniform integers 1≤n≤x, or uniform primes p with |a|+1<p≤x and n=p+a, for any fixed nonzero integer a. All probabilities below use the corresponding sampling measure. For a bounded interval I define V_I(n)=#{1≤v≤ω(n): log log p_v(n)−v∈I}. Endpoints may be included or excluded independently.

**Theorem 1.** For any fixed finite family of bounded intervals I_1,...,I_d,
` (V_{I_i}(n)/sqrt(L))_{i=1}^d ⇒ (|I_i| |Z|)_{i=1}^d `,
where Z is a standard normal, and every mixed nonnegative integral moment converges. In particular the count of ranks with v<log log p_v(n)<v+1 has a half-normal limiting distribution after division by sqrt(log log x), with limiting mean sqrt(2/π) and variance 1−2/π. The result is unconditional for shifted primes.

**Theorem 2.** Let (α_v) be a deterministic nonincreasing sequence of nonnegative reals tending to zero, and H(n)=#{v: |log log p_v(n)−v|<α_v}. One may replace strict inequalities by non-strict ones throughout. If Σ_v α_v/sqrt(v)<∞, H(n) converges in total variation to a proper integer-valued distribution. This distribution is the law of the corresponding count H∞ of the increasing selected primes in the independent Bernoulli model with probabilities b_q specified in §2. If the series diverges, H(n)→∞ in probability (equivalently, for each fixed M, H(n)≥M on a set of sample density tending to one).

Source: P. Erdős, Some unconventional problems in number theory, Astérisque 61 (1979), 73ff., printed p.77, verified from rendered page footer, https://www.numdam.org/item/AST_1979__61__73_0.pdf and https://static.renyi.hu/~p_erdos/1979-21.pdf . The paper states the shrinking-window dichotomy without proof, then discusses the fixed window (v,v+1), whose distribution function it suggests calculating. G. Tenenbaum, Some of Erdős' unconventional problems in number theory, thirty-four years later, Bolyai Society Mathematical Studies 25 (2013), 651–681, author manuscript https://tenenb.perso.math.cnrs.fr/PPP/Erdos-100.pdf , §5, manuscript p.13, reproduces the count with weak inequalities and explicitly notes the absence, to his knowledge, of full detailed proofs. The present statements give detailed proofs of those assertions and the explicit joint fixed-window law. The source's individual Gaussian order-statistic statements are not claimed anew.

## 2. Arithmetic approximation and moment truncation

Let q run over primes. For the ordinary integer model set b_q=1/q. In the shifted-prime model set b_q=0 if q divides a and b_q=1/(q−1) otherwise. Let X_q be independent Bernoulli variables of these probabilities. Deterministic X_q=1, possible at q=2, cause no problem.

We use the actual total variation theorems stated by K. Ford, Poisson approximation of prime divisors of shifted primes, IMRN (2025), no.7, rnaf079, DOI 10.1093/imrn/rnaf079, author manuscript https://www.ford126.web.illinois.edu/wwwpapers/Kubiliusshift.pdf , Theorem A (Kubilius–Tenenbaum model), Theorem 1 (shifted primes). The former approximates the full exponent vector up to y by independent geometric variables, with error O_ε(u^{−u}+x^{−1+ε}), u=log x/log y. The latter, unconditionally using distribution exponent 1/2, approximates by independent exponent variables whose positivity probabilities are b_q just specified, with error O_{a,A,c}(exp(−c u log u)+(log x)^{−A}) for fixed A>0, 0<c<1/2. Applying the positivity map cannot increase total variation. We only require these estimates at

(1) u=L^{1/8}, y=x^{1/u}.

Both errors are smaller than every fixed negative power of L. The rank of a prime q≤y depends only on indicators up to y. The number of factors q>y for n≤2x is at most 2u for sufficiently large x.

For use with unbounded moments, let W=ω(n). For every fixed s>0,
` E_integer exp(sW) ≤ ∏_{q≤2x}(1+(exp(s)−1)/q) ≤ C_s exp((exp(s)−1)L) `.
Indeed expand the multiplicative product in squarefree divisors d and use floor(2x/d)/(2x)≤1/d; using n≤x instead gives the same bound. For shifted primes, comparison of the sample set with all n≤2x gives at most an extra factor O(log x)=O(exp L), by the prime number theorem. In the independent model the analogous product bound follows from independence and Σ_{q≤y} b_q=L+O(log L). Consequently for each fixed m and any desired A, a sufficiently large fixed C gives

(2) E[W^m; W>CL]=O_m(L^{-A})

in all models, interpreting W as Σ_{q≤y}X_q in the independent model. This follows, for example, from W^m≤C_m exp(W) and the preceding exponential bound with s=2. Thus total variation comparison of the truncated bounded statistics, together with (2), transfers each fixed joint moment of rank counts up to y. For fixed windows replacing y by the full n adds at most 2u=o(sqrt L) to each count, also negligible in moments once the normalized model moments are bounded. The unscaled shrinking count instead requires a distinct argument given in §6.

We use Mertens' reciprocal-prime estimate with error O(1/log z). In either Bernoulli model, including only nondeterministic primes, λ_q=−log(1−b_q) satisfies λ_q=1/q+O_a(1/q²) except finitely many omissions. Consequently
` A(z):=Σ_{q≤z, b_q<1} λ_q=log log z+C_b+O_a(1/log z). ` (3)
The finite deterministic primes are handled separately and the zero probabilities give λ_q=0.

## 3. Renewal occupation theorem

Let E_i be independent rate-one exponentials, S_j=Σ_{i≤j}(E_i−1). For j≥1 its density is

(4) f_j(s)=1_{s>−j} exp(−j−s)(j+s)^{j−1}/(j−1)!.

For j=1 this is bounded by 1; for j≥2 the maximum occurs at j+s=j−1. Stirling gives sup_s f_j(s)≤C/sqrt j for all j. Moreover, uniformly for |s|=o(sqrt j),
` sqrt(j) f_j(s)→(2π)^{−1/2} `
as j→∞, by expanding (j−1)log(1+s/j)−s. Denote this bound and local approximation by (5).

For a starting displacement d and bounded interval I let R_I(N,d)=Σ_{j=1}^N 1_{S_j+d∈I}. For distinct ordered times j_1<...<j_k and intervals J_1,...,J_k the joint probability is exactly

(6) ∫_{J_1×...×J_k} f_{j_1}(z_1−d) ∏_{r=2}^k f_{j_r−j_{r−1}}(z_r−z_{r−1}) dz.

It is bounded by C^k ∏|J_r| ∏_{r=1}^k (j_r−j_{r−1})^{−1/2}, with j_0=0, uniformly in d. Sums over the positive gaps whose total is ≤N are at most C_k N^{k/2}; terms with any gap≤ηN have sum at most C_k sqrt(η) N^{k/2} (bound that gap's sum by 2sqrt(ηN), all others by 2sqrt N). On all other gaps (5) is uniform for |d|=o(sqrt N). Riemann summation in the gap variables, then η↓0, proves that the contribution of this ordered list to N^{−k/2} times the moment tends to

` (∏|J_r|)(2π)^{−k/2} ∫_{u_r>0, Σu_r≤1}∏ u_r^{−1/2}du
 = (∏|J_r|)2^{−k/2}/Γ(1+k/2). `

In the expansion of any mixed moment of total order k, every ordering of the k labels contributes this value. Repeated indices reduce to r<k distinct indices, giving O(N^{r/2}) by (6) and bounded interval intersections. Therefore

(7) E ∏_{i=1}^d (R_{I_i}(N,d)/sqrt N)^{k_i}
→ (∏|I_i|^{k_i}) k! 2^{−k/2}/Γ(1+k/2),

uniformly for d=o(sqrt N), where k=Σ k_i. The factor is E|Z|^k by the gamma duplication formula, and the vector of multiples of |Z| is moment determinate (the exponential moment of its norm exists at every fixed real argument). Uniform bounds for all fixed moments and the method of moments prove joint weak convergence as well.

For completeness the same argument gives the local-time process law, although only its terminal law is needed for Theorem 1. For fixed t_i∈[0,1] insert j_i≤Nt_i into (6) according to each labeled factor. The limiting ordered integral is the corresponding joint moment of Brownian local time \(\ell^0_t\): approximate \(\ell^0_t\) by (2ε)^{−1}∫_0^t 1_{|B_s|<ε}ds, use the Gaussian transition densities and exactly the same integrable product of inverse square-root gaps. Standard Brownian local time exists and is continuous; its moments are bounded by those of \(\ell^0_1\), which has the half-normal law. Thus the rank prefix process has the finite-dimensional Brownian local-time law. The process version is derived from the same local integral and not an assertion of independence between distinct windows. The terminal formula (7) itself is elementary and does not require Brownian local time theory.

We also need two quantitative consequences of (6). If J is a finite union of intervals of total length δ, then
` E R_J(N,d)^m≤C_m Σ_{r=1}^m (δ sqrt N)^r ` (8)
uniformly in d, since the r distinct hit times each contribute a δ factor. If all j lie in [cN,cN+H] with c>0 fixed and H=o(N), the first gap density is at most C_c/sqrt N and the later gaps sum to at most C sqrt H. For a fixed bounded J the r-distinct-index contribution is bounded by C_{c,m}(H/sqrt N)H^{(r−1)/2}. In particular, for H=O(N^{3/4}), the m-th moment of the shell count divided by N^{m/2} tends to zero, uniformly in d. This estimate holds for intervals [cN−H,cN+H] after increasing constants and H by a fixed factor.

## 4. Coupling selected primes to renewal times

Fix a large prime cutoff P with no deterministic b_q=1 beyond it. On the half-line (A(P),∞), put a rate-one Poisson process, independent of the finitely many selected indicators q≤P. Define the remaining X_q by nonemptiness of each disjoint bin (A(q^-),A(q)], where A(q^-) is the sum through the preceding prime. Then X_q are exactly independent Bernoulli variables of probabilities b_q. The chance that any bin beyond P contains two or more points is bounded by
` Σ_{q>P} λ_q²/2=O_a(1/P). ` (9)
This estimate holds over the entire infinite half-line.

Write K=Σ_{q≤P}X_q. The j-th event time after A(P) is t_j=A(P)+j+S_j. On the event of no multiple bin, it corresponds to the selected prime of rank v=K+j. From (3), for that prime q we have
` |(log log q−v)−(S_j+d)|≤C_a/log q, ; d=A(P)−C_b−K. ` (10)
Indeed q's bin ends at A(q) and has length λ_q; thus |t_j−C_b−log log q|≤C_a/log q, increasing the constant to absorb λ_q. The estimate between event time and bin endpoint in fact holds without the no-multiple condition; only its rank identification requires that condition.

For the fixed-window theorem use the moving cutoff P=exp(L²) (or integer part). Then y>P eventually, A(P)=2log L+C_b+O(L^{-2}), E K=O(log L). For any fixed s>0, E exp(sK)≤C_s exp(O_s(log L)); therefore the chance |d|>L^{1/4} is smaller than every negative power of L, and every fixed moment of K is O((log L)^m). In (10) the error is at most C_a L^{-2} uniformly. With probability 1−O_a(exp(−L²)), the no-multiple condition holds. Discarding this failure in moment estimates is legitimate by Cauchy–Schwarz, since all moments of total selected prime counts up to y, and of Poisson counts up to A(y), are O_m(L^m). Early primes q≤P contribute at most K, negligible after normalization by sqrt L.

Let M be the number of Poisson events in (A(P),A(y)]. It is Poisson with mean A(y)−A(P)=L−log u−2log L+O_a(1). Chernoff bounds give P(|M−L|>L^{3/4})≤exp(−c sqrt L) for large L. On its complement, replacing M by N=floor L changes any model count by at most the shell count from §3, with H=O(L^{3/4}), hence is negligible in all normalized moments. On failure the crude bound M+N and its fixed moments again allow Cauchy–Schwarz. Comparing membership in each I to the corresponding renewal displacement using (10) changes a count by at most the visits within C_a L^{-2} of its endpoints. By (8) these discrepancies are negligible in every normalized moment. The same estimates apply to degenerate intervals of zero length, for which the continuous model has no hits.

Finally d is independent of the future exponential increments, and |d|≤L^{1/4} except with superpolynomially small probability. Equation (7), its uniform moment bound, and these error estimates prove the full joint moment and distribution result in the independent model. Section 2 transfers it to arithmetic samples. If desired, replacing sqrt(log log x) by sqrt(log log n) in the distribution statement does not change it: both samples have n>sqrt x with probability tending to one, so log log n/log log x→1 in probability. We make no additional moment claim with a varying denominator at small n.

For the finite-dimensional prefix law, replace the deterministic horizon N by floor(tL), t>0, using the same shell argument: ranks up to tL are shifted by K and truncated by M, and all the discrepancies lie within O(L^{3/4}) of tL on the preceding high-probability events. At t=0 the process is identically zero. Total variation, moment truncation and the bound on high selected primes transfer the finite-dimensional moments. Thus the finite-dimensional laws are \((|I|\ell^0_t(B))_{I,t}\). One may additionally take monotone step paths with time t in [0,1] in the uniform topology after linear interpolation: for a fixed partition, monotonicity bounds their oscillation on subintervals by differences at the partition endpoints; finite-dimensional convergence and continuity of the limiting local time make these differences uniformly small in probability as the mesh tends to zero. This proves tightness with continuous limits and yields joint process convergence. The final jumps are at most 1/sqrt L individually before interpolation.

## 5. Shrinking windows in the infinite independent prime model

Let H∞ be the count over the infinite increasing sequence of selected primes. This sequence exists almost surely by independence and the divergent sum of b_q. Denote a window event at rank v by E_v.

For the convergence direction no Poisson approximation is needed. Fix M_0=sup_v α_v<∞. For every large v, any candidate prime q satisfies |log log q−v|≤α_v≤M_0. For its rank to equal v, X_q=1 and Σ_{r<q}X_r=v−1; these events are independent. The variance of the latter sum is Σ_{r<q}b_r(1−b_r) asymptotic to v, uniformly over such candidate q by Mertens' estimate. For any finite independent Bernoulli sum with variance V≥1, its largest point mass is at most C/sqrt V: by Fourier inversion its characteristic function has absolute value at most exp(−2V sin²(t/2)), and integrate over −π≤t≤π. Furthermore the sum of b_q in the candidate window is at most 2α_v+O_a(exp(−v)) by the reciprocal-prime estimate (including any endpoints; possible endpoint prime terms are bounded by O(exp(−v))). Hence

(11) P(E_v)≤C_a(α_v+exp(−v))/sqrt v

for all sufficiently large v, with constants allowed to depend on M_0. This bound applies to both strict and closed windows. Summable right hand side gives H∞<∞ almost surely, and the explicit probability tail from summing (11).

For the divergent direction we first establish the exact renewal fact. Let a_j be a bounded nonnegative nonincreasing sequence with Σ a_j/sqrt j=∞, and c any fixed real number. Let T_N=Σ_{j≤N}1_{|S_j+c|<a_j} and U_N=Σ_{j≤N}a_j/sqrt j. By (5) uniformly on the bounded intervals concerned, E T_N∼sqrt(2/π) U_N. For i<j the joint hit probability is at most C a_i a_j/sqrt(i(j−i)) by (6), even at arbitrary fixed c. Split the second moment at j=2i. When j≥2i the pair sums are O(U_N²). If i<j<2i, monotonicity gives a_j≤a_i, and summing (j−i)^{-1/2} gives O(sqrt i); these terms are at most CΣ_{i≤N}a_i². Since U_i≥a_iΣ_{r≤i}r^{-1/2}≥a_i sqrt i, we have Σ a_i²≤Σ (a_i/sqrt i)U_i≤U_N². Thus E T_N²≤C(U_N+U_N²). Paley–Zygmund yields P(T_N≥E T_N/2)≥c_0 for all sufficiently large N, with an absolute c_0>0 independent of the fixed starting c and sequence (the onset may depend on them). For every M this shows P(T_∞≥M)≥c_0, hence P(T_∞=∞)≥c_0. Conditional on the first m increments, apply the identical assertion to the shifted sequence a_{m+j}, whose sum divided by sqrt j still diverges, and initial displacement c+S_m. The conditional probability of infinite visits is at least c_0 almost surely for every m. Martingale convergence of these conditional probabilities to the event indicator proves P(T_∞=∞)=1. This is not an appeal to an unjustified zero-one property of a shifted window.

Return to the coupling of §4 with fixed large P, and finite random K (independent of future increments). Conditional on K, apply the renewal fact with a_j=α_{K+j}/2 and c=d. For the subcollection of indices v=K+j satisfying α_v<2 exp(−v/2), the expected number of these model hits is finite, by (5), because a_j<exp(−v/2) there. Thus almost surely infinitely many of the model hits instead have α_v≥2 exp(−v/2). On the event of no multiple bins, (10) shows each sufficiently late such hit is a strict actual prime-window hit: a model hit entails log log q≥v−M_0−C_a/log P, hence the discrepancy is O_a(exp(−v))=o(α_v). By (9) this proves P(H∞=∞)≥1−O_a(1/P) for every fixed large P. Letting P→∞ yields H∞=∞ almost surely. Weak windows follow because strict hits already diverge.

## 6. Transfer of the unscaled shrinking count

For a fixed cutoff y, the count H_{≤y} determined by selected primes at most y has the same rank definition as H∞. It increases to H∞ almost surely as y→∞ in the independent model. The total variation estimates of §2 apply to this statistic without a moment truncation because we only compare its probability law. For divergence H(n)≥H_{≤y}(n), so P(H(n)<M)→0 for every M.

For convergence, we cannot simply omit O(u) factors as their number need not be negligible for an integer-valued limit. We show instead that the probability of even one hit at a prime q>y tends to zero. Since y=x^{1/u} and n≤2x, the existence of such a hit forces its rank v into
` [L−log u−M_0, L+M_0+1]. `
There are at most 2u distinct prime factors above y. Therefore the number of distinct factors up to y belongs to
` [L−log u−M_0−2u, L+M_0+1]. `
Under the independent model that sum has variance asymptotic to L, so the Fourier maximum-atom bound in §5 gives probability O_a((u+log u+M_0+1)/sqrt L)=o(1); the arithmetic probability differs by at most the vanishing total variation error. Consequently, with probability tending to one, H(n)=H_{≤y}(n). Since H_{≤y} increases almost surely to the finite H∞ in the convergence case, their integer-valued laws converge in total variation (coupling on one independent infinite model). The triangle inequality completes Theorem 2. This also gives an explicit error estimate in the convergence case: add the small-vector TV error, the preceding O((u+log u+M_0+1)/sqrt L), and the sum of the bounds (11) over v≥L−log u−M_0 for possible model hits beyond y. For all large x the latter lower cutoff is positive.

## 7. Attribution and scope

A. Granville, Prime divisors are Poisson distributed, Int. J. Number Theory 3 (2007), 1–18, Theorem 1, https://dms.umontreal.ca/~andrew/PDF/primedivisors.pdf , proves empirical Poisson laws for counts in sliding log-log prime intervals; corrigendum https://dms.umontreal.ca/~andrew/PDF/primedivcorr.pdf concerns a different theorem. That result is not the centered rank occupation (which counts visits of a centered renewal walk). The Kubilius–Tenenbaum approximation, Ford's shifted-prime model, Mertens' theorem, the general method of moments and the Brownian local-time facts are inputs, not new results. The fixed-window proof uses explicit gamma densities and their joint ordered-time integrals; the shrinking-window proof uses an independent almost-sure renewal argument and a distinct unscaled arithmetic transfer. No claim is made that random-walk local-time limits, individual Erdős–Kac order statistics, or empirical Poisson gap laws are new.

Prior-art gate on 1 January 2027: direct original Erdős 1979 scan, Tenenbaum 2013 retrospective, Granville 2007 paper/correction and Ford 2025 exact theorem statements inspected. Targeted current searches under rank occupation/local time, shrinking prime-factor rank windows, Tenenbaum and Erdős author names surfaced these antecedents but no matching joint rank-occupation law or full shrinking-window proof. WRS (14,045 entries) and AIRR (5,212 entries) raw semantic title/abstract scans of rank-window/prime factor/occupation/local time terms and native Luminary Oddities search returned no exact candidate. Own untruncated category trees at 5165e926 (Algebra 3445, Combinatorics 3286, Number-Theory 2755, Probability 14061 paths) searched by broad author/theorem variants; only unrelated Tao–Larsen Erdős 884 divisor-gap energy surfaced. This is a scoped search, not an assertion of exhaustive priority. Independent full cold proof audits by the root and combinatorics reviewer both passed: gamma-density moment and shell estimates, TV and moment truncation, conditional renewal recurrence, unscaled high-factor transfer, and shifted-prime approximation. No first-priority assertion beyond the scoped search.
