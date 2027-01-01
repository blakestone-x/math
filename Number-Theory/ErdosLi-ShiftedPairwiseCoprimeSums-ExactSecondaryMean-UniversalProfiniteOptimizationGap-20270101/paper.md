# The secondary mean term for Erdős's shifted pairwise-coprime problem and its exact profinite optimization-gap law

Blake Stone — January 1, 2027

## Abstract

In the concluding problems of arXiv:2606.17955v2, Eric Li leaves open the secondary term in the mean of the extremal shifted reciprocal sum over pairwise-coprime integers. We prove its existence unconditionally and determine its constant in terms of a classical Buchstab integral and an explicit finite-residue optimization limit. The key new fact is that the difference between the global optimum and the self-rough lower construction is uniformly approximable in mean by a finite optimization near the endpoint. The full gap converges in law and in every fixed moment to a nonnegative random variable on independent prime residues, with a quantitative mean approximation. No pointwise solution of Erdős problem 1210 or full untruncated fluctuation law for the self-rough sum is claimed.

## 1. Definitions and theorems

For integers \(n\ge2\), with \(P^-(1)=\infty\), put
\[
 M(n)=\max_{\substack{A\subset\{1,\ldots,n-1\}\\(a,b)=1,\ a\ne b}}
           \sum_{a\in A}(n-a)^{-1},
 \quad
 L(n)=\sum_{1\le d<n}\frac{\mathbf1_{\{P^-(n-d)>d\}}}{d}.
\]
For \(1\le K<n\), let \(M_K(n)\) be the same maximum with \(A\subset\{n-d:1\le d\le K\}\), and \(L_K(n)\) the corresponding cutoff of L. Use the gap notation
\(G(n)=M(n)-L(n),\ G_K(n)=M_K(n)-L_K(n)\).

On the probability space of independent uniform residues \(X_q\in\mathbb Z/q\mathbb Z\) for primes q, define \(M_K^*\) as the maximum of \(\sum_{d\in D}1/d\) over \(D\subset\{1,\ldots,K\}\) such that no distinct \(d,e\in D\) have a prime \(q\mid(e-d)\) with \(X_q\equiv d\bmod q\). Define
\[
 L_K^*=\sum_{d\le K}d^{-1}\prod_{q\le d}\mathbf1_{\{X_q\ne d\bmod q\}},
 \quad G_K^*=M_K^*-L_K^* .
\]
The empty product for \(d=1\) equals one. All these are finite functions of the residues for primes \(q\le K\).

**Theorem 1 (full optimization-gap law).** There is a finite nonnegative random variable \(G^*\) such that \(G_K^*\uparrow G^*\) almost surely and \(G_K^*\to G^*\) in every fixed \(L^p\), \(1\le p<\infty\). For \(n\) uniform on the integers \(N<n\le2N\), \(G(n)\) converges in distribution and in every fixed moment to \(G^*\). Moreover, for all integers \(K\ge16\),
\[
 0\le G_K(n)\le G(n)\quad(n>K),\qquad
 \limsup_{N\to\infty}\mathbb E_N[G(n)-G_K(n)]
       \ll\frac{1+\log\log K}{\log K},                          \tag{1}
\]
and the same bound holds for \(\mathbb E(G^*-G_K^*)\). In particular the constant
\[
 c_G=\mathbb E G^*
    =\lim_{K\to\infty}\frac1{P(K)}
       \sum_{r=0}^{P(K)-1}G_K^*(r),\qquad P(K)=\prod_{q\le K}q,  \tag{2}
\]
has explicit convergent finite rational approximations. Here \(G_K^*(r)\) denotes the finite optimization using the residues of integer r. It satisfies \(c_G\ge1/4\).

**Theorem 2 (exact secondary mean).** Write \(V(d)=\prod_{q\le d}(1-1/q)\), \(V(1)=1\), and let \(\omega(u)\) denote Buchstab's function. The limits
\[
 c_V=\lim_{K\to\infty}\left(\sum_{d\le K}\frac{V(d)}d
                             -e^{-\gamma}\log\log K\right),
 \quad
 c_B=\int_1^\infty\frac{\omega(u)-e^{-\gamma}}u\,du              \tag{3}
\]
exist. For \(F=L,M\) we have
\[
 \sum_{2\le n\le X}F(n)
     =e^{-\gamma}X\log\log X+c_F X+o(X),                        \tag{4}
\]
with the exact constants \(c_L=c_V+c_B\) and \(c_M=c_V+c_B+c_G\). The same constants occur in the dyadic means:
\(\mathbb E_N F(n)=e^{-\gamma}\log\log N+c_F+o(1)\).

