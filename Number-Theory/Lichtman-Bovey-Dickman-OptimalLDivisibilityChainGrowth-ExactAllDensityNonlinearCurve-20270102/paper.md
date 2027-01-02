# The exact optimal chain-growth function for L-divisibility: nonlinear sharpness of Lichtman's theorem

Blake Stone — January 2, 2027.

## Abstract

Lichtman proved in his 2023 paper on the Erdős primitive set conjecture that every set of positive upper doubly logarithmic density \(\Delta\) contains an infinite L-divisibility chain with normalized upper counting growth at least \(e^{-\gamma_{\mathrm E}}\Delta\), and explicitly left the sharpness of this coefficient unresolved. We determine the **exact optimal growth function for every \(\Delta\in(0,1]\)**. The answer is nonlinear: if \(1-\rho(1+v)=\Delta\), where \(\rho\) is the classical Dickman function, the guarantee is exactly \(e^{-\gamma_{\mathrm E}}\int_0^v\rho(t)\,dt\). It is strictly greater than Lichtman's linear bound at every fixed positive density, but its derivative at zero is precisely \(e^{-\gamma_{\mathrm E}}\), proving his linear coefficient is best possible as a universal multiplier. The lower bound uses exact prefix-cylinder probabilities under independent geometric prime valuations, uniform integrability of the random chain length, and a Dickman rearrangement inequality. The sharp obstruction consists of numbers whose largest prime factor carries a prescribed minimum fraction of their logarithm, intersected with the density-one normal-order set of Bovey. Repeated top prime powers are controlled separately. No claim is made about a new ordinary divisibility-chain theorem (Erdős Problem 1217), which was solved with a different constant by Alexeev et al. in 2026.

## 1. Precise question and theorem

For \(a>1\), write \(P(a)=P^+(a)\) for its largest prime factor, and \(P^-(a)\) for its least. An integer \(b\) is an L-multiple of \(a\), denoted \(a\preceq_{\rm L}b\), when \(a=b\), or \(b=at\) with \(t>1\) and \(P^-(t)\ge P(a)\). An L-divisibility chain is an increasing sequence of pairwise comparable integers in this relation. This is exactly the inclusive convention of [L, Definition 1.7 and Eq. (1.5)], not the power-rough condition \(P^-(t)>a^\gamma\).

For \(A\subset\{2,3,\dots\}\), write
\[
 \overline\Delta(A)=\limsup_{x\to\infty}
 \frac1{\log\log x}\sum_{\substack{a\in A\\a\le x}}\frac1{a\log a}.
\]
For an increasing chain \(D\subseteq A\) let
\[
 \Lambda(D)=\limsup_{x\to\infty}\frac{|D\cap[2,x]|}{\log\log x}.
\]
For the exact problem statement we recall that [L, Theorem 1.10] gives \(\Lambda(D)\ge e^{-\gamma_{\mathrm E}}\overline\Delta(A)\) for some infinite L-chain, and the sentence following that theorem explicitly states that the author believes the constant is best possible for L-divisibility chains but was unable to settle this. This is a distinct question from the ordinary divisibility-chain result [L, Theorem 1.9] and its later sharp resolution by Alexeev et al. [AV].

Let \(\rho:[0,\infty)\to[0,1]\) be the Dickman function, \(\rho(u)=1\) for \(0\le u\le1\), and
\[
 u\rho'(u)=-\rho(u-1)\quad(u>1).
\]
It is positive, continuous, strictly decreasing on \((1,\infty)\), tends to zero, and \(\int_0^\infty \rho(u)\,du=e^{\gamma_{\mathrm E}}\). For \(0<\Delta<1\), let \(\lambda_\Delta=1+v_\Delta>1\) be the unique solution of
\[
 1-\rho(\lambda_\Delta)=\Delta.
\]
At \(\Delta=1\) write \(v_\Delta=\infty\). Define
\[
 \boxed{\quad {\cal G}(\Delta)=e^{-\gamma_{\mathrm E}}\int_0^{v_\Delta}
                 \rho(t)\,dt.\quad}                         \tag{1}
\]

