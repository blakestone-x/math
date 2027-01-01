# The continuous Erdős–Montgomery distribution: a protected-gap prime-rank argument

Blake Stone — January 1, 2027

## Abstract

Let \(g(n)\) count the adjacent pairs of divisors of \(n\) in which the smaller divides the larger. Erdős and Tenenbaum showed in 1981 that the ratio \(g(n)/\tau(n)\) does not tend to zero in density, and proposed that its limiting distribution be continuous and increasing on \([0,1]\). In 1983 they established the existence of this distribution and its continuity at zero. We prove that it is continuous everywhere and strictly increasing on \([0,1]\). The new issue is that the divisibility-gap indicator is not a concave gap statistic. We resolve it using protected-gap prime-rank smoothing: a close divisor ratio from a growing prime block crosses the prospective adjacency at the least prime factor. The block's close competitors all require linearly many primes in their differing support, whereas the number of competitors near a particular divisor is only a power of the block's mean size, by the Erdős–Hooley \(\Delta\)-function mean estimate. Random deletion of a sub-standard-deviation number of primes therefore isolates the prospective adjacency in the smaller block. A separate conditional collision estimate ensures a positive proportion of translations of this particular adjacency remain intact after adding all future primes. They are all destroyed when restoring the deleted prime block, giving a strict drop through the infinite-prime limit. A two-prime family and conditional tail bound give full support.

## 1. Statement and history

Let \(1=d_1<\cdots<d_{\tau(n)}=n\) be the ordered positive divisors. Put
\[
 g(n)=\#\{i<\tau(n):d_i\mid d_{i+1}\},\qquad G(n)=g(n)/\tau(n).
\]
For \(n=1\) the count is zero. In Erdős and Tenenbaum [1, p. 20, Theorem 2], the upper density of the integers satisfying \(G(n)<\alpha\) is proved to tend to zero as \(\alpha\downarrow0\), settling a dispute between Erdős and Montgomery at the Durham 1979 symposium. The same paper [1, p. 21, remark (iv)] explicitly states that it is probable that this statistic has a continuous increasing distribution function on \([0,1]\), but that the authors cannot prove it. Their subsequent [2, pp. 126–127, Theorem 1 and the following application to \(g(n)\)] establishes the existence of the limiting distribution in ordinary density, and continuity at zero from the earlier result. No claim of novelty is made for these antecedents.

**Theorem 1.** The Erdős–Montgomery statistic \(G(n)\) has a continuous limiting distribution which is strictly increasing on \([0,1]\). Equivalently it has no atoms and every open subinterval of \((0,1)\) has positive limiting probability. This answers the continuity and increase question of [1, p. 21, remark (iv)] in full.

This result concerns the exact divisibility indicator, not the normalized sum of consecutive divisor ratios, the latter being a different statistic already discussed by Erdős in 1982 and 1985. We also do not assert a new mean-value or normal-order theorem for \(g\).

We use the independent geometric valuations \(V_p\), with \(\mathbb P(V_p\ge j)=p^{-j}\), as in the preceding papers [3,4]. Put \(M_y=\prod_{p\le y}p^{V_p}\). Theorem 1 of [4] identifies the natural limiting law of every bounded gap statistic with its random prime model limit. In particular,
\[
  G_\infty=\lim_{y\to\infty}G(M_y)
\]
exists almost surely and represents the ordinary limiting distribution of \(G\), since the indicator of a log-gap equal to \(\log k\) for an integer \(k\ge2\) is a bounded function on the fixed countable gap set, and the approximation in [4] is in total variation. The earlier [1] bound shows
\[
 \mathbb P(G_\infty=0)=0. \tag{1}
\]
Alternatively, once the least prime is included, the monotonicity below gives the pathwise limit directly. We prove absence of all positive atoms, and full support.

## 2. Divisibility-gap monotonicity and protection of one specified gap

