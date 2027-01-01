# Sharp logarithmic order for separable integers: matching Erdős–Hall's 1978 lower bound

Blake Stone — January 1, 2027

## Abstract

Erdős and Hall asked in 1978 whether the number \(A(X)\) of integers at most \(X\) whose divisors strictly interlock with the divisors of another integer has density zero. They proved the lower bound \(A(X)\gg X/\log\log X\). We prove the matching upper bound and consequently determine the sharp order \(A(X)\asymp X/\log\log X\). This quantitatively strengthens the companion density-zero proof. The new mechanism is small-prime conditioning followed by a least-prime-adapted discretization and independent-block amplification of the Ford–Green–Koukoulopoulos equal-subset-sums theorem. The probability of a nonsquare integer having a square interlocking partner is even smaller: \(O_B((\log\log X)^{-B})\) for every fixed \(B>0\). The lower bound is the original Erdős–Hall theorem; the classical Kubilius approximation, its Tenenbaum sharpening, and the logarithmic random-set result are explicitly used as external theorems.

## 1. Result and source

For an integer \(n\ge1\), write its increasing divisor sequence as \(1=d_0(n)<d_1(n)<\cdots<d_{\tau(n)-1}(n)=n\), with the usual singleton convention at \(n=1\). Two distinct integers interlock if each gap between consecutive nontrivial divisors of either contains a divisor of the other strictly inside. As in Erdős–Hall [EH, printed pp.481–482], the gap at \(1\) is exempted when it meets the smallest nontrivial divisor of the union. Cambie–van Doorn [CV, §1] again stated the zero-density question in their 2026 revision. The two conventions agree for nontrivial alternating pairs, and any differing vacuous cases have at most \(O(X/\log X)\) integers.

Let \(A(X)\) count the separable integers, namely those having an interlocking partner without any bound imposed on the partner. Put \(L=\log\log X\), with all assertions asymptotic as \(X\to\infty\).

**Theorem 1.** There are absolute positive constants \(c,C\) such that
\[
                 c\,\frac{X}{\log\log X}\le A(X)
                 \le C\,\frac{X}{\log\log X}.
\]
In fact, if \(A_{\ne}(X)\) counts integers at most \(X\) admitting an interlocking partner with a different divisor count, then for every fixed \(B>0\),
\[
                    A_{\ne}(X)\ll_B \frac{X}{(\log\log X)^B}.
\]
Thus the main-scale population consists of integers admitting equal-divisor-count partners.

The lower bound is precisely [EH, Theorem 4, p.482, proof pp.484–485]. Their construction takes rough squarefree integers and replaces each prime by its next prime; the crude union bound for extremely close relatively prime divisor pairs then leaves a set of size \(\gg X/\log\log X\). No new lower bound or exact leading constant is claimed here. We focus on the upper bounds.

## 2. Deterministic certificates

We recall and prove the two short certificates from the companion density-zero argument [S]. For any pair with at least one member having two or more nontrivial divisors, the two nontrivial divisor sets are disjoint: if a common element has an immediately preceding or following element in their sorted union, that neighbor and the common element are consecutive divisors of one integer with no strict intermediate divisor of the other. If this does not occur, there is only one nontrivial union element, a vacuous case. The union therefore strictly alternates, and
\[
                       |\tau(m)-\tau(n)|\le1.                 \tag{1}
\]

