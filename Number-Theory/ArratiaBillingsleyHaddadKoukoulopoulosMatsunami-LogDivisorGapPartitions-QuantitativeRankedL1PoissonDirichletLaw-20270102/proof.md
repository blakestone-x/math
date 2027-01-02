# Quantitative convergence of the entire ranked logarithmic divisor-gap partition

Blake Stone — January 2, 2027

## Abstract

The Poisson–Dirichlet limit for prime-factor sizes and Arratia's limiting compact set of normalized logarithmic divisors are classical. We identify the entire ranked mass partition of consecutive logarithmic divisor gaps in the stronger \(\ell^1\) topology, with a quantitative Wasserstein rate. For a uniform integer \(n\le X\), rank the gaps \(\log(d_{i+1}/d_i)/\log n\) and append zeros. Their joint law converges in \(\ell^1\) to the ranked complementary gap lengths of the Poisson–Dirichlet subset-sum set. Using Haddad and Koukoulopoulos's optimal coupling of prime-factor logarithms (2025), we show that the expected \(\ell^1\) error in a coupling is \(O((\log X)^{-D/(1+D)})\), where
\[
 D=1-\frac{1+\log\log2}{\log2}
   =0.086071\ldots .
\]
The stronger coordinatewise supremum error is \(O(1/\log X)\). The proof combines a deterministic interval-gap matching lemma with the exact Poisson count of a GEM stick-breaking stopping time. This gives all simultaneous normalized logarithmic gap power statistics and their mixed bounded moments, not just a scalar mean or a largest-gap distribution. We distinguish Arratia's prior compact-set law, the established largest divisor-ratio law, and Matsunami's recent quadratic mean constant.

## 1. Exact statement and source scope

For \(n\ge2\), let \(1=d_1<\cdots<d_{\tau(n)}=n\) be its divisors, set \(K_n=\{\log d_i/\log n:1\le i\le\tau(n)\}\subset[0,1]\), and let
\[
  G(n)=\left(\frac{\log(d_{i+1}/d_i)}{\log n}:i<\tau(n)\right)^{\downarrow}
\tag{1}
\]
be the nonincreasing rearrangement, padded by zeros. For \(n=1\) use \(K_1=\{0,1\}\) and \(G(1)=(1,0,\ldots)\), a convention which has probability \(O(1/X)\). The components of (1) sum to one.

Let \(V=(V_i)_{i\ge1}\) have the Poisson–Dirichlet distribution with parameter one, a random nonnegative decreasing sequence with sum one. Define its compact subset-sum set
\[
 K(V)=\left\{\sum_{i\ge1}\varepsilon_i V_i:
                           \varepsilon_i\in\{0,1\}\right\}.
\tag{2}
\]
For a compact subset \(K\subset[0,1]\) containing 0 and 1, write \(\mathfrak g(K)\) for the nonincreasing rearrangement of the lengths of components of its open complement in (0,1), padding with zeros if finite. Its sum is \(1-|K|\). Here \(|K|\) denotes Lebesgue measure. Put \(G_*=\mathfrak g(K(V))\); it has sum one almost surely.

**Theorem.** For every \(X\ge3\), a uniform integer \(N_X\in\{1,\ldots,\lfloor X\rfloor\}\) and a PD(1) sequence can be coupled so that with absolute constants,
\[
 \begin{aligned}
   \mathbb E\,\|G(N_X)-G_*\|_1&\ll (\log X)^{-D/(1+D)},\\
   \mathbb E\,\|G(N_X)-G_*\|_\infty&\ll (\log X)^{-1}.
 \end{aligned}                                                   \tag{3}
\]
In particular the entire ranked gap law converges in Wasserstein distance for the \(\ell^1\) metric, not merely in each finite-dimensional distribution. For every fixed real \(\alpha>1\), define
\[
 T_\alpha(n)=\sum_i G_i(n)^\alpha,\qquad
 T_{*,\alpha}=\sum_i G_{*,i}^\alpha .
\]
In the same coupling,
\[
 \mathbb E|T_\alpha(N_X)-T_{*,\alpha}|
   \ll_\alpha (\log X)^{-\min(1,\alpha-1)}.                     \tag{4}
\]
This controls joint laws for any finite list of exponents by summing the errors; all bounded Lipschitz tests of the whole gap profile inherit the rate (3). All fixed mixed nonnegative-integer moments of such power statistics converge with the corresponding minimum rate, since each statistic lies in [0,1]. The quadratic mean transfer itself is already known; (4) is part of the whole-vector comparison.