This is the secondary term left open in Li's §13. His average leading term and bounded-cost comparison are prior. We use their local mechanism but establish the stronger finite optimization-gap approximation and actual secondary coefficient.

## 2. The finite optimum is compatible with the entire later self-rough tail

For positive integers \(d<e<n\), any common prime of \(n-d\) and \(n-e\) divides \(e-d\). If \(P^-(n-e)>e\), this is impossible. In particular all the self-rough distances \(e>K\) are pairwise compatible and compatible with every earlier distance \(d\le K\), independently of the earlier optimization. Hence
\[
 M(n)\ge M_K(n)+L(n)-L_K(n),\qquad G(n)\ge G_K(n)\ge0.           \tag{5}
\]
The same argument for the finite residue problem shows \(G_{K'}^*\ge G_K^*\) whenever \(K'>K\). It uses only the fact that any conflicting prime divides the difference, and the definition of a self-rough distance with all residue exclusions at primes at most that distance.

For fixed K and \(n>K\) the compatibility of two distances at most K is *exactly* the residue criterion defining \(M_K^*\): a common prime is a divisor of their nonzero difference and is at most K. Conversely any such residue violation is a common divisor of their positive integers \(n-d,n-e\). Therefore both \(G_K(n)\) and \(L_K(n)\) depend only on \(n\bmod P(K)\), with the same finite functions as their starred versions. When \(n\) is uniform on a dyadic interval, their finite laws converge to those given by the independent residues, by the Chinese remainder theorem.

To bound the upper difference, take an actual maximizing pairwise-coprime family for M. Its earlier distances contribute at most \(M_K\). Its later self-rough distances contribute at most \(L-L_K\). The only possible excess over (5) comes from selected later distances d that are *not* self-rough. Each such d has a least prime \(p=P^-(n-d)\le d\). All these assigned primes are distinct because the selected integers are pairwise coprime. This provides a localized, rather than global, divisor-budget bound.

## 3. Uniform mean approximation of the later nonself-rough cost

Split the selected later nonself-rough distances into
\[
 p\le \frac d{2\log d}
 \quad\text{or}\quad \frac d{2\log d}<p\le d .
\]
We take \(K\ge16\). In the first case \(1/d\le1/(2p\log d)\le 1/(2p\log p)\), and also \(1/d\le1/K\). Distinct assignments give the deterministic upper bound
\[
 A_K=\sum_{p\ {\rm prime}}\min\{K^{-1},(2p\log p)^{-1}\}
     \ll 1/\log K.                                            \tag{6}
\]
Indeed the primes at most K contribute \(O(\pi(K)/K)\) and the others at most \(\frac12\sum_{p>K}1/(p\log p)=O(1/\log K)\) by the prime upper bound and partial summation. This is the localized version of Li's earlier summable small-prime charge.

It remains to bound the total cost of *all* later distances with the second property (thus dropping the optimization and distinctness). Let \(N<n\le2N\).

First consider primes \(p\le\sqrt{2N}\). For fixed d and p in the indicated window, every counted case has \(n-d=pm\) with \(m\ge1\) and no prime factor smaller than p. The variable m is restricted to an interval of length \(N/p\) (up to endpoints), since n varies over length N. Sieve this interval using the fixed threshold \(p^\delta<p\), where \(\delta>0\) is sufficiently small, and distribution level \((N/p)^{1/2}\). The dimension-one fundamental lemma, or the elementary upper-bound sieve, gives
\[
 \#\{N<n\le2N:P^-(n-d)=p\}\ll N/(p\log p)                     \tag{7}
\]
uniformly in these d,p. To see its applicability, \(N/p\ge p/2\), so the sieve parameter is bounded below by an absolute large constant for large p if \(\delta\) is small; the main product is \(O(1/\log p)\) and the additive squarefree-level remainder is \(O((N/p)^{1/2})=O(N/(p\log p))\). Bounded small p use the elementary count in an interval. If the interval includes nonpositive m, we merely bound its positive surviving part by the full sifted interval. The condition \(P^-\ge p\) allows m divisible by p, which does not cause a problem because all sieving primes are smaller than p.

For d large,
\[
 \sum_{d/(2\log d)<p\le d}\frac1{p\log p}
       \ll \frac{1+\log\log d}{(\log d)^2}.                     \tag{8}
\]
Indeed \(z=d/(2\log d)\) has \(\log z\asymp\log d\), and Mertens for prime reciprocals with error \(O(1/\log x)\) bounds the sum of \(1/p\) in this window by \(\log\log d-\log\log z+O(1/\log d)\ll(1+\log\log d)/\log d\). Divide by \(\log z\). Small d≥16 are included by adjusting the constant.

Multiplying (7) by \(1/(Nd)\), summing over \(K<d<2N\) and the primes in (8), gives the bound
\[
 \sum_{d>K}\frac{C(1+\log\log d)}{d(\log d)^2}
   \ll\frac{1+\log\log K}{\log K}.                              \tag{9}
\]

For the remaining \(p>\sqrt{2N}\), the condition \(P^-(n-d)=p\) forces \(n-d=p\): if the integer were composite, its least prime would not exceed its square root, at most \(\sqrt{2N}\). The near-threshold conditions imply \(p\le d<2p\log d\le 2p\log(2N)\). For each such prime, all its contributions in the double sum over n and d thus have total weight at most
\[
 \sum_{p\le d\le2p\log(2N)}\frac1d=O(1+\log\log N).
\]
There are \(O(N/\log N)\) primes at most \(2N\). Dividing by N bounds this entire contribution to the dyadic average by
\(O((1+\log\log N)/\log N)=o(1)\). All restrictions \(N<n=p+d\le2N\), \(d<n\), and \(d>K\) can only decrease this upper estimate.

Combine (5)–(9) and the last prime estimate to obtain (1), in fact a finite-N bound equal to its K term plus \(O((1+\log\log N)/\log N)\) whenever \(N>K\). The proof did not require a short-interval prime asymptotic or any two-point rough correlation.

## 4. From finite optimizations to the full limiting gap

The preceding full-variance and all-moment theorem [B] gives a common dyadic bound
\[
 \sup_{N\ge3}\|G(n)\|_{L^p(N<n\le2N)}\le C\log(p+1),\qquad p\ge2, \tag{10}
\]
by the triangle inequality applied to the two centered variables M,L. For each fixed K, the finite residue law for \(G_K(n)\), its nonnegativity, and (5),(10) imply
\(\|G_K^*\|_p\le C\log(p+1)\). These constants are independent of K. Since \(G_K^*\) increases, monotone convergence gives a finite almost-sure limit \(G^*\) with the same uniform moments; dominated convergence gives \(L^p\) convergence for every finite p.

For any \(K'>K\), the difference \(G_{K'}(n)-G_K(n)\) is bounded by \(G(n)-G_K(n)\) for \(n>K'\), by (5). Letting N→∞ in the law of the finite residue pair, then letting \(K'\to\infty\) by monotone convergence, proves the quantitative mean bound for \(G^*-G_K^*\) in (1). For fixed \(p\ge1\), interpolation with a higher moment from (10) shows
\[
 \lim_{K\to\infty}\limsup_{N\to\infty}
             \|G(n)-G_K(n)\|_{L^p(N<n\le2N)}=0.                \tag{11}
\]
For example use the inequality interpolating the L¹ and L^{2p} norms of the nonnegative difference, whose L^{2p} norm is uniformly bounded; the L¹ norm tends to zero by (1). This also holds for p=1 directly.