For \(n>1\), let \(p=P^-(n)\) be its least prime factor. A pair of consecutive divisors with integer ratio must have ratio \(p\), as observed in [1, p. 20, remark (i)]. Indeed if the upper is \(k\) times the lower and \(k\) composite, a proper prime divisor of \(k\) gives an intervening divisor. Thus \(k\) is a prime. If \(k>p\) and the lower divisor is not saturated in its \(p\)-exponent, multiplying it by \(p\) gives an intermediate divisor. Otherwise \(p\) divides the lower divisor and multiplying it by \(k/p\) gives an intermediate divisor. Hence \(k=p\). This proves
\[
 G(n)=\frac1{\tau(n)}\#\{i:d_{i+1}=p d_i\}. \tag{2}
\]
For an integer \(m\) of least prime \(p\), and any coprime \(r\) with primes \(>p\), every \(p\)-adjacent pair in \(mr\) lies in a single translate of the divisor-log list of \(m\), indexed by a fixed divisor of \(r\), since a ratio equal to \(p\) cannot change any of the exponents of the primes in \(r\). It must already have been adjacent inside that translate. Hence
\[
 G(mr)\le G(m). \tag{3}
\]
Moreover the decrease is the number of destroyed original \(p\)-adjacencies across all translates, divided by \(\tau(mr)\). This precise counting distinction from an arbitrary gap statistic is crucial.

The following lemma ensures a particular original adjacency contributes sufficiently many intact translates in the infinite-prime model even when the entire original divisor count is large. The protection is uniform in the choice of adjacency.

**Lemma 2 (conditional survival of a specified gap).** Fix real numbers \(\log2<\gamma<1\), \(H>0\). Let \(T\to\infty\), and let \(m\) be any integer using primes \(\le e^T\) with \(\tau(m)\le T^\gamma\). Suppose consecutive divisors of \(m\) are \(a,b\), with \(0<\log(b/a)\le H\). On an independent geometric prime model above \(e^T\), put \(R_y=\prod_{e^T<q\le y}q^{V_q}\). For each \(y\ge e^T\), let \(S_y\) be the fraction of divisors \(r\mid R_y\) for which \(ar,br\) are still consecutive in the divisor list of \(mR_y\). Then \(S_y\) is nonincreasing along prime additions, has a limit \(S_\infty\), and
\[
 \inf_{m,a,b}\mathbb P(S_\infty\ge1/2)\longrightarrow1, \tag{4}
\]
the infimum over the stated range. Equivalently the probability of losing more than half the copies tends uniformly to zero.

*Proof.* Adding a previously absent prime power produces disjoint ordered translates. Every surviving copy of the specified adjacency in the enlarged list must be adjacent within its own translate of the previous list, so the normalized surviving fraction decreases, including at higher prime powers. Squares above \(e^T\) occur with probability at most \(\sum_{q>e^T}q^{-2}=o(1)\), so for the estimate we may restrict to single prime additions.

For the insertion of a new prime \(q\), define, for the previous outside product \(R\) (so \(q\nmid mR\)),
\[
 C(m,a,R,q)=\frac1{\tau(R)}
 \#\{(r,d,\sigma): r\mid R,\ d\mid mR,\ \sigma\in\{-1,1\},
          \ |\log(ar)-\log d-\sigma\log q|\le H\}.
