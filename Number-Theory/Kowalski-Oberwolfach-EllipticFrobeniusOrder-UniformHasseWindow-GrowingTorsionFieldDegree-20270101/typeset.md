# Uniform growth of the prime-characteristic torsion field degree of elliptic curves

Blake Stone — January 1, 2027

## Abstract

Kowalski's question at the 2025 Oberwolfach analytic number theory workshop asks, among other things, whether the Frobenius trace of an elliptic curve over the rationals has multiplicative order at least six modulo infinitely many primes. The report records a solution sketch by Merikoski. We give a stronger uniform quantitative consequence of the classical small-order product argument: after removing a single density-zero set of primes with convergent reciprocal sum, **every** elliptic curve over the prime field has trace of multiplicative order exceeding \(p^{1/4}/(\log p)^{1/2+\varepsilon}\), unless the trace is 0 or \(\pm1\). The exceptional prime set does not depend on the elliptic curve, even if a different curve is chosen at each prime. For fixed elliptic curves over the rationals, classical CM and non-CM Sato–Tate distribution then gives this torsion-field lower bound at density one among ordinary good primes. No primitive-root assertion or new fixed-base multiplicative-order theorem is made.

## 1. Source and statement

The primary source is *Analytic Number Theory*, Oberwolfach Report 51/2025, printed p. 2758, open problem proposed by Emmanuel Kowalski, [actual report](https://publications.mfo.de/bitstream/handle/mfo/4400/OWR_2025_51.pdf?sequence=1). If E is a fixed elliptic curve over the rationals, it sets \(a_p=p+1-\#E(\mathbb F_p)\) at primes of good reduction. The report asks (1) for infinitely many p where \(a_p\) is a primitive root modulo p, and (2) for infinitely many p where the multiplicative order is at least six. It explicitly records that Jori Merikoski sketched a solution to (2) at the meeting. We do not claim a first answer to (2) or address (1); we give a stronger simultaneous growing-order theorem and a quantitative exceptional-prime estimate.

For \(p\nmid a\), define \(\operatorname{ord}_p(a)\) as its multiplicative order in \(\mathbb F_p^\times\). An integer \(a\notin\{0,1,-1\}\) may have relatively small order at individual primes, so the result below is a prime-density theorem, not a universal statement for every sufficiently large prime.

**Theorem 1.** For all real \(X\ge2\), \(H\ge2\), and integers \(Y\ge1\),
\[
\#\{p\text{ prime}:X\le p\le2X,\ \exists a\in\mathbb Z,\ 
 2\le |a|\le H,\ p\nmid a,\ \operatorname{ord}_p(a)\le Y\}
\le \frac{2H Y(Y+1)\log(2H)}{\log X}.                 \tag{1}
\]
In particular, for fixed \(0<\beta<1\), \(C>0\), and \(\varepsilon>0\), outside a set \(\mathcal E_{\beta,C,\varepsilon}\) of primes,
\[
 \min_{2\le |a|\le C p^\beta,\ p\nmid a}
      \operatorname{ord}_p(a)>
    \frac{p^{(1-\beta)/2}}{(\log p)^{1/2+\varepsilon}}. \tag{2}
\]
A minimum over an empty set is understood as infinity. This exception set satisfies
\[
 \#\{p\le x:p\in\mathcal E_{\beta,C,\varepsilon}\}
       =O_{\beta,C,\varepsilon}(x/(\log x)^{1+2\varepsilon}),
 \qquad
 \sum_{p\in\mathcal E_{\beta,C,\varepsilon}}\frac1p<\infty.
 \tag{3}
\]
Thus it has relative natural density zero among primes.

**Corollary 2.** For every \(\varepsilon>0\) there is a set of primes of relative natural density one, with complement as in (3), such that simultaneously for every elliptic curve \(E/\mathbb F_p\) with \(a_p(E)\notin\{0,1,-1\}\),
\[
 [\mathbb F_p(E[p](\overline{\mathbb F}_p)):\mathbb F_p]
       =\operatorname{ord}_p(a_p(E))>
       \frac{p^{1/4}}{(\log p)^{1/2+\varepsilon}}.       \tag{4}
\]
The field on the left is the smallest extension over which all **geometric p-torsion points** are rational, not the field of definition of the finite group scheme or its infinitesimal structure.

