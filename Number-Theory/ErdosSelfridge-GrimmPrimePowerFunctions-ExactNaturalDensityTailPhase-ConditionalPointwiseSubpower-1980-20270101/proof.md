# Prime-power Grimm functions: sharp natural-density tails and a conditional subpower upper bound for Erdős's 1980 question

January 1, 2027

## Abstract

Erdős's 1980 survey (printed pp. 7, 9–10) introduced seven prime-square analogues of the Grimm prime-factor window functions, noted that their natural-density laws exist, and asked whether the largest window length in the first of these functions is eventually smaller than every positive power of its starting point. We give an explicit common product-probability model for all seven functions and determine the first two terms of their logarithmic upper-tail asymptotics. Six functions have tail \(\exp(-K\log K-2K\log\log K+O(K))\); the strictly increasing largest-square-factor function instead has tail \(\exp(-2K\log K-2K\log\log K+O(K))\). For every fixed exponent \(h\ge2\), the corresponding prime-\(h\)-th-power functions have respective coefficients \((h-1,h)\) and \((h,h)\). These distribution theorems are unconditional. Separately, the fixed-divisor specialization of the reported moving-binary-form radical inequality in OpenAI's December 11, 2026 abc manuscript implies the pointwise subpower upper bound asked for on p. 10, simultaneously for all seven functions and every fixed \(h\ge2\). That implication is conditional on the stated radical inequality and does not establish Erdős's stronger polylogarithmic conjecture. A separate deterministic CRT construction supplies the conjectured lower coefficient 1/2 for all six unordered square-prime functions simultaneously; for the strictly ordered function it yields only the coefficient 1/4.

## 1. Source, definitions and main results

The actual source is P. Erdős, *Problems and results in number theory and graph theory*, Proceedings Ninth Manitoba Conference on Numerical Mathematics and Computing (1979), Congressus Numerantium (1980), printed pp. 3–21. The author's direct scan https://users.renyi.hu/~p_erdos/1980-30.pdf was inspected, including physical PDF pages 5, 7 and 8 (printed pp. 7, 9 and 10). On p. 7 the unmodified functions \(f_0,\ldots,f_5\) are defined using distinct prime divisors of a consecutive product, first failure, systems of distinct prime representatives, and largest prime factors; pp. 9–10 add \(f_6\), the length of a strictly increasing run of largest prime factors. Page 10 explicitly replaces each prime \(p\) by \(p^2\) and defines \(f_0^*(n)\) as the largest length with at least that many distinct prime-square divisors in the product. It notes existence of the limiting densities for all seven functions, and records the lower bound \((1/2+o(1))\log n/\log\log n\) for infinitely many \(n\) for the first function. (The numerator \(1\) and denominator \(2\) in this coefficient are clear in the actual page image.) It asks for the same lower bound for the other modifications, and, separately, asks for the pointwise upper bound \(f_0^*(n)<n^\epsilon\) for all sufficiently large \(n\), with a stronger guess of polylogarithmic growth. We do not claim the latter conjecture.

Fix an integer \(h\ge2\). For positive integers \(n\) and \(k\ge1\), define
\[
 V_h(n,k)=\#\{p\text{ prime}:p^h\mid \prod_{j=1}^k(n+j)\}.
\]
This definition is product divisibility, not necessarily the occurrence of \(p^h\) inside a single member of the product. Define
\[
 Q_h(m)=\max(\{p^h:p^h\mid m,\ p\text{ prime}\}\cup\{0\}).
\]
A missing prime power is recorded by 0. We use the literal prime-power substitution, so inequalities refer to the value \(p^h\), not the base \(p\). In the two order functions requiring distinct or increasing greatest prime powers, one can either allow a missing value 0 once, or require every value positive. We take the latter convention unless explicitly indicated. Both give exactly the conclusions below; the proof explains the optional missing-value variant. There is no ambiguity for \(f_0^*\), the primary pointwise question.

Let \(F_{i,h}(n)\) denote the following lengths:
- \(F_{0,h}\) is the maximum of \(\{0\}\cup\{k\ge1:V_h(n,k)\ge k\}\).
- \(F_{1,h}\) is the largest \(k\ge0\) for which \(V_h(n,j)\ge j\) for all \(1\le j\le k\). In Erdős's first-failure description the failing count is then \(V_h(n,k+1)=k\), since the count is nondecreasing.
- \(F_{2,h}\) is the largest \(k\ge0\) for which the \(k\) integers \(n+1,\ldots,n+k\) have distinct prime representatives \(p_j\) satisfying \(p_j^h\mid n+j\).
- \(F_{3,h}\) is the largest \(k\ge0\) for which \(Q_h(n+j)>0\), \(1\le j\le k\), are all distinct.
- \(F_{4,h}\) is the largest \(k\ge0\) with \(Q_h(n+j)\ge j\) for \(1\le j\le k\).
- \(F_{5,h}\) is the largest \(k\ge0\) with \(Q_h(n+j)\ge k\) for \(1\le j\le k\).
- \(F_{6,h}\) is the largest \(k\ge0\) with \(0<Q_h(n+1)<\cdots<Q_h(n+k)\).

