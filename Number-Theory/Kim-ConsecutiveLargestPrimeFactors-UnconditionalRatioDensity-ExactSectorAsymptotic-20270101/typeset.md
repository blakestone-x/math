# Consecutive largest prime factors: unconditional density of the ratio set and an exact logarithmic-sector asymptotic

## Abstract

Write \(P(n)\) for the largest prime divisor of \(n\ge2\). Sungjin Kim's published 2020 Theorem 3 established conditionally, using the prime-tuples conjecture, that every nonnegative real number is a limit point of \(P(n+1)/P(n)\). We remove that hypothesis and give a quantitative restricted asymptotic. For fixed \(1/2<\tau_1<\tau_2<16/31\), \(0<A<B<\infty\), and \(0\le c<d\le1\), the number of integers \(cX<n\le dX\), \(X^{\tau_1}<P(n)\le X^{\tau_2}\), with \(A<P(n+1)/P(n)\le B\) is asymptotic to
\[
(d-c)\log(B/A)(\tau_1^{-1}-\tau_2^{-1})\,\frac{X}{\log X}.
\]
The proof transfers an established Kloosterman-sum estimate over primes to shrinking intervals for modular reciprocals, and uses their unique correspondence with consecutive integers having both largest prime factors greater than \(\sqrt{n+1}\). No unrestricted ratio asymptotic is claimed.

## 1. Source problem and analytic input

Kim, *Two Remarks on the Largest Prime Factors of n and n+1*, J. Integer Sequences 23 (2020), Article 20.10.1, published October 16, 2020, Theorem 3 (conditional), p.3: https://cs.uwaterloo.ca/journals/JIS/VOL23/Kim/kim22.pdf. Its proof is in Section 4.3. The conditional hypothesis is the prime-tuples conjecture stated in Conjecture 4. Theorem 2 already gives unconditional occurrences approaching 1 from either side with lower bound \(X/(\log X)^{50}\); the introductory elementary argument based on Barry Cipra gives an unsigned neighborhood-of-one count \(\gg X/(\log X)^2\). In addition, Zhiyuan Yang, *Note on the largest prime factors of consecutive integers*, arXiv:2610.23280v1 (October 16, 2026), Theorem 1.7, has already raised both one-sided near-one bounds to \(\gg X/\log X\). His Section 5 uses prime factors in adjacent multiplicative bins below \(X^{1/2}\), subtracting terms with larger cofactor primes using an averaged distribution estimate. This important recent antecedent is explicitly credited. Our different result is the exact sector asymptotic with both prime factors above \(\sqrt{X+1}\), arbitrary fixed positive ratio intervals, and the resulting full unconditional formulation of Kim's Theorem 3. We do not claim the first near-one order bound.

Use the following known theorem, from M. A. Korolev and M. E. Changa, *New Estimate for Kloosterman Sums with Primes*, Mathematical Notes 108 (2020), 87–93, DOI 10.1134/S0001434620070081, Theorem 1 (Russian edition Mat. Zametki 108, no.1, p.95, equation (1.3)). For any positive integer modulus \(q\), any \(0<\delta<1/100\), any \(0<\epsilon\le1/6\), and sufficiently large \(q\), uniformly in \(a\) coprime to \(q\) and \(q^{1/2+\epsilon}\le Y\le q^{3/2}\), the von Mangoldt-weighted reciprocal exponential sum
\[
T_q(Y,a)=\sum_{\substack{m\le Y\\(m,q)=1}}\Lambda(m)e^{2\pi i a\overline m/q}
\]
obeys, in the subrange \(q^{12/13}\le Y\le q^{3/2}\),
\[
|T_q(Y,a)|\ll_{\delta,\epsilon}Yq^\delta Y^{-1/16}.
\]
Here \(\overline m\) is the multiplicative inverse modulo \(q\). Only the subrange \(Y\asymp q\) for prime moduli is needed. In the notation below \(p\) always denotes the prime modulus, and \(q\) a second prime (rather than the modulus of the cited theorem). This reciprocal estimate is an external published input, not a new estimate proved here. Earlier prime-reciprocal bounds of Fouvry–Shparlinski are antecedents to the analytic mechanism.

## 2. Uniform prime reciprocal discrepancy

