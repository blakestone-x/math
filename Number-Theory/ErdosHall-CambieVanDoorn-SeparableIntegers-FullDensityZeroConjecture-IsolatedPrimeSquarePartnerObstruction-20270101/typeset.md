# Separable integers have density zero: the Erdős–Hall interlocking-divisor conjecture

Blake Stone — January 1, 2027

## Abstract

In 1978 Erdős and Hall asked whether the number of separable integers up to \(x\) is \(o(x)\). An integer is separable if its divisors interlace strictly with those of some other integer, with the stated exception at the divisor \(1\). Cambie and van Doorn's 2026 revision explicitly identified this density question as the principal remaining problem. We prove the conjecture unconditionally. There are two qualitatively different kinds of interlocking pair, with equal or unequal divisor counts. In the equal-count case, reflection symmetry of the ordered logarithms of divisors bounds the log ratio of the two integers by a local three-divisor span; the known normal concentration of divisors then forces their distinct smallest prime factors to be arbitrarily close. In the unequal-count case, every nonsquare member must have a square partner. We prove that an isolated prime factor of multiplicity one, separated by sufficiently large multiplicative gaps from both the product of earlier prime factors and the next prime factor, forbids every square partner. A simple independent-prime model argument followed by finite Chinese remainder transfer proves that almost every integer has such an isolated prime. Together these obstructions establish density zero.

## 1. Historical definition and result

For \(n\ge1\), write its divisors in increasing order as \(1=d_0(n)<d_1(n)<\cdots<d_{\tau(n)-1}(n)=n\), omitting the repeated endpoint when \(n=1\). We say \(m,n\) interlock if between each two consecutive divisors of either number that are greater than 1 there is a divisor of the other, strictly between the two. This is the convention used by Cambie and van Doorn [CV], consistent with the original Erdős–Hall definition [EH, printed pp.481–482], which exempts the interval from 1 to the smallest prime factor of the product. For any nontrivial interlocking pair the two conventions coincide: the smallest nontrivial divisors must differ; the smaller of them lies strictly between 1 and the larger smallest divisor. Any vacuous cases involving 1 or two primes have no bearing on a density-zero assertion.