\]
Each newly destroyed surviving candidate gap, within either the unshifted or shifted divisor list of \(mR\), must contain a divisor from the other list strictly between its endpoints. Charge that gap to its own lower endpoint \(ar\) (before shifting) and one such divisor coded by \(d,\sigma\). This is an injective charge within each list, with the two lists corresponding to opposite \(\sigma\)'s. Thus the decrease in normalized survival is at most \(C(m,a,R,q)/2\), since there are \(2\tau(R)\) candidate copies in the merged list. If \(R\mid R'\) with \((R,R'/R)=1\), any such pair extends by multiplying both \(r,d\) by the same new divisor; hence the normalized count \(C\) is nondecreasing under adjoining other outside prime powers.

Let \(\log2<\beta<1\) and \(0<\epsilon<1-\gamma\) be fixed. Divide outside primes into bands \(I_U=\{q:e^U<q\le e^{2U}\}\), \(U=2^jT\), \(j=0,1,\ldots\). Set \(A=R_{e^{2U}}\), and use the good event
\[
 E_U:\quad \tau(A)\le T^\epsilon(U/T)^\beta.
\]
For small positive \(\vartheta<\log2\), Mertens' estimate gives
\[
 \mathbb E e^{\vartheta\Omega(A)}
 \ll_\vartheta (U/T)^{e^\vartheta-1};
\]
the factor 2 in the log-prime endpoints is absorbed in the constant. Since \(\tau(A)\le2^{\Omega(A)}\), taking \(\vartheta\beta/\log2>e^\vartheta-1\) proves
\[
 \mathbb P(E_U^c)\ll T^{-\vartheta\epsilon/\log2}(U/T)^{-\kappa}, \tag{5}
\]
with fixed \(\kappa>0\). The sum of these probabilities over \(j\ge0\) tends to zero.

For \(q\in I_U\), delete its valuation from \(A\), obtaining \(A_q\), independent of \(V_q\). Let \(R_{q-}\) denote the preceding outside prime part. On \(E_U\), \(V_q=1\), extend pairs from \(R_{q-}\) to \(A_q\) as above, then use \(\tau(A_q)\le T^\epsilon(U/T)^\beta\). Exactly as in the Palm calculation [3, Eq. (7)], replacing \(A_q\) by \(A\) conditioned on \(V_q=0\) costs at most two. Consequently the expected collision sum on the good event satisfies
\[
\begin{aligned}
 &\mathbb E\sum_{q\in I_U}1_{E_U}1_{\{V_q=1\}}
              C(m,a,R_{q-},q)\\
 &\quad\le 2\mathbb E\left[
 \frac{1_{E_U}}{\tau(A)}
 \sum_{r\mid A,\ d\mid mA,\ \sigma=\pm1}
 \sum_{\substack{q\in I_U\\|\log(ar)-\log d-\sigma\log q|\le H}}\frac1q\right]\\
 &\quad\ll_H \mathbb E\left[1_{E_U}\frac{\tau(m)\tau(A)}{U}\right]
 \le C_H\,\tau(m) T^\epsilon(U/T)^\beta/U.
\end{aligned} \tag{6}
\]
Here the prime harmonic sum in a log interval of fixed length is \(O_H(1/U)\), and \(\#\{r\mid A,d\mid mA\}=\tau(m)\tau(A)^2\). The specific starting divisor \(a\) does not change either bound. Summing (6) over \(U=2^jT\) gives \(O_H(T^{\gamma+\epsilon-1})=o(1)\). On the event with no squares and no bad bands, Markov's inequality and the deterministic charge then give total lost fraction \(<1/2\) with probability \(1-o(1)\), uniformly in the prefix and gap. Its surviving fraction initially equals one, so (4) follows by monotone limits. \(\square\)

This specific-gap estimate differs from the aggregate bound in [3,4]. Normalizing by the copies of just one specified gap, rather than the full divisor count, may appear to lose a factor \(\tau(m)\); however the first endpoint of the cross pair is also restricted to a translate of the specified lower divisor, which removes exactly that factor from the count. The residual \(\tau(m)\) in (6) is compatible with the full prefix's typical size \(T^\gamma\), \(\gamma<1\). A small aggregate error alone would not protect the chosen gap.

## 3. Isolation in a random-deletion prime block

We use the FGK close-divisor block construction of [3, §3.1], derived from Ford–Green–Koukoulopoulos [5, Problem 1 and Theorem 2]. Choose fixed \(0<c<\beta_k\) sufficiently small for some fixed \(k\ge2\), and define
\[
 \mathcal P_T=\{q:\exp(T^c)<q\le\exp T\},\qquad
 \mu=\sum_{q\in\mathcal P_T}1/q=(1-c)\log T+o(1).
\]
The independent Bernoulli prime set in this block has a pair of distinct squarefree divisors with log ratio \(o(1)\) with probability \(1-o(1)\), in the precise sense that for every fixed positive tolerance the probability of such a pair tends to one. This is [3, §3.1], by fine log-prime bin coupling and equal subsums of a logarithmic random integer set. In particular a close pair of log ratio \(<(\log2)/2\) exists with probability tending to one.

As before, replace the original geometric block valuations, at total variation cost \(o(1)\), by a Poisson rank \(J\) of mean \(\mu\) and an independent ordered iid sequence of primes \(Q_1,Q_2,\ldots\) sampled with weights \(1/(q\mu)\); set \(C_j=\{Q_1,\ldots,Q_j\}\), and use each member with exponent one. Write \(h=\lfloor\mu^{1/4}\rfloor\). The law of \(J+h\) differs from that of \(J\) by \(o(1)\) total variation, \(J+h\le2\mu\) with probability \(1-o(1)\), and no repeat occurs among the first \(J+h\) draws with probability \(1-o(1)\), all as established in [3, §3.3]. Conditionally on \(J\) and the unordered set \(C_{J+h}\) of distinct samples, the order of the samples is uniform.

Let
\[
 M=\prod_{q\le e^{T^c}}q^{V_q}
\]
be the independent earlier prefix. Fix a large constant \(P_0\ge2\), and restrict for now to the event that \(M>1\) and its least prime \(p\) is at most \(P_0\). The complementary probability is bounded by \(\prod_{q\le P_0}(1-1/q)\) for sufficiently large \(T\), and tends to zero when \(P_0\to\infty\). All subsequent estimates at fixed \(P_0\) may depend on it. Fix \(\log2<a<1\). Geometric exponential moments and Mertens' estimate as in [3, §2.1] give with probability \(1-o(1)\)
\[
 \tau(M)\le T^{ca},\qquad
 \tau\left(M\prod_{q\in C_{J+h}}q\right)\le T^a. \tag{7}
\]
For the enlarged block, use its \(o(1)\) total variation distance from the original independent geometric model through \(e^T\).

We need a support estimate strengthened to allow prefix competitors. For any fixed divisor \(e\mid M\), consider a nonempty signed family of \(r\) different block primes with signed log sum within \(\log P_0\) of \(-\log e\). Once all but one prime are fixed, the last is constrained to a log interval of fixed length \(2\log P_0\), with reciprocal sum \(O_{P_0}(T^{-c})\). In the Bernoulli block, the same ordered-tuple count as [3, §3.1] bounds the expected number of these signed families, of size \(r\ge1\), over all prefix divisors \(e\), by
\[
 C_{P_0}\tau(M)T^{-c}\frac{2^r\mu^{r-1}}{r!}.
\]
Condition on \(M\) and its good event in (7). Taking a positive \(b\) so small that \(b(1-c)\log(2e/b)<c(1-a)/2\), the sum of these expectations over \(1\le r\le b\mu\) is \(o(1)\), uniformly in the allowed prefix \(M\). (In the bound \(\log(2e/b)\), \(e\) is the base of the natural logarithm, not a prefix divisor.) Indeed \(r!\ge(r/e)^r\) and the sum is bounded by \(T^{-c(1-a)}\exp(b\mu\log(2e/b))\) times powers of \(\log T\). By Markov and total variation transfer, with probability \(1-o(1)\) in the augmented block, every such signed family must use more than \(b\mu\) differing primes. The prefix-only case \(r=0\) is deliberately excluded.

A second ingredient bounds the number of possible close competitors to any one full divisor. Write
\[
 \Delta(n)=\sup_{u\in\mathbb R}\#\{d\mid n:u<\log d\le u+1\}.
\]
De la Bretèche and Tenenbaum [6, Theorem 1.1, Eq. (1.3)] prove
\[
 \sum_{n\le X}\Delta(n)\ll X(\log\log X)^{5/2}.
\]
For the full geometric prime model through \(e^T\), this implies
\[
 \Delta(M_{e^T})\le(\log T)^4
            \quad\text{with probability }1-o(1). \tag{8}
\]
Here is an explicit transfer without using any uniform natural-density theorem about large primes. Take the zeta distribution with \(s=1+T^{-2}\), as in [3]. By partial summation its mean of \(\Delta(N_s)\) is \(O((\log T)^{5/2})\): with \(u=\log x\), the bound gives a constant times
\[
 (s-1)\int_0^\infty e^{-(s-1)u}(\log(2+u))^{5/2}\,du
  \ll(\log T)^{5/2},
\]
using \(\zeta(s)\asymp1/(s-1)\) and the substitution \(v=u/T^2\). The geometric vectors of valuations for \(q\le e^T\) at \(s\) and at 1 have total variation distance \(O(1/T)\): using a common uniform random variable for each geometric tail, the probability of a differing value is at most
\[
 \sum_{j\ge1}(q^{-j}-q^{-sj})\le (s-1)(\log q)\sum_{j\ge1}j q^{-j}
 \ll T^{-2}(\log q)/q.
\]
Summing over these primes by Mertens/partial summation gives \(O(T^{-1})\). Since the log-divisor set of a divisor is a subset of that of the full integer, \(\Delta(M^{(s)}_{e^T})\le\Delta(N_s)\). Markov now proves (8). Total variation transfer gives the same bound for \(M\prod_{q\in C_{J+h}}q\). In particular every log interval of length \(2\log P_0\) contains \(O_{P_0}((\log T)^4)\) of its divisors; this follows by covering the interval by a bounded number of unit intervals and including endpoints if necessary.

On the good event described above, choose a deterministic close pair \(d<d'\) formed solely from the unordered augmented block \(C_{J+h}\), with
\[
 0<\log(d'/d)<(\log2)/2\le(\log p)/2.
\]
Their differing support uses at least \(b\mu\) block primes, by the support estimate with \(e=1\). For every divisor \(v\) of \(M\prod_{q\in C_{J+h}}q\) satisfying \(d<v<pd\), write \(v=e v_B\), where \(e\mid M\) and \(v_B\) is a block divisor. Necessarily \(v_B\ne d\): otherwise \(1<e<p\) would contradict the least-prime property of \(M\). Therefore the ratio \(v_B/d\) after cancellation uses a nonempty signed block family of size \(>b\mu\), by the strengthened support bound applied to its log sum within \(\log P_0\) of \(-\log e\). There are only \(O_{P_0}((\log T)^4)\) candidate \(v\)'s by (8).

Now condition on \(J\), the earlier prefix and the unordered distinct augmented block; the last \(h\) positions in its uniform random order are removed to obtain \(C_J\). For each previously listed differing support of size \(>b\mu\), the probability it avoids these \(h\) positions is at most \((1-b/2)^h\), since the total number of positions is at most \(2\mu\). Union over the polynomial number of candidates and also the distinguished pair; this probability is \(o(1)\). Consequently, with probability \(1-o(1)\) on the fixed-\(P_0\) event, the removed positions meet *every* candidate differing support and the distinguished support. Write \(d_0\) for the part of \(d\) retained in \(C_J\), \(r_0\) for its removed part, so \(d=d_0r_0\).

We claim \(d_0,pd_0\) are consecutive divisors of the earlier finite integer \(m=M\prod_{q\in C_J}q\). Both divide it since \(p\mid M\). Any intervening divisor \(v_0\) of \(m\), multiplied by \(r_0\), would be a previously listed full competitor \(v\in(d,pd)\); the block support of \(v/d=v_0/d_0\) would use only retained positions, contradicting that every such support meets the removed set. This proves the claim. Also, since the distinguished pair's differing support meets the removed set, \(d'\) and \(d\) use different subsets of the removed primes. The distinct divisor \(d'\in(d,pd)\) therefore destroys the copy of this gap in the translate by \(r_0\) when restoring the removed primes. This is a strict adjacency loss, not just a small perturbation of the gap length.

## 4. Strict loss after all future primes, and absence of atoms

Hold the realized prefix and block data of §3 fixed on its good event; the future valuations at primes \(>e^T\) are independent of it. By (7) the earlier integer \(m\) has divisor count at most \(T^a\) with \(a<1\), and the just-protected gap \(d_0,pd_0\) has logarithmic length \(\log p\le\log P_0\). Apply Lemma 2 with \(\gamma=a,H=\log P_0\). With conditional probability \(1-o(1)\), uniformly in this random prefix and chosen gap, at least half of the copies of this gap survive after all future primes in the sense of (4).

Let \(A=\prod_{q\in C_{J+h}\setminus C_J}q\) and \(R_y=\prod_{e^T<q\le y}q^{V_q}\). For every divisor \(r\mid R_y\) for which the earlier gap \(d_0r,pd_0r\) is adjacent in \(mR_y\), its copy \(dr,pdr\) in \(mA R_y\) is destroyed by the intervening divisor \(d'r\), and the pairs destroyed for different \(r\)'s are distinct. As \(p\) remains the least prime in both integers, no newly created \(p\)-adjacent pair can arise between different \(A\)-translates, by (2),(3). Therefore
\[
 G(mA R_y)\le G(mR_y)
      -\frac{S_y}{\tau(m)\tau(A)}. \tag{9}
\]
Here \(S_y\tau(R_y)\) counts the protected surviving copies in the earlier integer, and the denominator of the later integer is exactly \(\tau(m)\tau(A)\tau(R_y)\). Letting \(y\to\infty\), the difference is strictly positive whenever \(S_\infty\ge1/2\). This resolves the possible loss of strictness when taking the infinite-prime limit.

For each rank \(j\) let \(L_j\) be the limiting normalized statistic with block \(C_j\) and the same outside prime configuration. On the event \(M>1\) and \(p\le P_0\) it is a nonincreasing sequence in \(j\), by (3). The preceding proof gives
\[
 \mathbb P(L_J=L_{J+h},\ M>1,\ p\le P_0)=o(1)
          \quad(T\to\infty,\ P_0\text{ fixed}). \tag{10}
\]
This estimate did not require conditioning on membership in an atom of the limiting distribution. The only errors were the \(o(1)\) events in the block comparison, support and concentration bounds, and the uniform \(o(1)\) probability in Lemma 2.

For any real \(x\), condition on the outside configuration and the entire ordered-prime sequence. On \(M>1,p\le P_0\), the ranks satisfying \(L_j=x\) form an integer interval and at most \(h\) satisfy it with \(L_{j+h}\ne x\). The independent Poisson \(J\) has maximum point mass \(O(\mu^{-1/2})\), so (10) yields
\[
 \sup_x\mathbb P(L_J=x)
 \le h\max_j\mathbb P(J=j)
   +o(1)+\prod_{q\le P_0}(1-1/q).
\]
The law of \(L_J\) differs by \(o(1)\) total variation from \(G_\infty\), since only a finite prime block was changed. Let \(T\to\infty\), then \(P_0\to\infty\); the last product tends to zero. This proves the absence of all atoms, indeed including zero (independently of the earlier zero-continuity result). The earlier theorem (1) was stated for context, not needed for this last estimate.

## 5. Full support by a finite two-prime family

Fix a positive integer \(a\) and \(1\le t\le a\). Take \(m=2^a q\) with a prime \(2^t<q<2^{t+1}\); such a prime exists by Bertrand's postulate (the endpoints are powers of two). Write \(\log_2 q=t+\delta\), \(0<\delta<1\). The logarithms in base two of its divisors are the merge of
\[
 0,1,\ldots,a\quad\text{and}\quad t+\delta,t+1+\delta,\ldots,t+a+\delta.
\]
By (2), its divisibility adjacencies have log gap exactly one. There are precisely \(t\) surviving consecutive unit gaps in the first list (starting at \(i=0,\ldots,t-1\)), and \(t\) in the second (starting at the indices \(i=a-t,\ldots,a-1\) within that list). Every other same-list unit gap is interrupted by an element of the other list; cross-list gaps cannot be integral-ratio gaps equal to one because \(0<\delta<1\). Thus
\[
 G(2^a q)=\frac{2t}{2a+2}=\frac{t}{a+1}. \tag{11}
\]
These finite values are dense in \([0,1]\) as \(a\to\infty\).

For any such fixed \(m\) and \(\epsilon>0\), condition on \(M_Y=m\) for sufficiently large \(Y\). This is a cylinder of positive probability. The conditional collision tail bound [3, §2.1] or [4, Eq. (4) and Eq. (6)] at width \(\log2\) implies that after prescribing this fixed prefix, with positive probability the total subsequent variation of the *restricted short-gap measure* is less than \(\epsilon\); its bound is uniform as \(Y\to\infty\) with \(\tau(m)\) fixed. All later integers have least prime two, so \(G(M_y)\) is exactly the atom mass at \(\log 2\), and the same bound controls its limiting difference from \(G(m)\). Accordingly every neighborhood of the finite value in (11) has positive probability for \(G_\infty\). The dense finite values give full support \([0,1]\). Together with continuity this proves Theorem 1.

### Conditional least-prime laws

**Corollary 3.** For each fixed prime \(p\), the conditional natural limiting distribution of \(G(n)\) given \(P^-(n)=p\) exists, is continuous, and is strictly increasing on \([0,1]\).

To justify the conditioning and not merely the unconditional result, use the \(\ell^1\) joint convergence of the gap measures of [4, Theorem 1(b)]. The statistic \(G(n)\) is the integral of the bounded indicator of integer log-ratios; for \(n>1\), all that mass is at the single atom \(\log P^-(n)\) by (2), and its mass is positive because \(1,P^-(n)\) are consecutive. In the prime model the corresponding limiting statement holds with its almost surely finite least prime \(p_\star\), since the prime-cutoff least factor eventually stabilizes and its gap measures converge in total variation. We proved \(G_\infty>0\) almost surely. Hence, on \(G(n)>\eta>0\), the event \(P^-(n)=p\) is precisely \(\mu_n(\{\log p\})>\eta\), and the same holds for the model on \(G_\infty>\eta\). Both coordinate functions are continuous in \(\ell^1\); choosing a sequence \(\eta\downarrow0\) avoiding the atoms of the relevant coordinate laws, joint convergence gives convergence of the weighted bounded continuous test expectations of \(G(n)\) on those events. The remaining errors are bounded by the probabilities of \(G(n)\le\eta\) and \(G_\infty\le\eta\), which vanish in the two-stage limit by continuity at zero. The natural density of \(P^-(n)=p\) equals the positive finite Euler factor \((1/p)\prod_{q<p}(1-1/q)\) by CRT, and equals the model probability of \(p_\star=p\). Dividing by it identifies the conditional law with \(G_\infty\) conditioned on \(p_\star=p\). It has no atoms because the unconditional law has none.

For every fixed \(p\) the same finite values (11) are realized by \(m=p^a q\) with \(p^t<q<p^{t+1}\), \(1\le t\le a\). Bertrand's postulate gives \(p^t<q<2p^t\le p^{t+1}\), and the two ordered lists of base-\(p\) divisor logarithms have the identical calculation. Prescribing this finite prefix up to large \(Y\) has positive probability within the fixed-\(p\) event, and the conditional collision tail of [4] at width \(\log p\) approximates its value arbitrarily closely. Thus the conditional support is \([0,1]\), proving the corollary.

## References and scope

[1] P. Erdős and G. Tenenbaum, *Sur la structure de la suite des diviseurs d'un entier*, Annales de l'Institut Fourier 31(1), 1981, pp. 17–37, DOI 10.5802/aif.815. Direct primary PDF https://www.renyi.hu/~p_erdos/1981-35.pdf, printed pp. 20–21, Theorem 2, remark (i), and explicit open continuity/increasing-distribution remark (iv). We credit their strong result at the zero endpoint and their elementary least-prime characterization.

[2] P. Erdős and G. Tenenbaum, *Sur les diviseurs consécutifs d'un entier*, Bulletin de la Société Mathématique de France 111 (1983), 125–145, DOI 10.24033/bsmf.1981. Direct primary PDF https://www.renyi.hu/~p_erdos/1983-29.pdf, printed pp. 126–127, Theorem 1, Eq. (2), and explicit application to \(g(n)/\tau(n)\) with continuity at zero. We credit existence of its natural limiting distribution, not claiming a first theorem for that.

[3] B. Stone, *Continuity and full support of the Erdős–Tenenbaum dyadic-divisor occupancy law*, January 1, 2027. Immutable public version https://github.com/blakestone-x/math/blob/1d93e7b1db91da6d796d3c07f757672cc67c1718/Number-Theory/ErdosTenenbaum-FordGreenKoukoulopoulos-DyadicDivisorOccupancy-ContinuousStrictlyIncreasingLimitLaw-PoissonRankSmoothing-20270101/paper.md. We use its uniform collision tails and prime-rank close-ratio block mechanism, adding the distinct specific-gap survival lemma, isolation via the \(\Delta\)-bound and prefix-competitor support argument.

[4] B. Stone, *The complete random law of consecutive-divisor gap measures and continuity of every bounded concave gap statistic*, January 1, 2027, preceding companion manuscript. Immutable public version https://github.com/blakestone-x/math/blob/22d54116fbe5474ff96abc964450efcdd2f47666/Number-Theory/ErdosTenenbaum-DivisorGapEmpiricalMeasure-TotalVariationLimit-AllConcaveStatistics-20270101/paper.md. Its exact short-gap TV charge and complete random-measure representation identify the distribution of the nonconcave test considered here, but its concavity argument does not imply continuity for the divisibility-gap indicator; this paper supplies the additional mechanism.

[5] K. Ford, B. Green and D. Koukoulopoulos, *Equal sums in random sets and the concentration of divisors*, Inventiones Mathematicae (2023), DOI 10.1007/s00222-022-01177-y, arXiv:1908.00378, https://arxiv.org/pdf/1908.00378, Problem 1, Theorem 2 and §§2.2–2.3. Their positive block equal-subsum exponent and fine prime-logarithm discretization are directly credited.

[6] R. de la Bretèche and G. Tenenbaum, *Note on the mean value of the Erdős–Hooley Delta-function*, Acta Arithmetica 219(4), arXiv:2309.03958v14, 13 February 2025, actual Theorem 1.1 Eq. (1.3) p. 2, https://arxiv.org/pdf/2309.03958v14. We use only their upper bound \(X(\log\log X)^{5/2}\), far weaker than any optimal normal-order result, and credit the mean estimate explicitly.

Stage-zero exact current source searches found [1,2] and secondary summaries explicitly documenting only continuity at zero, no competing full continuity proof for the Erdős–Montgomery count. Raw WRS 14,045 and AIRR 5,212 searches over Erdős–Montgomery/divisibility-adjacent-consecutive-divisor distribution/continuity/atom semantic variants returned zero; own untruncated 86,168-path index at ddcffedc also zero, apart from the distinct new dyadic and random-measure papers already cited. Director's fresh full untruncated own tree b557f6fc (86,364 paths) found no exact match under g and gap-measure aliases. Independent reviewers Discovery and Combinatorics cold-reconstructed the 25,929-byte protected-gap core; Discovery and the Director cold-reconstructed the full 28,210-byte mathematical version including the conditional fixed-prime corollary. All three mathematical audits passed. The immutable parent citation and final audit receipt are editorial-only additions.
