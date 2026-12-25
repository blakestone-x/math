# Exchangeable Poisson unions: exact intermediate-scale fluctuation laws and critical Curie–Weiss nonrepresentability

**Mathematical candidate, 25 December 2026.** Independent proof audit and provisional priority screening; no external referee acceptance or machine verification claimed.

## 1. Results and source distinction

Forsström, Gantert and Steif [1], *Poisson representable processes*, Probability Theory and Related Fields 195 (2026), 741–780, DOI 10.1007/s00440-025-01391-8, arXiv:2401.13412v2, use Poisson random subsets to generate binary processes. Their Theorem 5.2 proves nonrepresentability of the zero-field Curie–Weiss model for each fixed supercritical inverse temperature β>1 once the system is sufficiently large, and their §8 Q1 asks the corresponding subcritical question. Zixuan He [2], WRS-P001215-v1, published 1 December 2026, DOI 10.5281/zenodo.24701041, already answers Q1 negatively for each fixed 0<β<1 and all sufficiently large n. We explicitly credit this answer. He also answers the unrelated regular-tree existence problem. His §5 (p.6) explicitly excludes β=1 and varying β_n from his argument. Our new principal results concern precisely the latter critical regime and the full possible intermediate-scale laws for finite exchangeable Poisson unions. An alternative derivation of the already-answered subcritical question is provided in §5, not as a first result.

For any positive integer n, a Poisson-union law on [n]={1,...,n} is a law of the binary indicator of the union of Poisson marks, each mark being a nonempty subset of [n]. The mark intensity is a nonnegative finite measure on this finite subset space. A law is exchangeable if it is invariant under all vertex permutations. Let U_n denote its fraction of uncovered (zero) sites. A real law is called spectrally positive infinitely divisible (SPID) if it has an infinitely divisible Lévy–Khintchine representation whose Lévy measure has no mass on (−∞,0). This includes Gaussian laws and arbitrary deterministic shifts; it does not require that the variable itself be nonnegative.

**Theorem A (classification).** Fix u in (0,1) and any positive scale a_n→∞ with a_n/√n→0. Among sequences of exchangeable Poisson-union laws on [n] with U_n→u in probability, the possible weak limits of
```
a_n[-log U_n + log u]
```
are exactly all SPID laws on the real line. The value of this expression on U_n=0 may be set arbitrarily, since that event has probability tending to zero. Necessity also holds on any diverging subsequence of n. The statement is about distributional convergence, with no uniform moment assertion. In particular, the possible weak limits of a_n(U_n−u) are exactly distributions of −uY with Y SPID.

**Theorem B (full critical window).** For spin configurations σ_i∈{−1,+1}, take the Curie–Weiss law
```
P_n(σ) ∝ exp{ (β_n/n) ∑_{i<j} σ_iσ_j + h_n∑_i σ_i }.
```
If β_n=1+O(n^−1/2) and h_n=O(n^−3/4), its binary encoding (σ_i+1)/2 is not Poisson representable for all sufficiently large n. This includes the precisely critical zero-field model β_n=1, h_n=0. Equivalently, for each fixed finite window bound M, there exists N(M) such that no parameters with |√n(β_n−1)|≤M and |n^(3/4)h_n|≤M are representable for n≥N(M).

Together with the exact fixed-temperature subcritical prior [2], supercritical prior [1], and the trivial independent product law at β=0, this fills the missing positive-temperature critical case. The claims of first subcritical resolution, first supercritical resolution, and first Curie–Weiss quartic fluctuation law are not made.

## 2. Proof of Theorem A: exact fluctuation necessity

Suppose the law is a Poisson union with intensity ν_n. For B⊆[n],
```
P(X_i=0 for every i∈B) = exp{−ν_n({S:S∩B≠∅})}.
```
On this finite state space, inclusion-exclusion determines the intensity uniquely from the avoidance probabilities, or one can average the intensity over all vertex permutations: each permuted intensity gives the same avoidance probabilities by exchangeability, and the averaged intensity has those same hit masses, hence the same union law. In either way we may take an exchangeable intensity. Its conditional distribution of a mark given its size is uniform among the subsets of that size. Conditional on the multiset of all mark sizes (or the list in any independent random ordering), marks are independent uniform subsets of their respective sizes. This follows directly from Poisson splitting over the finitely many mark sizes and uniform intensity within each size class.