For an equal-count nontrivial pair, orient the logarithmic divisor sequences as
\[
 a_0=b_0=0,\quad a_1<b_1<a_2<b_2<\cdots<a_k<b_k.
\]
For \(1\le i\le k\) put \(\delta_i=b_i-a_i\) and \(D=b_k-a_k\). Reflection of each divisor list about its logarithmic midpoint gives
\[
           \delta_i+\delta_{k-i}=D\quad(1\le i<k).            \tag{2}
\]
Hence \(0<\delta_1<D\) for \(k\ge2\). If \(g_i=a_i-a_{i-1}\) and \(h_i=b_i-b_{i-1}\), then for \(2\le i\le k-2\),
\[
 D<g_i+g_{i+1},\qquad D<h_i+h_{i+1}.                            \tag{3}
\]
Indeed \(\delta_i<g_{i+1}\), \(\delta_{k-i}<g_{k-i+1}=g_i\), and also \(\delta_i<h_i\), \(\delta_{k-i}<h_{k-i}=h_{i+1}\). If \(p\) is the least prime of either member, the distinct least prime of its partner has logarithmic distance from \(\log p\) at least
\[
                    \log(1+1/p)\ge \frac1{2p}.
\]
The inequality follows from the integer spacing and \(\log(1+t)\ge t/(1+t)\) for \(t>0\). Thus an interior consecutive triple of logarithmic divisors of span less than \(1/(3p)\) rules out all equal-count partners. It suffices to produce three distinct, not necessarily consecutive, logarithmic divisors in that span, all strictly larger than \(\log p\) and all strictly smaller than \(\log n\). Passing to a consecutive triple in the interval puts its center in the range in (3).

The second certificate handles unequal counts.

**Lemma 2.** Suppose \(n=ApB'\), where \(p\) is a prime, \(A\) is the complete part supported on primes below \(p\), \(\tau(A)\ge3\), \(v_p(n)=1\), \(p>A^3\), and every prime factor of \(B'\) exceeds \(p^3\). Then \(n\) has no square interlocking partner.

*Proof.* The divisors of \(n\) up to \(p^3\) are those of \(A\) and their multiples by \(p\). Both \((A,p)\) and \((pA,p^3)\) contain no divisor of \(n\). No such open interval can contain two distinct nontrivial divisors of a putative interlocking partner \(m\).

Suppose \(m\) is square. Its complete part \(Q\) on primes \(\le A\) satisfies \(Q\le A^2\): otherwise multiply its prime factors one by one, the first product above \(A\) is at most \(A^2\) and the next is at most \(A^3<p\); both lie in the first empty interval. Two nontrivial divisors of \(A\) require a nontrivial divisor of \(m\) between them, so \(m\) has least prime \(r\le A\). Put \(a=P^-(A)\). The consecutive divisors \(p,pa\) of \(n\) require a divisor of \(m\) in \((p,pa)\). Since \(Q\le A^2<p\), there is a prime factor of \(m\) greater than \(A\); let \(q\) be the least such prime. Then \(q<pa\le pA\). If \(q<p\), the divisor \(rq\) cannot also belong to \((A,p)\), because \(q\) is already in that interval. Consequently \(rq\ge p\). If \(q\ge p\), the same lower bound \(q\ge p/A\) holds trivially. Since \(m\) is square, \(q^2,rq^2\) are distinct divisors of \(m\), and
\[
                 pA<p^2/A^2\le q^2<rq^2<p^2A^3<p^3.
\]
This contradicts the second empty interval, even when that interval lies above \(n\) itself. \(\square\)

As a nonsquare has an even divisor count, (1) shows any unequal-count partner of a nonsquare must be a square.

## 3. Uniform probabilistic transfer

Let \((V_q)\), indexed by primes \(q\), be independent geometric valuations:
\[
              \Pr(V_q=j)=(1-1/q)q^{-j},\qquad j\ge0.          \tag{4}
\]
Put
\[
                 y=\exp((\log X)^{1/2}),\qquad u=\log X/\log y.
\]
We use the classical Kubilius model with Tenenbaum's quantitative strengthening [T]; the full-vector version is stated explicitly in Ford [F, Lemma 2.1]. For any \(\varepsilon>0\), if \(N\) is uniform on the positive integers \(\le X\), then
\[
 d_{\rm TV}\big((v_q(N))_{q\le y},(V_q)_{q\le y}\big)
            \ll_\varepsilon u^{-u}+X^{-1+\varepsilon}.       \tag{5}
\]
In particular (taking \(\varepsilon=1/2\)), the error is \(o(L^{-B})\) for every fixed \(B>0\). Our events below are measurable with respect to this vector. The property that a certificate forbids a partner is valid for every omitted large-prime completion of the vector, so one application of (5) at the end of each estimate suffices. No independence of actual integer valuations conditional on an actual least prime is asserted.