For each fixed K the integer residue distribution converges in total variation to the Haar finite residue distribution, and the finite functions have bounded range, so their laws converge in every finite-order Wasserstein distance. The triangle inequality, (11), and the \(L^p\) convergence of \(G_K^*\) prove convergence of the complete gap in every \(W_p\), hence in law and all fixed moments. Formula (2) is simply the finite CRT averaging formula followed by monotone convergence. Each finite value \(G_K^*(r)\) is rational: enumerate legal subsets of the K distances and maximize the rational weight. No polynomial-time computational claim about this enumeration is made.

For the explicit lower bound \(K=2\), the two distances 1,2 are always compatible because their difference is 1. Thus \(M_2^*=3/2\). The self-rough d=2 indicator is one exactly when \(X_2\ne0\), and d=1 always contributes one. Hence \(G_2^*\) is \(1/2\) with probability one half and zero with probability one half. Monotonicity gives \(c_G\ge1/4\).

## 5. The exact secondary constant of the self-rough sum

The first limit in (3) exists by the quantitative Mertens product formula
\(V(d)=e^{-\gamma}/\log d+O(1/\log^2d)\) for \(d\ge2\), since the weighted difference between this approximation and \(V(d)\) is absolutely summable and the sum-minus-integral error for \(1/(d\log d)\) converges. The second integral converges absolutely by the classical Buchstab convergence estimate \(\omega(u)-e^{-\gamma}\ll\rho_{\rm D}(u)\), where \(\rho_{\rm D}\) is the Dickman function, decaying superpolynomially (Li, equations (2.3)–(2.4), quoting Tenenbaum).

