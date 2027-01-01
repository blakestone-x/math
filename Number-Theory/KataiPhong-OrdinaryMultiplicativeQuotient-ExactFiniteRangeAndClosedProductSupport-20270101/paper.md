# Ordinary multiplicative quotient laws: a closed-product support criterion and the corrected finite-range characterization

## Abstract

For arbitrary unimodular multiplicative functions, with no assumption of complete multiplicativity, we characterize exactly when the consecutive quotient has finite logarithmic support. This is equivalent to the function being a finite-valued ordinary multiplicative function times an Archimedean twist. The finite-valued factor need not have finite order: finitely many exceptional primes can carry arbitrary non-torsion finite sets of values on their powers. More generally, whenever some positive power is pretentious the logarithmic quotient law exists and its full support is a precisely specified closed product of independent local supports, followed by a uniform root lift. The criterion gives the exact corrected finite-law version of the ordinary-additive Kátai–Phong question, and a closed-product criterion for their missing-arc question. The local law uses established pretentious correlation methods and the same complementary-power argument as the preceding completely multiplicative companion. The new part is the support and finite-range classification on arbitrary prime-power values. Conditional on the reported September 2026 ordinary two-point Elliott result, all these finite-law equivalences hold also for ordinary natural empirical distributions. All logarithmic conclusions are unconditional.

## 1. Main theorem and precise source scope

Throughout, multiplicative means $f(1)=1$ and $f(ab)=f(a)f(b)$ when $\gcd(a,b)=1$. Values lie on the unit circle $\mathbb T$. Put $R_f(n)=f(n+1)\overline{f(n)}$. Define natural empirical probability $\nu_X$ and logarithmic empirical probability $\nu_X^{\log}$ by weighting integers $1\le n\le X$ uniformly and proportionally to $1/n$, respectively. Define the logarithmic support $\Sigma_f$ as the points every open arc neighborhood of which has strictly positive upper logarithmic occurrence density. Here upper/lower logarithmic occurrence densities are the limsup/liminf of the normalized weighted counts. They have the same values if normalized by $\log X$ instead of the harmonic sum.

**Theorem 1.** The following are equivalent, unconditionally:

(i) $\Sigma_f$ is finite.

(ii) $\nu_X^{\log}$ converges weakly to a finite-support probability.

(iii) There is a real $t$ and a finite-valued unimodular multiplicative function $h$ with $f(n)=n^{it}h(n)$ for every $n$.

(iv) For such a twist $h$ there exist a finite exceptional set of primes $E$ and an integer $D\ge1$ with $h(p^\nu)\in\mu_D$ for all $p\notin E$, all integers $\nu\ge1$, and $\{h(p^\nu):\nu\ge0\}$ finite for each $p\in E$.

Here $\mu_D$ is the set of $D$th roots of unity, and $p^0=1$. In (i)–(ii) the support points are exactly the points every open neighborhood of which has positive **lower** logarithmic occurrence density.

If $\nu_X$ converges weakly to a finite-support probability, (iii) follows unconditionally. Conditional on the reported OpenAI ordinary two-point theorem (September 24, 2026, Theorem 1.2), (iii) in turn implies this natural convergence with exactly the same support and law as in (ii). Under the same input, every open neighborhood of every support point has positive lower natural occurrence density.

**Theorem 2 (complete support criterion).** Say that $f^j$ is pretentious if it has finite pretentious distance to a fixed Dirichlet character times $n^{is}$ for some real $s$. If no positive power of $f$ is pretentious, there is a logarithmic empirical subsequence converging to Haar probability; consequently $\Sigma_f=\mathbb T$. This does not assert positive lower density or full convergence in this case.