For a fixed elliptic curve over the rationals, (4) holds for density one among its ordinary good primes. Among all primes, the set where (4) holds has density one for a non-CM curve and density \(1/2\) for a CM curve, up to excluding the finitely many small primes and bad-reduction primes. One can use the same exceptional prime set in (2) for all curves; the separate exclusions of trace 0 and \(\pm1\) for any fixed curve use classical results, as explained below.

## 2. A uniform small-order product bound

Let \(H_0=\lfloor H\rfloor\). Consider the positive integer
\[
 P(H_0,Y)=\prod_{2\le |a|\le H_0}\prod_{m=1}^{Y}|a^m-1|.
\]
Every factor is nonzero. If p is counted in (1), take m equal to the order of the indicated a. Then \(p\mid a^m-1\), hence \(p\mid P(H_0,Y)\). The product of all distinct such primes divides this positive integer. Since each p is at least X, their number is bounded by \(\log P(H_0,Y)/\log X\).

For \(|a|\ge2\) and \(m\ge1\), including negative integers a, we have
\[
 \log |a^m-1|\le\log(2|a|^m)\le m\log(2|a|).
\]
There are at most \(2H\) possible a's and \(\sum_{m=1}^Y m=Y(Y+1)/2\). Therefore
\(\log P(H_0,Y)\le H Y(Y+1)\log(2H)\), proving (1) with the stated slightly looser constant. If P=1 there are no exceptional primes and the same bound is valid.

On a dyadic block \(p\in[X,2X]\), choose \(H=C(2X)^\beta\) and
\[
 Y=\left\lfloor (2X)^{(1-\beta)/2}/(\log X)^{1/2+\varepsilon}\right\rfloor.
\]
For sufficiently large X these exceed 2 and 1 respectively; enlarge the exceptional set by finitely many small primes. If (2) fails for p in that block, its order is at most Y because the proposed threshold at p is bounded by the unfloored displayed dyadic threshold. Inserting the two choices into (1) gives the uniform estimate
\[
 \#(\mathcal E_{\beta,C,\varepsilon}\cap[X,2X])
      \ll_{\beta,C,\varepsilon}
          X/(\log X)^{1+2\varepsilon}.                  \tag{5}
\]
Summing (5) over dyadic blocks up to x proves the counting estimate in (3). To see it directly, blocks with starting point at least \(\sqrt x\) have log comparable to log x and their starting points sum to O(x); smaller primes contribute at most \(\sqrt x\). Dividing by \(\pi(x)\sim x/\log x\) proves relative density zero.

For the stronger reciprocal statement, apply (5) at \(X=2^j\) and use \(1/p\le2^{-j}\). The sum of reciprocals over this block is \(O(j^{-1-2\varepsilon})\), which is summable over j. This proves (2)–(3).

The proof is the familiar small-order divisor-product mechanism used in classical work on the multiplicative order of a fixed base. Erdős and Murty, *On the order of a (mod p)*, CRM Proceedings and Lecture Notes 19 (1999), 87–97, obtain substantially stronger density-one estimates for a fixed integer \(a\ne0,\pm1\). Our purpose is the uniform simultaneous Hasse-window application, not a replacement for their fixed-base results. The elementary product bound is stated for a whole growing base interval so that no fixed-base density-one assertion is incorrectly applied to the varying Frobenius trace.

## 3. Elliptic interpretation and fixed-curve densities

Take \(\beta=1/2,C=2\) in (2). Hasse's estimate \(|a_p(E)|\le2\sqrt p\) is uniform in every elliptic curve over \(\mathbb F_p\), not only reductions of a fixed characteristic-zero curve. For \(p>4\) and \(a_p(E)\ne0\), this trace is prime to p. Consequently the integer-base result applies to every nonzero trace other than \(\pm1\); it excludes precisely these two finite-order bases together with the zero residue where the multiplicative order is undefined.

