# Erdős–Tenenbaum block Behrend sequences at the critical logarithmic exponent

## Abstract and results

We settle the boundary left out of Tenenbaum's 1996 theorem on Erdős's block sequences. Suppose \(1<c_1\le T_{j+1}/T_j\le c_2<\infty\), and put
\[
 A=\bigcup_{j\ge1} (T_j,(1+\eta_j)T_j]\cap\mathbb N .
\]
For the critical choice \(\eta_j=j^{-\log2}\), the set of integers with a divisor in \(A\) has natural density one. This is true for every sequence of starting points satisfying the indicated two-sided ratio condition, including arbitrary irregular deterministic starting points. More generally, for any fixed \(B\ge0\) and \(b>0\), the conclusion still holds if, eventually,
\[
 \eta_j\ge b\,j^{-\log2}\exp(-B\sqrt{\log(j+1)}).
\tag{1}
\]
In fact infinitely many disjoint prime bands supply squarefree divisors in \(A\) for the finite-dimensional independent prime-divisibility model in the precise density-one sense described below. The proof uses a sparse sequence of disjoint extraordinarily wide log-prime bands. On a band with a positive Gaussian surplus of selected primes, there are more than enough subset products to offset the length of the narrow blocks. The classical prime number theorem with its error term permits simultaneous replacement of the fractional logarithms in each bounded-size coarse bucket by independent uniform variables, with a fine mesh error much smaller than the target block. A two-variable conditional argument controls correlations between any distinct nonempty subset products, including nested subsets, with no periodicity assumption on the block locations. This gives a fixed positive chance of success per independent band and hence natural density one by finite Chinese remainder theory.

This does not give a necessary and sufficient condition for arbitrary sets of integers, which is the larger question in Erdős Problem 691. It completes the critical endpoint of the historical two-sided-ratio block family, in addition to the slightly shorter windows (1).

## 1. Historical source and precise theorem

Let \(M(A)=\{n\ge1:\text{some }a\in A\text{ divides }n\}\), and call \(A\) Behrend if \(M(A)\) has asymptotic density one. Erdős asked for general Behrend criteria and conjectured a threshold for lacunary blocks \((T_j,(1+j^{-\alpha})T_j)\) [1, printed pp.77–78]. The original statement did not put an upper bound on the ratios of consecutive \(T_j\); Tenenbaum [2, Corollary 2] records that Erdős later clarified the intended two-sided ratio bound. In that family Tenenbaum proved that \(A\) is Behrend for \(\alpha<\log2\), and is not Behrend for \(\alpha>\log2\). The critical equality was excluded from Corollary 2. The same source's broader Corollary 1 also excludes its boundary exponent. We do not claim those prior sharp open-range thresholds as new, nor do we claim to decide Corollary 1's general critical regime of unbounded or vanishing logarithmic gaps.

**Theorem 1 (critical endpoint, with fixed Gaussian-scale shortening).** Let \(T_1>1\) and let \(T_j\) be arbitrary positive real numbers with
\[
 0<a\le \log T_{j+1}-\log T_j\le A_0<\infty .
\tag{2}
\]
Let \(\beta=\log2\), and suppose \(\eta_j\ge b\,j^{-\beta}\exp(-B\sqrt{\log(j+1)})\) for all sufficiently large \(j\), for fixed \(b>0\), \(B\ge0\). Then \(M(A)\) has natural density one. More strongly, given any fixed \(P_0\), the union of the multiples of those squarefree members of \(A\) whose prime factors all exceed \(P_0\) has natural density one.

Consequently, by the prior Tenenbaum theorem, for the literal block family \(\eta_j=j^{-\alpha}\) under (2), the complete answer is
\[
  A\ \text{is Behrend}\quad\Longleftrightarrow\quad \alpha\le\log2
       \qquad(\alpha>0).
\tag{3}
\]
At equality this proof uses neither the prior open-range implication nor a limiting argument in \(\alpha\). It is a new direct argument at the exact endpoint. Whether an analogous endpoint holds when the gaps are permitted to vary outside (2), or at narrower windows beyond (1), is not asserted.

All logarithms are natural. To avoid any issue with whether the original intervals include their upper endpoint, we construct divisors lying strictly between both endpoints.

## 2. The logarithmic target intervals

