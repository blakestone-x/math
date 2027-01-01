# Maximal representation length for unitary-practical integers: the half-entropy exponent

January 1, 2027. Proof draft for independent audit. All logarithms are natural.

## Abstract

For a unitary-practical integer \(n\), let \(f_u(n)\) be the maximum, over integers \(1\le m\le n\), of the minimum number of distinct unitary divisors of \(n\) summing to \(m\). This is the unitary analogue of Erdős's practical-number function explicitly suggested in Campbell's recent paper [C, §4]. Define
\[
 M_u(X)=\max_{\substack{n\le X\\n\ {\rm unitary\text{-}practical}}} f_u(n).
\]
Writing \(H(t)=-t\log t-(1-t)\log(1-t)\), we prove
\[
 \frac{H(.525)}2\le
 \liminf_{X\to\infty}\frac{\log M_u(X)\log\log X}{\log X}
 \le\limsup_{X\to\infty}\frac{\log M_u(X)\log\log X}{\log X}
 \le\frac{\log2}2. \tag{1}
\]
The lower coefficient can be improved to \(H(.52)/2\) using Runbo Li's stated short-prime-interval result [L, preprint v8, Theorem 1]. Under the Riemann hypothesis the last coefficient is exact: the limit exists and equals \((\log2)/2\). The same bounds hold for the upper limiting exponent of \(f_u(n)\) along unitary-practical \(n\); in fact the envelope lower bound already holds along a prime-product construction, with logs asymptotically dense across all \(X\). The unconditional upper proof is a digit-block construction using only a prefix of the available divisors for the remainder; the lower uses a near-saturated initial prefix and counts divisors whose omission is impossible. The identical bracket and conditional equality hold for the maximal envelope of ordinary practical integers as well. These are maximal-order questions, not typical-order claims, and the unconditional equality remains open here.

## 1. Exact setting and prefix lemma

A unitary divisor \(d\) satisfies \(d\mid n\) and \(\gcd(d,n/d)=1\). Factor \(n=\prod_{i=1}^k b_i\), where \(b_i\) are the distinct prime-power blocks \(p_i^{a_i}\), ordered numerically \(b_1<\cdots<b_k\) (their bases are distinct, not necessarily increasing). Set \(m_j=\prod_{i\le j}b_i\), \(m_0=1\), \(S_j=\sigma^*(m_j)=\prod_{i\le j}(1+b_i)\), \(S_0=1\). The unitary divisor set consists of all subset products of the blocks. Call \(n\) unitary-practical if every integer in \([1,n]\) is a sum of distinct such divisors. The exact criterion is
\[
 b_i\le S_{i-1}+1\quad(1\le i\le k). \tag{2}
\]
Indeed, if the inequality first fails (or fails anywhere), the integer \(S_{i-1}+1<b_i\le n\) cannot be represented: all divisors using a later block are at least \(b_i\), and all others sum to at most \(S_{i-1}\). Conversely, induct on \(i\) to attain every integer from 0 through \(S_i\). The old divisors cover \([0,S_{i-1}]\), including the empty sum; the new divisors cover its multiples by \(b_i\). For consecutive choices of the scaled sum \(b_i q\), the intervals \([b_i q,b_i q+S_{i-1}]\) overlap or touch in integer adjacency by (2). Their union is exactly \([0,(1+b_i)S_{i-1}]\). Thus each prefix is unitary-practical, with full coverage through its sum of divisors. This criterion is antecedent, not claimed new; see [J] and [P].

For each prefix put \(F_i=f_u(m_i)\), including \(F_0=1\), and permit the zero target at cost zero.

## 2. Uniform upper bound