For comparison, Arratia's *On the central role of scale invariant Poisson processes on (0,∞)*, arXiv:1611.05572, actual §22, pp.16–18, expressly proves convergence of the whole **compact set** \(K_n\) in Hausdorff distance in distribution and observes the contraction from \(\ell^1\) prime masses. That section also records the zero-length/positive-length phase transition at \(\theta=1/\log2\), as well as the supercritical \(L^2\) Bernoulli measure result credited to Peres. We claim neither of these earlier results as new. The new conclusion (3) is a stronger topology on the entire ranked gap partition, supported by a quantitative estimate at small neighborhoods of the limiting null set.

## 2. Deterministic ranked-gap matching

We first prove an estimate for two compact null subsets \(K,L\subset[0,1]\) containing both endpoints. Write \(h=d_H(K,L)\) for their Hausdorff distance and \(K_r=\{x\in[0,1]:\operatorname{dist}(x,K)\le r\}\) for the closed r-neighborhood. Their ranked gap sequences both have total length one. If h=0, the sets agree and there is nothing to prove. For positive h,
\[
 \|\mathfrak g(K)-\mathfrak g(L)\|_1\le4 |K_{2h}|,
 \qquad
 \|\mathfrak g(K)-\mathfrak g(L)\|_\infty\le 6h.
\tag{5}
\]
The constants need not be optimal.

Consider any component \((a,b)\) of the complement of K of length \(b-a>4h\). Its inner open interval \((a+h,b-h)\) is disjoint from L, since a point therein would have distance more than h to K. Therefore it lies in one complementary component \((a',b')\) of L. There exist points of L within h of a and b, by Hausdorff distance and the endpoints in K. Such points lie respectively no farther right than \(a+h\) and no farther left than \(b-h\). Thus \(a'\in[a-h,a+h]\) and \(b'\in[b-h,b+h]\); the endpoints of the component are indeed within h on both sides. In particular its length differs from \(b-a\) by at most \(2h\). Distinct large K gaps map to distinct L gaps: between the two inner open intervals there is a point of K (even if the original gaps share an endpoint), and an L point within h of it separates these intervals. Thus the correspondence is an injection on the finite set of K gaps longer than 4h.

If a component of L has length more than 6h, the symmetric construction gives a K component with length greater than 4h. Its inner interval intersects the original L component: the endpoint errors in the reverse construction are \(\le h\), and after shrinking once more the remaining length is positive. Hence the forward map matches that same L component. Thus unmatched L gaps have length at most 6h, while unmatched K gaps have length at most 4h.

Let \(M\) be the number of matched pairs and \(E\le2hM\) their total absolute length error. The two strips of length h at each end of a large K gap lie in \(K_h\); all such strips have disjoint interiors, so \(2hM\le |K_h|\). The unmatched K gaps have lengths at most 4h, hence each lies entirely in \(K_{2h}\); their total length \(U_K\le |K_{2h}|\). Because the two full sequences each sum to one, the total unmatched L length \(U_L\) is at most \(U_K+E\). Match every remaining gap to zero on the other side (adjoin countably many zeros to both multisets). The resulting sum of absolute matching errors is at most
\[
 E+U_K+U_L\le2E+2U_K\le4|K_{2h}|.
\]
Rearranging both nonnegative multisets in decreasing order cannot increase this sum: for two finite lists this follows by removing inverted matches using the elementary inequality \(|a-c|+|b-d|\le|a-d|+|b-c|\) for \(a\ge b,c\ge d\); for summable infinite lists, approximate by finite lists with arbitrarily small total unmatched tail. This proves the first bound of (5).

For the supremum bound we have also explicitly matched every component longer than 6h on either side, with errors at most 2h and unmatched values at most 6h. Under this matching all absolute errors are at most 6h. Sorted matching cannot worsen the supremum error: if one kth largest value exceeded the other kth largest by more than 6h, its first k values would all have to be matched to values strictly larger than the second kth largest, which has fewer than k such values. This proves the second estimate in (5). The argument uses equality of total lengths only for its first estimate; the coordinatewise estimate remains valid even for non-null compact sets. In particular each ranked length is a continuous real function on compact endpoint sets in the Hausdorff metric. The entire ranked gap vector is Borel measurable into the separable Banach space \(\ell^1\), because its coordinates are measurable and their sum is at most one (the finite-coordinate truncations converge in norm pointwise).