Write \(t_j=\log T_j\) and \(\ell_j=\log(1+\eta_j)\). By (2), for all \(j\ge1\),
\[
 t_1+a(j-1)\le t_j\le t_1+A_0(j-1).
\tag{4}
\]
The lower bound in (1) is a positive quantity tending to zero; thus eventually, using \(\log(1+x)\ge x/2\) for \(0\le x\le1\) and monotonicity of the logarithm,
\[
 \ell_j\ge \frac b2 j^{-\beta}\exp(-B\sqrt{\log(j+1)}).
\tag{5}
\]
We will only use fixed-length subintervals of \((t_j,t_j+\ell_j)\), and so need no upper bound on \(\eta_j\). Fix a constant \(L>2A_0+2\), independent of all later parameters.

Consider logarithmic scales \(U_-\to\infty\) and \(U\to\infty\) temporarily, with \(U>U_-\), both integer multiples of \(L\). Let \(M=\lceil2\log U\rceil\). By (4), there is a fixed \(C_0\ge2\) depending only on \(a,t_1\) such that every index \(j\) with \(t_j\le (M+2)U\) satisfies
\[
 j\le C_0(M+2)U.
\]
Define the integer \(J_*=\lceil C_0(M+2)U\rceil\), and set
\[
 \delta=\frac{b}{100}\,J_*^{-\beta}
                 \exp(-B\sqrt{\log(J_*+1)}).
\tag{6}
\]
For all sufficiently large \(U\), \(\delta<\min(1,a/10)\). For each \(j\) with \(U_- \le t_j\le(M+2)U\), put the small closed interval
\[
 I_j=[t_j+3\delta,t_j+4\delta],\qquad
 I=\bigcup_{U_-\le t_j\le(M+2)U} I_j.
\tag{7}
\]
By (5) and monotonic decrease of the lower-bound function of \(j\), all sufficiently large \(U_-\) ensure the underlying block \((t_j,t_j+\ell_j)\) contains \([t_j+\delta,t_j+6\delta]\) for all indices of (7). In fact \(\ell_j\ge50\delta\). In particular if an approximate log-product belongs to \(I_j\), perturbing it by at most \(\delta\) leaves it strictly in the original log-block.

For every interval \([z,z+L]\) with \(U_-\le z\le MU\) and \(z+L\le(M+1)U\), there is an entire interval \(I_j\) inside \([z,z+L]\). To see this, choose the first \(t_j\ge z\), which for large \(U_-\) exists with \(t_j<z+A_0\) or \(t_j=z\). Then \(t_j+4\delta<z+L\), and the index is included in (7). Therefore its intersection with \(I\) has length at least \(\delta\). Also every interval of length \(L\) on the real line, with no restriction on its location, has intersection with \(I\) of length at most \(C_1\delta\), where one can take
\[
 C_1=2+\lceil(L+1)/a\rceil .
\tag{8}
\]
Indeed the \(t_j\) are separated by at least \(a\), and for an \(I_j\) to intersect an interval of length \(L\), its left endpoint must lie in an interval of length \(L+\delta<L+1\). Counting those endpoints gives (8). These two bounds are the only properties of the target locations used in the probabilistic argument.

## 3. Independent continuous fractional logs: the subset-product lemma

Suppose \(1\le m\le M\) and \(B_1,\dots,B_m\) are any (not necessarily distinct) integer multiples of \(L\) satisfying \(U_-\le B_i\le U-L\). Let \(X_i\) be independent random variables, with \(X_i\) uniform on \([B_i,B_i+L)\). For each nonempty subset \(S\subseteq[m]\), let \(Y_S=\sum_{i\in S}X_i\), and let
\[
 Z=\sum_{\varnothing\ne S\subseteq[m]}1_{\{Y_S\in I\}}.
\]
Uniformly in these coarse buckets and in \(m\),
\[
 \mathbb E Z\ge(2^m-1)\frac{\delta}{L}.
\tag{9}
\]
For a given \(S\), condition on every \(X_i\) except one index in \(S\). The sum \(Y_S\) is then uniform on an interval of length \(L\), whose left endpoint \(z\ge U_-\) and whose right endpoint \(z+L\le mU\le MU\); thus the preceding lower bound from (7) applies. In the same way, the upper bound (8) gives
\[
 \mathbb P(Y_S\in I)\le C_1\delta/L.
\tag{10}
\]