**Theorem.** For every \(A\subseteq\{2,3,\dots\}\) with \(\overline\Delta(A)=\Delta>0\), there is an infinite L-divisibility chain \(D\subset A\) with
\[
                    \Lambda(D)\ge{\cal G}(\Delta).
                                                               \tag{2}
\]
Conversely, for every \(0<\Delta\le1\) there is a deterministic set \(A_\Delta\) of natural density (hence also doubly logarithmic density) exactly \(\Delta\) such that every L-chain \(D\subseteq A_\Delta\) satisfies
\[
                    \Lambda(D)\le{\cal G}(\Delta).          \tag{3}
\]
Thus (1) is the exact extremal guarantee at every prescribed upper doubly logarithmic density, not just a bound on a universal multiplier. In particular \({\cal G}(1)=1\). For \(0<\Delta\le\log2\) the formula is explicitly
\[
 {\cal G}(\Delta)=e^{-\gamma_{\mathrm E}}(e^\Delta-1).
                                                               \tag{4}
\]
It strictly exceeds \(e^{-\gamma_{\mathrm E}}\Delta\) at each fixed positive density, while \(\lim_{\Delta\downarrow0}{\cal G}(\Delta)/\Delta=e^{-\gamma_{\mathrm E}}\). Consequently Lichtman's original universal linear coefficient is sharp, and his theorem is strictly sharpened when the density is fixed.

## 2. Exact L-chain probability model, including repeated top powers

Take independent prime-indexed nonnegative geometric random variables
\[
 \mathbb P(V_p=j)=(1-1/p)p^{-j},\qquad j=0,1,2,\ldots .
\]
For each \(a>1\) with largest prime factor \(P=P(a)\), define the event
\[
 E_a=\{V_q=v_q(a)\text{ for every prime }q<P,\quad
                          V_P\ge v_P(a)\}.
\]
It is a finite cylinder of exact probability
\[
 \mathbb P(E_a)=g(a):=\frac1a\prod_{p<P(a)}(1-1/p).          \tag{5}
\]
Notice the weak inequality at the largest prime and the strict lower limit in the product. This is precisely the inclusive L-relation's cylinder; requiring equality at the top prime would give the wrong probability and exclude repeated prefixes.

If two distinct cylinders intersect, their associated integers are L-comparable: if their top primes are equal, their exponents at that prime are ordered while the smaller-prime valuations coincide. If their top primes are \(P(a)<P(b)\), then the smaller-prime conditions for \(b\) give every prime factor of \(a\) with the required multiplicity, with no difference below \(P(a)\); the quotient has least prime at least \(P(a)\). Conversely whenever \(a\preceq_{\rm L}b\), \(E_b\subseteq E_a\). These are the prefix/nesting facts of the classical L-multiple mechanism of [L, Lemma 2.1], explicitly realized here in the independent geometric probability space.

Almost surely there are infinitely many primes with \(V_p\ge1\), since \(\sum_p1/p=\infty\) and the events are independent. Each \(V_p\) is finite almost surely, and the countable intersection of these probability-one events has probability one. The random set of vertices \(a\) with \(E_a\) true is exactly the successive prefix products (with multiplicity) of this infinite ordered multiset of primes, apart from the root 1. It is an infinite L-chain: every qualifying prefix's smaller-prime exponents are forced completely and its top exponent may be any positive integer at most the realized valuation. Conversely each finite nonempty prefix gives precisely such an event. Thus no infinite-product construction or countable natural-density interchange is hidden in (5); this is an ordinary countable product probability.

