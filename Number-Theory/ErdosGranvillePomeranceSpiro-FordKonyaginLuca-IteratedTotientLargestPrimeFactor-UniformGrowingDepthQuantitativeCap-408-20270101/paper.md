# Quantitative largest-prime-factor decay through growing totient iterations

## Abstract

Erdős–Granville–Pomerance–Spiro's conjecture on the largest prime factor of iterated totients was answered qualitatively by Ford–Konyagin–Luca (2010, Theorem 5): for every fixed positive exponent a sufficiently large fixed number of iterations reduces the largest prime factor below that power outside arbitrarily small density. The open-ended third part of Erdős Problem 408 asks for more precise information around \(\log\log n\) iterations. We extract a uniform quantitative law from their variable-depth prime-chain theorem and supply an explicit collision estimate covering every way a large prime can occur repeatedly in a Pratt forest. Let \(\eta_*>0\) be the root of \(2\eta_* e^{1+\eta_*}=1\), approximately \(0.15718\). For every fixed \(\eta<\eta_*\), every fixed \(\gamma<1/(3+\eta)\), and every \(B>0\), uniformly over all integers \(k\) between a sufficiently large constant and \((\log X)^\gamma\), all but \(O(Xk^{-B})\) integers \(n\le X\) satisfy
\[
 P^+(\varphi_k(n))\le X^{C(\log k/k)^\eta}
\]
with a constant depending only on these fixed parameters. The resulting density-one bound at \(k=\lfloor\log\log n\rfloor\) is \(\log P^+(\varphi_k(n))\le (\log n)(\log_2 n)^{-\eta_*+o(1)}\). This is a quantitative upper bound, not a matching normal-order conjecture or a first solution of the older qualitative statement. The arithmetic engine is the actual uniform Ford–Konyagin–Luca Theorem 7, credited in full; the additions are explicit repeated-branch control and adaptive reciprocal summation at moving cutoffs.

## 1. Statements and source

Define \(\varphi_0(n)=n,\ \varphi_{j+1}(n)=\varphi(\varphi_j(n))\) and take \(P^+(1)=1\). In [EGPS, printed p. 168, Conjecture 2], Erdős, Granville, Pomerance and Spiro ask whether for every fixed \(\epsilon>0\) the upper density of \(n\) with \(P^+(\varphi_k(n))>n^\epsilon\) tends to zero as \(k\to\infty\). Ford, Konyagin and Luca [FKL, Theorem 5, p. 5] proved that for every fixed \(\epsilon,\delta>0\) some fixed \(k\) makes \(P^+(\varphi_k(n))\le X^\epsilon\) for at least \((1-\delta)X\) integers \(n\le X\), for all large \(X\). This immediately implies qualitative \(n^{o(1)}\) control at any growing depth, since \(P^+(\varphi(m))\le P^+(m)\). We explicitly credit that qualitative result. The modern Problem 408 [E408] asks its related open-ended third question concerning the scale \(k=\log\log n\). We prove a uniform quantitative estimate there and on a wider moving-depth range; we do not discuss the separate total height or its normal order.

Write \(\log_j\) for the \(j\)-fold iterated logarithm. Let \(\eta_* \in(0,1)\) be the unique positive root of \(2\eta e^{1+\eta}=1\) (strict increase gives uniqueness; [FKL, proof of Theorem 4] uses \(\eta=0.15718\) just below this root).

**Theorem 1.** Fix parameters
\[
 0<\eta<\eta_*,\qquad 0<\gamma<\frac1{3+\eta},\qquad B>0.
\]
There are constants \(C=C(\eta,\gamma,B)\), \(k_*=k_*(\eta,\gamma,B)\), and \(X_*=X_*(\eta,\gamma,B)\) such that for every \(X\ge X_*\) and integer \(k\) in
\[
 k_*\le k\le (\log X)^\gamma,
\]
one has
\[
 \boxed{\quad
 \#\{1\le n\le X:P^+(\varphi_k(n))>
                  X^{C(\log k/k)^\eta}\}\ll_{\eta,\gamma,B} X k^{-B}.
 \quad} \tag{1}
\]
All constants in (1) are uniform in \(X,k\). We do not claim the exponent \(\gamma\) or the logarithmic decay in \(k\) is optimal.