Fix real numbers \(0<a<b<\infty\). For a prime modulus \(p\), let
\[
Q_p(a,b)=\{q:q\text{ prime},\ ap<q\le bp,\ q\ne p\}.
\]
For every fixed \(\kappa>0\) we have, uniformly in intervals \(I\subset[0,1]\) (allowing any endpoint convention),
\[
\#\{q\in Q_p(a,b): \overline q/p\in I\}
=|I|\# Q_p(a,b)+O_{a,b,\kappa}(p^{15/16+\kappa}).\tag{1}
\]
In this formula \(\overline q\in\{1,\dots,p-1\}\) is the least positive inverse of \(q\bmod p\) and \(|I|\) is the real interval length.

Proof. Choose \(0<\delta<\min(1/100,\kappa/2)\), and for example \(\epsilon=1/12\). For all \(Y\in[ap,bp]\) and sufficiently large \(p\), the hypotheses of the cited theorem hold uniformly, so \(T_p(Y,h)=O_{a,b,\delta}(p^{15/16+\delta})\) for every \(h=1,\dots,p-1\). The contributions from prime powers of exponent at least 2 to this weighted sum have absolute value \(O(\sqrt p(\log p)^2)\): there are \(O(\log p)\) possible exponents, each with at most \(O(\sqrt p)\) possible bases, and each summand has magnitude at most \(O(\log p)\). Subtracting these terms and the lower endpoint \(ap\), then applying summation by parts with the weight \(1/\log t\) gives
\[
\left|\sum_{q\in Q_p(a,b)}e^{2\pi i h\overline q/p}\right|
\ll_{a,b,\delta}p^{15/16+\delta}.
\]
In fact one gains a logarithm, which is not needed. The prime \(p\) is excluded throughout by the coprimality condition.