Given the mark sizes s_1,...,s_J, put
```
V_n = ∏_{r=1}^J (1−s_r/n).
```
The empty product is one. The conditional probability that a specified vertex is uncovered is V_n. The conditional probability that two distinct vertices are both uncovered is the product over r of
```
(n−s_r)(n−s_r−1)/(n(n−1)) ≤ [(n−s_r)/n]^2
```
for n≥2. This inequality holds also for s_r=n, where both sides are zero. Thus distinct vertex avoidance indicators have conditional covariance at most zero. Taking the conditional variance of their mean gives
```
E(U_n | sizes) = V_n,
Var(U_n | sizes) ≤ V_n(1−V_n)/n ≤ 1/(4n).
```
In particular E[(U_n−V_n)^2]≤1/(4n), without any restrictions on the size distribution or dependence among different vertex indicators before conditioning. Hence a_n(U_n−V_n)→0 in probability. From U_n→u∈(0,1) we also have V_n→u. On the event that both exceed u/2 the logarithm is Lipschitz by 2/u; its complement has probability tending to zero. Therefore the normalized logarithmic fluctuation has the same possible weak limits when U_n is replaced by V_n.

Let λ_{n,s} be the intensity of all marks of size s. The number of full-size marks, s=n, is Poisson of mean λ_{n,n}; if any occurs then U_n=0. Since U_n→u>0, this event has probability tending to zero. Thus λ_{n,n}→0. Remove full-size marks for purpose of defining a finite real random variable
```
Z_n = ∑_{s=1}^{n−1} N_{n,s} [-log(1−s/n)],
```
with independent Poisson counts N_{n,s} of mean λ_{n,s}. On the event of no full-size mark, Z_n=−log V_n. We have therefore shown
```
a_n[-log U_n + log u] − a_n[Z_n + log u] → 0 in probability,
```
where the first term is assigned any finite value on U_n=0. This follows by equality of Z_n and −log V_n on a probability-1−o(1) event together with the above Lipschitz bound; the complement need not have bounded differences.

The law of a_n[Z_n+log u] is compound Poisson with positive jumps plus deterministic shift. It is SPID. The classical convergence theorem for Lévy triplets (Sato [3], Theorem 8.7) states in particular that a weak limit of infinitely divisible laws is infinitely divisible, and that their Lévy measures converge against continuous bounded test functions vanishing near zero. For each existing jump measure here, every test function supported in a compact subinterval of (−∞,0) integrates to zero. The weak-limit Lévy measure consequently also has no mass on (−∞,0). Thus the SPID class is weakly closed. If the original normalized logarithmic fraction converges in distribution, so does the compound-Poisson approximation with the same limit by Slutsky, proving necessity. The argument is unchanged along subsequences. A first-order Taylor expansion at u gives the equivalent statement for normalized U_n−u.

## 3. Proof of Theorem A: attainability of every SPID law

Let Y have any SPID law. By the Lévy–Khintchine formula, write its characteristic exponent using the truncation x 1_{0<x≤1} as
```
i b ξ − σ² ξ²/2 + ∫_{(0,∞)}[e^(i ξ x)−1−i ξ x 1_{x≤1}] Π(dx),
```
where b is real, σ²≥0, Π is a measure on (0,∞) with ∫min(1,x²)Π(dx)<∞. Choose j→∞ and truncate Π to [1/j,j]. The compensated integrands converge by dominated convergence (bounded by C_ξ x² near zero and bounded away from zero). Approximate the Gaussian by a centered Poisson variable of positive jump size ε_j→0 and rate σ²/ε_j²; its log characteristic function, after subtracting mean, converges to −σ² ξ²/2 by Taylor expansion. It follows by the characteristic-function continuity theorem that there exist laws
```
Y_j = d_j + ∑_{r=1}^{K_j} J_{j,r},
```
converging weakly to Y, where d_j is finite real and the sum has a compound-Poisson jump intensity η_j, a finite positive measure supported on some compact interval [l_j,L_j]⊂(0,∞). For example choose ε_j=1/j, take η_j=Π restricted to [1/j,j] plus the atom σ²j² at 1/j, and absorb the two compensation terms in d_j. If η_j is zero the sum is zero. All parameters here are fixed for each j, not assumed uniformly bounded.

