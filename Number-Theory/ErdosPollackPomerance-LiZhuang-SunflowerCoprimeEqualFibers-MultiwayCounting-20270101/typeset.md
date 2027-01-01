# Multiway coprime coincidences of divisor sums and totients via sunflowers

Blake Stone — January 1, 2027

## Abstract

Erdős asked how frequently pairs of coprime integers have the same sum of divisors. Pollack–Pomerance obtained a power lower bound, and Li–Zhuang (2026) derive the optimal logarithmic exponent from the reported small-prime-factor theorem for shifted primes. We extend their pair-stripping argument to every fixed number of **mutually coprime** squarefree integers, using the modern sunflower lemma and its elementary counting amplification. For every fixed r≥2, the number of such r-sets below x with one common sum of divisors is at least x^{(1−15/(32√e))r−o(1)} unconditionally, and x^{r−o(1)} under the reported OpenAI smooth shifted-prime input. The same conclusions hold for equality of Euler totients. The examples can be chosen arbitrarily close multiplicatively, near x on a logarithmic scale, with the same number of distinct prime factors. We also prove that a single fiber contains a pairwise coprime family of size at least (log x)^{32√e/15−1−o(1)} unconditionally, and larger than any fixed power of log x under the stronger input. The r=2 sum-of-divisors result and the analytic and combinatorial ingredients are all credited. Our new point is multiway coincidence, not a new proof of the analytic shifted-prime or sunflower theorems.

## 1. Definitions, background and statements

For a positive integer n, write
\[
 \sigma(n)=\sum_{d\mid n}d,\qquad
 \varphi(n)=n\prod_{p\mid n}(1-1/p).
\]
For f either of these two multiplicative functions, an f-coincidence r-set is a set of r distinct integers a_i≥2 such that all f(a_i) are equal and gcd(a_i,a_j)=1 for every distinct pair. In what follows all a_i are squarefree. Put
\[
 H_{f,r}(x)=\#\{2\le a_1<\cdots<a_r<x:
 \ \text{each }a_i\text{ squarefree},\
 \gcd(a_i,a_j)=1\ (i<j),\
 f(a_1)=\cdots=f(a_r)\}.
\]
This generalizes the coprime equal-sigma pair problem of Erdős, apart from the added squarefree and harmless ≥2 constraints. Erdős's historical question is in *Remarks on number theory II: Some problems on the sigma function*, Acta Arith. 5 (1959), 171–177, DOI 10.4064/aa-5-2-171-177, and the exponent-two conjecture is in *Remarks on some problems in number theory*, Math. Balkanica 4 (1974), 197–202, pp. 201–202; now Erdős Problem 824. Pollack and Pomerance, *Some problems of Erdős on the sum-of-divisors function*, Trans. Amer. Math. Soc. Ser. B 3 (2016), 1–26, §6, [author PDF](https://math.dartmouth.edu/~carlp/btran10.pdf), gave a power lower bound h(x)>x^{1.4} using smooth shifted primes, including the essential cancellation of the common factor of a pair.