Otherwise, let $k$ be the smallest positive pretentious exponent, choose a character $\chi\bmod q$ and real $s$ with $\mathbb D(f^k,\chi n^{is})<\infty$, and completely multiplicatively patch $\chi$ by the value 1 at the bad primes, writing $\widetilde\chi$. Define the ordinary multiplicative function
\[
 F(n)=f(n)^k n^{-is}\overline{\widetilde\chi(n)}.
\]
The full logarithmic law is always the uniform $k$th-root lift of a random variable $W$ whose local factors are given in Section 2. If $S_p$ is the closed support of the $p$th factor, then for any cutoff containing 2 and the prime divisors of $q$,
\[
 C=\overline{\bigcup_{N\ge N_0}\prod_{p\le N}S_p},\qquad
 \Sigma_f=\{z\in\mathbb T:z^k\in C\}.
 \tag{1}
\]
Products of sets here mean all coordinatewise products, and the closure is in the circle. In particular $\Sigma_f$ is proper exactly when a pretentious power exists and $C\ne\mathbb T$. In this case every open arc meeting $\Sigma_f$ has positive lower logarithmic density. A nonempty open arc with zero upper logarithmic density exists exactly when $\Sigma_f$ is proper. We do not assert that every arc having only boundary contact with the support has zero upper density.

Conditional on the reported ordinary two-point theorem, the same weak limiting law and lower-density assertions hold for natural empirical measures whenever a pretentious power exists.

**Additive formulation and source.** I. Kátai and B. M. Phong, On a conjecture regarding multiplicative functions, Annales Univ. Sci. Budapest., Sect. Comp. 52 (2021), 187–194, DOI 10.71352/ac.52.187, primary PDF https://ac.inf.elte.hu/Vol_052_2021/doi/187_52.pdf , Conjectures 5 and 6 on pp.192–193 consider ordinary additive functions $H$ and their consecutive increments modulo 1. Unlike their earlier complete-multiplicative conjecture, they do not impose complete additivity in these statements. As shown by the explicit counterexamples in our preceding companion, a single-prime irrational divisibility indicator disproves the proposed torsion conclusion. Theorem 1 gives the corrected assertion: a finite logarithmic difference support is equivalent to $H(n)-c\log n$ having finite range modulo 1, for some real $c$ (and being ordinary additive), with explicit exceptional-prime structure. In particular their hypothesis of a finite natural limiting distribution also implies this corrected conclusion; the converse natural convergence is conditional as above. Theorem 2 gives an exact replacement for the missing-arc conclusion instead of claiming finite-range rigidity in that much broader setting. Apply the results to $f(n)=\exp(2\pi i H(n))$ and $c=t/(2\pi)$; all equalities of additive phases are modulo 1.

We distinguish this from the completely multiplicative case, for which the preceding companion proved the stronger proper-support implies finite-order twist result and exact cyclic support. We also distinguish the classical pointwise consecutive-difference rigidity results of Wirsing–Zagier (Acta Arith. 100 (2001), 75–78, DOI 10.4064/aa100-1-6) and Klurman–Mangerel (Math. Ann. 372 (2018), 651–697) and do not claim those as new.

## 2. The local law for arbitrary prime powers

Let independent variables $X_p$ have Haar probability on the $p$-adic integers. Set $V_p^+=v_p(X_p+1)$ and $V_p^-=v_p(X_p)$. Values with infinite valuation have probability zero and can be defined arbitrarily. The valuations cannot both be positive, and for $\nu\ge1$ each of the events $V_p^\pm=\nu$ has probability $(1-1/p)p^{-\nu}$. For $p\nmid q$ set
\[
 W_p=F(p^{V_p^+})\overline{F(p^{V_p^-})}.
 \tag{2}
\]
For $p\mid q$ write $q=\prod_{p\mid q}p^{a_p}$, and factor the character on the unit group using CRT into $\chi_p\bmod p^{a_p}$. Put
\[
 c_p=\prod_{\substack{r\mid q\\r\ne p}}\chi_r(p)^{-1},\quad
 W_p=c_p^{V_p^+-V_p^-}\chi_p(u_p(X_p+1))\overline{\chi_p(u_p(X_p))}
 F(p^{V_p^+})\overline{F(p^{V_p^-})},
 \tag{3}
\]
where $u_p(x)=p^{-v_p(x)}x$ is the unit part. This formula works also for imprimitive characters. Indeed for an integer $n\ge1$,
\[
 \widetilde\chi(n)=\chi\left(n/\prod_{p\mid q}p^{v_p(n)}\right)
 =\prod_{p\mid q}c_p^{v_p(n)}\chi_p(u_p(n)).
 \tag{4}
\]
The first equality uses the complete multiplicativity of the patched character alone, not of $f$. In the second equality, division by powers of the other bad primes in each local character produces their $c_p$ factors after regrouping.