For any two distinct nonempty subsets \(S,T\), we claim
\[
 \mathbb P(Y_S\in I,\ Y_T\in I)\le (C_1\delta/L)^2 .
\tag{11}
\]
There are two cases, which must both be covered.

* If neither subset contains the other, choose \(i\in S\setminus T\), \(j\in T\setminus S\), and condition on every variable except \(X_i,X_j\). The two sums each depend on its own independent variable only, with coefficient one, so the bound follows from (8).
* If, say, \(S\subsetneq T\), choose \(i\in S\) and \(j\in T\setminus S\). Condition on all the other variables. Conditional on \(X_i\), the event for \(T\) has probability at most \(C_1\delta/L\) by integrating \(X_j\), while the event for \(S\) depends only on \(X_i\) and has probability at most \(C_1\delta/L\). Multiplication and integration over \(X_i\) give (11). The case \(T\subsetneq S\) is identical with the labels exchanged.

No independence of the entire subset-sum family is asserted. In particular (11) deals correctly with pairs sharing many factors.

Put \(D=2^m-1\). Counting diagonal and distinct ordered pairs gives
\[
 \mathbb E Z^2\le C_1 D\delta/L+C_1^2D^2\delta^2/L^2.
\]
By Cauchy–Schwarz,
\[
 \mathbb P(Z>0)\ge\frac{(\mathbb E Z)^2}{\mathbb E Z^2}
       \ge\frac1{C_1^2+C_1L/(D\delta)}.
\tag{12}
\]
Hence whenever \(D\delta\to\infty\), for example, the success probability is bounded below by a fixed positive constant depending only on \(a,L\), uniformly over all coarse bucket choices. This lower bound would already suffice if \(D\delta\) were bounded below by a positive constant; we use the stronger diverging surplus.

## 4. Disjoint prime bands with a Gaussian surplus

Choose \(U_0\) to be a large integer multiple of \(L\), and recursively for \(k\ge1\) set
\[
 U_k=L\left\lceil L^{-1}\exp\{(\log U_{k-1})^3\}\right\rceil .
\tag{13}
\]
Use log-prime bands
\[
 \mathcal P_k=\{p\text{ prime}: U_{k-1}\le\log p<U_k\}.
\]
They are finite, disjoint and partition a tail of the primes. In a fixed band write \(U_-=U_{k-1}, U=U_k\), \(u=\log U\), \(u_-=\log U_-\). As \(k\to\infty\),
\[
 u\sim u_-^3,\qquad u_-=o(\sqrt u),\qquad
 \sqrt{U_-}\gg u \quad\hbox{with ratio tending to infinity}.
\tag{14}
\]
The last relation follows from \(\sqrt{U_-}=\exp(u_-/2)\). It is important for the very fine log mesh below. In particular it lets us use the standard zero-free-region prime number theorem, not a prime number theorem in extremely short ordinary intervals close to the square-root length.

For a finite set of primes, the divisibility indicators of an integer sampled with natural density have exactly the independent Bernoulli law with probabilities \(1/p\), by the Chinese remainder theorem. Work in that finite product law on one band. Let \(K\) be the number of selected primes. By Mertens's theorem for primes,
\[
 \lambda=\mathbb E K=\sum_{p\in\mathcal P_k}1/p
                 =\log U-\log U_-+o(1)=u-u_-+o(1).
\tag{15}
\]
Endpoint terms are negligible, and the two Mertens constants cancel. The total variation distance from a Poisson variable with parameter \(\lambda\) is at most \(2\sum_{p\in\mathcal P_k}p^{-2}=o(1)\), by the elementary Poisson approximation for independent Bernoulli variables. One proof couples a Bernoulli variable of parameter \(q\) to the indicator and value of a Poisson variable of mean \(q\); the discrepancy is at most \(2q^2\) using \(1-e^{-q}=q+O(q^2)\) and \(\mathbb P(\mathrm{Pois}(q)\ge2)\le q^2/2\); summing the independent errors proves the claim. The central limit theorem for a Poisson variable with mean \(\lambda\to\infty\) follows directly, for instance from its characteristic function
\(\exp(\lambda(e^{it/\sqrt\lambda}-1-it/\sqrt\lambda))\to e^{-t^2/2}\).
Thus, using \(u_- =o(\sqrt u)\), for any fixed \(c>0\),
\[
 \mathbb P\{\lceil u+c\sqrt u\rceil\le K\le M\}
            \longrightarrow 1-\Phi(c)>0,
 \qquad M=\lceil2u\rceil ,
\tag{16}
\]
where \(\Phi\) is the standard normal distribution function. The upper truncation follows from Chebyshev or the same CLT. Choose a fixed \(c>(B+1)/\beta\). For every \(m\) in the event (16), \(\log(2^m-1)=\beta m+o(1)\) uniformly, and (6) gives
\[
 \begin{aligned}
 \log((2^m-1)\delta)
 &\ge \beta(u+c\sqrt u)-\beta\log J_*
                   -B\sqrt{\log(J_*+1)}+O(1)\\
 &\ge (\beta c-B)\sqrt u - O_{a,b,B}(\log u+1)
       \ \longrightarrow\ +\infty .
 \end{aligned}
\tag{17}
\]
Here \(\log J_*=u+O(\log u)\), so the square root differs from \(\sqrt u\) by \(O((\log u)/\sqrt u)\). The Gaussian surplus in the factor count offsets both the critical window exponent and the fixed additional shortening in (1). This is the reason to use superseparated bands in (13), rather than ordinary equal log bands.