In particular \(F_{0,2}=f_0^*\) in the actual printed question. The remaining six are explicit interpretations of its prime-square replacement; both threshold conventions \(p^h\ge j,k\) and \(p\ge j,k\) work for our theorem. The latter just imposes stronger thresholds without affecting our lower event.

Write \(\log\) for the natural logarithm. For an event \(E\) on positive integers write its natural density \(d(E)=\lim_{X\to\infty}X^{-1}\#\{1\le n\le X:E(n)\}\) when defined.

**Theorem 1 (unconditional).** For every fixed integer \(h\ge2\) the seven variables have a joint limiting probability distribution in ordinary natural density. For \(K\to\infty\), uniformly in the finitely many indicated indices,
\[
 \boxed{\displaystyle \log d(F_{i,h}\ge K)=-(h-1)K\log K-hK\log\log K+O_h(K),\quad 0\le i\le5,} \tag{1}
\]
whereas
\[
 \boxed{\displaystyle \log d(F_{6,h}\ge K)=-hK\log K-hK\log\log K+O_h(K).} \tag{2}
\]
All constants may depend on \(h\). The joint distribution has an explicit independent-prime description in §2; in particular (1)–(2) concern the actual natural densities, not a random-prime heuristic. Every displayed tail is positive. This sharp logarithmic large-deviation distinction between ordered and unordered representatives is the new unconditional claim. Existence of the individual \(h=2\) densities is explicitly credited to Erdős.

**Theorem 2 (conditional pointwise theorem).** Assume the following fixed-divisor polynomial radical inequality:
\[
 \log \operatorname{rad}\!\left(\prod_{j=1}^L(m+j)\right)
 \ \ge\ (L-1-\eta)\log m-C_{L,\eta}\quad(m\ge1), \tag{R}
\]
for every fixed integer \(L\ge2\) and every fixed \(\eta>0\), with finite constants depending only on these fixed parameters. Then
\[
 \boxed{\displaystyle F_{i,h}(n)=n^{o(1)} \text{ in the upper-bound sense: for every }\delta>0,\quad F_{i,h}(n)<n^\delta\quad(n\ge n_0(h,\delta)),\quad 0\le i\le6.} \tag{3}
\]
Here and below \(n^{o(1)}\) is not asserted as a two-sided growth asymptotic; the variables can be zero. Assumption (R) is a classical fixed-polynomial consequence of ordinary abc, via the usual polynomial-radical inequality; §5 directly verifies it from Theorem B (moving binary forms) in the reported OpenAI December 2026 abc manuscript, without needing any uniformity in growing degree. Thus (3) gives a conditional affirmative answer to the exact weaker upper question on Erdős's p. 10, not to the stronger polylogarithmic bound.

## 2. Deterministic and probability preliminaries; passage to natural density

For every prime \(p\), choose \(R_p\) independently uniformly in \(\mathbb Z/p^h\mathbb Z\). For each positive integer \(j\), interpret the valuation of the formal variable at site \(j\), capped at \(h\), as the largest \(a\in\{0,\ldots,h\}\) such that \(R_p+j\equiv0\pmod{p^a}\). Define \(\mathcal V_h(k)\) by counting primes whose capped valuations summed over \(1\le j\le k\) reach \(h\). Define \(\mathcal Q_h(j)\) by the largest \(p^h\) for which the corresponding residue plus \(j\) is zero modulo \(p^h\), or zero if there is no such prime. Define \(\mathcal F_{i,h}\) by the same formulas as \(F_{i,h}\), now on this single infinite product of residue spaces. All finite-coordinate distributions of the integer model coincide in the limit with those of the independent model by the Chinese remainder theorem. We will justify the passage to infinite prime and window cutoffs.

The following observation is central. If \(p>k\), it can divide at most one of \(n+1,\ldots,n+k\), since otherwise it divides a nonzero difference smaller than \(p\). Thus for \(p>k\),
\[
 p^h\mid\prod_{j=1}^k(n+j)\quad\Longleftrightarrow\quad p^h\mid n+j\text{ for some }1\le j\le k. \tag{4}
\]
The same conclusion holds in the residue model, where it has probability precisely \(k/p^h\): the \(k\) residues \(-1,\ldots,-k\) modulo \(p^h\) are distinct. Different primes give independent events, and conditional on a hit its site is uniform on these \(k\) positions. In particular for a fixed \(k\), the expected number of hits from primes greater than \(k\) is finite. The first Borel–Cantelli lemma or just the finite expected count implies that it is almost surely finite. Taking a countable union over \(k\) gives well-defined finite values \(\mathcal V_h(k)\) and \(\mathcal Q_h(j)\) for all fixed windows and sites.

For a qualifying length \(k\), any of the seven tests needs at least \(k-1\) distinct primes in the consecutive product. For \(F_{0,h}\) this is part of its definition and even gives \(k\); the first-failure and distinct-representative tests also require \(k\). Distinct greatest factors and increasing greatest factors give the same count, or at least \(k-1\) if one missing value is allowed. For the \(F_{4,h}\) test, suppose positions \(i<j\) used the same greatest power \(p^h\). Then \(p^h\ge j\) and \(p^h\mid j-i\), a contradiction. The \(F_{5,h}\) test is stronger and similarly gives distinctness. Thus all tests need at least \(k-\pi(k)-1\) primes \(p>k\) hit as in (4). The optional \(−1\) covers both conventions at once, and has no effect on any asymptotic.

An elementary deterministic bound on all such qualifying lengths for integers is
\[
 k\le C_h+(n+k)^{1/h},\quad\text{and in particular }k\ll_h\sqrt n+1. \tag{5}
\]
Indeed, for all sufficiently large \(k\) we have \(k-\pi(k)-1>0\). A required prime \(p>k\) must then obey \(p^h\le n+k\). This gives \(k<(n+k)^{1/h}\) when \(k\) exceeds that fixed small threshold. Since \(h\ge2\), this implies \(k^2<n+k\), hence \(k<\sqrt n+1\); the fixed threshold may be absorbed in (5). In particular every length is finite for the integer variables.

### 2.1. Uniform tail control before taking the density limit

Fix a large integer \(T\). We bound the density upper limit of integers with *any* qualifying length \(k\ge T\), allowing any of the seven tests. Split the possible lengths into dyadic intervals \(K\le k<2K\) with \(K=2^sT\), \(s\ge0\). For one such interval, at most \(\pi(2K)\) of the necessary \(k-1\) distinct primes are at most \(2K\). Hence at least \(K-\pi(2K)-1\ge K/2\) primes \(p>2K\) must have \(p^h\mid n+j\) for some \(1\le j\le2K\). For \(1\le n\le X\), all these primes are at most \((X+2K)^{1/h}\). Averaging their count over \(1\le n\le X\) and summing over the \(2K\) positions gives at most
\[
 2K\sum_{p>2K}p^{-h}+\frac{2K}{X}\pi((X+2K)^{1/h}).
\]
Indeed each divisibility event holds on one residue class and contributes at most \(X/p^h+1\) integers. Markov's inequality, with threshold \(K/2\), bounds the proportion in this dyadic interval by
\[
 O_h(K^{1-h}/\log K)+O\bigl(X^{-1}\pi((X+2K)^{1/h})\bigr). \tag{6}
\]
We used the standard bound \(\sum_{p>u}p^{-h}\ll_h u^{1-h}/\log u\) from the prime number theorem by dyadic summation, though Chebyshev's bound suffices. By (5) there are \(O(\log X)\) dyadic intervals and \(2K\ll_h \sqrt X+1\) throughout. The sum of the second terms in (6) is \(o(1)\); even the crude bound \(\pi(y)\le y\) gives \(O_h(X^{1/h-1}\log X)\). The first terms form a summable geometric bound. Thus
\[
 \limsup_{X\to\infty}\frac1X
 \#\{n\le X:\text{some test qualifies at a length }k\ge T\}
 \ll_h T^{1-h}/\log T. \tag{7}
\]
For the residue model there is no floor error, and precisely the same dyadic argument, now with infinitely many dyadic intervals, gives the bound in (7) directly for its probability. This also proves finiteness of all \(\mathcal F_{i,h}\) almost surely. For \(F_{1,h}\) the event in (7) may be interpreted as its prefix test at length \(k\), not the event that its first failure has occurred: if its maximum is at least \(T\) then it has a qualifying prefix of that length.

### 2.2. Exact limiting law

For fixed \(T\) and any prime cutoff \(Z>T\), the seven functions truncated to lengths \(\le T\) and primes \(\le Z\) depend only on finitely many congruence coordinates modulo \(p^h\). Their complete joint law therefore converges to the one given by the independent \(R_p\)'s. The probability (in the residue model) that some omitted \(p>Z\) affects any test of length at most \(T\) is bounded by \(T\sum_{p>Z}p^{-h}\), by (4). For the integer model its proportion is at most
\[
 T\sum_{p>Z}p^{-h}+\frac T X\pi((X+T)^{1/h}),
\]
which has the same limiting bound as \(X\to\infty\). Thus first send \(X\to\infty\), then \(Z\to\infty\), to remove the prime cutoff for a fixed \(T\). Next use (7) and send \(T\to\infty\) to remove the length cutoff. These bounds are uniform over all events of the seven-dimensional truncated vectors, giving total variation convergence of the empirical joint law to the indicated countable-state product-residue law. This proves the existence clause of Theorem 1 and justifies all subsequent unconditional density computations. No growing-modulus independence approximation at finite \(X\) is used.

## 3. Logarithmic tails for all unordered functions

We prove a simple generating-product estimate. For any fixed \(h\ge2\), as \(A\ge3\) tends to infinity,
\[
 \sum_p\log(1+(A/p)^h)\ll_h A/\log A. \tag{8}
\]
For \(p\le A\) use \(\log(1+(A/p)^h)\le\log2+h\log(A/p)\). The sum of \(\log(A/p)\) over these primes is \(\int_2^A\pi(t)\,dt/t\), which is \(O(A/\log A)\) by the prime upper bound (split at \(\sqrt A\)). For \(p>A\) use \(\log(1+x)\le x\) and the prime-tail estimate used in (6). This proves (8).

Fix a large length \(k\). In the independent model put \(S_k=\#\{p>k:\text{a hit in }[1,k]\}\). The Bernoulli probabilities are \(k/p^h\). For \(z\ge1\), independence and monotone convergence for the infinite product of positive factors give
\[
 \mathbb E z^{S_k}=\prod_{p>k}(1+(z-1)k/p^h)\le
 \prod_p(1+zk/p^h).
\]
Take
\[
 z=k^{h-1}(\log k)^h,\qquad A=(zk)^{1/h}=k\log k.
\]
By (8), \(\log\mathbb E z^{S_k}=O_h(k)\) as an upper bound. Any qualifying test requires \(S_k\ge k-\pi(k)-1\). Markov's inequality applied to \(z^{S_k}\) gives
\[
 \Pr(\text{a specified test qualifies at }k)
 \le \exp\bigl(-(h-1)k\log k-hk\log\log k+O_h(k)\bigr). \tag{9}
\]
In absorbing \((\pi(k)+1)\log z\) we used \(\pi(k)\ll k/\log k\). The estimate is uniform for all sufficiently large \(k\), with constants fixed by \(h\).

For any \(K\) sufficiently large, the event \(\mathcal F_{i,h}\ge K\) is contained in the union of qualifying tests over \(k\ge K\). For the prefix tests one could use just \(k=K\), but this union also handles the nonmonotone test \(F_{0,h}\). The sum of the upper bounds in (9) over \(k\ge K\) is bounded by
\[
 \exp\bigl(-(h-1)K\log K-hK\log\log K+O_h(K)\bigr). \tag{10}
\]
For clarity, take a single constant \(C_h\) in (9). For all \(t\ge K\), \((h-1)\log t+h\log\log t-C_h\) is increasing and tends to infinity. Replace this expression by its value at \(K\) and sum the resulting geometric series in \(k\). This proves (10).

### 3.1. A single common lower event including the first-failure test

By the prime number theorem there are at least \(k\) primes in \((k,Ck\log k]\) for an absolute constant \(C\) and every sufficiently large \(k\). Choose any fixed \(k\) of these primes \(p_1<\cdots<p_k\). Force each of the chosen primes to hit one distinct site in the first \(k\) positions: for a bijection \(\sigma:[k]\to[k]\), impose \(R_{p_j}\equiv-\sigma(j)\pmod{p_j^h}\). The probability for a given bijection is \(\prod_j p_j^{-h}\). All \(k!\) choices of bijection are disjoint events, because a chosen prime cannot hit two distinct sites. Independently prohibit every unchosen prime \(p>k\) from hitting any of the first \(k\) positions. The probability of the prohibition is
\[
 \prod_{\substack{p>k\\p\notin\{p_1,\ldots,p_k\}}}(1-k/p^h)
 \ge \exp(-C_h k\sum_{p>k}p^{-h})=\exp(-O_h(1)).
\]
Here \(k/p^h\le k^{1-h}\le1/2\) for large \(k\), and the infinite product is well-defined and positive by the convergent sum. There is no restriction on primes \(p\le k\).

On this common event, every prefix of length \(j\le k\) contains at least \(j\) of the distinct chosen prime powers, so \(V_h(n,j)\ge j\) in the residue interpretation, and both the first-failure and maximal-count lengths are at least \(k\). The chosen distinct primes furnish the representatives for test 2. The chosen prime at site \(j\) is in fact the greatest prime power \(Q_h\) there: there is no other chosen prime at that site, no unchosen prime greater than \(k\) there, and all smaller primes supply smaller powers. Therefore the greatest prime powers are distinct, and each exceeds \(k^h\ge k\), ensuring tests 3, 4 and 5 as well. This proof also ensures their alternate base-prime threshold versions.

Using \(\log(k!)\ge k\log k-k\) and \(p_j\le Ck\log k\), the total probability is at least
\[
 \begin{aligned}
 k!\prod_jp_j^{-h}\exp(-O_h(1))
 &\ge \exp\bigl(k\log k-k-hk\log(Ck\log k)-O_h(1)\bigr)\\
 &=\exp\bigl(-(h-1)k\log k-hk\log\log k-O_h(k)\bigr).
 \end{aligned} \tag{11}
\]
Set \(k=K\). Combining (10) and (11) and using §2.2 yields (1). The complete conjunction \(F_{i,h}\ge K\) for all \(0\le i\le5\) in fact has the same logarithmic tail, since it includes the common lower event and is bounded above by any one event. This does not assert mutual independence.

## 4. The extra \(\boldsymbol{K\log K}\) cost of a strictly increasing run

For the lower bound for test 6, use the same distinct \(k\) primes and prohibit all unchosen primes \(>k\) as above. Require just the one bijection placing them in increasing order, \(R_{p_j}\equiv-j\pmod{p_j^h}\). Each is then exactly the greatest prime power at its site, so the order test qualifies. Its probability is bounded below by
\[
 \prod_j p_j^{-h}\exp(-O_h(1))\ \ge\
 \exp\bigl(-hk\log k-hk\log\log k-O_h(k)\bigr). \tag{12}
\]
For the upper bound, suppose the first \(k\) sites have strictly increasing greatest prime powers. At most \(\pi(k)\) of their greatest powers come from primes at most \(k\), and at most one may be a permitted missing value; the remaining ones are distinct primes \(>k\). Let
\[
 m=k-\pi(k)-1.
\]
For large \(k\), select any \(m\) of these large primes, observing that their order is fixed: if the selected sites are \(1\le i_1<\cdots<i_m\le k\), the selected primes in those sites are \(k<p_1<\cdots<p_m\). For every such pair of subsets, the event requires the \(m\) congruences \(R_{p_j}\equiv-i_j\pmod{p_j^h}\), whose probability is \(\prod_jp_j^{-h}\). Their union contains the desired strict-order event, and there is no extra factor \(m!\), because the assignment is necessarily the unique increasing one. Hence
\[
 \Pr(\text{test 6 qualifies at }k)
 \le \binom{k}{m}\sum_{k<p_1<\cdots<p_m}\prod_{j=1}^m p_j^{-h}. \tag{13}
\]
The elementary symmetric sum is bounded by \(w^{-m}\prod_p(1+w/p^h)\) for any \(w>0\), by coefficient positivity (first truncate the product and then take a monotone limit). Take \(w=(k\log k)^h\). Estimate (8) shows \(\log\prod_p(1+w/p^h)\ll_h k\); also \(\binom{k}{m}\le2^k\) and \(m=k-O(k/\log k)\). It follows that (13) is at most
\[
 \exp\bigl(-hk\log k-hk\log\log k+O_h(k)\bigr). \tag{14}
\]
Together with (12), \(k=K\), and the same geometric summation as for (10) (unnecessary here because strict increase is prefix-closed), this proves (2). The factor \(k!\) in (11) and its absence in (12)–(13) rigorously account for the distinct leading exponent. The statement applies equally to increasing bases or increasing \(h\)-th powers, since these orders are equivalent.

## 5. The conditional all-integer subpower upper bound

Here we make the source input precise. OpenAI, *The abc conjecture*, manuscript dated December 11, 2026, family 383, actual PDF https://raw.githubusercontent.com/openai/math/main/preprints/The-abc-conjecture-December-11-2026/paper.pdf, printed p. 2, Theorem B, states a moving-binary-form bound. For fixed degree bound \(d\) of the number field, fixed squarefree binary-form degree \(r\ge3\) and fixed \(\eta>0\), it states
\[
 (r-2-\eta)h(P)\le N_K^{(1)}(F,P)+C_{d,r,\eta}(1+h(F)+\delta_K),
\]
where \(N_K^{(1)}\) counts each finite prime of contact once after primitive reduction, and \(\delta_K\) is the logarithmic root discriminant. This precise statement was directly checked from the actual PDF, not merely the repository abstract. We use it conditionally, as a reported theorem whose proof is not independently re-established here. In its fixed-form specialization take \(K=\mathbb Q\) and
\[
 F(X,Y)=Y\prod_{j=1}^L(X+jY),\qquad P=(m:1).
\]
Then \(r=L+1\ge3\), the form is squarefree and integral primitive (the coefficient of \(X^LY\) is 1), the point has primitive integral coordinates and is off the zero divisor for \(m\ge1\), \(h(P)=\log m\), \(\delta_\mathbb Q=0\) and \(h(F)\) is a fixed constant depending on \(L\). At every prime, the factor \(Y\) evaluates to 1, so contact is precisely divisibility of \(\prod_{j=1}^L(m+j)\). Thus \(N_\mathbb Q^{(1)}=\log\operatorname{rad}(\prod_{j=1}^L(m+j))\), yielding exactly (R). The inclusion of the infinity root \(Y\) is what gives the exponent \(L-1-\eta\), not \(L-2-\eta\). There is no need to let \(L\) grow with \(m\), and no assertion of uniform constants in an increasing degree.

The fixed-polynomial radical input is classical *conditional on abc*: Granville's binary-form version (earlier Langevin with additional endpoint assumptions) is stated by Paulo Ribenboim, *Finite sets of binary forms*, Publ. Math. Debrecen 68 (2006), 261–282, Theorem 4.1 and Lemma 4.2, printed p. 278, https://publi.math.unideb.hu/paper/1093/download/10_5486_PMD_2006_2748.pdf. Taking the second variable equal to 1 gives (R), as the direct proof of Lemma 4.2 makes explicit. The adjacent July 28, 2026 working report for Erdős #935, https://www.erdosproblemaday.com/report/935, §4, equations (4.1)–(4.3), already applies that consequence to bound the powerful part of a *fixed-length* consecutive product by a power of the starting integer. That result and the fixed-form radical route are not novel here; the conditional conclusion of this paper is the growing-window bound for the seven historical functions.

Now suppose any of the integer window tests qualifies at length \(k\). Necessarily at least \(k-\pi(k)-1\) distinct primes \(p>k\) divide some single \(n+j\) to order at least \(h\), by (4) and the elementary arguments in §2. We use the radical deficit of an integer \(b\):
\[
 D(b)=\log(b/\operatorname{rad}b)=\sum_{p\mid b}(v_p(b)-1)\log p\ge0.
\]
Partition the first \(k\) positions into \(\lfloor k/L\rfloor\) complete blocks of length \(L\) and at most \(L-1\) remaining positions, where \(L\ge2\) is fixed independently of \(n\). Each required prime \(p>k\) contributes at least \((h-1)\log p>(h-1)\log k\) to the deficit of the product in its unique block. Distinct required primes give distinct contributions, irrespective of what other primes do in those blocks. Consequently
\[
 (h-1)(k-\pi(k)-1)\log k\le\sum_{\text{blocks}}\!D(\text{block product}). \tag{15}
\]
For each complete block, starting at \(m=n+j_0\), assumption (R) gives
\[
 \begin{aligned}
 D\Big(\prod_{j=1}^{L}(m+j)\Big)
 &\le L\log(m+L)-(L-1-\eta)\log m+C_{L,\eta}\\
 &\le(1+\eta)\log(n+k)+C'_{L,\eta}.
 \end{aligned}
\]
In the last inequality use \(L\log(1+L/m)\ll_L1\) for \(m\ge1\); no growing-degree estimate is needed. The possibly short final block of length \(s<L\) has deficit at most its logarithmic size, at most \(L\log(n+k)\). Therefore
\[
 (h-1)(k-\pi(k)-1)\log k\le
 \Big(\frac{k}{L}(1+\eta)+L\Big)\log(n+k)+C'_{L,\eta}k/L. \tag{16}
\]
This argument is insensitive to whether prime powers from small primes are counted through the whole product or separately within each integer; we only used the necessary large-prime hits from (4).

Suppose for contradiction that such lengths satisfy \(k\ge n^\delta\) along an unbounded sequence of \(n\), with any fixed \(\delta>0\). By (5), \(k\ll_h\sqrt n+1\), hence \(\log(n+k)/\log n\to1\). Divide (16) by \(k\log n\); since \(k\to\infty\), \(\pi(k)/k\to0\), the leftover and constant terms vanish, and \(\log k/\log n\ge\delta\). It follows that
\[
 (h-1)\delta\le(1+\eta)/L.
\]
Choose, before taking limits, \(\eta=1/2\) and a fixed integer \(L>2/((h-1)\delta)\), enlarged to at least 2. The resulting strict contradiction proves (3) for every \(\delta>0\). Because there are only seven tests, the same sufficiently large threshold works simultaneously for all of them. This proof treats the original stronger pointwise quantifier (all sufficiently large integers), rather than merely a density-one statement.


## 6. Deterministic CRT lower envelopes and the remaining ordered problem

The actual printed p. 10 of the historical source records
\[
 f_0^*(n)\ge(1/2+o(1))\frac{\log n}{\log\log n}\quad\text{for infinitely many }n
\]
and suggests that its display (7) should also hold for the modified indices \(1\le i\le6\), for which it only states a lower bound with an unspecified positive constant. There is a simple CRT construction which obtains the coefficient \(1/2\) simultaneously for all of the first six functions (indices 0 through 5), but does not obtain that coefficient for the ordered function. We record it separately to distinguish the actual historical lower-bound question from the natural-density tails. This construction uses only classical CRT and the prime number theorem, not (R). It is an elementary consequence of the natural prime-power substitution and no new CRT method is asserted.

**Theorem 3.** For every fixed \(h\ge2\), there are starting points \(n\to\infty\) with
\[
 \min_{0\le i\le5}F_{i,h}(n)
 \ge (1/h-o(1))\frac{\log n}{\log\log n}.
 \tag{17}
\]
In fact the maximum of the left-hand side over \(1\le n\le X\) is at least
\[
 (1/h-o(1))\frac{\log X}{\log\log X}\quad(X\to\infty).
 \tag{18}
\]
For the ordered index 6 the following weaker, explicit bound holds:
\[
 \max_{1\le n\le X}F_{6,h}(n)
 \ge \left(\frac{h-1}{h^2}-o(1)\right)\frac{\log X}{\log\log X}.
 \tag{19}
\]
It also holds as a lower bound for infinitely many actual starts \(n\) with \(\log n/\log\log n\) in place of the expression in \(X\). In particular for \(h=2\) the coefficient \(1/2\) is obtained for all the unordered indices under the specified convention, while the desired coefficient \(1/2\) for the ordered index is not established; (19) supplies only \(1/4\).

**Proof.** For each sufficiently large integer \(k\) use \(k\) primes \(k<p_1<\cdots<p_k\le Ck\log k\), as in §3.1. Let \(M=\prod_{j=1}^kp_j^h\). CRT supplies one class \(n\equiv n_0\pmod M\), \(0\le n_0<M\), with \(p_j^h\mid n+j\) for all \(j\). Each prefix has at least its length in distinct prime-power divisors of its product, and the prescribed primes are distinct representatives. Moreover each actual greatest prime power at its site has base at least \(p_j>k\). No two sites within a window of length \(k\) can share any such base by (4), hence their greatest powers are distinct, even if some are larger than the prescribed ones. Each is greater than \(k\). Therefore this congruence class alone suffices for all six unordered tests. Choose \(n=M+n_0\) so \(M\le n<2M\). Since
\[
 hk\log k\le\log M\le hk(\log k+\log\log k+O(1)),
\]
these starts satisfy \(\log n=(h+o(1))k\log k\) and yield (17). The upper bound on \(\log M\) is uniform in \(k\). For arbitrary large \(X\), take
\[
 k=\left\lfloor\left(\frac1h-\frac1{\sqrt{\log\log X}}\right)\frac{\log X}{\log\log X}\right\rfloor .
\]
This is positive eventually, tends to infinity, and the preceding upper bound gives \(2M\le X\) eventually: \(\log k+\log\log k\le\log\log X+O_h(1)\), and the subtracted term in \(k\) overwhelms these absolute errors. This proves (18).

To ensure strict increase rather than merely distinctness of the actual greatest powers, consider the starts \(n=n_0+Mt,\ 1\le t\le T\), where
\[
 T=\left\lceil M^{1/(h-1)} k^{2h/(h-1)}\right\rceil.
\]
An unchosen prime \(p>k\) can interfere if \(p^h\mid n+j\) for one of the first \(k\) sites; this includes all unchosen primes larger than any of the chosen ones. Such a prime is coprime to \(M\) and at most \((M(T+1)+k)^{1/h}\). For each site and prime the divisibility gives just one class of the integer parameter \(t\) modulo \(p^h\), so at most \(T/p^h+1\) bad \(t\)'s. Summing this positive upper bound over the \(k\) sites and applicable primes, the total number of bad parameters is at most
\[
 kT\sum_{p>k}p^{-h}+k(M(T+1)+k)^{1/h}=o(T). \tag{20}
\]
Indeed the first term divided by \(T\) is \(O_h(k^{2-h}/\log k)=o(1)\), including \(h=2\). Since \(M\to\infty\) and \(T\ge M^{1/(h-1)}k^{2h/(h-1)}\), the second term divided by \(T\) is at most a constant times \(kM^{1/h}T^{-(h-1)/h}=O_h(k^{-1})\). Thus a good parameter exists. Every chosen prime hits its designated site and no other, every unchosen interfering prime is excluded, and primes at most \(k\) cannot outrank the chosen ones. Therefore at these starts \(Q_h(n+j)=p_j^h\) exactly and the strict-order test qualifies. Moreover
\[
 M\le n<M(T+1),\qquad
 \log n\le\frac h{h-1}\log M+O_h(\log k)
 \le\frac{h^2}{h-1}k(\log k+\log\log k+O_h(1)).
\]
As \(k\to\infty\), the displayed upper bound and \(\log n\ge\log M\to\infty\) give (19)'s version for infinitely many actual starts, since \(u/\log u\) is eventually increasing. The same uniform upper bound lets us choose \(k\) as in (18) with coefficient \((h-1)/h^2\) instead of \(1/h\), still subtracting a term \(1/\sqrt{\log\log X}\) from that coefficient, to obtain (19) for all sufficiently large \(X\). This proves the three assertions. \(\square\)

The all-\(X\) statement is a lower envelope only. It does not control the maximum from above or identify its logarithmic asymptotic, and does not convert the unconditional tail law in Theorem 1 into a quantitative extreme-value theorem on finite samples.

## 7. Exact scope and sources

- Erdős's primary 1980 paper, author scan https://users.renyi.hu/~p_erdos/1980-30.pdf, actual printed pp. 7, 9, 10, section II. Historical definitions, unmodified-function antecedents, and the source's explicit statement of individual limiting density existence are credited. The source lower bound for index 0 on infinitely many starts is not claimed new. Section 6 gives the elementary simultaneous extension to indices 1–5 and an explicit weaker ordered construction. Neither these lower envelopes nor the natural-density tail prove the optimal order of the maximum over starts \(n\le X\).
- OpenAI, *The abc conjecture*, December 11, 2026, family 383, reported Theorem B (moving binary forms), printed p. 2, actual PDF https://raw.githubusercontent.com/openai/math/main/preprints/The-abc-conjecture-December-11-2026/paper.pdf. Fixed polynomial specialization only; Theorem 2 is explicitly conditional on (R), not a new proof of abc or a claim that the polylogarithmic question is settled. Theorem 1 is independent of (R) and uses only elementary probability, CRT and classical prime counting.
- The ordinary Grimm conjecture and its distinct-prime analogues are separate problems. We do not solve Grimm's conjecture for \(h=1\), or assert the distribution of unmodified largest prime factors. A recent adjacent result, Hexagon manuscript *Simple prime factors of products of consecutive integers*, 2612.02795v1, concerns simple prime factors and powerful products rather than the seven prime-square window densities or their extreme-value tails.

Independent cold mathematical reviews by the root and two separate peers returned HARD for the 25,605-byte analytic core, including its exact CRT natural-density cutoff, the factorial assignment distinction, and the conditional fixed-degree radical implication; one peer separately returned HARD for the final §6 lower-envelope extension. Current targeted queries (including the preceding three months) used the original author and function names, Grimm prime-power/square analogues, consecutive product distinct square divisors, and tail distributions. They located the original 1980 text and adjacent ordinary Grimm, prime-factor and recent simple-prime-factor work, but no exact tail theorem or conditional p. 10 subpower bound. The own-repository recursive tree checks at 000dfd5111c3e6d086fc02d44861179811132728 and the fresh f4767039 main snapshot found no matching packet. Live full-record WRS (14,045 entries) / AIRR (5,289 entries at the direct scoped check; subsequently 5,293) broad exact aliases had no match. Negative searches are limited to the identified sources and do not establish exhaustive priority. No new CRT method or first density existence attribution is claimed.