**Theorem 2.** With the same \(\eta,\gamma\) and for any \(B>1\), after increasing \(C,k_*\) if necessary, for each integer \(K_0\ge k_*\) the set of \(n\) for which some \(K_0\le k\le(\log n)^\gamma\) satisfies
\[
 \log P^+(\varphi_k(n))>
 C\log n\,(\log k/k)^\eta
 \tag{2}
\]
has upper natural density \(O_{\eta,\gamma,B}(K_0^{1-B})\). In particular for every arbitrary integer-valued function \(k(n)\to\infty\) in this range, (2) fails only on a density-zero set: the upper bound with \(\le\) holds on a set of density one. At larger depths one may use monotonicity and the cap at \(\lfloor(\log n)^\gamma\rfloor\).

**Corollary.** On a sequence of natural density one,
\[
 \log P^+(\varphi_{\lfloor\log_2 n\rfloor}(n))
       \le \frac{\log n}{(\log_2 n)^{\eta_*-o(1)}}.
 \tag{3}
\]
For every fixed \(\eta<\eta_*\) the explicit factor in (2), rather than just the exponent notation of (3), holds at that growing depth. We make no assertion of a matching lower bound or of the exact typical largest prime factor. Nor do we claim a stronger total-height theorem than the known prime-chain results.

## 2. A uniform estimate for repeated large primes in the whole Pratt forest

The following elementary bound also separates the collision issue from the depth truncation. Fix \(X\) large, set \(L=\log_2 X\), and let \(2<Y\le X\) and integer \(k\ge0\).

Construct a multiplicity-expanded, finite-depth Pratt forest of \(n\) to generation \(k\). Its roots are all prime factors of \(n\), with multiplicity. Every occurrence of a prime \(p\) has as its children all prime factors of \(p-1\), again with multiplicity. A vertex labeled \(2\) has no children. Distinct occurrences are separate vertices even if the labels coincide. Thus labels strictly decrease down every path. This is a static forest, distinct from the chronological forest for totient multiplicities (where one occurrence is processed at each step). The static forest is suitable here exactly when the large labels do not repeat.

**Lemma (collision bound).** For an absolute constant \(C_1\), the number of \(n\le X\) whose first \(k\) generations (including the root generation) contain two occurrences with the same prime label \(q>Y\) is at most
\[
 \frac{X}{Y}\,(C_1(1+L))^{2k+3}(k+1)^3 .
 \tag{4}
\]
This bound counts even repeat labels in different generations, and in particular includes all same-generation repetitions.

We use the elementary uniform reciprocal Brun–Titchmarsh estimate
\[
 \sum_{\substack{p\le X\\p\equiv1\pmod d}}\frac1p
 \ll\frac{1+L}{\varphi(d)}\qquad(d\ge2).
 \tag{5}
\]
If \(d>X\) the sum is zero. Otherwise there is at most one eligible integer in \((d,2d]\), contributing \(O(1/d)\); in successive dyadic intervals \((2^j d,2^{j+1}d]\), \(j\ge1\), Brun–Titchmarsh gives a weighted bound \(O(1/(\varphi(d)j))\). Summation gives (5), since \(1+\log(1+\log X)\ll1+L\). In all applications \(d\) is a prime, its square, or a product of two distinct primes. Therefore \(\varphi(d)\gg d\) with an absolute constant. Put \(A=C_2(1+L)\) large enough that in these cases (5) is at most \(A/d\). In particular, summing arbitrary upward chains of \(j\) strict prime links from \(q\) with reciprocal weight of the final prime gives at most \(A^j/q\), by induction using (5). For \(j=0\) the value is \(1/q\). These are upper bounds on sums, not conditional independence assertions about primes.

Every repeated label in the static forest is accounted for by one of the following three events; all relevant paths have depth at most \(k\).

(i) The roots contain repeated copies of a prime \(q>Y\). Then \(q^2\mid n\). Summing \(X/q^2\) gives \(O(X/Y)\).

(ii) There is a parent with two identical child labels \(q>Y\), so that \(q^2\mid p-1\) at that parent. Its ancestral chain has length \(a\le k-1\) to an original root \(p_0\). For fixed \(q\), the reciprocal weighted sum over the parent \(p\) and its ancestral chain is at most \(A^{a+1}/q^2\), using (5) at \(q^2\) and then the chain bound. The number of \(n\) divisible by the chosen root is at most \(X/p_0\). Sum over \(q>Y\) and at most \(k\) choices of \(a\).