For an ordinary elliptic curve over the prime field, its geometric p-torsion group is cyclic of order p. The Frobenius endomorphism \(\pi_p\) satisfies \(\pi_p^2-a_p\pi_p+[p]=0\). On geometric p-torsion, the last term is zero and Frobenius is invertible because on geometric points it acts by a field automorphism. Thus \(\pi_p=[a_p]\) on that group. Its order as an automorphism of this cyclic group is precisely \(\operatorname{ord}_p(a_p)\). Equivalently, the smallest finite field extension fixing every point is of that degree. This is also the observation in Kowalski's workshop question. For \(p>4\) the ordinary condition is equivalent to \(a_p\ne0\). The supersingular geometric p-torsion group is trivial; it cannot satisfy (4), which deliberately excludes zero trace.

Now fix \(E/\mathbb Q\). In the non-CM case the classical Sato–Tate theorem gives a continuous density for \(a_p/(2\sqrt p)\) on \([-1,1]\). Each of the possible exceptional fixed traces \(a_p=0,\pm1\) has density zero: for every \(\delta>0\), all sufficiently large primes with one of those traces have normalized trace in \([-\delta,\delta]\), whose Sato–Tate mass tends to zero as \(\delta\to0\). Thus outside a density-zero set of primes the trace is among the bases covered by (2), and (4) holds.

If E has complex multiplication by an imaginary quadratic field K, classical CM reduction and Hecke angle equidistribution give ordinary reduction at the split good primes (density \(1/2\)), while the inert good primes are supersingular, apart from finitely many exceptions. Conditional on the split primes, the normalized traces have the continuous arcsine distribution. The same small interval argument shows that \(a_p=\pm1\) has density zero among split primes. Hence (4) holds for density one among the ordinary good primes and density \(1/2\) among all primes. The use of the conditional split-prime law is necessary: the unconditional CM trace law has an atom at zero.

For both fixed-curve conclusions the exceptions from (2) are independent of E. The trace exclusions are not part of that uniform exceptional-prime set and cannot be removed uniformly over all elliptic curves over the prime fields. In particular no lower bound on the order at traces \(\pm1\) is possible.

Since the right side of (4) tends to infinity, this gives the claimed quantitative strengthening of the existence question (2) in the workshop report. The primitive-root question (1) requires a much sharper analysis of all factors of p−1 and is not settled here.

## References and scope

- *Analytic Number Theory*, Oberwolfach Report 51/2025, printed p. 2758, Kowalski's two questions; Merikoski solution sketch to question (2) explicitly credited.
- P. Erdős and M. R. Murty, *On the order of a (mod p)*, CRM Proc. Lecture Notes 19 (1999), 87–97. Classical fixed-base results and the divisor-product method are antecedents.
- Classical Hasse, ordinary/supersingular reduction theory, and the non-CM Sato–Tate theorem (Taylor et al.) and CM Deuring–Hecke equidistribution are used only for the stated elliptic interpretations. For an explicit presentation of both CM and non-CM distributions together with the prime-field trace normalization, see *Linnik's Theorem for Sato–Tate Laws on Elliptic Curves with Complex Multiplication*, arXiv:1506.09170, Section 1, https://arxiv.org/pdf/1506.09170 .
- Adjacent work *Elliptic curves and spin* concerns power-residue frequencies and related multiplicative-order questions for CM traces; it does not furnish the simultaneous Hasse-window estimate proved here. We claim only the uniform quantitative consequence and make no first qualitative or first product-method claim.

Targeted recent/historical searches by source, trace multiplicative order and uniform growing base intervals returned classical fixed-base estimates, average-over-base bounds in different base ranges, and the CM spin result. The elementary bound can be read as a direct uniform corollary of the classical small-order mechanism; the independent source-specific content is the explicit growing degree bound simultaneously over all prime-field elliptic curves, not a novel fundamental order-estimation technology.