Let \(J\) be the consecutive residues \(j\in\{0,\dots,p-1\}\) such that \(j/p\in I\). Empty/full intervals and choices of endpoints are admissible; \(\big||J|-p|I|\big|\le2\). Expand its indicator in additive characters of \(\mathbb Z/p\mathbb Z\), with Fourier coefficients \(p^{-1}\sum_{j\in J} e^{-2\pi i h j/p}\). For \(h\ne0\), the geometric-series bound gives absolute coefficient at most \(1/[p|\sin(\pi h/p)|]\ll1/\min(h,p-h)\). Their total absolute sum is \(O(\log p)\). The zero frequency contributes \((|J|/p)\#Q_p\); replacing \(|J|/p\) by \(|I|\) costs \(O_{a,b}(1)\) since \(\#Q_p\le bp\). The nonzero frequencies have total contribution \(O(p^{15/16+\delta}\log p)\), absorbed by \(p^{15/16+\kappa}\). This proves (1), even when \(I\) shrinks with \(p\).

By the prime number theorem,
\[
\#Q_p(a,b)=(b-a)\frac{p}{\log p}(1+o(1))\qquad(p\to\infty).\tag{2}
\]
The error is uniform over all sufficiently large \(p\) for each fixed \(a,b\); excluding \(p\) changes at most one term.

## 3. Arithmetic bijection

Fix \(X>0\), and all fixed sector parameters as in the abstract. Write \(p\) for a prime in \((X^{\tau_1},X^{\tau_2}]\) and \(q\) for a prime in \((Ap,Bp]\), with \(p\ne q\). For sufficiently large \(X\) both \(p,q>\sqrt{dX+1}\), uniformly across these ranges, and \(pq>dX+1\). Set \(v=\overline q\in\{1,\dots,p-1\}\). Consider
\[
n=qv-1.\tag{3}
\]
If \(cX<n\le dX\), then \(n\) is divisible by \(p\), since \(qv\equiv1\bmod p\). It is positive (also if \(c=0\), since \(q\ge2,v\ge1\)); hence \(n=pu\) with a positive integer \(u\). The bound \(n\le dX<p^2\) gives \(u<p\), and \(qv=n+1\le dX+1<q^2\) gives \(v<q\). Consequently \(P(n)=p,P(n+1)=q\), and \(n\ge2\). There is no equality ambiguity at the largest prime.

Conversely, an integer counted by the desired sector count has \(p=P(n),q=P(n+1)\); these are distinct because \(n,n+1\) are coprime. Let \(u=n/p,v=(n+1)/q\). Then \(qv-pu=1\), \(v>0\), and \(v\le(dX+1)/q<p\). Thus \(v\) is exactly the least positive inverse of \(q\) modulo \(p\). This proves a bijection between the counted integers and ordered prime pairs in the specified ranges satisfying (3) and the interval bound. In particular no multiplicity factor appears, and the direction of the ratio is \(q/p\).

Writing \(z=\overline q/p\), the remaining interval condition is exactly
\[
\frac{cX+1}{pq}<z\le\frac{dX+1}{pq}.\tag{4}
\]
All these thresholds lie in \([0,1]\) for large \(X\), since \(p,q\gg X^{\tau_1}\) and \(2\tau_1>1\).

## 4. Exact sector asymptotic

For clarity denote the count by \(N_X(c,d;A,B;\tau_1,\tau_2)\). Choose a fixed finite partition \(A=t_0<t_1<\cdots<t_J=B\). In each bin \((a,b]=(t_{j-1},t_j]\), the primes \(q\) obey \(ap<q\le bp\). A sufficient lower interval for (4) is
\[
I^-_{p,j}=\left((cX+1)/(ap^2),(dX+1)/(bp^2)\right],
\]
regarded as empty when the upper endpoint does not exceed the lower. A necessary upper interval is
\[
I^+_{p,j}=\left((cX+1)/(bp^2),(dX+1)/(ap^2)\right].
\]
The lower inclusion follows because \(pq>ap^2\) and \(pq\le bp^2\); the upper inclusion follows from the same inequalities in the opposite direction. Their lengths are, respectively,
\[
\frac{X}{p^2}[d/b-c/a]_+ +O_{a,b}(p^{-2}),\qquad
\frac{X}{p^2}(d/a-c/b)+O_{a,b}(p^{-2}),\tag{5}
\]
where \(s_+=\max(s,0)\). The second coefficient is positive. The errors include the \(+1\)'s in (4); for the first expression use the Lipschitz property of the positive part.

Applying (1) and (2) to these two intervals, for each bin the counts of admissible prime pairs are bracketed by the corresponding quantities
\[
(b-a)L^\pm_j X\sum_{X^{\tau_1}<p\le X^{\tau_2}}\frac1{p\log p}
   +o\left(X\sum_{X^{\tau_1}<p\le X^{\tau_2}}\frac1{p\log p}\right)
   +O\left(\sum_{p\le X^{\tau_2}}p^{15/16+\kappa}
           +\sum_{X^{\tau_1}<p\le X^{\tau_2}}\frac1{p\log p}\right),\tag{6}
\]
where \(L^-_j=[d/b-c/a]_+\), \(L^+_j=d/a-c/b\). This statement means the corresponding upper and lower inequalities with an error bounded in absolute value by the indicated terms. The \(o\)-term is uniform because the finitely many interval endpoints are fixed and the smallest \(p\) tends to infinity. If a lower coefficient vanishes the count bound remains valid. Replacing the prime count by its main term in (5) contributes at most the displayed relative error, also in this case.

Choose \(\kappa>0\) small enough that
\[
\tau_2(31/16+\kappa)<1.
\]
This is possible precisely because \(\tau_2<16/31\). Trivially summing over at most \(X^{\tau_2}\) primes,
\[
\sum_{p\le X^{\tau_2}} p^{15/16+\kappa}
=O(X^{\tau_2(31/16+\kappa)})=o(X/\log X).\tag{7}
\]
For the remaining prime sum, the prime number theorem and partial summation imply
\[
\sum_{X^{\tau_1}<p\le X^{\tau_2}}\frac1{p\log p}
=\frac{\tau_1^{-1}-\tau_2^{-1}+o(1)}{\log X}.\tag{8}
\]
Indeed the sum is the Stieltjes integral of \(1/(t\log t)\) against \(\pi(t)\). Replace \(\pi(t)\) by \(\mathrm{Li}(t)+o(t/\log t)\) uniformly on the interval. The endpoint errors are \(o(1/(\log X)^2)\), and integrating the absolute derivative of \(1/(t\log t)\) against the error gives \(o(\int dt/(t(\log t)^2))=o(1/\log X)\). The main integral is \(1/\log(X^{\tau_1})-1/\log(X^{\tau_2})\).

Sum (6) over the finitely many bins and multiply by \((\log X)/X\). By (7) and (8) the liminf is at least
\[
(\tau_1^{-1}-\tau_2^{-1})\sum_j(b-a)[d/b-c/a]_+,
\]
and the limsup at most the same prefactor times
\[
\sum_j(b-a)(d/a-c/b).
\]
As the partition mesh tends to zero, both sums converge to \((d-c)\int_A^B dt/t=(d-c)\log(B/A)\): the summands divided by \(b-a\) converge uniformly to \((d-c)/t\) for \(t\in[a,b]\), since \(A>0\) and taking the positive part does not increase the approximation error. The order of limits is important: each partition is fixed while \(X\to\infty\), and only afterwards is it refined. Thus the limsup and liminf coincide, proving the abstract's exact asymptotic.

## 5. Unconditional consequence for Kim's Theorem 3

Choose any one pair of admissible exponents \(1/2<\tau_1<\tau_2<16/31\), and for example \(c=1/2,d=1\). For every fixed interval \(0<A<B<\infty\), the theorem gives a strictly positive leading coefficient, hence infinitely many distinct \(n\) with \(A<P(n+1)/P(n)\le B\), indeed at least a fixed positive multiple of \(X/\log X\) already in \((X/2,X]\) for all sufficiently large \(X\).

For any fixed \(r>0\), choose a sequence of positive-width intervals contained in \((0,\infty)\) whose endpoints converge to \(r\). Choose \(X\) successively sufficiently large that each interval contains such a ratio from a new integer \(n>X_{\rm previous}\), using the \(c=1/2\) bound. This produces a sequence \(n\to\infty\) whose ratios tend to \(r\). The same procedure with intervals \((1/(2j),1/j]\) gives the endpoint \(0\), and with \((j,2j]\) gives divergence to \(+\infty\) in the extended real line. In particular 1 can be approached from either side. This proves unconditionally that the set of finite real limit points is exactly \([0,\infty)\), since the ratios are positive.

For a fixed one-sided neighborhood of 1, select a smaller positive interval on the same side, and apply the theorem. This recovers the order-at-least \(X/\log X\) one-sided lower bounds already established by Yang's recent Theorem 1.7, strengthening them only in the sense of the explicit restricted-sector asymptotic furnished here. The earlier elementary argument giving a two-sided neighborhood lower bound \(X/(\log X)^2\) is historical background. The stronger quantitative conclusion is an exact asymptotic **only with the additional largest-prime-factor sector restriction**: unrestricted ratio counts, shrinking ratio intervals, equality at either exponent endpoint, and any optimality of the exponent \(16/31\) are not asserted. The exponent cutoff here is an elementary consequence of the stated reciprocal bound and our individual-prime summation, rather than a conjectured barrier.

## 6. Attribution and audit scope

The source problem is the explicit conditional result in Kim's published Theorem 3, not an inference from a broad research theme. The reciprocal prime-sum theorem and the prime number theorem are old, credited analytic inputs. The Bézout correspondence is anticipated in Kim's introductory discussion of Cipra's proof; the new transfer imposes the fixed ratio interval and shrinking reciprocal window and yields the sector asymptotic. Earlier work on controlling normalized logarithms of largest prime factors of consecutive integers does not itself imply a fixed multiplicative-ratio count of this size, and we claim no new joint Dickman law or full logarithmic-scale classification.

Initial exact-title and synonym searches of current and historical literature for Kim's ratio limit points, unconditional density, reciprocal/Kloosterman constructions, and exact fixed-ratio counts gave the source paper and the current Yang Thm1.7 (credited above), but not the exact arbitrary-ratio sector theorem. The latter result is not a claim that Yang's below-square-root technique cannot be adapted to other ratio bins. The raw WRS 14,045-entry and AIRR 5,021-entry snapshots had no match for the exact source, author, ratio/limit-point or reciprocal terminology in the targeted expressions. Own repository exact source filename and Korolev–Changa searches gave no results; broader keywords only unrelated prime-factor results. Independent cold/prior checks are requested before publication.

### References

1. S. Kim, Two Remarks on the Largest Prime Factors of n and n+1, J. Integer Sequences 23 (2020), Article 20.10.1, Theorems 2 and 3, Section 4.3. https://cs.uwaterloo.ca/journals/JIS/VOL23/Kim/kim22.pdf
2. M. A. Korolev and M. E. Changa, New Estimate for Kloosterman Sums with Primes, Mathematical Notes 108 (2020), 87–93, Theorem 1; DOI 10.1134/S0001434620070081. Original Russian article Mat. Zametki 108 (2020), no.1, equations (1.2)–(1.3).
3. Z. Yang, Note on the largest prime factors of consecutive integers, arXiv:2610.23280v1, Theorem 1.7 and Section 5. https://arxiv.org/abs/2610.23280
4. P. Erdős and C. Pomerance, On the largest prime factors of n and n+1, Aequationes Math. 17 (1978), 311–321, cited by Kim for ordering and ordinary closeness bounds.