We also use Mertens' estimates, \(\mathbb E V_q=1/(q-1)\), and the classical prime number theorem with de la Vallée Poussin error. Specifically, for some absolute \(c_0>0\), partial summation of \(\pi(z)=\operatorname{Li}(z)+O(z e^{-c\sqrt{\log z}})\) gives, uniformly for real \(b>a\ge3\),
\[
       \sum_{e^a<q\le e^b}\frac1q
         =\log(b/a)+O(e^{-c_0\sqrt a}).                       \tag{6}
\]
Indeed the error is bounded by endpoint terms and the integral of \(e^{-c\sqrt{\log z}}/z\) from \(e^a\) to infinity, absorbing its polynomial factor by decreasing \(c_0\).

## 4. Equal-sum blocks with an arbitrarily strong failure exponent

Let \(\mathscr A\) be the logarithmic random set on positive integers, each \(i\) independently present with probability \(1/i\). We need only the following qualitative consequence of Ford–Green–Koukoulopoulos [FGK, Problem 1 and Theorem 2]: there is a fixed \(c_*>0\) such that, as the integer \(D\to\infty\), the probability of three distinct equal-sum subsets of \(\mathscr A\cap[D^{c_*},D]\) tends to one. To see this from their proved theorem alone, choose a sufficiently large fixed \(r\ge2\) for which \(\beta_{2^r}>0\), guaranteed by their positive exponential lower bound on \((\beta_{2^r})^{1/r}\). The definition of the supremum \(\beta_{2^r}\) provides a positive exponent with the probability-one limit, and any smaller positive exponent works by containment. Three subsets can be chosen from the \(2^r\) subsets. We need no announced exact value of \(\beta_3\).