For prime powers choose principal phases $\theta_{p,\nu}\in[-\pi,\pi]$ with $F(p^\nu)=e^{i\theta_{p,\nu}}$, $\theta_{p,0}=0$. By pretentiousness,
\[
 \sum_p\theta_{p,1}^2/p<\infty .
 \tag{5}
\]
This follows from $\mathbb D(F,1)<\infty$ and $1-\cos x\ge2x^2/\pi^2$ for $|x|\le\pi$. For $p\nmid q$ the real local phase $\theta_{p,V_p^+}-\theta_{p,V_p^-}$ has mean zero by the identical marginal laws of $V_p^+$ and $V_p^-$, and second moment
\[
 2(1-1/p)\sum_{\nu\ge1}p^{-\nu}\theta_{p,\nu}^2
 \le 2\theta_{p,1}^2/p+2\pi^2/p^2.
\]
The last upper bound follows by summing the geometric tail. These independent centered phases therefore have sums converging in $L^2$. Exponentiation with $|e^{ia}-e^{ib}|\le|a-b|$ and multiplication by the finitely many factors in (3) give a unit-modulus limit $W=\prod_p W_p$ in $L^2$.

For every integer $j$, independence and bounded convergence in probability give
\[
 w_j=\mathbb E W^j=\prod_p\mathbb E W_p^j,\qquad
 \mathbb E W_p^j=1-\frac2p+(1-1/p)\sum_{\nu\ge1}p^{-\nu}
 \big(F(p^\nu)^j+\overline{F(p^\nu)}^{\,j}\big)\quad(p\nmid q).
 \tag{6}
\]
The product converges in the absolute-tail sense $\sum_{p\nmid q}|1-\mathbb EW_p^j|<\infty$, by (5), the principal-phase inequality $1-\cos(jx)\le j^2 x^2/2$ and the higher-valuation geometric tail. Zero factors are allowed. At the finitely many primes in (3) the expectations are exact limits of finite residue averages: both valuations below $V$ and both unit parts modulo $p^{a_p}$ are determined modulo $p^{V+a_p}$, with omitted probability at most $2p^{-V}$. This provides an explicit computation formula even with arbitrary prime-power values.

## 3. From local variables to integer averages

Let $G=\widetilde\chi F$. For a fixed cutoff $N$ including the bad primes, define the multiplicative $F_{\le N}$ by retaining $F(p^\nu)$ for $p\le N$ and substituting 1 otherwise. By (4) its quotient, multiplied by the patched character quotient, is exactly the finite product local expression for integer $n$ in place of the independent $X_p$. The natural empirical measure of this expression converges to the law of $\prod_{p\le N}W_p$: truncate all selected valuations at $V$, use uniform integer residues modulo $\prod_{p\le N}p^{V+a_p}$ (setting $a_p=0$ outside $q$), CRT independence of model residues, and remove the truncation. The omitted integer proportion has limsup at most $\sum_{p\le N}2p^{-V}$, and the model has the same bound.

For the full $G$, the unretained prime-power factors can be replaced by $F(p)^\nu$ except when some $p>N$ divides $n$ or $n+1$ to exponent at least two. The natural upper proportion of this exception is at most $2\sum_{p>N}p^{-2}$. Indeed each such prime square dividing a positive integer in $[1,\lfloor X\rfloor+1]$ contributes at most $(X+1)/p^2$ integer multiples, without additive rounding error; a union bound for the two integers gives the assertion upon taking the limit. All quotients are unimodular, so this correction costs at most twice that proportion in the limiting average absolute error.

Outside this exception, the quotient of the full function by the finite local quotient is $e^{i S_N(n)}$, with
\[
 S_N(n)=\sum_{p>N}\theta_{p,1}(v_p(n+1)-v_p(n)).
\]
For completeness the following elementary two-affine tail bound, proved in the completely multiplicative companion, is reproduced. We use it only for the forms $n+1,n$ in this proof, but retaining the general fixed-affine statement makes explicit why no stochastic independence of integer primes has been presumed.

### Elementary tail estimate on fixed affine pairs

