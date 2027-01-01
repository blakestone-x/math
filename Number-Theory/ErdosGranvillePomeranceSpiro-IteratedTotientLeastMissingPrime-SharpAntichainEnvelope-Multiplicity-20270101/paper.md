# The least missing prime in Euler's totient iterates: sharp logarithmic envelopes by Pratt antichains

Blake Stone — January 1, 2027

## Abstract

Erdős stated in 1979 that the least prime absent from every positive iterate of Euler's totient function should be \(o(\log n)\) as \(n\to\infty\). As written the assertion is false. We prove a new uniform upper bound \((1+o(1))\log n\), improving the upper bound \(O(\log n\log\log n)\) in Erdős–Granville–Pomerance–Spiro (1990). Including the initial integer, the leading constant one is attained asymptotically even for an arbitrary growing number of required distinct iteration times. Excluding the initial integer, the maximum over \(n\le X\) is at least \((17/32-o(1))\log X\), by applying Banks–Shparlinski's theorem on large prime factors of shifted primes, and the constant becomes one under the standard Elliott–Halberstam conjecture. The lower construction already has every required prime in the first iterate. The upper bound comes from a weighted antichain of distinct prime labels in the multiplicity-expanded Pratt forest. In particular it involves chronological occurrences of a prime at different totient iterations, not its exponent at a single time.

## 1. The exact historical statement and notation