For each \(i\ge1\) let \(j_i\) be the smallest \(j\in\{0,\ldots,i-1\}\) with \(S_j\ge b_i-1\); (2) ensures existence. For an arbitrary integer \(0\le u\le b_i m_{i-1}\), Euclidean division gives
\[
u=b_i q+r,\qquad 0\le q\le m_{i-1},\quad 0\le r<b_i.
\]
Represent \(q\) using at most \(F_{i-1}\) unitary divisors of the old prefix, and scale each by \(b_i\). The remainder \(r\) is represented inside the much smaller prefix \(m_{j_i}\) by full coverage, using at most \(2^{j_i}\) divisors. Scaled terms have full \(i\)-th block, and remainder terms have none, so they cannot coincide. Consequently
\[
 F_i\le F_{i-1}+2^{j_i},\qquad F_k\le 1+\sum_{i=1}^k2^{j_i}. \tag{3}
\]
If \(j_i>0\), minimality gives \(m_{j_i-1}\le S_{j_i-1}<b_i-1\), and the prefix has exactly \(j_i-1\) distinct prime factors. Thus, with \(W(B)=\max_{1\le a\le B}\omega(a)\),
\[
 j_i\le1+W(b_i) \tag{4}
\]
also for \(j_i=0\). Here \(a\) is an integer and \(\omega\) counts distinct primes, not multiplicities.