For clarity we give a self-contained relative tail bound. It both justifies passage from the integer averages to the local law and supports the conditional lower-density upgrade on prescribed progressions. It is a two-affine-form Turán–Kubilius estimate, with the limit taken **after** each progression is fixed.

Let \(L_1(j)=a_1j+b_1,L_2(j)=a_2j+b_2\) be fixed positive-leading integer affine forms, positive for \(j\ge1\). Let N exceed all prime divisors of the two slopes. For \(\theta_p\) satisfying (5) and \(|\theta_p|\le\pi\), put
\[
 S_N(j)=\sum_{p>N}\theta_p
       (v_p(L_1(j))-v_p(L_2(j))).
\]
Then
\[
 \limsup_{X\to\infty}\frac1X\sum_{j\le X}|S_N(j)|^2
       \le C\sum_{p>N}\frac{\theta_p^2}{p},\tag{9}
\]
with an absolute constant C. Coefficients are fixed before the limit; the small errors in the following proof may depend on them.

Proof. Let X be large. Truncate to \(N<p\le X^{1/8}\) and powers \(p^\nu\le X^{1/4}\), replacing each valuation by the sum of corresponding divisibility indicators. For each such power write
\[
 I_{p^\nu}(j)={\bf1}_{p^\nu\mid L_1(j)}
                 -{\bf1}_{p^\nu\mid L_2(j)}.
\]
Each indicator separately selects exactly one residue class modulo \(p^\nu\), since \(p>N\) does not divide either slope. For p,r distinct, the product of any one of the two p indicators and any one of the two r indicators selects exactly one residue modulo \(p^\nu r^\mu\). Thus all four main terms \(p^{-\nu}r^{-\mu}\) cancel in the mean of \(I_{p^\nu}I_{r^\mu}\), leaving \(O(1/X)\) uniformly in powers. There are at most \(X^{1/4}\) prime powers under the cutoff, so the total off-prime contribution weighted by \(\theta_p\theta_r\) is \(O(X^{-1/2})\), since \(|\theta_p|\le\pi\).

For the same prime, any of the four indicator products is either identically zero (if its residue conditions disagree) or selects a single residue modulo \(p^{\max(\nu,\mu)}\). Its average is at most \(p^{-\max(\nu,\mu)}+1/X\). Summing absolute pair terms gives at most
\[
 4\sum_{N<p\le X^{1/8}}\theta_p^2
 \sum_{\nu,\mu\ge1}p^{-\max(\nu,\mu)}
   +O(X^{-1}X^{1/8}(\log X)^2).
\]
The double sum equals \(\sum_{v\ge1}(2v-1)p^{-v}=O(1/p)\) uniformly in p. Thus the truncated sum has mean square at most \(C\sum_{p>N}\theta_p^2/p+o(1)\).

For a small prime \(p\le X^{1/8}\), let \(p^\nu\) be the least power exceeding \(X^{1/4}\). If an omitted high power contributes, that least power divides one of the forms. Its probability among \(j\le X\) is at most \(2(X^{-1/4}+1/X)\). Union over at most \(X^{1/8}\) primes gives exceptional probability \(O(X^{-1/8})\). Each form is \(O(X)\) for fixed coefficients, so the absolute sum of all omitted phase terms on that exceptional set is \(O(\log X)\), because the number of prime factors counted with multiplicity of a positive integer \(O(X)\) is \(O(\log X)\). Their mean square contribution is \(O(X^{-1/8}\log^2X)=o(1)\).