Fix \(A\). For \(x>e^e\), let \(Z_A(x)\) be the number of hit vertices \(a\in A,\ a\le x\). Linearity of expectation gives
\[
 \mathbb E Z_A(x)=\sum_{\substack{a\in A\\a\le x}}g(a).       \tag{6}
\]
Along every outcome, distinct prefix vertices with value at most x consume distinct prime occurrences among primes \(p\le x\). Hence
\[
 Z_A(x)\le Q(x):=\sum_{p\le x}V_p.
\]
The elementary moments \(\mathbb E V_p=1/(p-1)\), \(\operatorname{Var}V_p=p/(p-1)^2\), and the classical prime harmonic sum give
\[
 \mathbb E Q(x)=\log\log x+O(1),\qquad
 \operatorname{Var}Q(x)=O(1+\log\log x).
\]
Here differences from \(\sum_{p\le x}1/p\) are absolutely summable. Consequently
\[
 \sup_{x\ge e^e}\mathbb E\left(\frac{Z_A(x)}{\log\log x}\right)^2<\infty.
                                                               \tag{7}
\]
This uniform-integrability bound is important because an arbitrary deterministic L-chain need not have a uniform pointwise growth bound on the double-log scale (it could repeat a small prime indefinitely). We do not apply bounded reverse Fatou without (7).

## 3. Dickman rearrangement for arbitrary-density sets

Put \(u(a)=\log a/\log P(a)\ge1\) and define the finite measure
\[
 \mu_x=\frac1{\log\log x}\sum_{2\le a\le x}
           \frac1{a\log a}\,\delta_{u(a)}.
\]
Its total mass tends to one by the integral comparison for the harmonic logarithmic weight. The classical Dickman–de Bruijn largest-prime-factor theorem implies
\[
                  \mu_x\ \Rightarrow\ \mu,
 \qquad \mu([1,u])=F(u)=1-\rho(u)\quad(u\ge1).              \tag{8}
\]
For precision, the usual smooth-number theorem uses \(P(n)\le X^{1/u}\) for \(n\le X\), not \(n^{1/u}\). For fixed \(u>1\), omit \(n<X^{1-\varepsilon}\), a proportion tending to zero. For the remaining integers \(n^{1/u}\) lies between \(X^{(1-\varepsilon)/u}\) and \(X^{1/u}\). Applying the usual smooth-number theorem to these two thresholds and letting \(\varepsilon\downarrow0\) gives
\[
 \frac1X\#\{n\le X:\ \log n/\log P(n)\le u\}\to1-\rho(u).
\]
The weak inequality may be treated by an additional arbitrarily small perturbation of u and continuity of \(\rho\), so equality at a threshold is immaterial. At \(u=1\) the proportion of primes tends to zero, also in agreement with \(F(1)=0\). The elementary partial summation formula for any set \(S\) of natural density \(d_S\),
\[
 \sum_{\substack{2\le n\le x\\n\in S}}\frac1{n\log n}
     =(d_S+o(1))\log\log x,
\]
then gives (8). To see this formula directly, beyond each fixed large cutoff the counting function of S differs from \(d_S t\) by at most \(\varepsilon t\); integration against the negative derivative of \(1/(t\log t)\) bounds the resulting error by \(O(\varepsilon\log\log x)\), and the initial part is bounded. Let \(\varepsilon\downarrow0\). The distribution functions in (8) converge at every finite u, the limit is a probability because \(\rho(u)\to0\), and the total masses tend to one, proving weak convergence. In particular any bounded continuous hinge \(h_\lambda(u)=(\lambda-u)_+\) can be integrated in the limit.

Let \(\Delta=\overline\Delta(A)>0\), and choose \(x_i\to\infty\) so that the normalized double-log weight of \(A\cap[2,x_i]\) tends to \(\Delta\). Fix any \(\lambda>1\) and any \(\varepsilon>0\). By classical Mertens product asymptotics choose a fixed \(M\) sufficiently large that for every \(a\) with \(P(a)\ge M\),
\[
 g(a)\ge(1-\varepsilon)
          {e^{-\gamma_{\mathrm E}}\over a\log P(a)}
       =(1-\varepsilon)e^{-\gamma_{\mathrm E}}\,
                    {u(a)\over a\log a}.                   \tag{9}
\]
All excluded \(M\)-smooth integers have finite total reciprocal weight because the Euler product over primes \(<M\) is finite:
\(\sum_{P(a)<M}1/a\le\prod_{p<M}(1-1/p)^{-1}<\infty\).
Their total double-log weight is similarly finite, using \(\log a\ge\log2\). Consequently their omission costs \(o(1)\) in normalized selection mass for every A. No uniform Mertens approximation for bounded largest primes is assumed.