## 3. The PD neighborhood estimate by a Poisson stopping count

The GEM(1) size-biased ordering consists of pieces \(W_j=U_j\prod_{i<j}(1-U_i)\), where the \(U_i\) are independent uniform variables on (0,1). Sorting the pieces produces PD(1). Reordering does not alter the subset-sum compact set, since the total series converges absolutely. Define residuals \(R_m=\prod_{i\le m}(1-U_i)\), with \(R_0=1\). There are at most \(2^m\) partial-sum points from the first m pieces. The whole subset-sum set K is covered by intervals of length \(R_m\) starting at those points. As \(-\log R_m\) is the sum of m independent exponential variables of mean one, the strong law gives \(R_m=e^{-m+o(m)}\) almost surely. Consequently \(|K|\le2^m R_m\to0\) since \(\log2<1\). This also independently verifies that the complement gap lengths sum to one.

Fix \(0<r<1\). Stop at the first \(m\ge1\) for which \(R_m\le r\). Then \(m=N(t)+1\) almost surely, \(t=\log(1/r)>0\), where \(N(t)\) counts arrivals up to t in the unit-rate Poisson process with exponential waiting times. Almost sure equality at a threshold has probability zero, so the inclusive convention has no effect. In particular \(N(t)\) has the exact Poisson law with mean t. Cover K by the \(2^m\) tail intervals above and thicken each by r on both sides. The total length inside [0,1] is at most
\[
 |K_r|\le\min(1,3r\cdot2^m)=\min(1,6r\cdot2^{N(t)}).
\]
For any \(0<s<1\), use \(\min(1,z)\le z^s\) and the exact Poisson generating function to get
\[
 \mathbb E|K_r|\le6^s r^s\exp(t(2^s-1))
              =6^s r^{1+s-2^s}.
\tag{6}
\]
Choose \(s=\log(1/\log2)/\log2\in(0,1)\). It is the unique maximizer of the exponent, by strict concavity, and \(2^s=1/\log2\). This yields
\[
             \mathbb E|K_r|\ll r^D,
 \qquad D=1-(1+\log\log2)/\log2>0 .
\tag{7}
\]
This is an upper estimate only, not an assertion that (7) is the exact asymptotic for the PD neighborhood. The familiar exponent also occurs in the multiplication-table/divisors-in-interval problem, but no first occurrence of that exponent is claimed. The short stopped-cover proof suffices for our quantitative ranked-gap transfer.

## 4. Applying the optimal arithmetic coupling

Haddad and Koukoulopoulos, *On Arratia's coupling and the Dirichlet law for the factors of a random integer*, arXiv:2406.09360v4, September 2025, actual pp.1–2 Theorem 1, https://arxiv.org/pdf/2406.09360v4 ; J. École polytechnique Math. 12 (2025), DOI 10.5802/jep.317, prove a coupling of the uniformly chosen integer \(N_X\) with a PD(1) sequence such that
\[
 \mathbb E\sum_{i\ge1}
             |\log P_i(N_X)-V_i\log X|\ll1 .                  \tag{8}
\]
Here the prime factors are listed in decreasing order **with multiplicity**, appending ones, exactly as required for the set of divisor logarithms. This is their proof of Arratia's optimal-coupling conjecture and is fully prior; no improved prime-factor coupling is asserted here.

For \(n\ge2\), put \(v_i(n)=\log P_i(n)/\log n\). Its subset sums are exactly \(K_n\), including repeated prime factors: independently selecting copies yields each possible exponent from zero up to its multiplicity, and every divisor arises. Since their unnormalized sum is \(\log n\),
\[
   \sum_i\left|v_i(n)-\frac{\log P_i(n)}{\log X}\right|
          =1-\frac{\log n}{\log X}.
\]
The expectation of this nonnegative quantity is \(O(1/\log X)\), because
\(\mathbb E\log(X/N_X)=O(1)\) by the elementary integral bound on \(\sum_{j\le X}\log(X/j)\). The event \(N_X=1\) has probability \(O(1/X)\); its arbitrary convention changes any bounded expectation by at most this. From (8) we therefore obtain
\[
      \mathbb E h\ll1/\log X,
       \qquad h=d_H(K_{N_X},K(V)).
\tag{9}
\]
Indeed for any two nonnegative sequences of sum one, choose the same zero-one coefficients in their subset sums. Each pair of points differs by at most the \(\ell^1\) distance of the sequences, and the same works in reverse; this is Arratia's established compact-set contraction.