For primes \(p>X^{1/8}\), the total multiplicity of such prime factors of either fixed form is bounded by a numerical constant for sufficiently large X (e.g. 10, since each form is \(O(X)\)). Cauchy–Schwarz bounds the square of the tail from either form by a constant times \(\sum_{p>X^{1/8}}\theta_p^2v_p(L_i(j))\). There are at most 10 possible positive exponents for these primes, all with \(p\le C_LX\), where \(C_L\) depends only on the fixed coefficients. Averaging the divisibility counts bounds this by
\[
 C'\sum_{p>X^{1/8}}\frac{\theta_p^2}{p}
 +\frac{C'}X\sum_{X^{1/8}<p\le C_L X}\theta_p^2
 \le C'(1+C_L)\sum_{p>X^{1/8}}\frac{\theta_p^2}{p}=o(1)
\]
using (5). The coefficient-dependent constant multiplies a term tending to zero with X; it does not affect the bound in (9). Combining the truncated sum and the two vanishing-L² remainders via the triangle inequality in normalized L² proves (9). The index truncation uses \(\lfloor X\rfloor\) instead of X if desired, with no change in the limit.

The same estimate for logarithmic means follows by partial summation. In this form (9) is compatible with the 2025 fixed-progression concentration result used in the companion. We emphasize that the proof works for ordinary means itself. For fixed forms with all prime divisors of slopes \(\le N\), the constant in the limiting bound is independent of their possibly huge fixed coefficients.


Using (9) of that estimate and the square exception, we obtain
\[
 \limsup_{X\to\infty}\frac{1}{\lfloor X\rfloor}\sum_{n\le X}
 |R_G(n)-R_{\widetilde\chi F_{\le N}}(n)|
 \le C\big(\sum_{p>N}\theta_{p,1}^2/p\big)^{1/2}
         +4\sum_{p>N}p^{-2}\longrightarrow0.
 \tag{7}
\]
Finite local weak convergence, then (7) and $L^2$ convergence of the random product, give weak natural convergence for $R_G$ to $W$. One may first test each power using $|z^j-w^j|\le|j||z-w|$ on the circle, and then use uniform trigonometric approximation. Logarithmic weak convergence follows by partial summation. This part is unconditional and is a direct elementary specialization of the classical pretentious local correlation method (Klurman 2017).

## 4. Complementary powers and the uniform root lift

We recall precisely the established analytic inputs. For bounded multiplicative functions
\[
 \mathbb D(g,h;X)^2=\sum_{p\le X}(1-\Re(g(p)\overline{h(p)}))/p.
\]
Pretentiousness is finite distance over all primes to a fixed $\chi n^{is}$. Strong aperiodicity is divergence of the infimum of this distance as $X\to\infty$, over bounded character modulus and $|s|\le BX$ for any fixed $B$. Both properties only use values at primes. In particular we may apply versions of the following statements for completely multiplicative functions to the completely multiplicative proxy with identical prime values, and then recover the same distance properties for an arbitrary multiplicative function.

Charamaras–Mountakis–Tsinas (2025, Corollary 2.7) prove that a nonpretentious function having some pretentious power is strongly aperiodic. The pretentious powers of $f$ form a subgroup of $\mathbb Z$ by conjugation, multiplication and the pretentious triangle inequality (bad-character primes are a finite set), so they are exactly the multiples of the least positive exponent $k$. If $k\nmid j$, then $f^j$ is nonpretentious while $(f^j)^k$ is pretentious. Therefore $f^j$ is strongly aperiodic. Tao's logarithmic two-point Elliott theorem applies to ordinary bounded multiplicative functions without requiring complete multiplicativity and yields
\[
 \lim_{X\to\infty}\frac1{\log X}\sum_{n\le X}\frac{R_f(n)^j}{n}=0
 \quad(k\nmid j).
 \tag{8}
\]
Under the reported OpenAI ordinary two-point theorem, Theorem 1.2, its original-factor uniform nonpretentiousness condition (1.2) is met by $f^j$ (and also by $\overline{f^j}$), yielding the corresponding natural limit 0. This natural step is explicitly conditional.

For $j=k\ell$, $R_f(n)^j=(1+1/n)^{is\ell} R_G(n)^\ell$, so by Section 3 its limiting moment equals $w_\ell$ in both kinds of average, unconditionally. The limiting Fourier moments over all integers $j$ are consequently $w_{j/k}$ if $k\mid j$, and 0 otherwise. They are exactly those of a uniformly chosen $k$th root of $W$. Indeed select a measurable root and multiply by an independent uniform member of $\mu_k$; this yields the same law for any chosen root and the asserted moments by the finite geometric sum. Uniform trigonometric approximation proves full weak logarithmic convergence and conditional natural convergence.

If no positive power is pretentious, for any finite integer $J\ge1$ and $\eta>0$ there are arbitrarily large $X$ at which the magnitudes of all logarithmic quotient moments of orders $1,\ldots,J$ are less than $\eta$. Otherwise at each sufficiently large $X$ one such moment is at least $\eta$. The quantitative inverse to Tao's logarithmic two-point theorem (Theorem 1.3), applied to the original factor $f^j$ and fixed shifts 1 and 0, gives bounded pretentious distance at that $X$ to a character of bounded modulus times $n^{iu}$ with $|u|\ll X$. Put $L=\operatorname{lcm}(1,\ldots,J)$. Raising the approximation to $L/j$ preserves a uniformly bounded distance (use the elementary Lipschitz inequality on unit phases at good primes, with bad primes unchanged). Thus the infimum of the pretentious distance for $f^L$ over bounded modulus and $|u|\le BX$ is bounded at **all** sufficiently large scales, with a fixed constant $B$. The fixed-character and fixed-real-parameter criterion of Charamaras–Mountakis–Tsinas, Lemma 2.10, now implies that $f^L$ is pretentious, a contradiction. This criterion's hypothesis about all scales is essential. Again it can be applied to the completely multiplicative proxy. Take an increasing diagonal sequence for $J=r,\eta=1/r$ to get a logarithmic subsequence weakly converging to Haar. Every nonempty open arc then has positive upper logarithmic density. No general lower-density or full-limit claim follows in this case.

## 5. Exact closed support of the independent product

For a probability random variable on the circle its support is the compact set of points every open neighborhood of which has positive mass. Each $S_p$ is nonempty, and for primes $p>N_0$ as in (1), it contains 1 since both valuations are zero with positive probability $1-2/p$. Write $A_N=\prod_{p\le N}S_p$. Each $A_N$ is compact, and these sets increase for $N\ge N_0$. The support of the finite product is exactly $A_N$: all factors lie in their supports a.s.; conversely any specified tuple of support points has positive probability of lying in any chosen product neighborhood by independence, and the product map is continuous.

For every fixed $N\ge N_0$, the support of the independent infinite tail $\prod_{p>N}W_p$ contains 1. To see this, fix any neighborhood of 1 and choose $M>N$ so far out that the $L^2$ norm of the real phase sum for $p>M$ is small enough for Chebyshev's inequality to give positive probability of its exponential lying in that neighborhood. At the finitely many intermediate primes $N<p\le M$ require both valuations to be zero. This occurs with positive probability by independence and ensures every intermediate factor equals 1. Independence from the tail $p>M$ proves the assertion. Here no assertion is made about a positive probability that *all* primes beyond $N$ have both valuations zero.

It follows that every point of $A_N$ lies in the support of $W$: prescribe sufficiently small neighborhoods for the finite product and for the tail at 1, and use independence. Thus $C=\overline{\bigcup_{N\ge N_0}A_N}$ lies in the support of $W$. Conversely, the finite products lie in $C$ a.s. and converge in probability to $W$. Since $C$ is closed, $W\in C$ a.s. (e.g. the distance to $C$ is a continuous function tending in probability to zero). This proves $\operatorname{supp} W=C$.

The uniform root lift of $W$ has support exactly the preimage of $C$ under $z\mapsto z^k$. Indeed its law is supported on that closed preimage. For a point $z$ in the preimage and an arbitrarily small open arc containing $z$, choose a smaller arc on which the power map is a homeomorphism onto an open neighborhood of $z^k$; the probability of the lift belonging to this smaller arc is at least $1/k$ times the probability of $W$ in its image, which is positive. This proves (1).

Weak convergence implies that the positive-upper-density logarithmic support coincides with the limiting measure support: every open arc at a support point has positive lower density by the open-set Portmanteau bound, and every point outside the support has an open neighborhood whose closure has measure zero, hence has zero upper density by the closed-set bound. The same implications hold for natural weak convergence. A proper closed support has an open arc with closure disjoint from it, while a full support meets every nonempty arc. Together with the Haar subsequence when no pretentious power exists, these facts prove Theorem 2, including the exact meaning of a missing arc.

## 6. Finite support is equivalent to finite range after a twist

First suppose $\Sigma_f$ is finite. The no-pretentious-power case is excluded by Section 4. The preimage formula (1) shows $C$ is finite (each point has $k$ distinct roots). Its increasing finite subsets $A_N$ stabilize to a fixed nonempty finite set $A$; indeed the union is a subset of a finite set, and hence is reached by a sufficiently large $N$. For every later prime $p$ we thus have $A S_p=A$. In particular for each $u\in S_p$, $Au\subset A$. Multiplication by $u$ preserves cardinality, so $Au=A$. The stabilizer
\[
 \Gamma=\{u\in\mathbb T:Au=A\}
\]
is a finite subgroup: choosing any $a\in A$ injects $\Gamma$ into $A$ by multiplication by $a$. It is therefore $\mu_L$ for some $L\ge1$. For every sufficiently large prime $p$ and every $\nu\ge1$, $F(p^\nu)\in S_p\subset\mu_L$: in (2) the event $V_p^+=\nu,V_p^-=0$ has positive probability, so this specified value occurs as a local atom.

Every individual $S_p$ is finite as well, because fixing one support point at each of the other primes in any finite product containing $p$ injects $S_p$ into $A_N\subset C$. For an exceptional prime not dividing $q$, the same positive-valuation event just used implies the set of values $F(p^\nu)$ is finite. For a bad prime $p\mid q$, on $V_p^+=\nu,V_p^-=0$ the factor in (3) is $F(p^\nu)$ times a value from a fixed finite set of roots of unity: both local character values and $c_p$ have finite image. This event has positive probability and is partitioned by finitely many such character factors. At least one of them has positive probability, yielding a member of $S_p$ of the form $F(p^\nu)$ times such a root. Since $S_p$ is finite, the set of all $F(p^\nu)$ is finite, even though the particular root chosen may depend on $\nu$.

Set $t=s/k$ and $h(n)=f(n)n^{-it}$. For each $p,\nu$,
\[
 h(p^\nu)^k=F(p^\nu)\widetilde\chi(p)^\nu .
\]
At all sufficiently large primes the right side lies in a common roots-of-unity group (choose a common multiple of $L$ and the order of the finite image of $\widetilde\chi$). Thus $h(p^\nu)$ lies in a common roots-of-unity group, with its order multiplied at most by $k$. At exceptional primes its kth powers take finitely many values, so their kth roots do too. This proves (iv). Ordinary multiplicativity now gives (iii): products from the nonexceptional primes stay in one finite cyclic group, and there are at most the product of the sizes of the finitely many exceptional-prime value sets many choices, possibly multiplied by this group size. No use of complete multiplicativity has been made.

Conversely assume (iii). Even without using quotient supports, (iv) follows directly. For each prime let $B_p=\{h(p^\nu):\nu\ge0\}$, a finite set containing 1. The finite products $\prod_{p\le N}B_p$ equal exactly the image of integers supported on those primes by ordinary multiplicativity and unique factorization (all choices of exponents are allowed). These products are increasing subsets of the finite set $h(\mathbb N)$, so stabilize. The same stabilizer argument yields a common cyclic group containing every subsequent $B_p$. This proves (iv) independently.

In particular $h(p)^D=1$ for all but finitely many primes. Thus $f^D$ is pretentious to $n^{itD}$, so by Section 4 the logarithmic limiting law exists. Since $R_f(n)=(1+1/n)^{it}R_h(n)$ and the second factor takes values in the finite quotient set $h(\mathbb N)/h(\mathbb N)$, the distance of the first expression to that finite set tends to zero as $n\to\infty$. Therefore the limiting law is supported on that finite set (test its bounded continuous distance function). This proves (ii). As noted in Section 5, (ii) implies (i). The equivalences and the lower-logarithmic-density statement now follow.

Finally, convergence in natural empirical averages for every bounded continuous test function implies convergence to the same limit in logarithmic averages by partial summation. Thus any finite natural limiting law implies (ii) unconditionally. Conversely under the stated ordinary Elliott input, the pretentious power guaranteed by (iii) gives natural weak convergence to the same law as in Section 4. The Portmanteau consequence gives positive lower natural recurrence at all support points, as claimed.

## 7. Why the ordinary missing-arc criterion is not a finite-range theorem

Take a fixed odd prime $r$ and distinct real numbers $0<\beta_\nu<1/10$ for $\nu\ge1$ tending to zero. Define
\[
 h(r^\nu)=e^{i\beta_\nu},\qquad h(p^\nu)=1\quad(p\ne r),\qquad f=h
\]
by ordinary multiplicativity. It is pretentious to 1 (only one prime may differ). Its quotient law has $k=1,q=1,s=0$ and $C=S_r=\{1\}\cup\{e^{\pm i\beta_\nu}:\nu\ge1\}$; all other local supports are $\{1\}$. Formula (2) and the geometric valuation probabilities show this is the exact infinite compact support, contained in a short arc. Consequently there are open arcs of zero upper logarithmic density, yet no finite-valued Archimedean twist, by Theorem 1. In fact the ordinary limit here is unconditional, since $k=1$, and the quotients themselves lie in the same short arc for every n. This exemplifies why an ordinary additive missing-arc hypothesis alone cannot force either a finite-range or finite-order logarithmic remainder. Taking instead a single constant irrational phase $\beta_\nu=\beta$ gives a three-point law and a finite-valued but non-torsion factor, as in the original counterexample companion.

## 8. Primary inputs and exact scope

- I. Kátai and B. M. Phong, On a conjecture regarding multiplicative functions, Annales Univ. Sci. Budapest., Sect. Comp. 52 (2021), 187–194, DOI 10.71352/ac.52.187, direct Conjectures 5 and 6. The completely multiplicative Conjecture 4 is treated in the preceding companion.
- D. Charamaras, A. Mountakis and K. Tsinas, On multiplicative recurrence along linear patterns, J. Lond. Math. Soc. 112 (2025), e70292, DOI 10.1112/jlms.70292, arXiv:2412.03504v2, Corollary 2.7 and Lemma 2.10 (strong aperiodicity with a pretentious power and the all-scale fixed-character criterion). We use the results only for prime-value distance properties.
- T. Tao, The logarithmically averaged Chowla and Elliott conjectures for two-point correlations, Forum Math. Pi 4 (2016), e8, DOI 10.1017/fmp.2016.6, arXiv:1509.05422, Theorem 1.3 and Corollary 1.5.
- O. Klurman, Correlations of multiplicative functions and applications, Compositio Math. 153 (2017), 1620–1657, DOI 10.1112/S0010437X17007163, arXiv:1603.08453. Theorem 1.3 and the classical local-product and Turán–Kubilius methods are essential antecedents. In particular no first general pretentious Euler-product correlation formula is claimed here.
- E. Wirsing and D. Zagier, Multiplicative functions with difference tending to zero, Acta Arith. 100 (2001), 75–78, DOI 10.4064/aa100-1-6, pointwise difference-to-zero antecedent; O. Klurman and A. P. Mangerel, Rigidity theorems for multiplicative functions, Math. Ann. 372 (2018), 651–697, DOI 10.1007/s00208-018-1724-6, Theorem 1.4 and Remark 2.16 (earlier completely multiplicative pointwise rigidity and recurrence). Hildebrand's real-additive density-one singleton rigidity is also an antecedent in the real-valued, not modular finite-support, setting; see Additive functions in short intervals, gaps and a conjecture of Erdős, DOI 10.1007/s11139-022-00623-y.
- Conditional ordinary input: OpenAI, Ordinary two-point correlations of multiplicative functions, September 24, 2026, Theorem 1.2, exact uniform nonpretentiousness condition (1.2). Immutable official source PDF https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf . It concerns bounded ordinary multiplicative original factors and is invoked only when a nonpretentious power has strong aperiodicity. All logarithmic conclusions above are unconditional; no unproved ordinary Elliott result is used for them.

The preceding completely multiplicative companion's local-law construction and log-Haar subsequence mechanism are reused with arbitrary prime-power factors, and Sections 2–4 provide the needed extension. The substantive additional conclusion here is the finite stabilizer of the increasing closed-product support, forcing common roots of unity at all sufficiently large primes and finite range at the exceptions. It gives the corrected exact finite-support classification rather than the false torsion statement. A search for the exact ordinary finite-support/logarithmic density formulation found the original Kátai–Phong question and older pointwise/pretentious results, not this exact equivalence; independent prior/source review is required before public integration.