At every \(u\ge1\) and every choice indicator \(I\in\{0,1\}\),
\[
 uI\ge\lambda I-(\lambda-u)_+.
\]
Apply this with \(I=\mathbf1_{\{a\in A,\ P(a)\ge M\}}\) inside \(\mu_{x_i}\). By (8), (9), and (6),
\[
 \liminf_{i\to\infty}
 \frac{\mathbb E Z_A(x_i)}{\log\log x_i}
 \ge(1-\varepsilon)e^{-\gamma_{\mathrm E}}
        \left(\lambda\Delta-\int(\lambda-u)_+\,d\mu(u)\right).  \tag{10}
\]
This is a sharp one-dimensional rearrangement lower bound: selecting the smallest values of u gives the least possible expected chain weight at any fixed selection mass. Let \(\varepsilon\downarrow0\). For \(0<\Delta<1\), take \(\lambda=\lambda_\Delta\), so \(F(\lambda)=\Delta\). By continuity of \(F\), the parenthesis in (10) is exactly
\[
 \int_{[1,\lambda]}u\,dF(u)
   =\int_1^\lambda \rho(u-1)\,du
   =\int_0^{v_\Delta}\rho(t)\,dt,                           \tag{11}
\]
using \(dF/du=-\rho'(u)=\rho(u-1)/u\) on \(u>1\). At \(\Delta=1\), the parenthesis is \(\int\min(u,\lambda)\,d\mu(u)\); increase \(\lambda\) to infinity and use monotone convergence and the Dickman integral to obtain \(e^{\gamma_{\mathrm E}}\). This proves from (10) that the normalized expected count has liminf at least \({\cal G}(\Delta)\) on the chosen sequence, including \(\Delta=1\).

## 4. Extracting one infinite chain from the expectation

Set \(Y_i=Z_A(x_i)/\log\log x_i\). By (7) there is an absolute bound \(C\) on \(\mathbb E Y_i^2\). For each fixed \(R>0\), ordinary reverse Fatou for the bounded nonnegative variables \(\min(Y_i,R)\) gives
\[
 \mathbb E\limsup_i\min(Y_i,R)
 \ge\limsup_i\mathbb E\min(Y_i,R)
 \ge{\cal G}(\Delta)-C/R ,
\]
because \(\mathbb E(Y_i-\min(Y_i,R))\le\mathbb E[Y_i\mathbf1_{Y_i>R}]\le C/R\). Let \(R\to\infty\). Since \(\limsup_i\min(Y_i,R)=\min(\limsup_iY_i,R)\) for a bounded increasing continuous truncation, monotone convergence shows
\[
             \mathbb E\limsup_iY_i\ge{\cal G}(\Delta).
\]
At least one outcome in the probability-one infinite prefix-branch event therefore has limsup at least \({\cal G}(\Delta)\). Indeed, if the limsup were strictly smaller almost everywhere, its expectation would be strictly smaller (the positive deficiency would have positive integral); if its expectation is infinite the conclusion is immediate. Restrict that outcome's prefix branch to its members in A. This gives an infinite L-chain because the limsup is positive, and its full upper growth is at least the chosen subsequential one. This proves (2) with the exact coefficient, without assuming that limiting chain growth commutes with expectation.

## 5. Matching sharp obstruction, for every density

Suppose \(0<\Delta<1\) and choose \(v=v_\Delta\), \(\lambda=1+v\) as above. Let
\[
 {\cal A}_v=\{n\ge2:n\le P(n)^{1+v}\}.
\]
By the Dickman theorem as in §3 this set has natural density \(1-\rho(1+v)=\Delta\).

We invoke precisely the established Bovey normal order, quoted by Lichtman [L, Proposition 5.5, journal Eq. (31)]. For each fixed \(v>0\), define
\[
 D_v(n)=\{p\mid n:\prod_{\substack{q^e\parallel n\\q<p}}q^e\le p^v\}.
\]
There is a set \(B_v\) of natural density one on which
\[
     |D_v(n)|/\log\log n
       \longrightarrow e^{-\gamma_{\mathrm E}}\int_0^v\rho(t)\,dt .
                                                               \tag{12}
\]
This is a pre-existing theorem, not a new distribution result. We also require a set \(B'\) of density one on which
\[
                  \Omega(n)-\omega(n)=o(\log\log n),       \tag{13}
\]
where \(\Omega,\omega\) count prime factors with and without multiplicity. Indeed the average of \(\Omega-\omega\) on integers up to X is bounded uniformly:
\[
 \frac1X\sum_{n\le X}(\Omega(n)-\omega(n))
 \le\sum_p\sum_{j\ge2}p^{-j}<\infty.
\]
Markov's inequality shows the normalized quantity in (13) tends to zero in density, after removing \(n<X^{1/2}\) if needed to compare \(\log\log n\) to \(\log\log X\). A density-one set with pointwise convergence follows by the usual diagonal choice of increasing cutoffs so that for all larger X the exceptional proportions at tolerance \(1/j\) are at most \(2^{-j}\); omitting the corresponding bad members in each successive block has density zero. This proves (13) on \(B'\). Define
\[
                     A_\Delta={\cal A}_v\cap B_v\cap B'.
\]
Removing density-zero sets preserves the exact natural density \(\Delta\), hence also the doubly logarithmic density \(\Delta\).

For any finite terminal integer \(n\), count the distinct L-divisors \(a\preceq_{\rm L} n\) that belong to \({\cal A}_v\), including n itself when it qualifies. If \(p=P(a)\), inclusive L-divisibility implies that every prime below p occurs in \(a\) with precisely its full multiplicity in n, and that the exponent of p is between one and \(v_p(n)\). Thus
\[
          a=p^j\prod_{\substack{q^e\parallel n\\q<p}}q^e,
                  \qquad 1\le j\le v_p(n).
\]
When \(j=1\), the condition \(a\le p^{1+v}\) is exactly the test \(p\in D_v(n)\). There is at most one such divisor per p. When \(j\ge2\) there are at most \(v_p(n)-1\) such divisors per p, regardless of the size condition. Summing gives the deterministic finite bound
\[
 \#\{a\in{\cal A}_v:a\preceq_{\rm L}n\}
                  \le |D_v(n)|+\Omega(n)-\omega(n).        \tag{14}
\]
This explicitly handles repeated top prime factors, which cannot in general be discarded if \(v\ge1\). The relation is transitive: the largest prime factor cannot decrease along it, so each later quotient also respects the earlier threshold. Therefore every vertex of an L-chain ending at n is among these L-divisors.

Now let \(D\subseteq A_\Delta\) be an infinite L-chain and take any large x, with last chain vertex \(n\le x\). As \(x\to\infty\), \(n\to\infty\) through \(B_v\cap B'\), so by (12)–(14),
\[
 |D\cap[2,x]|\le({\cal G}(\Delta)+o(1))\log\log n
           \le({\cal G}(\Delta)+o(1))\log\log x .
\]
A finite chain trivially has zero normalized limsup. This proves (3) for every \(0<\Delta<1\).

At \(\Delta=1\), take \(A_1\) of natural density one on which the classical normal order \(\Omega(n)\sim\log\log n\) holds. Every strictly increasing ordinary divisibility chain ending at \(n\) has at most \(\Omega(n)\) nonroot vertices, since each strict step consumes at least one prime occurrence in n. The same is true of an L-chain. Thus every such chain in \(A_1\) has \(\Lambda(D)\le1={\cal G}(1)\). This completes the matching sharpness at every density.

Finally, \(F(\lambda)=\log\lambda\) if \(1\le\lambda\le2\), by the Dickman differential equation on that range. Therefore for \(\Delta\le\log2\), \(\lambda_\Delta=e^\Delta\) and \(\rho=1\) on \([0,v_\Delta]\), proving (4). More generally (11) is the integral of \(u>1\) against a positive measure of total mass \(\Delta\) on \([1,\lambda_\Delta]\), so it is strictly greater than \(\Delta\) for every positive \(\Delta\), including by monotone limit at one. The small-density derivative of (4) establishes the exact universal linear coefficient. This is both the requested sharpness and the stronger density-dependent classification.

## References and scope

[L] Jared Duker Lichtman, *A proof of the Erdős primitive set conjecture*, Forum of Mathematics, Pi 11 (2023), arXiv:2202.02384, https://arxiv.org/html/2202.02384 , actual Definition 1.7, Eq. (1.5), Theorem 1.10 and the immediately following explicit sharpness remark. The journal's published text of that remark is also at https://www.cambridge.org/core/services/aop-cambridge-core/content/view/7D838547DEF207B0442E6DCB8BBAA657/S2050508623000161a.pdf/div-class-title-a-proof-of-the-erd-s-primitive-set-conjecture-div.pdf#page=6 . Actual Lemma 2.1 gives the L-cylinder nesting, and Proposition 5.5 (journal Eq. (31)) explicitly states Bovey's prime-prefix normal order used in (12), based on Hall–Tenenbaum, *Divisors*, Cambridge Tracts 90 (1988), §1.2. Both the lower linear theorem and the prime-prefix count are fully credited as prior.

[AV] B. Alexeev, K. Barreto, Y. Li, J. D. Lichtman, L. Price, J. I. Shah, Q. Tang, T. Tao, *Primitive sets and von Mangoldt chains: Erdős problem #1196 and beyond*, arXiv:2605.00301, https://arxiv.org/abs/2605.00301 , actual Theorem 1.6 gives the sharp **ordinary** divisibility chain coefficient one for upper doubly logarithmic density, solving Erdős Problem 1217; the Markov-chain approach to standard divisibility is an antecedent, not the same constrained L-chain theorem. Example 2.5 of their actual v1 text explicitly states that they do not use L-divisibility (https://arxiv.org/html/2605.00301v1). The earlier result of Erdős, Sárközy and Szemerédi is likewise credited.

The smooth-number distribution in §3 is the classical Dickman–de Bruijn largest-prime-factor theorem. The Dickman integral and differential equation are standard classical identities (in particular [L, Remark 5.6] identifies \(e^{-\gamma_{\mathrm E}}\rho(t)\,dt\) as the Dickman probability law). The elementary normal order of \(\Omega\) and Mertens product are likewise established inputs. The probability model here is the classical independent geometric prime-prefix (Mertens) chain, with its exact cylinders written out to handle repeated top powers; no novelty claim is made for the chain mechanism itself. The contributions are the sharp rearrangement of its expected count by largest-prime scale, the density-dependent lower bound and the explicit matching near-prime/Bovey obstruction.

The separate power-rough companion addresses \(P^-(b/a)>a^\gamma\), a strictly stronger comparison condition for \(\gamma\ge1\); it has a different exact linear density-to-chain coefficient \(e^{-\gamma_{\mathrm E}}/\gamma\). This manuscript instead treats **literal Lichtman L-divisibility** with inclusive threshold \(P(a)\), all densities and full nonlinear coefficient. No theorem about arbitrary ordinary chain restrictions or priority over the existing ordinary #1217 resolution is asserted.

Direct targeted current-prior searches of L-divisibility chain sharpness, Lichtman, Bovey, double-log chain growth and optimal constants returned the actual older Lichtman theorem and sharpness remark, and Alexeev et al.'s distinct ordinary-divisibility result; no matching exact nonlinear L-chain theorem surfaced. The live WRS (14,045 records) and AIRR (5,368 records) broad title/abstract gate at 09:12 UTC, January 2, 2027, included Lichtman, Bovey, primitive sets and divisibility-chain aliases and found no matching manuscript. The canonical own-tree gate at cc4c817e found no matching result. Root, comb, and discovery each independently cold-reconstructed the full mathematical proof (21,213-byte pre-editorial freeze) and reported HARD, including the exact source statement, repeated top-prime exponents, uniform-integrability extraction, sharp lower rearrangement, and matching Bovey obstruction. Status: mathematically audited, final scope frozen; not external peer review.