Fix j first and let c=−log u>0. For each jump x in [l_j,L_j], select the nearest integer to n(1−exp(−x/a_n)), clipped to [1,n−1], denoted s_n(x). For all sufficiently large n depending on j the clipping is unnecessary because a_n→∞ and n/a_n→∞, and for every such x the chosen integer is between 1 and n−1. By the mean-value theorem,
```
sup_{x∈[l_j,L_j]} |a_n[-log(1−s_n(x)/n)]−x| ≤ C_j a_n/n →0.
```
Indeed x/a_n is uniformly small, so the derivative of −log(1−z) is bounded near the small relevant z. Use a Poisson mark process with sizes specified by the push-forward of η_j under s_n, and conditional on the size choose each mark independently uniform on subsets of that size. The scaled contribution a_nZ_n from these marks converges to the compound-Poisson sum in Y_j: couple a Poisson sample of jumps with intensity η_j and replace each of its finitely many jumps by this rounded size contribution, which converges uniformly. Uniform finiteness in j is not needed.

To obtain the deterministic base c and shift d_j/a_n, add an independent singleton Poisson mark process. Set b_n=−log(1−1/n), and take its total mean count
```
λ_n = (c+d_j/a_n)/b_n.
```
This is positive for all sufficiently large n at fixed j. Each singleton mark chooses its one site uniformly. If L_n is its count, E[b_n L_n]=c+d_j/a_n exactly and
```
Var(a_n b_n L_n) = a_n² b_n (c+d_j/a_n) = O_j(a_n²/n) →0.
```
Thus the combined mark process has a_n(Z_n−c) converging weakly to Y_j when j is fixed. The intensities are finite and nonnegative; singleton contributions from both processes are simply added. There are no full-size marks for these sufficiently large n.

Let V_n=exp(−Z_n). Tightness of a_n(Z_n−c) implies V_n→u. The same conditional second-moment estimate as §2 applies, giving a_n(U_n−V_n)→0 and hence U_n→u and a_n(−log U_n−Z_n)→0 in probability. Thus this constructed Poisson union has a_n(−log U_n−c) converging to Y_j at every fixed j. Since −c=log u, this is the desired normalized logarithmic fluctuation.

Finally, choose deterministic increasing cutoffs N_j→∞ so that for every n≥N_j the preceding construction with fixed j is valid, U_n is within 1/j of u with probability at least 1−1/j, and the bounded-Lipschitz distance of the normalized log-uncovered law from Y_j is at most 1/j. The convergences just proved ensure such cutoffs exist. For N_j≤n<N_{j+1}, use that fixed-j construction; for the finitely many earlier n use any exchangeable Poisson union. Then j(n)→∞ and the triangle inequality for weak-convergence metrics yields convergence to Y, while U_n→u. This realizes every SPID law for any prescribed sequence a_n in the theorem. It is a distributional existence construction, not an efficiency claim. Theorem A is proved.

## 4. Critical Curie–Weiss window

Along any subsequence satisfying the bounded window assumptions, pass to a further subsequence with
```
c_n=√n(β_n−1)→c ∈ R,
b_n=n^(3/4)h_n→b ∈ R.
```
We establish that the magnetization M_n=n^−1∑σ_i satisfies
```
n^(1/4) M_n ⇒ W_(c,b),    density proportional to exp{−x^4/12+c x²/2+b x}.
```
The zero-field critical quartic limit is classical (Ellis and Newman [4]); the following direct Gaussian integral proof also covers varying c_n and b_n.