## 5. Coupling the selected prime logarithms to continuous bucket variables

We now justify the continuous model of Section 3 for selected prime divisors without making a continuous total-variation assertion about a discrete prime support.

### 5.1 Exact conditional law and removal of repeated labels

Given \(K=m\), the law of its unordered \(m\)-element set of primes is proportional to
\[
 \prod_{p\text{ selected}} \frac{1/p}{1-1/p}
       =\prod_{p\text{ selected}}\frac1{p-1}.
\tag{18}
\]
This follows by factoring out the fixed \(\prod_{p\in\mathcal P_k}(1-1/p)\) from the independent probability of each selected set. Randomly order this set uniformly. Equation (18) is then precisely the joint law of \(m\) iid samples from the probability distribution
\[
 q_p=\frac{1/(p-1)}{\sum_{q\in\mathcal P_k}1/(q-1)}
\tag{19}
\]
conditioned on no repeated label. The probability of a repetition in the unconditional iid sample is at most
\[
 \binom m2\sum_p q_p^2\le M^2\max_p q_p
 \ll M^2 e^{-U_-}/\lambda=o(1),
\tag{20}
\]
uniformly for \(m\le M\). The denominator in (19) equals \(\lambda+O(\sum p^{-2})\). Conditioning on an event of probability \(1-o(1)\) changes the probability of any event by \(o(1)\), uniformly. Thus we may first work with the iid sample and then impose distinctness at a uniform \(o(1)\) cost; no use of independent labels after conditioning is made without this correction.

### 5.2 Exact prime-bucket estimates

Partition the band interval \([U_-,U)\) into coarse buckets \([v,v+L)\) where \(v\) runs over multiples of \(L\); both endpoints of the band were aligned in (13), so no incomplete coarse bucket is present. Set \(N_h=\lceil100LM/\delta\rceil\) and \(h=L/N_h\). Then
\[
       \delta/(200M)\le h\le\delta/(100M)
\tag{21}
\]
for all sufficiently large \(k\), and every coarse bucket has exactly \(N_h\) half-open fine cells of length \(h\). In particular \(\log(1/h)=O_{a,b,B}(u)\), by (6).