Apply (5), with K denoting the limiting PD compact set and L the finite divisor set. The supremum estimate immediately gives the second bound of (3). For the first, use any deterministic \(0<\delta<1/2\). On the event \(h\le\delta\), the first inequality of (5) gives error at most \(4|K_{2\delta}|\); on the complementary event the error is at most 2, since both ranked sequences sum to one. Thus (7), (9) and Markov's inequality give
\[
 \mathbb E\|G(N_X)-G_*\|_1
   \le4\mathbb E|K_{2\delta}|+2\mathbb P(h>\delta)
   \ll \delta^D+\frac1{\delta\log X}.
\]
No independence of the coupling error and the PD set is assumed or needed. Set \(\delta=(\log X)^{-1/(1+D)}\) for all sufficiently large X. Both terms then equal the order in the first assertion of (3), and enlarging the constant covers small X. This proves the full ranked gap law with a quantitative Wasserstein bound.

For power statistics, if x,y∈[0,1] and \(\alpha\ge2\), then \(|x^\alpha-y^\alpha|\le\alpha|x-y|\max(x,y)^{\alpha-1}\le\alpha|x-y|\max(x,y)\). If \(1<\alpha<2\), since \(|x-y|\le\max(x,y)\), the same mean-value inequality implies \(|x^\alpha-y^\alpha|\le\alpha |x-y|^{\alpha-1}\max(x,y)\). Sum these bounds over two mass-one partitions and use \(\sum\max(x_i,y_i)\le2\). This gives the deterministic power comparison
\[
 |\textstyle\sum x_i^\alpha-\sum y_i^\alpha|
     \le2\alpha\|x-y\|_\infty^{\min(1,\alpha-1)}.
\]
Jensen's inequality for that exponent and the supremum bound of (3) yield (4). Products of powers of finitely many statistics in [0,1] obey the corresponding Lipschitz telescoping estimate, proving the mixed-moment conclusion.

## 5. Conditional transfer to prime predecessors from OpenAI family 011

OpenAI's reported theorem *The Poisson–Dirichlet law for prime predecessors*, September 24, 2026, actual direct PDF printed p.3 Theorem 1.1, https://github.com/openai/math/blob/main/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026/paper.pdf, states that for an equally weighted prime \(3\le p\le X\), the decreasing logarithmic prime-factor masses of \(p-1\), including multiplicities and normalized by \(\log(p-1)\), converge in every fixed finite joint distribution to PD(1). This reported prime arithmetic theorem is imported as a hypothesis in the following consequence, not independently reproved or given a quantitative rate here.

**Corollary.** Under that theorem, \(G(p-1)\) converges in distribution to \(G_*\) in \(\ell^1\), for equally weighted primes, through all real \(X\to\infty\). In particular every bounded continuous functional of this entire ranked partition has its same limiting expectation, and all finite joint power-statistic laws and their mixed moments agree in the limit with those for ordinary uniformly sampled integers.

To verify the topology upgrade, let \(W^{(X)}=(W_i^{(X)})\) denote the ranked normalized factor sequence of \(p-1\); it has sum one exactly, as does \(V\). For each fixed \(k\), finite joint convergence gives convergence of the first \(k\) coordinates and hence of the expected sum of these coordinates, all bounded. Thus
\[
 \lim_{X\to\infty}\mathbb E\sum_{i>k} W_i^{(X)}
       =\mathbb E\sum_{i>k}V_i\longrightarrow0\quad(k\to\infty).
\]
For any bounded Lipschitz function on \(\ell^1\), truncate the two sequences after \(k\) coordinates. The expectation changes are bounded by its Lipschitz constant times the corresponding expected tail sums. The truncated expectation converges by the finite joint law, and then the two tail errors tend to zero by the displayed equality. Bounded Lipschitz tests characterize weak convergence on the separable metric space \(\ell^1\), so \(W^{(X)}\Rightarrow V\) there. The subset-sum map is Hausdorff continuous by the contraction in §4. The gap map is \(\ell^1\)-continuous at every compact null endpoint set when the approximating endpoint sets are null, by (5) and continuity from above of the neighborhoods of a closed null set. Our approximants are finite, and the PD limit is null almost surely by §3. Equivalently the continuous mapping theorem can be applied on the subspace of compact null endpoint sets, or by the Skorokhod representation of the \(\ell^1\) convergence of the prime-factor vectors followed by (5) almost surely. This proves the asserted convergence in distribution. The scalar conclusions are bounded continuous functions of the full gap partition, as previously shown. This is a direct probabilistic-geometric transfer of the reported arithmetic theorem, not a new proof of the Ford–Konyagin–Luca conjecture or a finite-error bound for primes.