Li and Zhuang, *Coprime pairs with equal sum of divisors, assuming smooth shifted primes*, [arXiv:2610.15674v1](https://arxiv.org/pdf/2610.15674v1), October 11, 2026, Definition 1.2, Theorems 1.3, 1.4, Corollary 1.5 and §3, give the optimal exponent two for squarefree coprime pairs under the reported OpenAI smooth-successor-prime estimate. They explicitly credit Pollack–Pomerance and the earlier argument of Erdős. Their §4 formalizes the conditional counting implication; the originating analytic estimates are not independently verified there. We use their arithmetic architecture, but for three or more integers merely removing an ordinary common gcd is not sufficient to ensure pairwise coprimality: the pairwise intersections can differ. Sunflowers supply the exact common-intersection property. The two analytic regimes below are stated separately.

Set \(\delta_*=15/(32\sqrt e)=0.2843\ldots\).

**Theorem A (unconditional).** For every fixed integer r≥2 and every ε>0, for all sufficiently large real x,
\[
 H_{f,r}(x)>x^{r(1-\delta_*)-\epsilon}.
 \tag{1}
\]
The counted tuples may moreover be required to have equally many distinct prime factors, and for any fixed \(\eta>0\) to satisfy \(a_i\ge x^{1-\eta}\) for all i, while
\[
 \frac{\max_i a_i}{\min_i a_i}\le1+(\log x)^{-A}
 \tag{2}
\]
for any fixed \(0<A<1/\delta_*-1\). Here all parameters are fixed before x varies. In particular the multiway logarithmic lower exponent retains the full factor r times the known smooth-prime exponent. The r=2 sigma specialization is already obtainable by Pollack–Pomerance's pair argument with Lichtman's improved analytic exponent, as explicitly noted by Li–Zhuang. We claim no new result for that specialization.

**Theorem B (conditional optimal exponent).** Assume the reported OpenAI smooth prime predecessor theorem in Section 2 and its successor version as stated by Li–Zhuang (both for each fixed smoothness exponent). Then for f=σ and separately f=φ, each fixed r≥2 and each ε>0,
\[
 H_{f,r}(x)>x^{r-\epsilon}
\tag{3}
\]
for all sufficiently large x. Thus \(H_{f,r}(x)=x^{r-o(1)}\). The additional requirements in (2) can now be imposed for **every fixed** A>0 and every fixed η>0, with equally many prime factors and \(a_i\ge x^{1-\eta}\) as in Theorem A. The exponent is optimal at this scale by the trivial upper bound \(H_{f,r}(x)\le x^r\). This is a higher-order strengthening of the existing pair result, not a first resolution of Erdős 824 or a claim about ordinary asymptotic density. Equal f-values are asserted separately for the two functions, not simultaneously.

**Theorem C (large coprime subfamilies in individual fibers).** For \(f=\sigma,\varphi\), let
\[
 M_f(x)=\max\{|A|: A\subseteq[2,x)\cap\mathbb Z
 \text{ is a pairwise coprime squarefree set and }f
 \text{ is constant on } A\}.
\]
Unconditionally, for every fixed \(0<A<1/\delta_*-1\) and all sufficiently large x,
\[
 M_f(x)\ge \lfloor(\log x)^A\rfloor.
 \tag{4}
\]
Under the conditional inputs of Theorem B this holds for every fixed A>0. In both cases the family can have the same number of prime divisors in each member, and its maximum and minimum differ multiplicatively by at most \(1+(\log x)^{-A}\) in (4). This statement concerns a coprime subfamily within a single fiber, rather than the full fiber size, which was the subject of Erdős's 1935 conjecture and the September 2026 OpenAI resolution for Euler totients. We do not claim an upper exponent in (4).

These statements follow from one more flexible proposition: if for some fixed \(0<\delta<1\) and either sign \(s=\pm1\), for every large y there are \(y^{1-o(1)}\) primes in \((y,5y]\) with \(P^+(p+s)\le y^\delta\), then for \(f(p)=p+s\) (the corresponding φ or σ), every \(1<B<1/\delta\) gives an exponent \(r(1-1/B)\) in (1) and the exponent up to B−1 in (2), (4), permitting an arbitrarily small fixed loss in each. Here \(P^+(n)\) is the largest prime factor, with \(P^+(1)=1\). The proof below will give exact quantifiers.

## 2. Existing analytic and combinatorial inputs

1. **Unconditional shifted primes.** Jared Duker Lichtman, *Primes in arithmetic progressions to large moduli, and shifted primes without large prime factors*, [arXiv:2211.09641v1](https://arxiv.org/pdf/2211.09641v1), Theorem 1.1, equation (1.1), actual p. 1, states that for every fixed nonzero integer a and \(\delta>15/(32\sqrt e)\), there exists C>1 such that
\[
 \#\{y<p\le2y:p\text{ prime},\ P^+(p-a)\le y^\delta\}
 \gg_{a,\delta} y/(\log y)^C.
\tag{5}
\]
This works for both \(a=1\) and \(a=-1\), and implies the prime supply above in each sign separately. The known totient-fiber Corollary 1.3 is not a statement about coprime subfamilies.

2. **Reported stronger prime supply.** OpenAI, *Weighted dilation graphs, smooth shifted primes and totient fibers*, September 24, 2026, Theorems 1.1–1.2, [primary manuscript](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026/paper.pdf), (the exact commit cited by Li–Zhuang, independently fetched), claims that for every fixed \(0<\delta<1/4\),
\[
 \#\{2y<p\le5y:p\text{ prime},\ P^+(p-1)\le y^\delta\}
 \ge y^{1-o(1)}.
\tag{6}
\]
Li–Zhuang's Theorem 1.4 and §2 inspect the sign replacement in that argument and derive the corresponding bound for \(P^+(p+1)\) among primes \(2y-2<p\le5y\), assuming the originating proof correct. For large y these primes all exceed y. Thus both reported estimates have the requisite support \((y,5y]\). Our Theorem B and conditional part of C use (6) and its successor counterpart exactly as external hypotheses; no independent verification of the originating analytic proof is claimed.

3. **Unconditional modern sunflower theorem.** Tolson Bell, Suchakree Chueluecha and Lutz Warnke, *Note on Sunflowers*, Discrete Mathematics 344 (2021), 112367, DOI 10.1016/j.disc.2021.112367, [arXiv:2009.09327v2](https://arxiv.org/pdf/2009.09327v2), Theorem 1, actual p. 1, gives an absolute constant C≥4 such that any family of at least \((Cr\log k)^k\) distinct k-element sets, integers r,k≥2, contains r distinct members whose pairwise intersections all coincide. This is the refinement of the Alweiss–Lovett–Wu–Zhang and Rao/Tao results from 2019–2020. The unconditional input (not the newer reported complete sunflower conjecture) suffices.

## 3. Prime-product family and entropy of the outputs

Fix \(\delta\in(0,1)\), a sign s, and assume the prime supply in Section 1 for that sign. Fix \(B\) with \(1<B<1/\delta\). Let \(x\to\infty\), set
\[
 L=\log x,\quad y=L^B,\quad
 k=\left\lfloor\frac{L}{\log(5y+1)}\right\rfloor,\quad
 \mathcal P=\{p\text{ prime}: y<p\le5y,\ P^+(p+s)\le y^\delta\},\quad M=|\mathcal P|.
\]
All logarithms are natural. Then \(M=y^{1+o(1)}\) since the assumed lower bound is \(y^{1-o(1)}\) and the trivial upper bound is 5y. Therefore \(M/k\to\infty\),
\[
 k=(1+o(1))\frac{L}{B\log L},\qquad \log k=(1+o(1))\log L.
\tag{7}
\]
For each k-element subset \(S\) of \(\mathcal P\), define \(a(S)=\prod_{p\in S}p\). These integers are distinct, squarefree, greater than one, and strictly less than x since \(p\le5y<5y+1\). Their f-values are \(f(a(S))=\prod_{p\in S}(p+s)\), positive integers at most x, each supported on primes at most \(y^\delta=L^{B\delta}\). Let
\[
 N=\binom{M}{k},\qquad
 U=\#\{1\le v\le x:P^+(v)\le L^{B\delta}\}.
\]
The inequalities \((M/k)^k\le\binom Mk\le(eM/k)^k\) give
\[
 \log N=(1-1/B+o(1))L.
\tag{8}
\]
Each small prime in an integer counted by U has exponent at most \(L/\log2\), and there are at most \(L^{B\delta}\) possible such primes. Hence
\[
 U\le(1+L/\log2)^{\lfloor L^{B\delta}\rfloor},
 \qquad\log U=o(L),
\tag{9}
\]
where the last step uses the strict inequality Bδ<1. This is the same output-entropy mechanism used for pairs by the cited authors.

Partition the k-subsets by equal value \(v=f(a(S))\), and write \(\mathcal F_v\) for a fiber with size \(n_v\). Then \(\sum_v n_v=N\), with at most U nonempty fibers.

## 4. Counting multiway sunflowers within fibers

Now fix an integer r≥2 independently of x. For all large x, k≥2. Let
\[
 D=\max\{2r,\lceil(Cr\log k)^k\rceil\}.
\]
By Section 2, every family of D distinct k-subsets has an r-sunflower; and \(\log D=O_r(k\log\log(k+2))=o(L)\). Discard fibers of size below D; the number of discarded sets is at most UD=x^{o(1)}, which is o(N) by (8). Hence the remaining fibers contain a total ≥N/2 sets.

Within a remaining fiber of size n≥D, let Z be the number of **unordered** r-element subfamilies that are sunflowers. Count the pairs consisting of a D-element subfamily and an r-sunflower it contains. Every D-element subfamily contains at least one. Every one of the Z sunflowers is contained in exactly \(\binom{n-r}{D-r}\) such subfamilies. Therefore
\[
 Z\ge\frac{\binom nD}{\binom{n-r}{D-r}}
   =\frac{\binom nr}{\binom Dr}
   \ge\left(\frac n{2D}\right)^r,
\tag{10}
\]
where n≥D≥2r implies \(n-r+1\ge n/2\), and compare the descending products. Summing over the remaining fibers and using the power-mean inequality gives at least
\[
 Z_{\rm total}\ge
 \frac{(N/2)^r}{(2D)^r U^{r-1}}
 =N^r\exp(-o(L))
\tag{11}
\]
distinct unordered r-sunflowers, each all of whose sets have one f-value. The equality in (11) is a logarithmic-scale lower estimate, not an assertion of an exact count. We have not assumed that a random r-tuple is a sunflower, nor that its pairwise intersections become equal by ordinary gcd stripping.

We next limit the size of the common core. Let \(0<b<1/2\) be fixed and \(t=\lceil bk\rceil\). In the entire family of N k-subsets, the number of ordered pairs with at least t shared elements is at most
\[
 N\binom{k}{t}\binom{M-t}{k-t}
 \ \le\
 N^2\, 2^k
 \left(\frac{k}{M-k+1}\right)^t.
\tag{12}
\]
To justify the first inequality, choose the first k-subset, choose t of its members required in the second, and choose the other k−t members from the remaining M−t primes; overcounting is harmless. For the second, the ratio of binomial coefficients \(\binom{M-t}{k-t}/\binom Mk =\prod_{j=0}^{t-1}(k-j)/(M-j)\) is at most \((k/(M-k+1))^t\). By (7), (8) and \(M=y^{1+o(1)}\), the logarithm of the multiplying factor \(2^k(k/(M-k+1))^t\) equals
\[
 -b(1-1/B+o(1))L+o(L).
\tag{13}
\]
This tends to minus infinity at linear rate in L. In particular for some c_b>0 it is at most \(-c_b L\) for all sufficiently large x.

The number of unordered r-sunflowers (whether or not in a fiber) with core size at least t is no larger than the number of ordered r-tuples of k-subsets with a pair sharing ≥t elements. By choosing that pair of positions, applying (12) and counting the other positions freely, this is at most \(\binom r2 N^r e^{-c_b L}\). It is negligible compared to (11), since r,b,B were fixed and D,U have logarithm o(L). Thus at least
\[
 N^r\exp(-o(L))
\tag{14}
\]
unordered r-sunflowers within single fibers have common core K of size less than t.

## 5. Exact common-core cancellation and size of the output family

For each sunflower \(S_1,\ldots,S_r\) counted in (14), put
\[
 g=\prod_{p\in K}p,\qquad u_i=a(S_i)/g
 =\prod_{p\in S_i\setminus K}p.
\]
The distinct petal sets \(S_i\setminus K\) are pairwise disjoint and all of size \(k-|K|\), which is positive because \(t\le k\) and \(|K|<t\). Thus the \(u_i\) are distinct squarefree integers ≥2, pairwise coprime, and all satisfy \(u_i<x\). They share the same number of prime factors. And \(g\) is coprime to each \(u_i\), so exact multiplicativity gives \(f(a(S_i))=f(g)f(u_i)\). The factor f(g) is positive, hence equal f-values for the originals imply exactly equal f-values for all the petals. Unlike an arbitrary r-tuple, no separate pairwise gcd removal is performed: the sunflower property is what makes this cancellation simultaneous.

Since \(|K|\le t-1<bk\) and all primes are below 5y+1,
\[
 g\le(5y+1)^{bk}\le x^b.
\tag{15}
\]
Given an unordered output r-set \(\{u_1,\ldots,u_r\}\) and g, the original unordered r-set of integers is uniquely \(\{gu_1,\ldots,gu_r\}\), and unique prime factorization recovers the sets. Thus every output r-set has at most \(\lfloor x^b\rfloor\) preimages in (14). Sorting it into increasing order does not introduce any multiplicity. From (8), (14) and (15),
\[
 H_{f,r}(x)\ge N^r x^{-b}\exp(-o(L))
 =x^{r(1-1/B)-b-o(1)}.
\tag{16}
\]
Here N is as in Section 3 and all parameters fixed. This proves the announced exponent statement for the abstract prime supply: b can be arbitrarily small independently of x.

We have two useful refinements for the very same counted family. First, each petal has at least \(k-t+1>(1-b)k\) distinct primes above y. Hence
\[
 u_i\ge y^{(1-b)k}=x^{1-b-o(1)}
\tag{17}
\]
by (7); choosing b<η/2 proves the stated \(u_i\ge x^{1-\eta}\) requirement for sufficiently large x. Secondly, for every such u_i,
\[
 \left|\log\frac{f(u_i)}{u_i}\right|
 =\left|\sum_{p\mid u_i}\log(1+s/p)\right|
 \le 2k/y
\tag{18}
\]
for large y, using p>y≥2. When f(u_i) is the same for all i, subtracting these inequalities yields
\[
 \frac{\max_i u_i}{\min_i u_i}
 \le \exp(4k/y)
 =1+O\left(\frac{L^{1-B}}{\log L}\right).
\tag{19}
\]
For any fixed A<B−1 this is at most \(1+L^{-A}\) for all sufficiently large x. This ratio control uses actual prime sizes, not a heuristic density of collisions near the diagonal. Finally, the same family may satisfy both (17) and (19) simultaneously, since b can be chosen small and B independently fixed.

To deduce Theorem A choose \(\delta>\delta_*\) sufficiently close to \(\delta_*\), and \(B<1/\delta\) sufficiently close to \(1/\delta_*\), so that \(A<B-1\) and \(r(1-1/B)>r(1-\delta_*)-\epsilon/3\). Then choose b<min(η/2,ε/3,1/2) and take x large. Equation (16) gives the strict desired inequality. This is legitimate even when ε or η is arbitrarily small because the parameters are fixed before x grows. Theorem B follows the same way with arbitrarily large fixed B and then fixed \(\delta<1/B\) (also <1/4); choose greater than A+1 and r/B<ε/3. The sign-specific supplies (5) or (6) establish the corresponding conclusions separately.

## 6. Growing coprime family inside one fiber

For this second conclusion, fix \(0<A<B-1\), and now let
\[
 R=\lfloor L^A\rfloor.
\]
This grows with x, unlike r in the counting result. The Bell–Chueluecha–Warnke estimate used here has one absolute constant for **all** R,k≥2, not merely constants depending on a fixed number of petals. A largest fiber \(\mathcal F_v\) from Section 3 has size ≥N/U, whose logarithm is \((1-1/B+o(1))L\). Its sunflower threshold is
\[
 \log\bigl((CR\log k)^k\bigr)
 = k\bigl(\log C+\log R+\log\log k\bigr)
 =(A/B+o(1))L.
\tag{20}
\]
Since A<B−1, the first exponent is strictly greater. Thus for every sufficiently large x the largest fiber contains an R-sunflower. Removing its common core exactly as in Section 5 yields R pairwise coprime positive squarefree integers with equal f-values. Their petal sets are nonempty: k-element members of a sunflower are distinct, so their pairwise common intersection cannot have size k. Each petal therefore gives a distinct integer ≥2, and every original product was <x, so the same strict bound holds after removal. Every petal has exactly k−|K| prime factors. Although no small-core or near-x conclusion is asserted for this growing family, all primes exceed y, so the ratio estimate (19) (using only the upper bound k on each petal size) remains valid. This proves the flexible version of Theorem C, including the ratio ≤1+L^{-A} for this choice. Select \(\delta>\delta_*\), \(B<1/\delta\) sufficiently close to \(1/\delta_*\) to get any A<1/δ*−1, or use arbitrary large B under the stronger supply. The fixed-r sunflower supersaturation estimate was not used with r varying.

## 7. Scope and direct ancestry

The arithmetic setup and pair stripping in Sections 3 and 5 are the direct established method of Erdős, Pollack–Pomerance and Li–Zhuang; the r=2 result of Li–Zhuang already has the conditional exponent two, with a formalized implication from smooth successors. The only new ingredient in the present extension is combinatorial: counting r-sunflowers inside equal-value fibers, excluding large cores by the original pair-overlap estimate, and using the simultaneous common core to obtain pairwise coprime petals. The modern sunflower theorem already supplies the dimension-dependent threshold, and its growing-petal uniformity yields Section 6. This is not a first proof of that theorem. The older unconditional Lichtman prime estimate, and the reported stronger OpenAI–Li–Zhuang prime estimate, give two distinct arithmetic scopes. No unpublished analytic estimate or separately unproved sunflower conjecture is used in the unconditional results. The upper count in the conditional result is the trivial \(x^r\); neither a precise constant nor a nontrivial density limit is asserted. The results for sigma and phi are separate, and no asymptotic assertion about the largest coprime family beyond the lower bound (4) is made.