(iii) Two vertices have label \(q>Y\) but are on distinct branches with no repeated root or repeated sibling label of size \(>Y\). They cannot be on the same path because labels strictly decrease. If their roots are distinct occurrences, their root labels must be distinct (otherwise event (i), with label \(\ge q>Y\)). Let the two upward chains from \(q\) have lengths \(a,b\le k\), ending at primes \(p_0,p'_0\). The count of \(n\) divisible by these distinct primes is at most \(X/(p_0p'_0)\). Summing the two chain weights separately, even dropping all constraints on their intermediate labels, gives at most \(X A^{a+b}/q^2\) for fixed \(q\). Dropping the distinctness requirement inside the positive sum is harmless: for the actual pairs of roots the upper bound \(X/(p_0p'_0)\) was already valid, and additional formal summands just increase it.

Otherwise the two occurrences belong to one root tree. Take the last common *vertex occurrence* of the two paths down the tree, with label \(v\); its immediate child labels on the paths are \(c_1,c_2\). They are distinct, since identical labels would give event (ii) at this parent. Both children are \(\ge q>Y\). There are two upward paths from \(q\) ending at \(c_1,c_2\), of lengths \(b_1,b_2\ge0\), plus the common ancestral chain of length \(a\ge0\) above \(v\). As \(v\equiv1\pmod{c_1c_2}\), summing the common-chain reciprocal root weight using (5) gives at most \(A^{a+1}/(c_1c_2)\). Next sum both arm weights \(1/c_1,1/c_2\) separately, giving at most \(A^{a+1+b_1+b_2}/q^2\) for fixed \(q\). The maximum exponent is at most \(2k\), because \(a+1+b_i\le k\) for each arm. Again the positive summation may drop the restrictions that intermediate labels be disjoint; the product modulus at \(v\) is applied only to actual distinct child labels. No primality correlation estimate between the arms is assumed.

Each count is multiplied by \(X\) for root divisibility (already included in the distinct-root case). There are at most \((k+1)^3\) choices of lengths in any of these cases. The elementary tail \(\sum_{q>Y}q^{-2}\le\sum_{m>Y}m^{-2}\ll1/Y\), and increasing the absolute constant in \(A\), give (4). This proof covers all collision mechanisms regardless of how many distinct parents generate the same prime. The displayed square-event argument in [FKL, proof of Theorem 5, pp. 19–20] estimates chains containing one square divisor of a predecessor or of the original integer; we use this expanded argument so that no treatment of multiple incoming branches is needed as an implicit assumption. We make no assertion that their qualitative theorem is incorrect.

The static forest now connects to actual iterates as follows. For every \(n\) outside the collision event of (4), the prime divisors \(>Y\) of \(\varphi_j(n)\), with multiplicities, are exactly the labels \(>Y\) at generation \(j\) of the static forest, for each \(0\le j\le k\). This is an induction. It holds at generation zero; at generation \(j\), every large label has exponent one, since it has no repeated occurrence in the forest. The totient product formula therefore replaces each such prime \(p\) by \(p-1\), and the large factors of that replacement are exactly its static children. Factors of the current integer whose primes are at most \(Y\) cannot generate a larger prime under totient: their powers produce only themselves and factors of \(p-1\). The induction follows. In particular if \(P^+(\varphi_k(n))>Y\) and there is no collision, there is a strict descending prime chain of \(k\) links with initial prime dividing \(n\) and terminal prime \(>Y\).

## 3. The prior uniform prime-chain bound

We import the full actual [FKL, Theorem 7, printed preprint p. 16], whose uniformity is essential. For fixed \(\eta>0\), integers \(r\ge1,l\), and \(u\) and \(l\) sufficiently large in terms of \(\eta\), the number of primes \(p\le u\) for which there is a strict prime chain
\[
 p_{rl}\prec p_{rl-1}\prec\cdots\prec p_0=p,\qquad
 p_{rl}>u^{(r+1)^{-\eta}},\qquad
 a\prec b\ \Leftrightarrow\ a\mid(b-1)
\]
is at most a constant (depending on \(\eta\)) times
\[
 \frac{u}{\log u}(2\eta e^{1+\eta})^{l/2}
 +\sum_{j=1}^r
       u(\log_2 u)^{O_\eta(jl)}
       \left(\frac{(jl)^{3+\eta}}{\log u}\right)^{
                  \left\lfloor jl/(\log_2(jl))^2\right\rfloor}.
 \tag{6}
\]
The source proof explicitly restricts to \(2\eta e^{1+\eta}<1\) and \(rl\le(\log u)^{1/(3+\eta)}\), since otherwise its bound is trivial. We will stay well within this nontrivial range at every application. This is not an assumed statistical independence of shifted primes or of branches. It is an unconditional sieve theorem in the published paper.

Fix the parameters \(\eta,\gamma,B\) of Theorem 1, and set
\[
 l=\lceil D\log k\rceil,\qquad r=\lfloor k/l\rfloor,\qquad
 Y=X^{(r+1)^{-\eta}},
 \tag{7}
\]
where the constant \(D=D(\eta,\gamma,B)\) will be chosen large enough, and the lower threshold \(k_*\) is then chosen to make \(r\ge2\) and \(l\) sufficiently large. We will prove a bound at the precise \(Y\) in (7). Notice that \(rl\le k\), and \(r+1>k/l\), so
\[
 Y\le X^{(l/k)^\eta}\le X^{C(\log k/k)^\eta}.
 \tag{8}
\]
Also \(r+1\le2k\), so uniformly over the range of Theorem 1,
\[
 \log Y\ge 2^{-\eta}(\log X)^{1-\gamma\eta}.
 \tag{9}
\]
The base \(b_\eta=2\eta e^{1+\eta}\) in (6) belongs to \((0,1)\).

Let \(N(u)\), for \(Y\le u\le X\), count primes \(p\le u\) admitting a chain of length \(rl\) with terminal prime \(>Y\). A fixed application of (6) at \(r\) for every \(u\) would lose uniformity at the lower endpoint. We avoid this by varying the admissible number of blocks, not the chain prefix's terminal threshold. Put
\[
 r_u=\max\left(2,\left\lceil
               (\log u/\log Y)^{1/\eta}\right\rceil-1\right).
 \tag{10}
\]
Then \(2\le r_u\le r\), exactly also at \(u=X\), and \(u^{(r_u+1)^{-\eta}}\le Y\). Every prime counted by \(N(u)\) consequently has a chain prefix of length \(r_ul\) with terminal prime \(>Y\ge u^{(r_u+1)^{-\eta}}\). Apply (6) at \(u,r_u,l\). In doing so we have uniformly
\[
 \frac{(r_ul)^{3+\eta}}{\log u}
   \ll_\eta \frac{l^{3+\eta}}{\log Y}
      +\frac{k^{3+\eta}}{\log X}.
 \tag{11}
\]
Indeed \(r_u\le 2+(\log u/\log Y)^{1/\eta}\), and the corresponding term after division by \(\log u\) is a constant times
\(l^{3+\eta}(\log u)^{(3+\eta)/\eta-1}/(\log Y)^{(3+\eta)/\eta}\), increasing in \(u\). At \(u=X\), use \((\log X/\log Y)^{1/\eta}=r+1\) and \(l(r+1)\le k+l\le2k\). This proves (11); the first term similarly bounds the constant 2 in \(r_u\).

Since \(\gamma(3+\eta)<1\), \(l=O_D(1+L)\), and \(\log Y\) satisfies (9), the right side of (11) is at most \(e^{-c_0 L}\) for some \(c_0=c_0(\eta,\gamma)>0\) and all sufficiently large \(X\), uniformly in \(k,u\). In particular \(r_ul\le(\log u)^{1/(3+\eta)}\) as required.

We record explicitly the size of the second term of (6) in this range. Write \(v=jl\). Then \(l\le v\le k\), \(\log_2 u\le L\), and the logarithm of the summand divided by \(u\) is at most
\[
 O_\eta(v\log L)-c_0 L
             \left\lfloor v/(\log_2 v)^2\right\rfloor .
\]
For \(k_*\) sufficiently large and then \(X\) sufficiently large, this is at most
\[
 -c_1 L v/(\log_2 v)^2
 \tag{12}
\]
with \(c_1>0\). To justify uniformity, \(\log_2 v\le \log(\gamma L)=O(\log L)\), so the negative term is larger than the positive one by a factor \(\gg L/(\log L)^3\) even at the largest \(v\), while the floor reduces the exponent by at most one and by at most a factor two once \(l\) is large. The function \(v/(\log_2 v)^2\) is increasing for sufficiently large \(v\), as seen by direct differentiation. Since there are at most \(k\le e^{\gamma L}\) summands, choosing \(k_*\) large enough that
\(c_1 l/(\log_2 l)^2\ge \gamma+B\gamma+4\)
for every \(k\ge k_*\) makes their whole sum at most \(u e^{-(B\gamma+4)L}\). The exact constants are immaterial; none depends on \(X,k,u\) after the choices above.

Consequently
\[
 N(u)\ll_{\eta,\gamma,B}
       \frac{u}{\log u} b_\eta^{l/2}
                 +u e^{-(B\gamma+4)L}
 \qquad(Y\le u\le X).
 \tag{13}
\]
Partial summation (the set counted is fixed using the chain length \(rl\) and endpoint \(Y\); only the bound varied with \(u\)) yields
\[
 \begin{split}
 \sum_{\substack{p\le X\\p\ {\rm counted\ by}\ N(X)}}\frac1p
 &\le \frac{N(X)}{X}+\int_Y^X\frac{N(u)}{u^2}\,du\\
 &\ll b_\eta^{l/2}\big(1+\log(\log X/\log Y)\big)
                         +e^{-(B\gamma+3)L}\\
 &\ll_{\eta,\gamma,B} k^{-B}.
 \end{split} \tag{14}
\]
All counted primes exceed \(Y\), so no term below \(Y\) is needed. Here the logarithmic length is \(\eta\log(r+1)=O(\log k)\); choose \(D\) in (7) large enough that \(b_\eta^{l/2}(1+\log k)\ll k^{-B}\). The last exponential is also \(O(k^{-B})\) because \(k\le e^{\gamma L}\). This explains why \(l\) can be only logarithmic in \(k\) rather than in \(X\).

## 4. Combining the chain and collision estimates

If \(n\le X\) has no collision (4) but \(P^+(\varphi_k(n))>Y\), Section 2 gives a chain of \(k\) links. Its prefix of \(rl\le k\) links has terminal label still \(>Y\). Its initial prime is counted by \(N(X)\) and divides \(n\). Thus the union bound and (14) show that the number of such \(n\) is at most \(X\sum 1/p\ll Xk^{-B}\).

For the collision event itself, divide (4) by \(X\), take logarithms and use (9):
\[
 -\log Y+O(k\log(1+L)+\log(k+1))
 \le -c(\log X)^{1-\gamma\eta}
       +O((\log X)^\gamma\log(1+L)).
\]
Since \(\gamma(1+\eta)<1\) (in fact our \(\gamma<1/(3+\eta)\) is much smaller), this is at most \(-c'(\log X)^{1-\gamma\eta}\) for large \(X\). The resulting exception is \(O(Xk^{-B})\) uniformly. Taking the union of both events we have proved (1) at threshold \(Y\), and (8) gives the stated formulation. This completes Theorem 1.

To pass to the simultaneous statement, consider each dyadic interval \(X/2<n\le X\). For every \(k\le(\log n)^\gamma\) we also have \(k\le(\log X)^\gamma\), and \(\log X\le2\log n\) for large \(X\). Therefore after doubling the constant in (1) any violation of (2) in this interval is counted by at least one of the exceptional sets in (1) for some integer \(K_0\le k\le(\log X)^\gamma\). The total number of such violating integers is at most
\[
 O_{\eta,\gamma,B}\left(X\sum_{k\ge K_0}k^{-B}\right)
 =O_{\eta,\gamma,B}(XK_0^{1-B}).
\]
Summing the geometric sequence of dyadic endpoint lengths below a large counting cutoff \(T\) gives \(O(TK_0^{1-B})+O(1)\), with the finitely many small dyadic intervals harmless in upper density. This proves Theorem 2. If \(k(n)\to\infty\), then for every fixed \(K_0\) the excluded initial values \(k(n)<K_0\) are finite. Letting \(K_0\to\infty\) shows that the upper density of the violations of (2) is zero. At larger depths the prime-factor cap cannot increase under further totient iterations, as noted in §1.

For \(k(n)=\lfloor\log_2 n\rfloor\), fix \(\eta<\eta_*\). This depth lies in the allowed range eventually. Then (2) gives the density-one bound
\[
 \log P^+(\varphi_k(n))
 \le C \log n\,\left(\frac{\log_3 n}{\log_2 n}\right)^\eta
       =(\log n)(\log_2 n)^{-\eta+o(1)} .
\]
Choose a countable increasing sequence \(\eta_j\uparrow\eta_*\). For each \(j\) the inequality with exponent \(\eta_j\) (and a slightly smaller exponent to absorb the fixed prefactor and logarithmic term) holds outside a density-zero set. Choose cutoffs \(T_j\) large enough that the union of failures for the finitely many first \(j\) exponents has relative count at most \(1/j\) for all \(T\ge T_j\). They may be taken strictly increasing. Define the chosen exponent at \(n\) to be the last such index \(j\) with \(T_j\le n\), discarding the failures for that exponent. At any cutoff \(T\in[T_j,T_{j+1})\), all failures in the selected diagonal are contained in the union of the first \(j\) failures, hence at most \(T/j\) plus fixed initial integers. This proves a density-one sequence on which the exponents tend to \(\eta_*\), giving (3). This proves the corollary without claiming a uniform endpoint estimate at \(\eta=\eta_*\).

## References and prior scope

[EGPS] P. Erdős, A. Granville, C. Pomerance and C. Spiro, *On the normal behavior of the iterates of some arithmetic functions*, in Analytic Number Theory (Allerton Park, IL, 1989), Progress in Mathematics **85**, Birkhäuser, 1990, pp. 165–204. Actual author PDF https://math.dartmouth.edu/~carlp/iterate.pdf , printed p. 168 Conjecture 2 directly read: the qualitative question as the number of iterations grows for each fixed positive exponent. The distinct questions of total stopping time and least missing prime are not addressed here.

[E408] T. F. Bloom, Erdős Problem 408, https://www.erdosproblems.com/408 ; current exact source/status summary https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/ErdosProblems/%C2%AB408%C2%BB/ . The third question is an open-ended request about the largest prime factor at depth \(\log\log n\). The source explicitly credits FKL Theorem 5 for the qualitative result, and we do not claim that result first.

[FKL] K. Ford, S. V. Konyagin and F. Luca, *Prime chains and Pratt trees*, Geom. Funct. Anal. **20** (2010), 1231–1258, DOI 10.1007/s00039-010-0089-0. Actual primary author PDF https://ford126.web.illinois.edu/wwwpapers/chains.pdf and arXiv:0904.0473 https://arxiv.org/pdf/0904.0473 . Theorem 5 p. 5, Theorem 7 p. 16 and their proofs pp. 16–20 directly read, including the exact exponent, growing-depth uniformity, and the source's qualitative fixed-depth deduction. The entire analytic prime-chain estimate (6) and the constant \(0.15718\) are prior. Ours is the explicit uniform quantitative totient application with adaptive cutoff and separately proved large-label collision estimate.

[BT] The classical Brun–Titchmarsh upper bound, e.g. Montgomery–Vaughan, *The large sieve*, Mathematika **20** (1973), 119–134. Its elementary dyadic reciprocal consequence (5) is written out to ensure uniformity in all moduli used.

Our earlier companion on the least missing prime and chronological multiplicity envelope for iterated totients addresses a distinct extremal question; it does not estimate the largest prime of a typical growing-depth iterate. Broad current targeted searches on #408, variable-depth largest prime factor, Pratt chains and the numerical exponent returned the exact qualitative antecedent [FKL] and its source cards, not the uniform \(k^{-B}\) estimate or the cap (1). The adjacent December 2026 aiXiv:2612.03055 on spread Pratt height and an infinite prime chain explicitly concerns height and link-spread restrictions, not this largest-prime-factor cap; those are different questions. The raw WRS 14,045 and AIRR 5,212 record screens for FKL/Pratt chains/iterated-totient largest factor and the 17:56 own full tree (87,505 paths) returned no matching result beyond the credited previous least-missing-prime companion. Actual FKL Theorem 7 is stated for \(r\ge1\); our application uses \(r\ge2\). The source's qualitative answer remains fully credited. No absolute priority or matching normal-order claim is made.


Final independent cold review: root, combinatorics and discovery reviewers each reconstructed the static collision proof, exact imported estimate and adaptive-cutoff uniformity, summation and dyadic density conversion on the complete 22,549-byte mathematical version. Root and combinatorics independently directly rechecked FKL Theorem 7 (preprint p. 16), including its exact variable-depth range and constants. No mathematical changes were made after those checks; the statement's source convention \(r\ge1\) was editorially corrected. Current prior screening is scoped to the precise new uniform bound and no matching lower bound is claimed.
