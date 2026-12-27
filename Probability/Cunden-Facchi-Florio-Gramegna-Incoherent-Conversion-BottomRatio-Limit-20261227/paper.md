# Exact limiting incoherent conversion probability: all lower-tail regularly varying populations

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional.

## 1. Source and prior scope

F. D. Cunden, P. Facchi, G. Florio, G. Gramegna, *Generic aspects of the resource theory of quantum coherence*, Phys. Rev. A103, 022401 (2021), DOI10.1103/PhysRevA.103.022401, arXiv:2010.06533v3 https://arxiv.org/pdf/2010.06533, printed p6 Eqs (29)–(30) explicitly conjecture the distributional limit of optimal IO conversion probability between two independent Haar pure states through two independent rate-one Poisson arrival sequences, with infimum over ratios of their lower partial sums. Their Theorem3 already proves ordinary incomparability of two uniform simplex vectors with probability tending to one; no novelty claim on this qualitative result. Their Theorem2 establishes the bottom-sum ratio formula for optimal conversion; this is prior. Its extension to Dirichlet and general normalized iid coordinates is a mathematical probability result, not a claim that these alternative distributions are Haar.

Mandatory direct later prior: Jain, Kwan and Michelen, *Entangled states are typically incomparable*, arXiv:2406.03335, https://arxiv.org/pdf/2406.03335, published CMP2026 DOI10.1007/s00220-026-05711-4, Theorem1.1 proves Nielsen's incomparable-Wishart conjecture, Thm1.2 quantitative uniform-simplex comparability bound and Thm1.3 non-square Wishart conversion probability convergence to one. Their §3 also uses the exact exponential-order-statistic representation to estimate integrated random-walk persistence; credit this classical representation and use. These are not the Eq29–30 lower-sum limit for independent uniform simplex vectors. Cunden, Czartowski, Gramegna and de Oliveira Junior arXiv:2410.23196v3, Lett. Math. Phys.115(2025)79 DOI10.1007/s11005-025-01968-3, Thm4.2 proves the **opposite** top-sum ratio tends to one; Remark4 explicitly distinguishes the converse lower-sum ratio, which is the present target. Thm4.4 exact UT unsorted ratio is a different ordering. Neither claims the proposition here for arbitrary lower-tail regularly varying populations. The original authors' arXiv1910.04646 concerns fixed-trace Wishart, not normalized iid entries. Their exact square Wishart hard-edge ratio conjecture and the near-square transition are not solved here.

Searches for exact source ID 2010.06533, bottom-sum, Cunden Facchi Florio Gramegna, 2410.23196 on live repository returned no matching files immediately before freezing. Conventional exact source/recent-title and direct later papers checked, no exact lower-tail normalized-iid limit identified beyond the original conjecture. Priority remains provisional; no claim of a new general Rényi representation or regular variation theorem.

## 2. Main theorem

Let \(A\) be a strictly positive random variable with finite positive mean. Assume its lower-tail distribution \(F(x)=P(A\le x)\) is regularly varying at \(0+\) with index \(\alpha>0\) (in particular F is positive at arbitrarily small positive x and \(F(cx)/F(x)\to c^\alpha\) for every c>0). Atoms away from zero are allowed; no upper-tail smoothness or additional moment assumption. Its generalized quantile \(Q(t)=\inf\{x:F(x)\ge t\}\) is then regularly varying at0 of index \(r=1/\alpha\). This is the standard asymptotic inversion theorem for monotone regular variation, including generalized inverses. For each n form independent samples A_1,...,A_n and A'_1,...,A'_n, and normalize by their respective totals:
\[
 X_i=A_i/\sum_j A_j,\qquad Y_i=A'_i/\sum_j A'_j.
\]
Write ascending order statistics \(X_{(1)}\le\cdots\le X_{(n)}\) and likewise Y. Define the optimal bottom-sum ratio
\[
 \Pi_n=\min_{1\le k\le n}\frac{\sum_{j=1}^kX_{(j)}}{\sum_{j=1}^kY_{(j)}}.
\]
For uniform simplex data this is exactly the source Theorem2 optimal IO success probability (up to swapping X,Y, irrelevant for independent identical distributions).