For sufficiently large n, β_n>0. Up to a constant independent of σ, the pair energy is β_n(∑σ_i)^2/(2n). The Gaussian integral identity introduces an auxiliary variable y such that conditional spins are independent with mean tanh y and the marginal density of y is proportional to
```
exp{ n log cosh y − n(y−h_n)^2/(2β_n) }.
```
This follows by completing the square in the Gaussian integral for exp(β_n S²/(2n)) and shifting the auxiliary field by h_n. Constant terms not depending on y may be omitted. Put x=n^(1/4)y. The exponent, after removing the term −nh_n²/(2β_n), is
```
n log cosh(n^−1/4 x) − √n x²/(2β_n) + (b_n/β_n)x.
```
Taylor expansion log cosh y=y²/2−y⁴/12+O(y⁶) gives the asserted pointwise limiting exponent. Here (√n/2)(1−1/β_n)→c/2. To justify normalization and convergence in distribution, take a small δ>0 and choose κ>0 with y²/2−log cosh y≥κ y⁴ for |y|≤δ by Taylor. On that region the exponent in x is bounded above by C x²+C|x|−κ x⁴, integrable after exponentiating. On |y|≥δ, the continuous function 1/2−log cosh(y)/y² is strictly positive (since tanh y<y for y>0 in magnitude) and tends to 1/2 as |y|→∞; hence it has a positive infimum κ_δ. For all large n, closeness β_n→1 lets one bound the quadratic part of the exponent by −κ_δ n y²/2 = −κ_δ√n x²/2. Adding ≤C|x| gives a second integrable domination uniformly in n, e.g. exp(−κ_δ x²/2+C|x|). The sum of these two integrable bounds applies to all x. Dominated convergence proves convergence of the normalized density to the law W_(c,b), so n^(1/4)y is tight.

Conditional on y, Var(M_n|y)≤1/n and E(M_n|y)=tanh y. Thus n^(1/4)(M_n−tanh y)→0 in L². Tightness of n^(1/4)y and tanh y=y+O(y³) give n^(1/4)(tanh y−y)→0 in probability. Slutsky proves the magnetization limit.

Under binary encoding, U_n=(1−M_n)/2. Consequently U_n→1/2 in probability and
```
n^(1/4)[−log U_n + log(1/2)] = n^(1/4)[−log(1−M_n)] ⇒ W_(c,b).
```
On M_n=1 define the left variable arbitrarily; that event has probability tending to zero. The Taylor remainder −log(1−M_n)−M_n=O_P(M_n²) is negligible after multiplying by n^(1/4). The law W_(c,b) is never infinitely divisible. Here is a direct proof avoiding any characterization of quartic characteristic-function zeros.

For any nondegenerate infinitely divisible law with nonzero Lévy measure Π, either some positive bounded-off-zero interval [d,D], 0<d<D, has finite positive Π mass λ, or the analogous negative interval does. By the Lévy–Khintchine decomposition, its compound-Poisson jumps restricted to that interval form an independent summand of the variable, absorbing compensation into the remaining summand. In the positive case, choose a finite H such that the remaining independent variable exceeds −H with positive probability. If the Poisson count equals k, the positive sum is at least kd. Thus the right tail at kd−H is at least a positive constant times e^(−λ) λ^k/k!, which by k!≤k^k is bounded below by exp(−C k log(k+1)) for a suitable C. In the negative case the same argument applies to the left tail. But both tails of W_(c,b) are at most C' exp(−c' t⁴) for all large t, since the negative quartic dominates its finite quadratic and linear tilts (one can integrate by bounding x⁴ ≥ t⁴/2+x⁴/2 on x≥t). These bounds contradict either jump-side tail lower bound. Thus an infinitely divisible W_(c,b) would have zero Lévy measure, hence be Gaussian or deterministic. Its continuous positive quartic density is neither. This proves non-infinite-divisibility for every finite c,b.

If there were infinitely many representable laws in the stated bounded critical window, use such a subsequence and extract the convergent c_n,b_n subsequence above. Theorem A necessity applies with u=1/2 and a_n=n^(1/4), which satisfies a_n/√n→0. It requires the limiting W_(c,b) to be SPID, contradicting its non-infinite-divisibility. This proves Theorem B, including the uniformity over every bounded critical window. We do not claim a sharp finite threshold N(M), nor a complete varying-temperature classification outside these windows.