Here is the amplification consequence, with a freely chosen fixed exponent \(b>0\). Choose \(0<\alpha<\min(c_*,1)\) and \(\delta=\alpha^{b}\). For every sufficiently large integer \(D\) and real \(I\) tending to infinity with \(1<I\le D\), the probability of no three equal-sum subsets contained in \(\mathscr A\cap (I,D]\) is at most
\[
                  C_b\left(\frac{\log I}{\log D}\right)^b.   \tag{7}
\]
To prove this, take
\[
 m=\left\lfloor
      \frac{\log(\log D/\log I)}{\log(1/\alpha)}
     \right\rfloor\ge0.
\]
The \(m\) disjoint blocks \((D^{\alpha^{j+1}},D^{\alpha^j}]\), \(0\le j<m\), lie in \((I,D]\). Write \(U=D^{\alpha^j}\) for the upper endpoint of a block and \(D'=\lfloor U\rfloor\). For sufficiently large \(U\) (uniform over all blocks since \(U\ge I\)), one has \((D')^{c_*}>U^\alpha\). The block therefore contains \([(D')^{c_*},D']\). The probability of failure in each block is at most \(\delta\) by the fixed-\(c_*\) limit: the definition of convergence to one gives a common finite threshold for all integer \(D'\) bigger than it. The events from the disjoint blocks are independent. Failure in every block has probability at most \(\delta^m\le\delta^{-1}(\log I/\log D)^b\), also valid if \(m=0\). This proves (7). The mechanism is independent-block amplification of a qualitative theorem, not a rate claim for the individual FGK block.

## 5. Least-prime-adapted discretization

We prove that the probability of failure to obtain the triple certificate in Section 2 is \(O(L^{-1})\) in the model (4). Let \(p\) denote the smallest occupied prime coordinate, if one exists below \(y\). First discard the case \(p>\exp(L/10)\), including no occupied coordinate below this threshold. Its probability is at most
\[
                   \prod_{q\le e^{L/10}}(1-1/q)\ll L^{-1}.
\]
Fix a possible least prime \(p\le e^{L/10}\). Conditional on this least prime, the coordinates on primes greater than \(p\) remain independent with their original laws (4).

Take the following integer scales, depending on \(p,L\):
\[
 K=\lceil100pL^2\rceil,\qquad I=\lceil K L^3\rceil,\qquad
 D=\lfloor K\log y\rfloor-1 .
\]
For sufficiently large \(X\) these satisfy \(1<I<D\),
\[
 \log I=\log p+O(\log L),\qquad
 L/2\le\log D\le (3/5+o(1))L.                                \tag{8}
\]
These estimates are uniform for all such \(p\). For each integer \(I<i\le D\) use the prime bin
\[
                    \mathcal P_i=(e^{i/K},e^{(i+1)/K}].
\]
Bins lie above \(p\) and at most \(y\). Their occupancy indicators \(Z_i=1_{\{\exists q\in\mathcal P_i:V_q>0\}}\) are conditionally independent Bernoulli variables. We estimate their parameters by (6):
\[
 R_i:=\sum_{q\in\mathcal P_i}\frac1q
       =\log(1+1/i)+O(e^{-c_0 L^{3/2}}).
\]
By the union bound and the second Bonferroni inequality,
\(R_i-R_i^2/2\le\Pr(Z_i=1\mid p)\le R_i\). In particular
\[
 \left|\Pr(Z_i=1\mid p)-\frac1i\right|
             \ll i^{-2}+e^{-c_0 L^{3/2}}.
\]
The full conditional occupancy-vector distribution is within \(O(L^{-3})\) total variation of the independent Bernoulli indicators of \(\mathscr A\cap(I,D]\): couple each coordinate optimally and sum the error using
\[
          \sum_{i>I}i^{-2}\ll I^{-1},\qquad
          D e^{-c_0 L^{3/2}}=o(L^{-3})
\]
by (8). This estimate is uniform in \(p\), despite the changing discretization mesh. The very large lower bin boundary \(e^{L^3}\) is what controls the prime-number-theorem error at that fine mesh.

In the comparison logarithmic random set, the number \(M\) of occupied coordinates has mean at most \(\sum_{i\le D}1/i=O(L)\). For instance \(\mathbb E 2^M\le \exp(O(L))\), whence \(\Pr(M>L^2)\le\exp(-cL^2)\). Combine this with (7), using \(b=3\), and the coupling. Except on a conditional event of probability at most
\[
                  C\left(\frac{\log I}{\log D}\right)^3
                  + O(L^{-3}),                              \tag{9}
\]
the actual bin occupancy has three distinct equal-sum subsets \(E_1,E_2,E_3\), and no more than \(L^2\) occupied bins in total.

Choose one prime \(q_i\) with \(V_{q_i}>0\) from each occupied bin (e.g. its smallest such prime). Define \(d_j=\prod_{i\in E_j}q_i\). The subsets are nonempty since their sums are equal, their indices are strictly positive, and the subsets are distinct. They give distinct actual divisors of every integer with the given valuation vector, by unique factorization and the use of disjoint bins. Also,
\[
                  \log q_i=\frac{i}{K}+\eta_i,\quad
                  0<\eta_i\le 1/K .
\]
The common integer sum of the indices therefore cancels, and
\[
         \max_j\log d_j-\min_j\log d_j\le L^2/K
                           \le1/(100p)<1/(3p).
\]
Every \(d_j>p\), and the least prime \(p\) is not used in any \(d_j\), so every \(d_j<n\) in every integer completion \(n\). This ensures the interior-index condition of Section 2; no cutoff involving the unknown large-prime part of \(n\) is needed. The triple certifies impossibility of an equal-count partner.

It remains to average (9) over \(p\). Put \(T=\log p\) (or \(+\infty\) if no prime occupied). By Mertens,
\[
          \Pr(T>t)=\prod_{q\le e^t}(1-1/q)
                     \ll (1+t)^{-1},\qquad 1\le t\le L/10.
\]
Thus the truncated third moment satisfies
\[
 \mathbb E[T^3;T\le L/10]\le \mathbb E[\min(T,L/10)^3]
              =\int_0^{L/10}3t^2\Pr(T>t)\,dt\ll L^2 .
\]
By (8) and (9), the total probability of no equal-count obstruction is
\[
 \begin{aligned}
 &O(L^{-1})+O(L^{-3})
    +O\!\left(L^{-3}\mathbb E[(T+\log L)^3;T\le L/10]\right)\\
 &\hspace{25mm}=O(L^{-1}).
 \end{aligned}
\]
Transferring the certificate failure event by (5) gives \(O(X/L)\) integers that could have equal-count partners. We emphasize that the upper bound concerns the complete existential partner problem, not a partner restricted in size.

## 6. Arbitrarily strong quantitative square-partner exclusion

Fix \(B>0\). For a deterministic real \(t>0\) write
\[
                     S(t)=\sum_{q\le e^t} V_q\log q.
\]
By \(\mathbb EV_q=1/(q-1)\) and the classical prime estimates there is \(C_0>0\) with
\(\mathbb E S(t)\le C_0(1+t)\). Fix a small constant \(\epsilon>0\) such that \(14 C_0\epsilon<1/2\).

Choose \(R=T_0=L^{B+3}\), \(T_j=T_0 R^j\) for \(j\ge1\), and take all \(1\le j\le J\) with \(6T_j\le\log y\). As \(\log\log y=L/2\), for fixed \(B\)
\[
           J=\frac{L}{2(B+3)\log L}+O(1)\asymp_B L/\log L.
\]
For large \(X\) one has \(\epsilon T_j>6T_{j-1}\). The initial range of primes is \([2,e^{6T_0}]\), followed by disjoint stages \((e^{6T_{j-1}},e^{6T_j}]\).

The probability that the initial range contains fewer than two occupied primes is
\[
 \prod_{q\le e^{6T_0}}(1-1/q)
 \left(1+\sum_{q\le e^{6T_0}}\frac1{q-1}\right)
       \ll\frac{1+\log T_0}{T_0}=o(L^{-B}).
\]
On its complement the complete part supported there has at least three divisors, and this persists in every later prefix of primes.

For the earlier range at each stage, Markov's inequality gives
\[
              \Pr(S(6T_{j-1})>T_j/7)\ll 1/R.
\]
A union bound gives probability \(O(J/R)=o(L^{-B})\) that this occurs at any of the \(J\) stages. Denote the complementary earlier-mass event by \(\mathcal G\).

Inside each stage define a local success event depending on only its own coordinates. On the first interval
\((e^{6T_{j-1}},e^{\epsilon T_j}]\), require the total weighted valuation mass to be at most \(T_j/7\). This has probability at least \(1/2\) by the same expectation bound and the choice of \(\epsilon\), for large \(X\). On the independent second interval \((e^{\epsilon T_j},e^{6T_j}]\), require that precisely one prime coordinate is occupied, its prime \(p\) belongs to \((e^{T_j},e^{2T_j}]\), and its valuation is exactly one. The probability of this second event is exactly
\[
       \prod_{e^{\epsilon T_j}<q\le e^{6T_j}}(1-1/q)
                 \sum_{e^{T_j}<p\le e^{2T_j}}\frac1p.
\]
By Mertens this tends uniformly to \((\epsilon/6)\log2>0\), since every \(T_j\ge T_1\to\infty\). The local success events are independent across the \(J\) disjoint stages, and each has probability at least a positive absolute constant \(c_\epsilon\). Their simultaneous failure has probability at most \((1-c_\epsilon)^J=o(L^{-B})\). This estimate is unconditional; we do not condition on \(\mathcal G\), which could destroy the stage independence.

On the intersection of the initial event, \(\mathcal G\), and the existence of a successful stage, its marked prime \(p\) has valuation one. The complete part \(A\) below \(p\) has
\[
                    \tau(A)\ge3,\qquad
                    \log A\le 2T_j/7,
                    \qquad \log p>T_j>3\log A.
\]
Every other larger occupied prime exceeds \(e^{6T_j}\ge p^3\). Indeed on the second interval the marked coordinate is unique, and the upper limit \(e^{6T_j}\le y\) is within the observed vector. Again any unobserved larger prime is harmless. Hence the valuation vector certifies all hypotheses of Lemma 2, ruling out every square partner in every integer completion.

The probability of failure of this certificate is \(o(L^{-B})\), by the three unconditional bounds. Via (5), all but \(O_B(X/L^B)\) integers up to \(X\) have no square interlocking partner. By (1), all nonsquares outside that exceptional set have no unequal-count partner. The squares themselves number \(O(\sqrt X)\). This proves the strengthened bound for \(A_{\ne}(X)\), with any vacuous cases involving 1 or primes absorbed by \(O(X/\log X)\). Together with Section 5 and the known [EH] lower bound, this completes Theorem 1.

## 7. Scope and sources

The sharp scale \(X/\log\log X\) uses the original lower bound as an input; its leading constant or an asymptotic equivalent is not obtained. The probabilistic argument relies on classical asymptotic theorems rather than a numeric finite verification. Its quantitative novelty relative to [S] is the adaptive fine mesh at the least prime and the explicit power failure amplification using independent blocks; the sparse isolated-prime stages are also truncated and quantified. The earlier asymptotic normal-order results for concentration of divisors are credited, and we do not claim a new determination of FGK's random-set extremal exponents.

- [EH] P. Erdős and R. R. Hall, *On some unconventional problems on the divisors of integers*, J. Austral. Math. Soc. A **25** (1978), 479–485. DOI 10.1017/S1446788700021455. [Original PDF](https://www.renyi.hu/~p_erdos/1978-26.pdf), printed pp.481–482 (problem and lower bound), pp.484–485 (proof).
- [CV] S. Cambie and W. van Doorn, *Resolution of two conjectures by Erdős and Hall concerning separable numbers*, [arXiv:2510.19727v2](https://arxiv.org/abs/2510.19727v2), revised May 21, 2026. Section 1 and Lemma 1.
- [FGK] K. Ford, B. Green and D. Koukoulopoulos, *Equal sums in random sets and the concentration of divisors*, Invent. Math. **232** (2023), 1027–1160. DOI 10.1007/s00222-022-01177-y. [arXiv:1908.00378v3, actual Problem 1 and Theorem 2](https://arxiv.org/html/1908.00378v3); see also §2 for the original logarithmic random-set transference and repeated-block method.
- [T] G. Tenenbaum, *Crible d'Ératosthène et modèle de Kubilius*, in *Number Theory in Progress*, vol. 2 (1999), 1099–1129, Théorème 1.1 and (1.7). [Author PDF](https://tenenb.perso.math.cnrs.fr/PPP/EK.pdf).
- [F] K. Ford, *Joint Poisson distribution of prime factors in sets*, Math. Proc. Cambridge Philos. Soc. **173** (2022), 189–200. [Author PDF, Lemma 2.1](https://www.ford126.web.illinois.edu/wwwpapers/prime_poisson.pdf), explicitly restates the Tenenbaum full-vector total variation result used here.
- [S] B. Stone, *Separable integers have density zero: the Erdős–Hall interlocking-divisor conjecture*, companion January 1, 2027. [Immutable paper](https://github.com/blakestone-x/math/blob/cd379ca81892a08e0ae660378511908e4f16849c/Number-Theory/ErdosHall-CambieVanDoorn-SeparableIntegers-FullDensityZeroConjecture-IsolatedPrimeSquarePartnerObstruction-20270101/paper.md). Both deterministic certificates are included above for self-contained verification.

Two independent internal cold mathematical audits reconstructed the full argument. Scoped primary/current, own-repository, WRS (14,045 entries), and AIRR (5,205 entries) screening found no matching sharp-order theorem; the existing Cambie–van Doorn and Woett formalization concern the two other Erdős–Hall questions. No exhaustive priority assertion is made.