Fix \(0<\eta<1/2\) and \(K\ge16\). For \(d\le K\), the one-residue CRT average gives
\[
 \mathbb E_N\sum_{d\le K}I_d(n)/d
     =\sum_{d\le K}V(d)/d+o_K(1),                              \tag{12}
\]
where \(I_d(n)=\mathbf1_{\{P^-(n-d)>d\}}\). For \(K<d\le N^{1-\eta}\), use the actual uniform one-dimensional Buchstab estimate in Li Proposition 4.12:
\[
 \mathbb E_N I_d(n)=
 \frac{(2N-d)\omega(\log(2N-d)/\log d)
            -(N-d)\omega(\log(N-d)/\log d)}{N\log d}
       +O_\eta((\log d)^{-2}+N^{-1}).
\]
Replacing both Buchstab arguments by \(\log N/\log d\) gives
\[
 \mathbb E_N I_d(n)=\frac{\omega(\log N/\log d)}{\log d}
         +O_\eta((\log d)^{-2}+N^{-1}).                         \tag{13}
\]
Indeed both logarithmic argument changes are \(O(1/\log d)\) for large N with \(d\le N^{1-\eta}\), and \(\omega\) is uniformly Lipschitz on \([1,\infty)\). This follows from its piecewise differential equation: \(\omega(u)=1/u\) on \(1\le u\le2\) and \((u\omega(u))'=\omega(u-1)\) for \(u>2\); it is bounded and continuous. In particular the two prefactors subtract to exactly N. The actual finite-u input is a long-interval one-point theorem and has no unproved correlation assumptions.

The weighted error in (13) summed over this range is \(O_\eta(1/\log K)+o(1)\). The sum of its main terms differs from the integral
\[
 \int_K^{N^{1-\eta}}\frac{\omega(\log N/\log x)}{x\log x}\,dx
\]
by \(O(1/(K\log K))\), uniformly in sufficiently large N. One way to verify this is to differentiate the integrand between the finitely many relevant Buchstab breakpoints. For \(u\ge1\), the same differential equation gives \(|u\omega'(u)|\le C\) almost everywhere. Therefore the derivative is \(O(1/(x^2\log x))\) uniformly, including the chain-rule term with derivative \(-u/(x\log x)\). The function is continuous and piecewise differentiable, so integration of the derivative controls the sum-minus-integral error; integer cutoff endpoints contribute at most the same bound.

Changing variable \(u=\log N/\log x\) in the integral yields
\[
 e^{-\gamma}(\log\log N-\log\log K+\log(1-\eta))
 +\int_{1/(1-\eta)}^{\log N/\log K}
        \frac{\omega(u)-e^{-\gamma}}u\,du .                   \tag{14}
\]
The omitted tail \(N^{1-\eta}<d<n\le2N\) contributes at most \(O(\eta+1/\log N)\) pointwise, uniformly for \(0<\eta<1/2\). In fact the elementary uniform upper sieve counts \(O(D/\log D)\) self-rough distances in every ordinary dyadic interval \((D,2D]\); there are \(O(1+\eta\log N)\) such intervals between \(N^{1-\eta}\) and \(2N\), and their \(\log D\) are all at least a fixed positive multiple of \(\log N\). Each contributes \(O(1/\log D)\) weight. This counts partial final intervals as subsets and does not assume any short-interval asymptotic.

Combining (12)–(14) and this tail bound, first take N→∞ with \(\eta,K\) fixed. The limsup and liminf of \(\mathbb E_N L-e^{-\gamma}\log\log N\) differ from
\(\sum_{d\le K}V(d)/d-e^{-\gamma}\log\log K
+e^{-\gamma}\log(1-\eta)+\int_{1/(1-\eta)}^\infty(\omega(u)-e^{-\gamma})du/u\)
by at most \(O_\eta(1/\log K)+O(\eta)\). Next send \(K\to\infty\) with \(\eta\) fixed, and finally \(\eta\downarrow0\). The two limit bounds coincide with \(c_V+c_B\). This proves the exact dyadic secondary mean for L.

By Theorem 1 the dyadic mean of \(M-L\) tends to \(c_G\). Adding proves the exact dyadic result for M. To pass to the ordinary mean up to X, replace \(\log\log N\) on a dyadic block by \(\log\log n\), at a uniform error \(O(1/\log N)\) for \(N<n\le2N\). Divide the integers up to X into successively halved dyadic blocks, with at most one extra integer per step when the endpoint is odd. The \(o(N)\) errors sum to \(o(X)\): for any tolerance, all sufficiently large blocks satisfy that tolerance times their lengths, and the remaining bounded range is negligible. The extra integers contribute \(O(\log X\log\log X)=o(X)\) by the deterministic \(O(\log\log n)\) sieve upper bound (or Li's pointwise theorem). Finally \(\sum_{2\le n\le X}\log\log n=X\log\log X+o(X)\), by integral comparison or splitting off the range below \(X^{1/2}\). This proves (4) with no restriction to dyadic X.

## 6. Scope and references

[L] Eric Li, *An Average-Order Theorem for a Shifted Pairwise-Coprime Extremal Problem*, arXiv:2606.17955v2, [actual version August 15, 2026](https://arxiv.org/html/2606.17955v2). Theorems 1.1, 1.3, 1.4 and Lemma 3.3 establish the leading mean, rough lower model and global divisor-budget comparison. Proposition 4.12 is the unconditional one-dimensional finite-u Buchstab estimate, based on the standard theorem cited in §2 (Tenenbaum, Ch. III, §6). Section 13 explicitly leaves the secondary term of the form (4) for M unproved, explaining that the average gap between M and L is an outstanding issue. Our finite residue localization resolves that issue; no first leading-mean or first divisor-budget claim is made.

[B] Blake Stone, *Shifted pairwise-coprime reciprocal sums: unconditional bounded variance and all moments*, January 1, 2027, [immutable manuscript](https://github.com/blakestone-x/math/blob/9b361ebbeab03f0a3d55400b228972aedf997139/Number-Theory/ErdosLi-ShiftedPairwiseCoprimeSums-FullUnconditionalVariance-AllMoments-DoubleExponentialConcentration-20270101/paper.md). The uniform all-moment bound is used only to upgrade mean approximation of the gap to convergence of every fixed moment; the exact secondary mean rests on (1), the finite residue law, and the one-point Buchstab estimate.

The original pointwise Erdős 1210 bound is not proved. Nor do we derive a limiting distribution of the *full* centered L or M: Theorem 1 concerns their difference, so it does not require finite-u two-point correlation asymptotics. The constants are specified by convergent expressions, not numerical approximations without error control.

Two independent cold adversarial audits found no mathematical gap. Actual Li v2 §13 explicitly leaves the secondary coefficient unresolved; Proposition 4.12 and equations (2.3)–(2.4) were directly verified. Refreshed current targeted searches for shifted pairwise-coprime secondary mean, average gap, self-rough secondary constant and the exact source ID found no matching result beyond Li's own credited paper and unrelated neighboring sieve problems. The broad exact-source and semantic raw WRS (14,045 entries), AIRR (5,202 entries), and untruncated own Git category gates are documented in [B], with no matching preexisting secondary-gap theorem. This solves the explicit secondary-mean question, not Erdős's original pointwise question 1210.