## 5. Alternate proof of the subcritical answer already due to He

This section gives a different pressure/block implementation of the analytic positivity obstruction used in He [2]. He proves a negative exact mark intensity on a fixed finite number of sites by a spanning-tree expansion, and signs its coefficients via analytic inverse/Pringsheim. His theorem is stronger than merely showing a large block hit-mass contradiction. We make no first claim for the subcritical conclusion or for the underlying analytic positivity idea.

Fix 0<β<1 at zero field. For exchangeable Poisson union avoidance probability p_n(k)=P(σ_1=...=σ_k=−1), disjoint blocks B_1,...,B_r of equal size m produce the nonnegative hit intensity
```
∑_{j=0}^r (−1)^j C(r,j) log p_n(jm)
= ν_n({S:S∩B_i ≠ ∅ for every i}) ≥0
```
whenever rm≤n. The identity follows by inclusion-exclusion of hit indicators and log void=-hit intensity; all quantities finite.

A direct Gaussian integral as above, pinning k spins to minus, gives the following pressure limit for k/n→t∈[0,1]:
```
(1/n)log p_n(k) → −t log 2 + F(t),
F(t) = max_z { −z²/(2β)+(1−t) log cosh z+t z }.
```
In the integral for the pinned numerator, change sign of the auxiliary variable to have +tz; denominator is unpinned. The unpinned maximum is zero since logcosh z≤z²/2 and β<1. Laplace's elementary principle applies because the exponent is continuous and the −z²/(2β) term dominates the remaining terms of at most linear growth, uniformly for t in [0,1]. For a sequence t_n→t the exponents converge locally uniformly, so the same limit follows by compact-region upper/lower Laplace bounds and uniform Gaussian tails.

If the model were representable along a diverging subsequence of n, choose r≥2, h>0 with rh≤1 and m=floor(hn), divide the block inequality by n and take the pressure limit along that subsequence. The affine −t log 2 term cancels, giving ∑_j(−1)^j C(r,j) F(jh)≥0. Now for real t near zero the optimizer z(t) is unique and analytic. For t∈[0,1], strict concavity in z follows from second derivative −1/β+(1−t)sech² z<0, and at t=0 z=0. Thus as h↓0, after division by h^r, the inequality gives (−1)^r F^(r)(0)≥0. The finite-difference limit is just the ordinary r-th derivative at zero; no exchange of large-n derivatives has been used. Also F(0)=F'(0)=0. The germ G(T)=F(−T) must therefore have nonnegative Taylor coefficients of every order.

The stationary-point relation is
```
z/β = (1−t)tanh z+t,
t(z) = (z/β−tanh z)/(1−tanh z).
```
For z≤0 put w=−z. Differentiating t(z), its sign is the sign of
```
1+(z−β)(1+tanh z) = 1−(w+β)(1−tanh w)>0.
```
The strict inequality follows from (w+β)(1−tanh w)=2(w+β)/(e^(2w)+1)<1, since β<1 and e^(2w)≥1+2w. We have t(0)=0 and t(z)→−∞ as z→−∞; hence this inverse has an analytic real branch for all t≤0. The original maximizing point for t<0 is negative (the even terms and the linear t z favor z≤0) and unique there by the strictly monotone inverse relation, and it is not zero because the derivative of the objective at zero is t≠0. So F(t), defined by its maximum for t<0 as well, is analytic along the entire negative real axis. Equivalently G extends real analytically through every T≥0.

If the Taylor series of G with nonnegative coefficients had finite radius R>0, it would have a singularity at positive real R by Pringsheim. The special case can be seen directly: every derivative of the series for 0<T<R has nonnegative terms and increases to a finite derivative at R by the real-analytic continuation. Termwise monotone convergence gives
```
G^(j)(R)/j! = ∑_{m≥j} [T^m]G · C(m,j) R^(m−j).
```
Analyticity at R makes ∑_j G^(j)(R) ε^j/j! finite for small ε>0. Exchanging the nonnegative sums gives convergence of ∑_m [T^m]G (R+ε)^m, contradicting radius R. The equality of the analytic branch and the original series on (0,R) follows by the real-analytic identity theorem. Thus the series would have to be entire.