Let \(E_i,E'_i\) be independent unit exponentials and \(V_j=\sum_{i=1}^jE_i,\ V_j'=\sum_{i=1}^jE'_i\). Then
\[
 \Pi_n \ \Rightarrow\ \Pi_\alpha
 :=\inf_{k\ge1}\frac{\sum_{j=1}^k V_j^r}{\sum_{j=1}^k(V'_j)^r}.            \tag{1}
\]
The limit depends on the original distribution only via its lower-tail index, not its coefficient, slowly varying factor or upper tail. It lies strictly between zero and one a.s., has no atoms, has full support on [0,1] (every open subinterval of (0,1) has positive mass), and all nonnegative moments of \(\Pi_n\) converge to the corresponding limiting moments. Consequently the CDF convergence in (1) holds at every real threshold, and is uniform over real thresholds (continuous limiting CDF).

For every symmetric Dirichlet distribution \({\rm Dir}(\alpha,\ldots,\alpha)\) the normalized iid representation is Gamma(shape \(\alpha\), scale 1), whose lower-tail index is α. Thus (1) covers every fixed α>0 including Haar pure-state coherence α=1, where \(r=1\) and (1) is precisely source Eqs (29)–(30). The real Haar analogue α=1/2 corresponds to \(r=2\). No assertion for varying α with n or dependent coordinates.

## 3. Quantile coupling and control of the minimization over all ranks

Use the classical Rényi representation of uniform order statistics: for every n, \((V_j/V_{n+1})_{j=1}^n\) has the distribution of the ascending n uniform observations. This follows by changing from independent exponential spacings to their proportions, which are uniform on the n-dimensional simplex, then taking partial sums. Thus use a common triangular coupling of ascending *unnormalized* A-order statistics
\[
 Z_{j,n}=Q(V_j/V_{n+1}),\qquad
 Z'_{j,n}=Q(V'_j/V'_{n+1}),\quad 1\le j\le n.
\]
They are ordered and each full pair has exactly the required law. Even if original F has atoms, generalized quantile maps uniforms to F and preserves the ordering. Write \(B_{k,n}=\sum_{j=1}^k Z_{j,n}\), \(B'_{k,n}\) similarly, and \(P_{k,n}=B_{k,n}/B'_{k,n}\). The desired normalized partial-sum ratio is \((B'_{n,n}/B_{n,n})P_{k,n}\). Since the law of \(B_{n,n}\) is the sum of n iid A, by the ordinary integrable LLN \(B_{n,n}/n\to EA\) in probability under this coupling, and likewise the independent primed sample; their ratio tends to one. No almost-sure claim for triangular totals is required.

For each fixed j, the a.s. SLLN \(V_{n+1}/n\to1\) and uniform convergence of regularly varying quantile ratios on compact positive multipliers give
\[
 \frac{Z_{j,n}}{Q(1/n)}\to V_j^r \quad\text{a.s.},
 \qquad
 \frac{Z'_{j,n}}{Q(1/n)}\to(V'_j)^r.
\]
Consequently all fixed-rank ratios \(P_{k,n}\to P_k=\sum_{j\le k}V_j^r/\sum_{j\le k}(V'_j)^r\) a.s. This alone is not enough to pass to the infimum; the following uniform lower-rank estimate closes the gap.

Fix a small \(\eta>0\) and choose \(\theta>0\) such that \(t^r\in[1-\eta/4,1+\eta/4]\) for \(t\in[1-\theta,1+\theta]\). By the regular variation uniform convergence theorem, there is fixed \(\delta>0\) such that for \(0<u,v\le 2\delta\) with \(u/v\in[1-\theta,1+\theta]\), \(Q(u)/Q(v)\in[1-\eta/2,1+\eta/2]\). Make δ<1/4. By the a.s. SLLN applied to the two exponential sequences, there is a finite random integer J such that for all j≥J and all sufficiently large n,
\[
 \frac{V_j/V_{n+1}}{V'_j/V'_{n+1}}\in[1-\theta,1+\theta].
\]
This uses the product of two factors each arbitrarily close to one, one uniformly over j≥J, the other as n→∞. Also \(V_j/V_{n+1}\le2\delta\) and primed likewise for all j≤δn eventually: monotonicity and SLLN at floor(δn) suffice. Thus for \(J\le j\le\delta n\), coordinate ratios lie between \(1-\eta/2\) and \(1+\eta/2\) a.s. eventually.

Because Z and Z' are nondecreasing and positive, for k≥J,
\[
 \sum_{j=J}^{k} Z_{j,n}\ge(1-(J-1)/k)\,B_{k,n}
\]
and similarly primed. Hence for \(K\le k\le\delta n\) with K large compared to J/η, the ratio \(P_{k,n}\) lies between \(1-\eta\) and \(1+\eta\), enlarging K or reducing η at the outset if necessary. Indeed the ratio of suffix sums lies between \(1-\eta/2,1+\eta/2\), and passing to full totals incurs at most each factor \(1-(J-1)/k\) and its reciprocal. For every probability tolerance \(\zeta>0\), choose deterministic K so \(P(J>\eta K/10)<\zeta\). The remaining random eventual-n threshold causes probability error tending to zero. We obtain
\[
 \lim_{K\to\infty}\limsup_{n\to\infty}
  P\!\left(\max_{K\le k\le\delta n}|P_{k,n}-1|>\eta\right)=0. \tag{2}
\]

For all larger ranks \(k\ge\delta n\), use the ordinary uniform empirical Lorenz-sum approximation for an integrable positive law:
\[
 \sup_{0\le t\le1}\left|
      n^{-1}B_{\lfloor nt\rfloor,n}-\int_0^t Q(u)du
      \right|\ \to0\quad\text{in probability},
\]
and likewise primed. For a proof truncate A at M. The empirical quantiles for the truncated iid law converge pointwise a.e. to true quantiles by Glivenko–Cantelli and monotone inversion, and are bounded by M, yielding L1 convergence (a.s. in an ordinary nested iid construction, hence in probability in our distributionally equivalent coupling). The truncation error for the empirical integrated quantile is bounded by \(n^{-1}\sum(A_i-M)_+\), whose expectation is \(E(A-M)_+\to0\); the deterministic quantile tail has exactly that integral. This proves uniform approximation for all t with k rounding, since the integrated true quantile is uniformly continuous and the step empirical quantile integral exactly gives the sums at t=k/n. The integral up to δ is positive, giving uniform ratios near one for k≥δn in probability. Combined with (2), and the normalizing total ratio tending to one,
\[
 \lim_{K\to\infty}\limsup_{n\to\infty}
 P\left(\max_{K\le k\le n}
 \left|\frac{\sum_{j\le k}X_{(j)}}{\sum_{j\le k}Y_{(j)}}-1\right|>\eta\right)=0.    \tag{3}
\]

The limiting ratios themselves tend to one a.s., since \(V_j/j,V'_j/j\to1\) and weighted sums of \(j^r\) diverge. Thus \(\inf_{k\ge1}P_k\le1\). For each fixed K, the minimum over first K normalized finite-n ratios converges in probability to \(\min_{k\le K}P_k\) under the coupling. Use (3) to compare full min with \(\min(1,\min_{k\le K}P_{k,n}\cdot B'_{n,n}/B_{n,n})\), which differs by at most η unless the event in (3) occurs. Let n→∞ then K→∞ and η→0. This proves (1), indeed convergence in probability under this coupling. It does not rely on assuming the global minimizer has a bounded deterministic rank. Boundedness 0≤Π_n≤1 follows from rank n ratio=1; it gives convergence of all positive moments.

## 4. Limit has no atom at 1: weighted integrated random-walk oscillations

Because \(P_k\to1\) and all finite P_k are strictly positive, the infimum is strictly positive a.s. If the infimum is less than 1, it is attained at some finite k, and each finite \(P_k\) has an atomless law: conditional on all exponentials except numerator E_1, its numerator is a strictly increasing continuous function, denominator fixed positive. It remains to prove that the infimum is less than 1 a.s. for every r>0, not just r=1 (source comparability theorem).

Set \(D_k=\sum_{j\le k}(V_j^r-(V'_j)^r)\). We have the CLT
\[
 k^{-r-1/2}D_k \ \Rightarrow\
 N\!\left(0,\ 2\int_0^1(1-x^r)^2dx\right).             \tag{4}
\]
Indeed on the event that \(V_j/j,V'_j/j\in[1/2,2]\) for all j≥J, Taylor's theorem for \(x^r\) at j gives
\[
 V_j^r=j^r+rj^{r-1}(V_j-j)+O_r\bigl(j^{r-2}(V_j-j)^2\bigr)
\]
and the analogous primed bound, including r=1 exact. The event probability tends to one as deterministic J→∞ by SLLN. For the remainders summed over \(J\le j\le k\), their expected dominating sum is \(O_r(\sum j^{r-2}j)=O_r(k^r)\) because Var(V_j)=j and mean j. Markov makes this \(o_P(k^{r+1/2})\). Contributions j<J are finite random variables for J fixed, negligible. The linear term is exactly
\[
 \sum_{i=1}^k w_{i,k}(E_i-E_i'),\qquad
 w_{i,k}=r\sum_{j=i}^k j^{r-1}.
\]
For any x∈(0,1], \(w_{\lceil kx\rceil,k}/k^r\to1-x^r\) by Riemann summation. Uniform bound \(0\le w_{i,k}\le C_r k^r\) holds since r>0. Hence \(\sum_i w_{i,k}^2/k^{2r+1}\to\int_0^1(1-x^r)^2dx>0\) by dominated convergence for step functions. The independent centered increments have variance 2 and finite second moment. Lindeberg condition follows from maximal weight divided by root total variance \(O(k^{-1/2})\), using uniformity of their common squared tail. This proves (4).

Fix c>0. The event \(\liminf_{k\to\infty} D_k/k^{r+1/2}\le-c\) is a tail event up to null sets: changing finitely many exponentials changes V_j,V'_j by bounded constants for all large j. On their a.s. SLLN event these changes alter \(V_j^r\) by \(O(j^{r-1})\) via the mean-value theorem, and alter D_k by \(O(k^r)\), giving unchanged liminf. Formally for each J replace the first J increments by deterministic positive constants; the resulting liminf is a measurable function of later increments and a.s. equal to the original; completed tail sigma-field or independence then gives Kolmogorov zero-one. The event has positive probability because by (4) the limsup-event of \(D_k/k^{r+1/2}<-2c\) has probability at least the limsup of individual negative-tail probabilities, strictly positive. Hence the liminf event has probability one. In particular some D_k<0 a.s., so Π_α<1. Now finite attainment and countable union of atomless events rule out atoms anywhere. Uniform convergence of distribution functions follows from ordinary weak convergence to a continuous CDF.

## 5. Full support and exact small-success power law

For any \(0<p<q<1\), choose \(p<p'<q'<q\), put \(c=(p')^{1/r}<1\) and \(d=(q')^{1/r}>c\). The random walk with increments \(E_i-cE'_i\) has positive drift and its future infimum over positive integer times is finite a.s. (SLLN). Choose L>0 large enough that this future infimum is >−L with strictly positive probability. Independently choose E'_1 large and E_1 in \((cE'_1+L,dE'_1)\), a positive-probability region in the exponential pair. Then \(V_j>cV'_j\) for all j with positive probability, so every P_k>p' and their infimum ≥p'; meanwhile P_1<q'. Hence \(P(p<\Pi_\alpha<q)>0\). This proves full support (including both endpoints of the closed support, though no masses at them).

There is also an exact lower-tail exponent and leading constant:
\[
 P(\Pi_\alpha\le p)=p^\alpha+O_\alpha(p^{2\alpha}),\qquad p\downarrow0.     \tag{5}
\]
The first rank alone gives \(P(P_1\le p)=P(E_1\le p^{1/r}E'_1)=p^{1/r}/(1+p^{1/r})\). For k≥3 let m=ceil(k/2). Monotonicity implies
\[
 \sum_{j\le k}V_j^r\ge(k/2)V_m^r,\qquad
 \sum_{j\le k}(V'_j)^r\le k(V'_k)^r.
\]
Then \(P_k\le p\) implies \(V_m\le (2p)^{1/r}V'_k\). The variables here are independent Gamma(m),Gamma(k) respectively. The Gamma(m) CDF at t is at most \(t^m/m!\) (drop e^-x in its density integration). Thus for a>0,
\[
 P(V_m\le aV'_k)\le a^m\,\frac{\Gamma(k+m)}{\Gamma(k)m!}
 =a^m\binom{k+m-1}{m}\le(3e a)^m,
\]
using \(k/m\le2\). Since m≥2 for k≥3 and at most two k share each m, the sum of these bounds with \(a=(2p)^{1/r}\) over all k≥3 is \(O_\alpha(p^{2/r})\). For k=2 directly \(P_2\le p\) implies \(V_2\le(2p)^{1/r}V'_2\), also \(O_\alpha(p^{2/r})\). A union bound for k≥2 and expansion of the first-rank probability prove (5). No independence of the events across ranks is needed. This lower-tail asymptotic is for the limiting law, not uniform in joint n,p limits.

## 6. Certified finite-rank approximation away from unit threshold

For each \(\eta\in(0,1)\), there are constants \(C,c>0\) depending only on η,r such that, for \(p\le1-\eta\) and all integers K≥1,
\[
 0\le P(\Pi_\alpha\le p)
   -P\left(\min_{1\le k\le K}P_k\le p\right)
 \le C e^{-cK}.                                      \tag{6}
\]
Choose fixed small δ,θ>0 so \((1-\delta)((1-\theta)/(1+\theta))^r>1-\eta\). Let \(J_K=\max(1,\lfloor\delta K\rfloor)\). On the event \((1-\theta)j\le V_j,V'_j\le(1+\theta)j\) for every j≥J_K, all \(k>K\) satisfy
\[
 P_k\ge \frac{\sum_{j=J_K}^k V_j^r}{\sum_{j=1}^k(V'_j)^r}
 \ge \left(\frac{1-\theta}{1+\theta}\right)^r
        \left(1-\frac{J_K-1}{k}\right)
 >1-\eta.
\]
Here the second inequality uses monotonicity of primed sequence as in Section3, not independence. Chernoff bounds from the exponential mgf \(E e^{tE}=1/(1-t)\) for t<1 yield \(P(|V_j-j|>\theta j)\le2 e^{-c_\theta j}\), and likewise prime. Union over all j≥J_K bounds failure by \(C_\theta e^{-c_\theta J_K}\le C e^{-cK}\) after constant adjustment. If Π_α≤p≤1−η then it is attained at finite rank, so the only omitted occurrence is some k>K. This proves (6). In particular finite-dimensional integral calculations or simulation of the first K exponential pairs have a rigorously bounded rank-truncation error for any fixed threshold below one. Sampling errors, if simulation used, are separate and are not treated as exact.

This resolves the precise Eq29–30 conjecture under its original uniform simplex distribution and supplies the all-fixed-α/regularly varying extension, atom-free law, sharp lower-tail leading constant and quantitative rank truncation. No claim of new ordinary comparability exponent, Wishart rate or operational protocol. Independent review required before any publication.