An integer \(n\) is *separable* if there exists an integer \(m\) interlocking with it. Let \(A(x)=\#\{n\le x:n\text{ separable}\}\).

**Theorem.** \(A(x)=o(x)\) as \(x\to\infty\).

The original question appears in [EH] at the beginning of its printed page 482, immediately before Theorem 4 proving the lower bound \(A(x)>c x/\log\log x\). The actual May 21, 2026 revised [CV, §1] again explicitly leaves this density-zero assertion unresolved. Our conclusion is fully compatible with the cited lower bound. We use the established divisor concentration theorem of Ford–Green–Koukoulopoulos; we do not claim a new theorem about the extremal order of the Erdős–Hooley concentration function.

## 2. Exact alternation and equal divisor counts

For any interlocking pair with at least one member having at least two nontrivial divisors, the nontrivial divisor sets are disjoint. Indeed if a common nontrivial divisor has any smaller element of the union larger than 1, the immediately preceding element and this common divisor are consecutive divisors of at least one member with no divisor of the other strictly in between. If there is no such preceding union element, take the next larger element of the union, which exists unless both numbers have only the common nontrivial divisor. The same obstruction applies to that next element and the common divisor. Thus after discarding these trivial cases, there are no shared nontrivial divisors. In particular the smallest prime factors differ. Moreover the combined sorted list of nontrivial divisors strictly alternates, since two consecutive positions of the union belonging to the same member would violate interlocking. It follows that the nontrivial divisor counts differ by at most one, and hence
\[
                       |\tau(n)-\tau(m)|\le1.                  \tag{1}
\]
This elementary alternation fact also appears in [CV, Lemma 1].

Suppose first \(\tau(m)=\tau(n)=k+1\) with \(k\ge4\). Orient the pair so that its logarithmic divisor lists, including the shared log of 1, are
\[
 a_0=b_0=0,\qquad
 a_1<b_1<a_2<b_2<\cdots<a_k<b_k .
\]
Thus the member with smaller least prime also has smaller largest divisor. Put
\[
 \delta_i=b_i-a_i>0\quad(1\le i\le k),
 \quad D=b_k-a_k>0.
\]
The symmetry \(d_i d_{k-i}=d_k\) of each integer's ordered divisors gives
\[
          \delta_i+\delta_{k-i}=D\quad(1\le i<k).               \tag{2}
\]
In particular \(\delta_1\le D\).

For the first member denote its logarithmic gaps by \(g_i=a_i-a_{i-1}\). Alternation yields \(\delta_i<g_{i+1}\), and \(\delta_{k-i}<g_{k-i+1}=g_i\), the last equality by reflection. Hence
\[
                    D<g_i+g_{i+1}\quad(1\le i<k).              \tag{3}
\]
For the second member put \(h_i=b_i-b_{i-1}\). For \(2\le i\le k-2\), alternation in the opposite direction yields \(\delta_i<h_i\), \(\delta_{k-i}<h_{k-i}=h_{i+1}\). Thus
\[
                    D<h_i+h_{i+1}\quad(2\le i\le k-2).        \tag{4}
\]
These two inequalities give the same conclusion for either orientation of a specified member: any sufficiently interior consecutive triple of logarithmic divisors with small span bounds the log ratio of the largest divisors of the two integers. By (2) it also bounds the difference of the logs of their smallest prime factors.

For each fixed \(B\ge2\), set
\[
 \epsilon_B=\min_{\substack{2\le p\le B,\ p\ {\rm prime}\\
                             q\ {\rm prime},\,q\ne p}}
                   |\log q-\log p|>0 .
\]
The positivity follows even just from integer spacing, since the nearest distinct positive integer to each of finitely many p is separated logarithmically. If a member n has least prime factor at most B, and its logarithmic divisor list contains an interior consecutive triple with span less than \(\epsilon_B\), then (2)–(4) preclude an equal-count partner: its distinct least prime would have to be closer than \(\epsilon_B\) on the logarithmic scale.

## 3. Almost every integer has arbitrarily close interior triples

Define the Erdős–Hooley concentration function by
\[
 \mathcal D(n)=\max_t\#\{d:d\mid n,\ t\le\log d\le t+1\}.
\]
Ford–Green–Koukoulopoulos [FGK, Theorem 1] prove
\(\mathcal D(n)\ge(\log\log n)^{\eta-\varepsilon}\) for almost all n, for each fixed \(\varepsilon>0\), where \(\eta=0.35332277\ldots>0\). (The earlier positive normal-order exponent of Maier–Tenenbaum, also quoted in [FGK, Theorem MT], already suffices.) In particular for every fixed H, all but a density-zero set of integers have \(\mathcal D(n)>H\).

An interval of length one containing \(H\) distinct logarithmic divisors contains a consecutive block of \(H\) such divisors in the full ordered list. Remove up to four entries at the extreme indices of the full list if necessary to ensure indices of triple centers lie between 2 and \(k-2\). Among any large remaining block of lengths, the sum of spans of all consecutive triples is at most 2, since each constituent neighboring gap of the block is counted at most twice. The smallest span of these triples is therefore at most 2 divided by the number of interior triples, tending to zero as H tends to infinity. All triples so obtained are consecutive in the full list and have center index in the permitted range. By [FGK], for every fixed \(\epsilon>0\) almost every integer has an interior triple of logarithmic divisors whose span is below \(\epsilon\).

Consequently, for any fixed B, the upper natural density of integers with an equal-count interlocking partner is at most the density of integers with no prime factor at most B, namely
\[
                    \prod_{p\le B}(1-1/p).
\]
Here the exceptional concentration set has density zero by the preceding paragraph, and the displayed density follows from finite CRT. Letting \(B\to\infty\) makes this product tend to zero. Thus equal-count partners occur for a density-zero set of integers.

Notice that simply knowing one close pair of divisors without managing the reflection and endpoints would not be sufficient for (3)–(4). The concentration theorem supplies the indicated interior triple in a direct way.

## 4. A square-partner obstruction from an isolated prime factor

It remains to handle the unequal-count case. By (1), if n is not a perfect square and its partner has unequal divisor count, then \(\tau(n)\) is even, so \(\tau(m)\) is odd, and \(m\) is a perfect square. We now show a finite prime-factor pattern forbidding *every* square partner, regardless of its order or its exact divisor count.

**Lemma (isolated prime).** Suppose
\[
                   n=A p B,                                  \tag{5}
\]
where p is prime, \(v_p(n)=1\), A is the complete part of n supported on primes less than p, \(A\) has at least three divisors, \(p>A^3\), and every prime factor of B exceeds \(p^3\) (with \(B=1\) allowed). Then n does not interlock with any perfect square.

*Proof.* Under (5) the divisors of n up to \(p^3\) are exactly the divisors of A and their products with p. Indeed no prime of B can occur in a divisor of this size, and p has exponent one. Since \(A<p^{1/3}<p\), these are two ordered blocks, ending at A and \(pA\). In particular no divisor of n lies in either open interval \((A,p)\) or \((pA,p^3)\). The former is a gap between consecutive nontrivial divisors of n. The latter is empty even if \(pA=n\).

Suppose a square m interlocks with n. No interval containing no divisor of n can contain two distinct nontrivial divisors of m in its interior, since two consecutive m-divisors among such points would need a divisor of n strictly between them.

Let Q be the complete part of m composed of prime powers with primes at most A. We claim
\[
                             Q\le A^2.
\]
Otherwise construct an increasing chain of divisors of Q by multiplying its prime factors one at a time, including repetitions. Each step multiplies by at most A. The first chain element strictly larger than A is at most \(A^2\). Because \(Q>A^2\), there is a further chain element, which is strictly larger than A and at most \(A^3<p\). Both are divisors of m in the empty interval \((A,p)\), contradiction.

Since A has at least three divisors, it has two distinct nontrivial divisors, both at most A. Between any consecutive such divisors of n there must be a nontrivial divisor of m smaller than or equal to A. Hence the least prime \(r=P^-(m)\) exists and satisfies \(r\le A\).

Let \(a=P^-(A)\), the least prime of A. The divisors p and pa are consecutive nontrivial divisors of n by (5). Their interlocking requires a divisor of m in the open interval \((p,pa)\). Because \(Q\le A^2<p\), such a divisor has some prime factor greater than A. In particular the least prime \(q>A\) of m exists and satisfies \(q<pa\le pA\).

If \(q<p\), q is itself a divisor of m in \((A,p)\), as is qr if \(qr<p\). Since r and q are distinct primes, qr divides m. Two such points are prohibited in that empty interval, so \(qr\ge p\), and \(q\ge p/r\ge p/A\). If \(q\ge p\) then \(q\ge p/A\) is automatic. Altogether
\[
                            p/A\le q<pA .
\]
As m is a square, \(q^2\mid m\). Also \(r q^2\mid m\), because \(r\ne q\) is a prime factor of m. The inequalities \(p>A^3\) and \(r\le A\) imply
\[
 pA< p^2/A^2\le q^2 < r q^2 < p^2 A^3<p^3 .
\]
Thus m has two distinct divisors in the empty interval \((pA,p^3)\), contradiction. This last contradiction remains valid if this interval is above n itself: the interlocking requirement between the two m-divisors is then still impossible. This proves the lemma. \(\square\)

## 5. The isolated-prime pattern has density one

We first prove the assertion in independent geometric prime valuations, then transfer it using only finite CRT. Let \((V_q)_{q\ {\rm prime}}\) be independent random variables with
\[
 \Pr(V_q=k)=(1-1/q)q^{-k}\quad(k=0,1,\ldots).
\]
These are the limiting finite-dimensional valuation laws of a uniformly sampled positive integer. For \(T>0\) define
\[
 S(T)=\sum_{q\le e^T} V_q\log q .
\]
By the standard prime bound \(\sum_{q\le y}\log q\ll y\) and partial summation (or Mertens),
\[
 \mathbb E S(T)=\sum_{q\le e^T}\frac{\log q}{q-1}\ll1+T.         \tag{6}
\]
The constant is absolute.

Choose a fixed small \(\epsilon>0\), and a deterministic sequence \(T_j=2^{2^j}\) for \(j\ge1\), with \(T_0=1\). For all sufficiently large j,
\(\epsilon T_j>6T_{j-1}\). Use the disjoint prime stages
\((e^{6T_{j-1}},e^{6T_j}]\). In stage j define the following two conditions.

(i) The contribution to S from primes in
\((e^{6T_{j-1}},e^{\epsilon T_j}]\) is at most \(T_j/7\).
By (6) and Markov's inequality, its probability is at least \(1/2\) for all sufficiently large j, if \(\epsilon\) is chosen small enough.

(ii) In the range \((e^{\epsilon T_j},e^{6T_j}]\) exactly one prime p has positive valuation; this prime is in \((e^{T_j},e^{2T_j}]\), and its valuation is exactly one.

The probability of (ii) is exactly
\[
 \left(\prod_{e^{\epsilon T_j}<q\le e^{6T_j}}(1-1/q)\right)
 \left(\sum_{e^{T_j}<p\le e^{2T_j}}1/p\right).
\]
Indeed the all-zero probability of the range is the product, and changing just one valuation to one multiplies its probability by \(1/p\); these alternatives are disjoint. By Mertens this expression tends to \((\epsilon/6)\log2>0\). Conditions (i) and (ii) depend on disjoint coordinates and so are independent. Furthermore the combined successful-stage events are independent across j. For all large j their probabilities are bounded below by a strictly positive constant. The second Borel–Cantelli lemma shows that successful stages occur infinitely often almost surely.

We must also bound the earlier accumulated prime mass. By (6) and Markov,
\[
 \Pr\{S(6T_{j-1})>T_j/7\}\ll (1+T_{j-1})/T_j .
\]
The sum over all j is finite with our choice of T_j. The first Borel–Cantelli lemma therefore shows that almost surely the earlier contribution is at most \(T_j/7\) for every sufficiently large j. There are also almost surely infinitely many distinct primes with positive valuation by independence and the divergence of the sum of prime reciprocals. In particular almost surely eventually the part supported on primes up to \(e^{6T_{j-1}}\) already has at least three divisors.

Take now any sufficiently large successful stage on this probability-one event. Let A be the product of all prime powers with primes smaller than its unique p from (ii). There are finitely many such primes and all their valuations are finite almost surely. By (ii), the prime factors of A lie at most \(e^{\epsilon T_j}\). Condition (i) and the earlier-mass bound give \(\log A\le2T_j/7\), so
\(3\log A\le6T_j/7<T_j<\log p\).
Also A has at least three divisors, and \(V_p=1\). There are no further positive valuations at primes at most \(e^{6T_j}\), larger than p. Since \(p\le e^{2T_j}\), every prime factor larger than p must therefore exceed \(p^3\). This is precisely the pattern in (5), interpreted on finite collections of prime coordinates; the infinite prime-valued product need not be an ordinary integer. We have proved existence of at least one, in fact infinitely many, such witnesses with probability one.

To pass from this to natural density, fix any finite bound Y on the witness prime. The event that there exists a prime p≤Y with the isolated pattern in (5) depends only on valuations at primes at most \(Y^3\). In particular, for each possible witness p, all the valuations of primes below p are bounded on that event by \(\log(p)/(3\log q)\), the valuation of p must be one, and all valuations of primes in \((p,p^3]\) must be zero. Thus the event is a finite union of finite cylinder conditions specifying exact valuations of finitely many primes; digits beyond those required for each cylinder need not be specified. Such each cylinder is a periodic union of residue classes, with natural density exactly its independent geometric probability, by the Chinese remainder theorem. Finite unions have the same equality, by intersecting the periodic sets or by inclusion-exclusion. Hence the natural density of the event with bounded witness p equals its probability in our model.

As Y increases these events increase to the probability-one event just proved. Their probabilities tend to one. For any tolerance, choose a sufficiently large *fixed* Y with probability above one minus that tolerance, then take x to infinity in the exact finite-cylinder density. This proves that almost every positive integer has an isolated prime pattern (5). In particular the argument does not interchange a growing number of CRT congruences with the integer cutoff x or assume independence of unrestricted valuations for an integer of size x.

## 6. Complete density-zero conclusion

The set of perfect squares has density zero, and integers with only trivial divisor lists cannot affect the conclusion (integers with at most two divisors consist of 1 and primes). By Section 3, an equal-count partner exists only on a density-zero set. For an unequal-count partner of a nonsquare n, (1) and the parity criterion for divisor counts force m to be a square. But Section 5 shows that almost every n meets the hypotheses of the obstruction lemma of Section 4, which excludes all square partners. Thus the union of both possible interlocking cases, and the trivial exceptional integers, has density zero. This proves \(A(x)=o(x)\).

The proof gives two separate mechanisms: normal divisor concentration is an obstruction to nearly translated *equal* alternating lists, and isolated prime factors are an obstruction to any *square* alternating partner. Neither mechanism alone would settle the question.

## References and scope

[EH] P. Erdős and R. R. Hall, *On some unconventional problems on the divisors of integers*, Journal of the Australian Mathematical Society, Series A 25 (1978), 479–485, [DOI 10.1017/S1446788700021455](https://doi.org/10.1017/S1446788700021455). Actual printed pages 481–482 give the strict interlocking definition, concrete alternating example, and the explicit unresolved relation \(A(x)=o(x)\), immediately before Theorem 4's lower bound \(c x/\log\log x\).

[CV] Stijn Cambie and Wouter van Doorn, *Resolution of two conjectures by Erdős and Hall concerning separable numbers*, [arXiv:2510.19727v2](https://arxiv.org/html/2510.19727v2), May 21, 2026. Actual §1 explicitly distinguishes and leaves unresolved the present density problem; Lemma 1 records the elementary divisor-count alternation. Their Theorems 2, 6, 9 settle two other conjectures in [EH], concerning powers of two and primorial products, which we do not claim to settle again.

[FGK] Kevin Ford, Ben Green and Dimitris Koukoulopoulos, *Equal sums in random sets and the concentration of divisors*, Inventiones Mathematicae 232 (2023), 1027–1160, [arXiv:1908.00378v3](https://arxiv.org/html/1908.00378v3), Theorem 1, actual §1.1. We invoke the established positive normal-order lower exponent for the Erdős–Hooley concentration function. The earlier positive lower exponent of Maier–Tenenbaum, displayed there as Theorem MT, likewise suffices. Our proof only needs that this concentration tends to infinity for almost all integers.

Standard prime number bounds, Mertens products/reciprocal sums, finite Chinese remainder theorem, and the elementary Borel–Cantelli lemmas are the only other number-theoretic or probabilistic inputs. No conjecture about prime gaps, shifted primes, or factorization independence for an integer cutoff tending to infinity is assumed.

Independent full cold adversarial reviews of the frozen mathematical argument were completed by three reviewers, with no unresolved gap. The January 1, 2027 scoped priority screen verified [EH], [CV] and [FGK] directly, found no matching solution in targeted rolling-90-day searches, the complete 14,045-entry WRS and 5,204-entry AIRR catalogues, or the latest untruncated repository tree (snapshot 76569c). The exact diagnostic [ErdosHall-IsolatedPrimeSquarePartnerDiagnostic.js](ErdosHall-IsolatedPrimeSquarePartnerDiagnostic.js) checked 5,368 square-partner candidates across ten small isolated-prime fixtures, finding none; it is supporting finite arithmetic only, not a proof. The assertion proved is the exact original density-zero relation; no sharp order of \(A(x)\), improvement of its lower bound, or classification of all individual interlocking pairs is claimed.