But for T≥0, maximizing the pressure with t=−T and using logcosh z≤|z| gives
```
0 ≤ G(T) ≤ max_z [−z²/(2β)+(1+2T)|z|] = (β/2)(1+2T)^2.
```
An entire power series with nonnegative coefficients and this quadratic bound has every coefficient of degree ≥3 equal to zero. This contradicts the nonzero cubic coefficient: if c=β/(1−β)>0, expanding the stationary relation yields z(t)=c t−c²t²+O(t³), while the envelope derivative F'(t)=z(t)−logcosh z(t)=c t−(3/2)c²t²+O(t³). Hence [T³]G=c²/2>0. This contradiction proves nonrepresentability at each fixed positive subcritical β for all sufficiently large n, already established by He [2]. The argument does not use finite-size pressure derivative convergence and does not pretend a new subcritical priority result.

## 6. Prior and exact limitations

[1] M. P. Forsström, N. Gantert and J. E. Steif, Poisson representable processes, PTRF 195 (2026) 741–780, DOI 10.1007/s00440-025-01391-8, https://arxiv.org/abs/2401.13412. Their publisher correction DOI 10.1007/s00440-025-01438-w concerns received/accepted dates only. Their Theorem 4.2 in the journal version (Theorem 4.5 and preceding Lemma 4.6 in arXiv:2401.13412v2) classifies exchangeable laws on an *infinite* vertex sequence by a transformed infinitely divisible mixing parameter. Their finite Theorem 5.1 establishes concentration under a bounded-away-from-1 upper-density tail and is prior for the idea of conditioning on mark sizes. Theorem A is a finer normalization-scale result for finite exchangeable triangular arrays, with a converse construction for all allowable fluctuation limits. Their Theorem5.2 and Q1 scope are stated above.

[2] Z. He, Poisson-union intensities on regular trees and subcritical Curie–Weiss models, WRS-P001215-v1, 1 December 2026, DOI 10.5281/zenodo.24701041, https://worldresearchstate.com/research/papers/WRS-P001215/v/1/. Direct full text inspected §4 Theorem2, §5 p6 and Appendix B. It proves fixed subcritical β by exact negative finite mark intensity and explicitly excludes the critical endpoint and varying-temperature limits. Its analytic inverse argument uses Pringsheim and quadratic growth, credited in §5 above. No claim of first Q1 resolution. The critical window and arbitrary fluctuation classification do not appear in this directly inspected prior.

[3] K.-I. Sato, Lévy Processes and Infinitely Divisible Distributions, Cambridge University Press, 1999, Theorems 8.1 and 8.7 (Lévy–Khintchine and convergence theorem).

[4] R. S. Ellis and C. M. Newman, The statistics of Curie–Weiss models, J. Stat. Phys. 19 (1978) 149–161, DOI 10.1007/BF01012508. The classical quartic critical magnetization law is not claimed as new.

Direct WRS exact source search returned He WRS-P001215; targeted title/summary Curie Weiss Poisson returned only that paper. Its complete extracted PDF was compared, including explicit critical and varying-temperature exclusion. The direct targeted general classification search is being completed separately. Direct Hexagon catalog 9518 works yielded zero matches for 2401.13412, Poisson representable processes, Poisson union fluctuations and Curie Weiss. Evidence Press complete structured catalog of 454 releases (https://evidencepress.org/api/papers.json, schema 1.6) yielded zero exact ID or DOI, Poisson representable processes, Poisson-union, and spectrally positive infinitely divisible; broader Curie–Weiss matches concerned unrelated Rademacher sums and thermal-current cumulants. Conventional searches surfaced the primary FGS article and related known Poisson-union or Lévy-law results, not this finite arbitrary-scale classification or full critical window nonrepresentability. These are provisional checks, not a guarantee of priority. No proof for arbitrary external field outside the stated critical window or varying temperatures outside it is asserted; no claim concerning other questions in [1], including all Ising geometries, is made.