There is an absolute constant \(C\) such that for every sufficiently large \(n\) and every prefix of \(n\),
\[
 \sigma^*(m)/m=\prod_{p^a\parallel m}(1+p^{-a})
 \le\prod_{p\le n}(1+p^{-1})\le C\log n.
\]
The last inequality is a direct Mertens-product consequence; even \(\prod_{p\le n}(1-1/p)^{-1}\) suffices. Since \(m=m_{i-1}\ge1\), (2) implies \(b_i\le C' m_{i-1}\log n\). Multiplying by \(b_i\) and using \(m_i\le n\) gives the important uniform restriction
\[
 b_i\le B(n):=(C'n\log n)^{1/2}. \tag{5}
\]
For completeness, the prime number theorem implies
\[
 W(B)=(1+o(1))\frac{\log B}{\log\log B}\quad(B\to\infty).
\]
The least integer with \(h\) distinct prime factors is the \(h\)-th primorial, whose logarithm is \((1+o(1))h\log h\); inversion gives the statement. Applying this once to \(B(n)\), not separately to potentially small blocks, proves the uniform estimate
\[
 \max_i j_i\le \left(\frac12+o(1)\right)\frac{\log n}{\log\log n}.
\]
Now \(k\le\log n/\log2\). Taking logarithms in (3) shows
\[
 \log f_u(n)\le
 \left(\frac{\log2}{2}+o(1)\right)\frac{\log n}{\log\log n}. \tag{6}
\]
This holds along all unitary-practical integers. It also implies the all-\(X\) envelope upper bound in (1): for any fixed \(\varepsilon>0\), the right side with coefficient \((\log2)/2+\varepsilon\) applies to every sufficiently large admissible \(n\), and \(\log n/\log\log n\) is eventually increasing; the finitely many smaller values have bounded \(f_u\).

## 3. Lower bound from short prime intervals

Suppose a fixed \(\theta\in(1/2,1)\) is such that for every sufficiently large real \(z\) the interval \([z-z^\theta,z]\) contains a prime. We prove the lower bound \(H(\theta)/2\) in (1).

For \(y\to\infty\), take \(m=\prod_{p\le y}p\), let \(S=\sigma^*(m)\), \(Z=S+1\). All primorials are unitary-practical by (2): 2 is the first block; the next prime is below twice its predecessor by Bertrand, and \(S_j\ge(1+1/2)m_j\), but in fact \(S_j\ge2p_j\) for \(j\ge2\), since \(S_j\ge3(1+p_j)\); the first transition \(2\to3\) is immediate. Choose a prime \(b\in[Z-Z^\theta,Z]\). For large \(y\), \(b>y\) and \(n=mb\) is unitary-practical by (2). PNT and Mertens give
\[
 \log m\sim y,\quad \log Z=\log m+O(\log\log(3y)),\quad
 \log n=(2+o(1))\log m. \tag{7}
\]
The target \(b-1\) lies in \([1,n]\). Its representations cannot contain any divisor carrying the new block \(b\). Since \(m\) is squarefree, the remaining possible terms are its ordinary divisors. Their total is \(S\). Therefore the complement of any representing subset has sum
\[
 \Delta=S-(b-1)=Z-b\le Z^\theta. \tag{8}
\]
Every divisor \(d\mid m\) with \(d>\Delta\) must be included. In particular
\[
 f_u(mb)\ge \#\{d:d\mid m,\ d>Z^\theta\}. \tag{9}
\]
This argument uses distinct summands essentially and imposes no unjustified uniqueness on the representation.

Let \(k=\pi(y)\sim y/\log y\). Choose a fixed sufficiently small \(\varepsilon\in(0,1-\theta)\), and then fixed \(\delta>0\) so that \((\theta+\varepsilon)(1-\delta)>\theta\). There are \(K=k-\pi(y^{1-\delta})=(1-o(1))k\) primes in \((y^{1-\delta},y]\). Every subset of exactly \(t=\lceil(\theta+\varepsilon)k\rceil\) of these primes gives a distinct divisor, and the logarithm of its product is at least
\[
 t(1-\delta)\log y>\theta\log Z
\]
for all sufficiently large \(y\), by (7) and \(k\log y\sim y\). Stirling's formula yields
\[
 \log f_u(mb)\ge\log\binom Kt
 =(H(\theta+\varepsilon)+o(1))k. \tag{10}
\]
By (7), \(k\sim \tfrac12\log n/\log\log n\). Letting \(\varepsilon\downarrow0\) proves the lower exponent along this construction.

There is no gap in the envelope parameter. Index the primorials by \(m_h=p_1\cdots p_h\) and \(Z_h=\sigma^*(m_h)+1\), and write \(X_h=m_h Z_h\). This is strictly increasing and tends to infinity, with \(\log X_h\sim2h\log h\); in particular \(\log X_{h+1}/\log X_h\to1\). For every sufficiently large real \(X\), select the unique \(h\) such that \(X_h\le X<X_{h+1}\). The construction gives \(n_h=m_hb_h\le X_h\le X\) and \(\log n_h/\log X_h\to1\), hence \(\log n_h/\log X\to1\). The lower limit in (1) follows directly from (10).

## 4. Numerical unconditional bracket and conditional exact answer

Baker–Harman–Pintz [BHP, Theorem 1] give the preceding interval hypothesis at \(\theta=.525\). Thus (1) holds unconditionally using their published theorem. Runbo Li [L, v8, Theorem 1] explicitly states it at \(\theta=.52\), with a numerical Harman sieve argument; using that reported result gives the improved lower coefficient \(H(.52)/2\). We keep BHP as a separately established baseline, so no numerical-sieve verification or publication status is silently assumed for (1).

Under RH the usual prime-counting estimate \(\psi(x)=x+O(\sqrt x\log^2 x)\) implies the same interval hypothesis at every fixed \(\theta>1/2\): subtract at \(z\) and \(z-z^\theta\), and remove proper prime powers, whose total von Mangoldt mass up to \(z\) is \(O(\sqrt z\log^2 z)\). The difference is positive for large \(z\). Thus (10), followed by \(\theta\downarrow1/2\), and (6) squeeze the envelope:
\[
 \boxed{\log M_u(X)\sim\frac{\log2}{2}\frac{\log X}{\log\log X}\quad\text{under RH}.}
\]
Equivalently the upper limiting exponent along the admissible \(n\) is \((\log2)/2\). No all-\(n\) pointwise asymptotic is asserted, and no unconditional exact lower coefficient \((\log2)/2\) is claimed.

## 5. The same maximal exponent for ordinary practical integers

There is a related exact consequence for the original ordinary-divisor function \(f(n)\) of Erdős–Campbell. Write \(M(X)=\max_{n\le X,\ n\text{ practical}}f(n)\). The entirety of (1), including the exact RH limit, holds with \(M\) in place of \(M_u\). Here the lower proof already used squarefree \(n=mb\), on which ordinary and unitary divisors coincide. We prove the uniform ordinary upper bound, not by comparing \(f(n)\) and \(f_u(n)\) on different domains, but by a separate digit argument.

Write \(n=\prod_{i=1}^k p_i^{a_i}\) with ascending distinct prime bases \(p_i\), and ordinary prefixes \(m_i=\prod_{j\le i}p_j^{a_j}\). The classical Stewart–Sierpiński criterion is \(p_i\le1+\sigma(m_{i-1})\). The necessity and full integer coverage can also be seen directly: if this fails then \(\sigma(m_{i-1})+1\) cannot use any later prime, and if it holds then adjoining successive powers \(p_i^j\) gives a disjoint family \(p_i^jD(m_{i-1})\) covering all multiples of \(p_i^j\) up to \(p_i^j\sigma(m_{i-1})\). The previous groups have total \(\sigma(m_{i-1})(1+\cdots+p_i^{j-1})\ge(p_i-1)(1+\cdots+p_i^{j-1})=p_i^j-1\), so the consecutive integer intervals meet or are adjacent. Induction proves coverage through \(\sigma(m_i)\), not merely \(m_i\).

Let \(F_i=f(m_i)\), \(F_0=1\), and choose the least \(j_i\in\{0,\ldots,i-1\}\) with \(\sigma(m_{j_i})\ge p_i-1\). For a target \(u\in[0,p_i^{a_i} m_{i-1}]\), use
\[
u=p_i^{a_i}q+\sum_{e=0}^{a_i-1}p_i^er_e,\qquad
0\le q\le m_{i-1},\quad 0\le r_e<p_i .
\]
Represent \(q\) in the old full prefix and \(r_e\) in the smaller prefix \(m_{j_i}\) by full coverage. Different power groups cannot share a divisor, precisely because both prefixes use only earlier prime bases. Hence
\[
 F_i\le F_{i-1}+a_i\tau(m_{j_i}).
\]
If \(j_i>0\), minimality gives \(m_{j_i-1}\le\sigma(m_{j_i-1})<p_i-1\). The single block crossing the coverage threshold may be very large, but its contribution to the divisor count is only \(a_{j_i}+1\le1+\log n/\log2\); explicitly
\[
 \tau(m_{j_i})=\tau(m_{j_i-1})(a_{j_i}+1).
\]
Also \(\sigma(m_{i-1})/m_{i-1}\le\prod_{p\le n}(1-1/p)^{-1}=O(\log n)\), so \(p_i^2\le C n\log n\) as in (5), even when \(a_i>1\), since \(p_i m_{i-1}\le n\). Thus, setting \(B(n)=(Cn\log n)^{1/2}\),
\[
 F_k\le1+(1+\log n/\log2)\left(\sum_i a_i\right)\max_{a\le B(n)}\tau(a)
\]
with \(a\) in the maximum a positive integer; \(j_i=0\) costs just one divisor and also obeys this bound. Finally the usual maximal-divisor estimate, in the upper direction needed here, is
\[
 \log\max_{a\le B}\tau(a)\le(\log2+o(1))\frac{\log B}{\log\log B}.
\]
For a quick self-contained verification fix \(0<\delta<1\), split the primes of \(a\) at \(Y=(\log B)^{1-\delta}\). Small primes contribute at most \(Y\log(1+\log B/\log2)=o(\log B/\log\log B)\) to \(\log\tau(a)\). Large primes have total multiplicity at most \(\log B/\log Y\), and \(\log(e+1)\le e\log2\) for exponent \(e\ge1\). Let \(\delta\downarrow0\) to get the proposed bound. Since \(\sum a_i\le\log n/\log2\), taking logarithms now proves exactly (6) for every sufficiently large ordinary practical \(n\). Together with the squarefree lower construction this proves the ordinary envelope assertion.

This concerns the *largest* possible representation length up to \(X\). Erdős Problem 18 as currently formulated concerns the existence of infinitely many integers of *small* representation length, or factorial/least-common-multiple specific arguments. It does not ask for our maximal envelope. In particular none of its outstanding minimum-order or restricted-sequence claims is asserted solved here. The earlier classical ordinary-practical characterization and Campbell's ordinary lower theorem are antecedents; our argument above only concerns the uniform upper bound and corresponding maximal-order comparison.

## 6. Scope, direct sources, and dependencies

[C] John M. Campbell, *On a problem due to Erdős related to practical numbers*, arXiv:2612.01830v1, December 1, 2026, https://arxiv.org/html/2612.01830v1 . Actual §4, line 470 of the HTML, explicitly suggests replacing all divisors with unitary divisors and restricts \(n\) to the integers admitting all targets. The ordinary lower theorem in §3 is different and is credited, not claimed here.

[J] Henry Chan Jung, *Unitary divisor coverage and logarithmic representation lengths along a prime chain*, Transoperability No.147, December 2, 2026, v1.0.1, https://www.transoperability.com/research/147/ , DOI 10.5281/zenodo.24981568. The actual author's public abstract explicitly states the ordered prime-power characterization and constructs an infinite prime-product sequence with extremal minimum length of order \(\log n\); the abstract gives lengths \(1,2,4,8\) on \(2,6,42,1806\). We credit both claims. The full Zenodo PDF and paper JSON were inaccessible on this check; no exhaustive assertion about unviewed text is made. The present envelope exponent is substantially faster than the logarithmic sequence stated in that public abstract. No first characterization, first treatment of Campbell's variant, or first large-length sequence claim is made.

[P] Earlier companion, *Unitary-practical numbers: exact counting asymptotic, squarefull-part law and residue distribution*, immutable repository main 71b5e7859d6d7b65bea1ad8dd318888eee7f900f, Number-Theory/Campbell-Weingartner-UnitaryPracticalNumbers-ExactCountingAsymptotic-SquarefullPartLaw-ResidueDistribution-20270101/paper.md. Its count and typical-length lower bound are distinct from this maximal envelope. The earlier own ordinary-divisor representation lower manuscript of December 30 also concerns a uniform lower bound for ordinary practical numbers, not this maximal exponent.

[BHP] R. C. Baker, G. Harman, J. Pintz, *The difference between consecutive primes, II*, Proc. London Math. Soc. (3) 83 (2001), 532–562, Theorem 1; actual first-page theorem cross-checked at https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf .

[L] Runbo Li, *The number of primes in short intervals and numerical calculations for Harman's sieve*, arXiv:2308.04458v8, revised October 16, 2025, actual Theorem 1 https://arxiv.org/html/2308.04458v8 . Its interval result is quoted as an optional strengthened preprint input, not independently re-established here.

Current broad targeted checks on January 1 include "unitary practical" representation length, maximal order, summands, Campbell, Jung, and source ID. They returned the actual Campbell and Jung sources just distinguished, not an additional matching half-entropy envelope. Raw WRS registry 14,045 and AIRR 5,241 entries checked live earlier today gave no exact unitary-practical alias except the separately identified public author work above. A second current broad ordinary-practical representation/maximum-order query found Campbell [C], the currently documented versions of Erdős Problem 18 (minimum-order and factorial/LCM questions), and the classical divisor maximal-order result, not an exact ordinary maximal-envelope coefficient. Fresh own main snapshot 40fa8ba (87,088 untruncated paths) had no distinct matching representation-length/maximal-order aliases beyond known count/prior ordinary lower work. Independent comb and discovery cold audits both HARD on the complete ordinary and unitary proof, including the prime-block recurrence, threshold-crossing divisor-count factor, entropy lower and envelope interpolation. Root publication review remains separate. This scoped negative search is not a proof of absolute novelty.