## 6. Conditional joint law at consecutive integers from OpenAI family 012

We use the specific intermediate result actually stated in OpenAI's reported paper *The joint Dickman law for consecutive integers*, September 24, 2026, direct PDF https://github.com/openai/math/blob/main/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf. Its §1.2, printed p.3, gives the mixed decorrelation for any two phase vectors of prime-factor bin characters. More importantly, its §11.1, printed p.78, explicitly performs finite Fourier inversion and states factorization of limiting expectations of every pair of fixed functions of the two count vectors, with marginal existence from Lemma 2.1. This full bin-count decorrelation, rather than just the headline largest-prime-factor theorem, is the reported analytic input below.

**Corollary.** Conditional on this stated result, the pair \((G(n),G(n+1))\), for a uniform integer \(2\le n\le X\), converges in distribution in \(\ell^1\times\ell^1\) to two independent copies of \(G_*\). Every bounded continuous functional of the pair thus has the corresponding product-model expectation limit. No new arithmetic decorrelation estimate, quantitative rate or first claim of joint prime-factor independence is asserted.

Here is the exact transfer. First let the positive integer scale be \(x\), and choose \(n<x\) uniformly (discarding 1 costs \(O(1/x)\)). For \(m=n,n+1\), define the decreasing list \(v^{(x)}(m)\) of all prime logarithms divided by \(\log x\), padding with zeros. Its sum is \(\log m/\log x\le1\). For each integer \(J\ge2\) the original source counts, with multiplicities, the primes in the bins
\[
       (x^{j/J},x^{(j+1)/J}],\qquad j=1,\ldots,J-1 .
\]
Round each mass in such a bin down to \(j/J\), discard masses \(\le1/J\), and sort this finite list, padding zeros. For each of its first \(k\) coordinates, the resulting deterministic rounded list differs from \(v^{(x)}(m)\) by at most \(1/J\): the rounding is nondecreasing in the original mass, and each discarded mass is at most \(1/J\). The rounded list is a deterministic function of the source's bin-count vector. By the reported bin-count factorization, both such rounded lists converge jointly at fixed J to independent copies of the marginal rounded PD list. To identify that marginal, use the one-variable optimal coupling (8) at a uniformly sampled integer, or ordinary Billingsley's theorem: the grid endpoints have zero probability of carrying a PD atom. For example the GEM stick-breaking coordinates have continuous distributions, and there are countably many; sorting does not change their values. The bin counts are therefore continuous at almost every PD sequence in the \(\ell^1\) topology, since a positive bin cutoff sees only finitely many coordinates and the values stay away from each fixed endpoint. Shifting the integer averaging endpoint by one does not affect the marginal limit.

Now every fixed finite prefix of the true ranked lists at the two sites converges jointly to independent copies of the PD prefix: for any bounded continuous test on \([0,1]^{2k}\), approximate both lists by their grid roundings at \(1/J\) coordinate error, use the factorized finite-grid limit, and then let \(J\to\infty\) using uniform continuity. The same deterministic grid approximation holds on the PD side. Replacing \(\log x\) by each \(\log m\) changes its mass vector by \(\ell^1\) distance \(1-\log m/\log x\), whose expectation is \(O(1/\log x)\) as in §4. The normalized lists now have exact sum one. The finite-prefix-to-\(\ell^1\) argument from §5 applies to the two lists simultaneously, bounding the two truncation errors by the sum of their expected tails; the two limiting PD tails tend to zero. This gives weak convergence of the pair of normalized factor partitions in \(\ell^1\times\ell^1\). Apply the Hausdorff contraction and the ranked-gap continuity (5) to each coordinate, since both limiting subset-sum sets are null almost surely. The two gap functionals of the independent PD sequences remain independent. Taking \(x=\lfloor X\rfloor+1\) and handling the negligible endpoint integer differences gives the claimed law through real X. This argument is qualitative only.

## 7. Exact antecedents and distinctness