In P. Erdős, *Problems and results in number theory and graph theory*, Proceedings of the Ninth Manitoba Conference on Numerical Mathematics and Computing (1979), pp. 3–21, [actual primary PDF](https://renyi.hu/~p_erdos/1980-30.pdf), printed p. 6, the author introduces \(Q_n\) as the smallest prime that does not divide any of the \(\varphi_k(n)\). He states that \(Q_n/\log n\to0\) for all \(n\), as an expectation rather than a proved result. The rendered page was checked, not only OCR. His earlier definition is \(\varphi_1=\varphi\) and \(\varphi_k=\varphi\circ\varphi_{k-1}\), so the literal convention excludes \(n\) itself. We give answers under both conventions. We do not infer whether a typographical error was intended or claim that the author asserted a proved theorem.

Set \(\varphi_0(n)=n\), \(\varphi_{j+1}(n)=\varphi(\varphi_j(n))\), and for a prime \(q\) define
\[
 F_q(n)=\sum_{j\ge0}1_{\{q\mid\varphi_j(n)\}},\qquad
 F_q^+(n)=\sum_{j\ge1}1_{\{q\mid\varphi_j(n)\}}.
\]
These finite sums count distinct chronological times, irrespective of the exponent in the integer at any time. For integer \(r\ge1\), put
\[
 Q_r(n)=\min\{q\ {\rm prime}:F_q(n)<r\},\qquad
 Q_r^+(n)=\min\{q\ {\rm prime}:F_q^+(n)<r\}.
\tag{1}
\]
The original \(Q_n\) is \(Q_1^+(n)\). Let \(M_r(X)=\max_{1\le n\le X} Q_r(n)\) and \(M_r^+(X)=\max_{1\le n\le X} Q_r^+(n)\) for real \(X\ge2\). All logarithms are natural; \(\vartheta(Y)=\sum_{q\le Y}\log q\).

**Theorem 1 (weighted uniform upper bound).** For every \(n,r\), if \(F_q(n)\ge r\) for every prime \(q\le Y\), then, uniformly in \(n,r\) as \(Y\to\infty\),
\[
 \log n\ \ge\ r Y\left(1-O\left(\frac{\log\log Y}{\log Y}\right)\right).
\tag{2}
\]
The same holds with \(F_q^+\) in place of \(F_q\). Consequently, uniformly along arbitrary \(r=r(X)\ge1\) with \(\log X/r\to\infty\),
\[
 \limsup_{X\to\infty}\frac{r M_r^+(X)}{\log X}\le1,\qquad
 \limsup_{X\to\infty}\frac{r M_r(X)}{\log X}\le1 .
\tag{3}
\]

**Theorem 2 (sharp max envelope).** Along every such sequence \(r=r(X)\) we have
\[
 M_r(X)\sim\frac{\log X}{r},\qquad
 \frac{1-o(1)}{r+1}\log X\le M_r^+(X)
 \le\frac{1+o(1)}r\log X .
\tag{4}
\]
In particular the positive-time maximum is also asymptotically \(\log X/r\) when \(r\to\infty\) and \(\log X/r\to\infty\). For the original positive-time single-occurrence question, a stronger unconditional lower bound is
\[
 \frac{17}{32}\ \le\
 \liminf_{X\to\infty}\frac{M_1^+(X)}{\log X}
 \ \le\ \limsup_{X\to\infty}\frac{M_1^+(X)}{\log X}
 \ \le 1.
\tag{5}
\]
The lower bound in (5) is achieved in the stronger sense that every prime up to the designated threshold already divides \(\varphi(n)\), for a suitable \(n\le X\). In particular \(\limsup_{n\to\infty} Q_1^+(n)/\log n\ge17/32\); the literal Erdős assertion is false. Under the ordinary Elliott–Halberstam conjecture, \(M_1^+(X)\sim\log X\) and \(\limsup Q_1^+(n)/\log n=1\).

These are statements of extremal envelopes. They do not give a normal order or claim that the ratio for an individual \(n\) converges.

## 2. Chronological Pratt forest and weighted antichains

For an integer \(n\), make one rooted tree for each prime occurrence in its prime factorization, with repetitions retained as separate roots. A vertex labeled by a prime \(p\) has children labeled by the prime factors of \(p-1\), each with its exact multiplicity. A vertex labeled 2 has no children. This is the multiplicity-expanded prime predecessor or Pratt forest; it is finite, since labels strictly decrease down every edge and all nodes have finite branching degree. Assign weight \(\log p\) to a vertex labeled \(p\). At every nonleaf vertex its children's weight sum equals \(\log(p-1)<\log p\), and at a leaf this sum is zero.

We explain the exact relationship to chronological totient iterates, since the exponent versus time distinction is essential. Begin with the roots active and all other vertices dormant. In one step, for every prime label represented among active vertices select exactly one such vertex, remove it and make its children active. Do this simultaneously for all the distinct labels currently active. Other active vertices retain their status. If the product of active labels before the step is \(m=\prod p^{a_p}\), the product after the step is
\(\prod p^{a_p-1}(p-1)=\varphi(m)\), where the product is over distinct active labels. Thus at time \(j\) the active-label product is exactly \(\varphi_j(n)\). Arbitrary choices among equal labels have no effect on this product. Every forest node is eventually processed: if active nodes remain, at least one gets processed in the next step, and the finite number of unprocessed forest nodes strictly decreases. A node cannot be processed twice. Every dormant node becomes active when its parent is processed, unless it is a root already active. Therefore the total number of forest vertices of label \(q\) is exactly \(F_q(n)\): one such vertex is processed in each step in which that label is present among active vertices, and no such vertex is processed otherwise.

This also recovers the exact recurrence
\[
 F_q(n)=v_q(n)+\sum_{p\ {\rm prime}} v_q(p-1) F_p(n)
\tag{6}
\]
which is Erdős–Granville–Pomerance–Spiro (1990) Eq. (2.30), p. 182, not claimed as new here.

A set of vertices is an antichain if no vertex is a strict ancestor of another. For any antichain of forest vertices,
\[
 \sum_{\rm selected\ vertices}\log(\text{label})\le\log n.
\tag{7}
\]
Indeed on each tree, if its root is selected the inequality holds with equality and there are no other selected descendants. If the root is not selected, induction over its children and the children's total weight bound give the result for the selected descendants. Summing over the distinct root occurrences, whose total weight is \(\log n\), proves (7). For any set of prime labels which are pairwise incomparable in the predecessor relation (the relation generated by a child prime dividing its parent minus one), all vertices with those labels form an antichain. Two equal labels at different vertices also cannot be comparable, because every descent strictly decreases the prime. This last fact justifies using all \(F_q(n)\) occurrences simultaneously in (7).

## 3. A near-full-weight antichain of small primes

We build a set \(\mathcal A_Y\) of primes at most \(Y\) such that no two distinct elements are related by any predecessor chain, and
\[
 \sum_{q\in\mathcal A_Y}\log q
 =Y+O\left(\frac{Y\log\log Y}{\log Y}\right).
\tag{8}
\]
First let \(Z=Y/\log Y\) and take all primes \(Z<q\le Y\). Delete every prime \(q\) in this interval for which a prime \(p\le Y\) satisfies \(q\mid p-1\). If two retained distinct primes were ancestor and descendant, the descendant \(q\) would have an immediate prime parent \(p\le Y\) in the chain from the other label; it would have been deleted. Thus the retained set is an antichain of labels.

The number of deleted primes is at most the number of pairs of primes \(q,p=mq+1\le Y\) with \(Z<q\le Y\) and integer \(m\ge1\). Necessarily \(m<\log Y\); for sufficiently large \(Y\), \(q\) and \(p\) are odd, so \(m\) is even. We use the standard two-linear-form Brun upper-bound sieve, in exactly the uniform form given by Banks–Shparlinski (2007), Lemma 2.2, printed pp. 137–138. This counts simultaneous primes among two integer forms by a constant times interval length divided by the square of its logarithm, multiplied by the local singular product, and a uniform relative \(1+O((\log_2 T+\log_2|E|)/\log T)\) term. Here the forms are \(n,mn+1\), and the determinant product \(E\) in that lemma is \(m\). Apply it on \(0<n\le T=Y/m\), for which \(\log T\sim\log Y\) uniformly when \(m\le\log Y\). The local number of roots is one at primes dividing \(m\) and two otherwise, so the singular product is
\[
 2 C_2 \Psi(m),\qquad
 C_2=\prod_{\ell>2,\ \ell\ {\rm prime}}
            \left(1-(\ell-1)^{-2}\right),\qquad
 \Psi(m)=\prod_{\ell\mid m,\ \ell>2}\left(1+\frac1{\ell-2}\right).
\]
The evenness of \(m\) ensures that the local number of roots at 2 is one, so the product is positive. We obtain the uniform bound
\[
 \#\{q\le Y/m:q,\ mq+1\text{ prime}\}
 \ll \frac{Y}{m(\log Y)^2}\Psi(m).
\tag{9}
\]
Allowing the full interval \(0<q\le Y/m\) only enlarges the desired count; if \(T\) is real the cited sieve applies unchanged.

For clarity the required mean of \(\Psi\) follows directly. Expand
\(\Psi(m)=\sum_{d\mid m}g(d)\), where \(g\) is supported on odd squarefree integers and \(g(d)=\prod_{\ell\mid d}(\ell-2)^{-1}\). Then
\[
 \sum_{m\le A}\frac{\Psi(m)}m
 \le (1+\log A)\sum_d\frac{g(d)}d
 = (1+\log A)\prod_{\ell>2}\left(1+\frac1{\ell(\ell-2)}\right)
 \ll\log(3A).
\tag{10}
\]
The Euler product converges absolutely. Summing (9) over \(m\le\log Y\) proves that the number of deleted primes is \(O(Y\log\log Y/(\log Y)^2)\). Their total logarithmic weight is thus \(O(Y\log\log Y/\log Y)\). The excluded primes up to \(Z\) have total weight \(O(Y/\log Y)\) by Chebyshev's bound. Finally the classical quantitative prime number theorem gives \(\vartheta(Y)=Y+O(Y/\log Y)\) (indeed a much sharper error is known). Subtraction proves (8).

One can also obtain the leading-constant statement alone without uniformity in the sieve parameters: take the lower cutoff \(\epsilon Y\) with \(\epsilon>0\) fixed, there are only finitely many possible even multipliers \(m\le1/\epsilon\), and each contributes \(O_\epsilon(Y/\log^2 Y)\) prime pairs. Letting \(\epsilon\downarrow0\) after \(Y\to\infty\) gives the same leading coefficient. The uniform proof above provides the explicit error in (2).

Apply (7) to the set of all vertices whose labels lie in \(\mathcal A_Y\). If all \(q\le Y\) satisfy \(F_q(n)\ge r\), then
\[
 \log n\ge \sum_{q\in\mathcal A_Y}F_q(n)\log q
 \ge r\sum_{q\in\mathcal A_Y}\log q.
\]
Equation (8) proves (2), and \(F_q^+\le F_q\) proves its positive-time version.

To deduce (3) use the monotonicity of the defining condition in \(Y\): if \(Q_r(n)>Y\), then every prime at most \(Y\) meets the occurrence condition. Write \(T=\log X/r\to\infty\). Fix any \(\epsilon>0\), take \(Y=(1+\epsilon)T\), and observe that for all sufficiently large \(T\), the right side of (2) exceeds \(rT=\log X\). Hence \(Q_r(n)\le Y\) for every \(n\le X\), and similarly for \(Q_r^+\). This is uniform in growing \(r\) because the relative error in (2) depends only on \(Y\), not on \(n,r\). Letting \(\epsilon\downarrow0\) proves (3).

## 4. Exact multiplicity lower envelopes and the literal counterexample

Let \(P_Y=\prod_{q\le Y}q\). For every prime \(q\), the elementary totient formula implies \(v_q(\varphi(m))\ge v_q(m)-1\) whenever \(v_q(m)>0\). In \(n=P_Y^r\) every prime \(q\le Y\) consequently remains present at times \(0,1,\ldots,r-1\). Thus \(F_q(n)\ge r\) for all \(q\le Y\), regardless of any additional regeneration of that prime from other parents. Moreover \(\log n=r\vartheta(Y)=(1+o(1))rY\). Along arbitrary \(X\) with \(T=\log X/r\to\infty\), take \(Y=(1-\epsilon)T\) for fixed \(0<\epsilon<1\). The prime number theorem ensures \(n\le X\) for all sufficiently large \(T\), while \(Q_r(n)>Y\). Let \(\epsilon\downarrow0\), combine with (3), and obtain \(M_r(X)\sim T\). This requires no fixed-\(r\) restriction.

For positive times start instead from \(P_Y^{r+1}\), which retains every prime \(q\le Y\) at times \(1,\ldots,r\). Set \(T'=\log X/(r+1)\to\infty\) and take \(Y=(1-\epsilon)T'\). The same argument gives the lower bound in (4); combine with (3) for its upper bound and for the asserted asymptotic when \(r\to\infty\).

In particular the simple sequence \(n=P_Y^2\) already disproves the original positive-iterate statement: \(\varphi(n)\) is divisible by every prime at most \(Y\), so \(Q_1^+(n)>Y\), whereas \(\log n=2\vartheta(Y)\sim2Y\). The ratio is bounded below asymptotically by \(1/2\). This does not depend on whether the author included the initial integer. Including it, \(n=P_Y\) yields the stronger constant one. Our weighted upper result shows that one is optimal in this convention.

## 5. A better unconditional lower constant for positive time

We now apply a known shifted-prime theorem to improve the positive-time constant. Banks and Shparlinski [3], Theorem 1.1, printed p. 134, establish the following stronger assertion than the one needed: for each fixed
\[
 32/17<\eta<(4+3\sqrt2)/4
\]
there is \(C_\eta>1\) such that all but \(o(\pi(Y))\) primes \(q\le Y\) admit a prime \(p_q\) in the interval \(q^\eta<p_q<C_\eta q^\eta\) with \(q=P^+(p_q-1)\). Here \(P^+\) denotes the greatest prime factor. This is a uniform relative-density-one assertion in the primes, not merely infinitely many pairs. The actual theorem gives a stronger logarithmically small exception bound. The later Wu [4] extends the upper endpoint of the allowed \(\eta\)-interval; its lower endpoint \(32/17\) is unchanged. We explicitly credit these antecedents.

Fix \(32/17<\eta<2\), and let \(G(Y)\) be the primes \(q\le Y\) for which such a \(p_q\) exists. For each choose one such prime (the smallest is a canonical choice). Construct the integer
\[
 n_Y=\left(\prod_{q\in G(Y)}p_q\right)
        \left(\prod_{\substack{q\le Y\ {\rm prime}\\q\notin G(Y)}}q^2\right).
\tag{11}
\]
Products retain repetitions, if any; no coprimality between selected factors is needed. For \(q\in G(Y)\), the prime \(p_q\) divides \(n_Y\), so \(p_q-1\) divides \(\varphi(n_Y)\) by the prime factorization formula, and thus \(q\mid\varphi(n_Y)\). For \(q\notin G(Y)\), \(q^2\mid n_Y\), so again \(q\mid\varphi(n_Y)\). These facts hold even if a chosen predecessor prime is itself another target prime or is selected more than once: its exponent in \(n_Y\) can only help, and the factor \(p_q-1\) occurs for every distinct prime factor. Hence
\[
 Q_1^+(n_Y)>Y
\tag{12}
\]
and, more strongly, the first positive iterate already contains every target prime.

Since the exceptional set has cardinality \(o(Y/\log Y)\), its total \(\log q\) weight is \(o(Y)\). Summing the size bounds gives
\[
 \begin{split}
 \log n_Y
 &\le \eta\sum_{q\in G(Y)}\log q
       +(\log C_\eta)\#G(Y)
       +2\sum_{\substack{q\le Y\ {\rm prime}\\q\notin G(Y)}}\log q\\
 &\le \eta\,\vartheta(Y)+o(Y)=(\eta+o(1))Y .
 \end{split}
\tag{13}
\]
For each large \(X\), pick \(Y=(1/\eta-\epsilon)\log X\) with fixed \(0<\epsilon<1/\eta\). Then (13) makes \(n_Y\le X\), and (12) gives \(M_1^+(X)>Y\). First let \(X\to\infty\), then \(\epsilon\to0\), then \(\eta\downarrow32/17\). We obtain the lower bound \(17/32\) in (5); the upper bound follows from (3). Since \(Q_1^+(n_Y)>Y\to\infty\), these \(n_Y\) tend to infinity, so the same conclusion for the limsup of \(Q_1^+(n)/\log n\) follows directly from (12)–(13). The construction is valid for every sufficiently large \(Y\), rather than only along a favorable dyadic subsequence. We do not claim that \(17/32\) is the ultimate sharp positive-time constant.

## 6. Conditional exact constant under Elliott–Halberstam

The following argument uses the standard Elliott–Halberstam conjecture in its usual average absolute-error form. For every fixed \(\theta<1\) and \(A>0\),
\[
 \sum_{m\le Z^\theta} \max_{\gcd(a,m)=1}
       |\pi(Z;m,a)-\operatorname{Li}(Z)/\varphi(m)|
 \ll_{\theta,A} Z/(\log Z)^A .
\tag{14}
\]
No stronger variable-level or individual-modulus hypothesis is required. This section is conditional; previous sections are unconditional.

Fix any \(\eta>1\), take \(Z=Y^\eta\), and choose fixed \(\theta\in(1/\eta,1)\). For each prime \(q\le Y\) with no prime \(p\le Z\) congruent to 1 modulo \(q\), the summand at \(m=q,a=1\) in (14) is at least \(\operatorname{Li}(Z)/Y\gg Z/(Y\log Z)\). All such moduli are within the range \(m\le Z^\theta\). Hence their number is \(O_{\eta,A}(Y/(\log Y)^{A-1})=o(\pi(Y))\) on taking \(A>2\). Thus for a relative-density-one set of \(q\le Y\) choose any prime \(p_q\le Y^\eta\) with \(q\mid p_q-1\). In (11), use these primes, and square the exceptional primes as before. This time the sum of their logs is at most \(\pi(Y)\eta\log Y=(\eta+o(1))Y\); the exceptional square cost is still \(o(Y)\). Exactly (12) holds, and so \(\liminf M_1^+(X)/\log X\ge1/\eta\). Let \(\eta\downarrow1\) and combine with (3). This proves the conditional asymptotic and the exact conditional limsup for the original ratio. Banks–Shparlinski already note their shifted-prime theorem extends to lower endpoint \(\eta=1\) under Elliott–Halberstam, which is consistent with the direct argument here; the new conclusion concerns the least missing prime.

## 7. Source and scope

* P. Erdős, *Problems and results in number theory and graph theory*, Proceedings of the Ninth Manitoba Conference on Numerical Mathematics and Computing (1979), pp. 3–21, [direct author archive](https://renyi.hu/~p_erdos/1980-30.pdf). Actual rendered printed p. 6 has the least-missing-prime expectation and ratio tending to zero for all \(n\). Its nearby density assertion is separate. We do not claim to settle all questions about totient iteration on that page.
* P. Erdős, A. Granville, C. Pomerance, C. Spiro, *On the normal behavior of the iterates of some arithmetic functions*, in Analytic Number Theory, Progress in Mathematics 85 (1990), 165–204, [DOI 10.1007/978-1-4612-3464-7_13](https://doi.org/10.1007/978-1-4612-3464-7_13), [actual author PDF](https://math.dartmouth.edu/~carlp/iterate.pdf). Equation (2.30), p. 182, gives the recurrence (6). Theorem 4.5, p. 194, proves a positive-power-of-log lower bound for almost all integers with all these primes in some single iterate; Theorem 4.6, same page, gives the upper bound \(O(\log n\log\log n)\) for a missing prime even including the initial integer, via a bound on the total distinct labels. Our refinement uses the weighted antichain rather than label count.
* [3] W. D. Banks, I. E. Shparlinski, *On values taken by the largest prime factor of shifted primes*, J. Aust. Math. Soc. 82 (2007), 133–147, [actual published primary PDF](https://research-management.mq.edu.au/ws/portalfiles/portal/62275982/Publisher%20version%20%28open%20access%29.pdf). Theorem 1.1 p. 134 gives the density-one positive-predecessor assertion used in §5. Lemma 2.2 pp. 137–138 gives the exact uniform Brun sieve used in §3, and Lemma 2.3 treats its related singular-series mean. The discussion p. 135 credits the sharper range under Elliott–Halberstam.
* [4] J. Wu, *On values taken by the largest prime factor of shifted primes*, J. Aust. Math. Soc. 107 (2019), 133–144, [DOI 10.1017/S144678871800023X](https://doi.org/10.1017/S144678871800023X). It extends the upper endpoint of the \(\eta\) interval in [3] but leaves \(32/17\) unchanged.
* The standard prime number theorem, the classical Brun upper sieve, the Pratt predecessor tree, and the Elliott–Halberstam conjecture (conditional section only) are antecedents and not claimed as new.

Fresh exact broad primary-source/current searches for Erdős's least prime not dividing any totient iterate, smallest absent prime, primorial counterexample, Pratt tree missing prime and the general multiplicity formulation located the original and the EGPS predecessor results, plus other distinct problems on Pratt height and consecutive integer least nondividing primes. There was no matching weighted first-order envelope in the sources found. The fresh WRS index (14,045 entries) and AIRR catalog (5,212 entries) title/full-record regex scans on missing/absent primes in Pratt trees or totient iterates had no hits. Native Luminary Oddities searches “least missing prime”, “totient iterates”, “Pratt tree missing prime” returned explicit empty results; the only hit for “iterated totient missing” was the unrelated Scott Schubr LO-2026-0638 (gaps in iterated sumsets, actual v3 abstract checked). The newly announced OpenAI prime-predecessor Poisson–Dirichlet law does not automatically imply recursive independence and is not used. The current own-repository untruncated tree at commit 58117351 (abbreviated) had no matching paths under broad totient missing, Pratt missing, iterated totient prime factor and least prime iterate patterns. Three independent cold mathematical audits of the entire 21,652-byte mathematical draft passed, including the weighted antichain, the chronological multiplicity property, uniformity in growing r, the Banks–Shparlinski lower construction and the conditional Elliott–Halberstam bound. No first claim is made for the recurrence (6), for the existence of the simple counterexample in informal discussions, the cited shifted-prime density theorem, or the full typical behavior of totient iterates. The mathematical novelty scope is the sharp weighted logarithmic envelope, its arbitrary multiplicity uniformity, and the stated positive-time extremal lower constants.