We use the classical prime number theorem with the de la Vallée-Poussin error in the form
\[
 \pi(x)=\operatorname{Li}(x)+O(x e^{-c_2\sqrt{\log x}})
              \qquad(x\ge3)
\tag{22}
\]
for an absolute \(c_2>0\), and the usual summation by parts. Applied to any half-open log interval \([w,w+h')\) with \(U_-\le w\), \(w+h'\le U\) and \(0<h'\le L\), (22) gives
\[
 \sum_{\substack{p\\w\le\log p<w+h'}}\frac1{p-1}
    =\int_w^{w+h'}\frac{dt}{t}
                    +O_L(e^{-c_3\sqrt{U_-}}),
\tag{23}
\]
for some absolute \(c_3>0\) (the implied constant can depend on the fixed \(L\)). Indeed for weights \(1/p\), partial summation on \([e^w,e^{w+h'})\) gives main integral \(\int dx/(x\log x)\) and two endpoint errors of size \(O(e^{-c_2\sqrt w})\) plus an error integral bounded by \(O_L(e^{-c_2\sqrt w})\). The correction between weights \(1/(p-1)\) and \(1/p\) is at most \(\sum_{n\ge e^{U_-}}1/[n(n-1)]=O(e^{-U_-})\). Exact inclusion or exclusion of a prime at a real endpoint changes the sum by at most \(O(e^{-U_-})\), so the half-open convention is legitimate even in the unlikely endpoint coincidence. The uniform error of (23) therefore holds for every fine and coarse bucket, without any restriction on congruence classes.

For a coarse bucket beginning at \(v\), integrals over its fine cells have value \(h/v\,(1+O(L/U_-))\); the integral over the whole bucket has value \(L/v\,(1+O(L/U_-))\). The relative error in (23) on any fine cell is at most a constant times
\[
 \frac{U}{h}\,e^{-c_3\sqrt{U_-}}.
\]
This also bounds the coarse relative error (since \(h\le L\)), and tends to zero by (14),(21). Even after multiplication by \(M\sim2u\) the expression tends to zero. The same is true of \(ML/U_-\). Consequently, uniformly over all coarse buckets, the \(N_h\)-point conditional distribution of the fine-cell index under (19) differs from the uniform \(N_h\)-point law by total variation at most
\[
 \varepsilon_k=O_L\left(\frac{L}{U_-}
                    +\frac{U}{h}e^{-c_3\sqrt{U_-}}\right),
 \qquad M\varepsilon_k\to0.
\tag{24}
\]
The relative estimate is uniform cell by cell, so summing their absolute errors over the total of \(N_h\) cells costs at most the same relative error, not an extra factor \(N_h\). In particular every coarse bucket has positive probability for all sufficiently large \(k\), since the estimate for its full length has relative error \(o(1)\).

### 5.3 Uniform coupling conditional on all coarse buckets

For the \(m\) unconditional iid samples from (19), condition on their coarse buckets \(B_1,\ldots,B_m\), where \(B_i\) denotes the lower endpoint. The remaining fine indices are independent with the conditional distributions in (24). For each label couple its fine index to a uniform fine index with mismatch probability at most \(\varepsilon_k\); such a coupling is the standard matching of the overlapping atom probabilities of two finite distributions. Make these couplings independently for the \(m\) labels conditional on the coarse buckets. Given the uniform fine index, choose a continuous point \(X_i\) uniformly in that fine cell, independently. Conditional on the coarse buckets, these \(X_i\) are independent uniforms on \([B_i,B_i+L)\). With probability at least \(1-m\varepsilon_k=1-o(1)\), every actual sample \(p_i\) and its coupled continuous point have the same fine-cell index, so
\[
 |\log p_i-X_i|\le h\quad(1\le i\le m),\qquad
 \left|\sum_{i\in S}\log p_i-Y_S\right|\le mh\le\delta/100
                              \quad(S\subseteq[m]).
\tag{25}
\]
This controls **all** subset sums simultaneously on a single coupling event; no exponential union bound over the subsets is needed. The conditional statement holds uniformly over every possible assignment of the coarse buckets.

When the event \(Z>0\) of Section 3 occurs and the coupling event holds, at least one nonempty subset \(S\) has \(Y_S\in I_j\) for an index in (7). By (25) and the margin following (7), \(\log \prod_{i\in S}p_i\) lies strictly in \((t_j,t_j+\ell_j)\). Hence its integer product belongs to \(A\).

Combine (12),(17),(24)–(25), first conditional on the coarse buckets and then averaging over them. For every \(m\) in (16), the unconditional iid sample yields some such product with probability at least \(c_4-o(1)\), where one may take \(c_4=1/(2C_1^2)>0\) for all large \(k\). Imposing distinctness via (20) preserves a fixed positive lower bound, uniformly in \(m\). The product is then squarefree and made entirely of primes in the selected set. By (18), it is a divisor of the integer in the finite prime-divisibility model.

Finally (16) shows that for each sufficiently late band the probability that **some squarefree product of its selected primes belongs to \(A\)** is at least a constant \(\rho>0\) depending only on the fixed parameters. This estimate is for every sufficiently late band; it is not an average over the sequence of starting points \(T_j\), nor over the choice of band index.

## 6. Finite CRT conclusion and natural density

For each band let \(\mathcal E_k\) be the event that some squarefree product of its selected primes, nonempty, lies in one of the original blocks of \(A\). This is an event determined by the divisibility indicators for the finite set \(\mathcal P_k\) alone. In the independent product law its probability is at least \(\rho\) for all sufficiently large \(k\), as proved above. Events from distinct bands are independent because the prime sets are disjoint. One can reason entirely with finite products: fix any \(P_0\), start sufficiently late that every prime in the band exceeds \(P_0\) and that the stated bound applies, and take \(s\) successive bands. The event of at least one success then has probability at least
\[
             1-(1-\rho)^s.
\tag{26}
\]
For any fixed finite collection of bands this probability is exactly the natural density of the same event on positive integers, by the Chinese remainder theorem on their finite product of distinct primes. This assertion needs no limit theorem for a growing modulus: the bands are fixed before taking the natural density, and the event is periodic with that finite product as a period. Every success gives an actual squarefree divisor of the integer, belonging to \(A\) and with all prime factors exceeding \(P_0\). Therefore the lower natural density of the multiples of all such members of \(A\) is at least (26) for every \(s\). Letting \(s\to\infty\) proves its natural density equals one. This establishes Theorem 1 including its tail statement. No appeal to a converse between lower density and logarithmic density is needed, nor is there an assumption that a uniformly sampled finite integer has independent divisibility indicators for all primes up to a growing cutoff.

An additional formulation follows from the same argument: for every fixed positive integer \(s_0\), almost every integer has at least \(s_0\) pairwise coprime squarefree divisors in \(A\), all above any fixed prime-factor cutoff. Indeed success events in disjoint bands supply pairwise coprime divisors greater than one. For arbitrarily many fixed sufficiently late bands, the product-law number of successes stochastically dominates a binomial variable with parameters the number of bands and \(\rho\) (couple each independent Bernoulli event to a uniform variable). The probability of fewer than \(s_0\) tends to zero as the number of bands grows. Apply the same finite CRT argument to the lower natural density. This makes explicit the sense in which there are arbitrarily many disjoint-band witnesses, without claiming a quantitative rate in the sample bound for fixed \(P_0\) and \(s_0\).

## 7. Prior credit and exact bounds of the claim

The larger Problem 691 asks for necessary and sufficient conditions on arbitrary \(A\) for \(M(A)\) to have density one. No general answer is claimed. The special block-family threshold in the intended two-sided-ratio setting is Tenenbaum's Corollary 2, and here only the critical case and fixed additional Gaussian-scale shortening are new. The new proof uses the conditional independent prime-label law and an elementary two-variable continuous subset-sum second moment after a fine logarithmic bucket coupling. There is no conjectural prime input. In particular (22) is sufficiently strong for (24) because the lower end of a band on the log-prime scale is itself much larger than every polynomial in \(\log U\). A generic assertion of equidistribution of divisors at the critical scale is neither cited nor assumed.

[1] P. Erdős, *Some unconventional problems in number theory*, Astérisque 61 (1979), 73–82, actual primary scan https://www.renyi.hu/~p_erdos/1979-21.pdf (PDF pp.5–6, printed pp.77–78, directly read the block example and threshold discussion). The live explanatory Problem 691 page is https://www.erdosproblems.com/691, which records the two-sided correction and the strict inequalities of Tenenbaum's threshold. We use the original citation for the question, not the website as a theorem.

[2] G. Tenenbaum, *On block Behrend sequences*, Mathematical Proceedings of the Cambridge Philosophical Society 120 (1996), 355–367, DOI https://doi.org/10.1017/S0305004100074910 ; author-hosted primary PDF https://tenenb.perso.math.cnrs.fr/PPP/BlockBehrend.pdf . Corollary 2 gives the exact strict two-sided threshold \(\log2\) and excludes equality; Corollary 1 concerns more general power-law logarithmic gap and width profiles. The publisher record and indexed original text were checked, as well as the author's later survey *Some of Erdős' unconventional problems in number theory, thirty-four years later*, author-hosted PDF https://tenenb.perso.math.cnrs.fr/PPP/Erdos-100.pdf (printed p.16), which restates the strict threshold and the historical correction. The direct author PDF fetch itself was not accessible in the present environment; we do not claim a line-by-line audit of its proof, and do not use that proof except as the cited open-range threshold.

[3] R. R. Hall and G. Tenenbaum, *On Behrend sequences*, Mathematical Proceedings of the Cambridge Philosophical Society 112 (1992), 467–482, DOI https://doi.org/10.1017/S0305004100071140 . Earlier criteria for other block families and the critical constant \(1-\log2\) in their necessary condition; cited by [2].

[4] G. Tenenbaum, *Uniform distribution on divisors and Behrend sequences*, L'Enseignement Mathématique 42 (1996), 153–197, actual indexed author primary PDF https://tenenb.perso.math.cnrs.fr/PPP/Udd%2BBehrend.pdf (Section 2, equations (2.17)–(2.18), explicitly distinguishes the unresolved critical equality in its related divisor-discrepancy family), and *Ensembles de multiples de suites finies*, Discrete Mathematics 200 (1999), 181–203. Earlier divisor distribution and finite pseudo-Behrend thresholds involving \((\log N)^{\log2}\) and Gaussian-scale fluctuations. No first divisor-distribution or Gaussian factor-count statement is claimed. The present explicit critical result is for arbitrary bounded-ratio deterministic block placements, proved through conditional independent finite-band labels rather than assuming a divisor uniformity theorem.

[5] The classical Mertens prime reciprocal theorem, prime number theorem with de la Vallée-Poussin error, elementary Poisson approximation and CLT, and the Chinese remainder theorem are the standard analytic and probabilistic ingredients; standard references include Montgomery and Vaughan, *Multiplicative Number Theory I: Classical Theory*, Cambridge University Press (2007), Chapter 6, for the prime number theorem and zero-free region. Their statements in the exact forms needed are displayed in (15),(22) and the elementary derivations following each.

Recent December 3, 2026 work under the title *Erdős Problem 691: A Density-One Criterion for Prime-Block Windows with Bounded Omissions*, actual DOI https://doi.org/10.5281/zenodo.24803109, treats generator sets formed by one prime from each of disjoint prime blocks with fixed-count omissions, not the numerical consecutive-integer intervals or their critical exponent. Howe, Huffman, Kohlmeyer and Kruer, *A divisor-closed criterion for Behrend sequences*, Hexagon 2611.00747v1 (November 11, 2026), actual full six-page primary https://hexagonmath.org/pdf/2611.00747v1, Theorem 1.1 gives a general necessary and sufficient criterion in terms of intersection with every admissible divisor-closed prime-block family; its Definition 1.2 and finite CRT/Davenport–Erdős transfer are directly checked and credited. It does not state or evaluate the critical numerical block endpoint considered here. The existing own packet `Number-Theory/ErdosBehrend-DavenportErdos-JansonParkVondrak-BoundedOmegaMultiples-ExactSummableDivisorCoverCriterion-20270101/paper.md` at canonical immutable commit 1390e1357fbf21833d3f692bb8c21c24495ad36a was directly inspected: Theorems 1–3 concern arbitrary bounded-\(\Omega\) summable core-cover criteria and a counterexample to that characterization at unbounded rank, not numerical block sequences. No overlap of the present theorem. 

Current targeted exact searches for the critical boundary \(\alpha=\log2\) returned [2], the related Tenenbaum literature, and the distinct recent antecedents above, no exact affirmative endpoint. Fresh canonical own recursive tree at 1390e1357fbf21833d3f692bb8c21c24495ad36a was screened independently by the director for the broad Behrend/critical block aliases; only the explicitly credited distinct own packet matched. Live WRS 14,045 and AIRR 5,298 entries on January 1, 2027 near 23:50 UTC returned no relevant exact match (AIRR six unrelated Behrend combinatorics/Steinitz aliases, WRS zero). Root, combinatorics and discovery independently reconstructed the entirety of the 26,399-byte mathematical manuscript, checking especially the varying prime counts, fine PNT mesh error, conditional distinct odds, both nested and nonnested subset correlation, arbitrary deterministic target locations, and finite CRT natural-density order of limits. All three internal cold audits found no gap. Subsequent source edits only clarified citations and prior scope. These are scoped internal verification receipts, not peer review or a claim to first general Behrend criterion.