* R. Arratia, *On the central role of scale invariant Poisson processes on (0,∞)*, arXiv:1611.05572, §22 pp.16–18, direct https://arxiv.org/pdf/1611.05572 . Theorem 22.2 and the discussion around (22.1) explicitly identify divisor compact-set convergence and the \(\ell^1\)-to-Hausdorff contraction. Problem 22.1 is the older scale-invariant Poisson subset-sum positive-measure phase question, subsequently solved as recorded there; the same discussion credits Peres for supercritical L2 densities. We make no first compact-set or subset-sum phase claim.
* T. Haddad and D. Koukoulopoulos, arXiv:2406.09360v4, actual Theorem 1 pp.1–2, cited in §4. Their exact optimal coupling (8) is the essential arithmetic input, and itself not new here.
* G. Tenenbaum and A. Weingartner's dense-divisor theory gives a limiting distribution for the **largest** log ratio divided by \(\log n\); see Weingartner and Tenenbaum, *An Erdős–Kac theorem for integers with dense divisors*, arXiv:2211.05819, introduction and their cited reference [10]. In particular no first largest-gap scalar law is claimed.
* H. Matsunami, *An Explicit Computer-Assisted Upper Bound for the Quadratic Logarithmic Divisor-Gap Constant*, Hexagon 2611.01270v1, November 28 2026, direct https://hexagonmath.org/pdf/2611.01270v1 . Actual pp.1–2 define the PD subset-sum complementary squared-gap constant and obtain \(c_2<0.248794<1/4\), and the arithmetic mean \(\sum_{n\le x}F_2(n)=c_2 x\log^2x+O(x\log x)\) using the Haddad–Koukoulopoulos coupling. We fully credit that mean coefficient and its transfer. The present theorem controls the **entire** ranked partition in \(\ell^1\) at an explicit rate, which is stronger than convergence of one mean.
* Own related papers, immutable repository commit 37bb485de12a772200df3ae0cc8c354ea0b020d6: `Number-Theory/ErdosTenenbaum-DivisorGapEmpiricalMeasure-TotalVariationLimit-AllConcaveStatistics-20270101/paper.md` (actual abstract and Eq.1: a count-normalized measure \(\tau(n)^{-1}(\delta_\infty+\sum\delta_{\log(d_{i+1}/d_i)})\) on countably many exact unscaled gaps); and `Number-Theory/IvicDeKoninck-ErdosTenenbaum-Balog-AbsoluteDivisorGapMeasure-SingularContinuousDimensionZero-FullSupport-20270101/paper.md` (actual abstract: weighted absolute integer differences \(\sum(d_{i+1}-d_i)^{-s}\delta_{d_{i+1}-d_i}\)). Both distinct from ranking the logarithmic lengths divided by \(\log n\) as a mass-one partition. Their limiting models and normalizations are not those of (1)–(3).

Fresh direct WRS index (14,045 records) and AIRR catalogue (5,366 records), January 2 at 08:07 UTC, broad title-only sweeps across Poisson–Dirichlet, subsum, achievement set, stick-breaking, divisor gap/geometry found unrelated Gibbs-cluster, stick-breaking divergence, and prescribed subsum/achievement-set constructions, with no exact ranked normalized log-divisor gap partition or its quantitative \(\ell^1\) law. The current targeted literature searches located the actual sources above. This is a bounded source audit, not a universal priority assertion.

Discovery independently cold HARD on the complete mathematical core: gap injection and reverse coverage, null total mass, sorted norms, exact Poisson stopping bound and optimized exponent, Markov balancing under arbitrary coupling dependence, prime normalization and power-statistic comparison. The display in §3 explicitly uses multiplication in both minimum bounds. Combinatorics independently cold HARD on the same mathematical core, including the bidirectional large-gap matching, mass balance, stopping-time estimate, and power comparison. Director cold pending.

Final independent Director cold HARD on all 24,864 bytes of the integrated proof, including the quantitative core and both conditional corollaries in §§5–6. Discovery independently cold HARD on the same integrated conditional corollaries: exact mass-one tail upgrade, null-set continuity, actual finite-bin factorization, atom-free grid rounding and renormalization. Actual primary OAI family 011 Theorem 1.1 (printed p. 3) and OAI family 012 §11.1 (printed p. 78, fixed-function joint bin-count factorization) were directly read. These corollaries are conditional on those exact reported source results, not independently established prime-factor arithmetic decorrelation. No mathematical changes after these full cold audits.
