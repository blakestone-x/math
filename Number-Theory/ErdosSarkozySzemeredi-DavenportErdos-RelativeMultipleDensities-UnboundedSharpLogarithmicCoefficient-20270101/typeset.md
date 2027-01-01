# The Erdős–Sárközy–Szemerédi multiple-density conjecture: arbitrarily large logarithmic coefficient by prime-deletion branching

Blake Stone — January 1, 2027

## Abstract

In their Debrecen 1968 report, published in 1970, Erdős, Sárközy and Szemerédi asked whether a set of integers of positive logarithmic density contains elements \(a\) for which the logarithmic density of the multipliers \(t\) with \(at\in A\) exceeds \(c/\log a\), for arbitrary \(c\). We prove the stronger unbounded-coefficient assertion with the logarithm of the greatest prime factor in place of the logarithm of the integer, for relative upper logarithmic density, even under positive upper rather than existing logarithmic density of \(A\). In fact on appropriate multiplicative shells a whole weighted sum of these relative densities diverges. A second theorem uses only positive upper doubly logarithmic density. The proof combines geometric-prime valuation space, finite-cylinder density limits, and disjoint branches obtained by deleting one of arbitrarily many possible prime factors before following a Mertens prefix chain. A uniform second-moment estimate on a logarithmic norm shell is crucial when the ambient set has merely positive upper logarithmic density. We also distinguish the upper-density result from a universal lower-density or existence-of-ordinary-density assertion: the latter fails even for sets of an arbitrary prescribed real natural density strictly between zero and one.

## 1. The precise historical question and results

For \(A\subseteq\mathbb N\) define
\[
 d^*_{\log}(A)=\limsup_{x\to\infty}\frac{1}{\log x}
                  \sum_{\substack{n\le x\\n\in A}}\frac1n ,
 \qquad
 d^*_{\log\log}(A)=\limsup_{x\to\infty}\frac{1}{\log\log x}
                  \sum_{\substack{2\le n\le x\\n\in A}}\frac1{n\log n}.
\]
Writing \(A/a=\{t\ge1:at\in A\}\), put \(g(a)=d^*_{\log}(A/a)\). All normalized sums are understood for sufficiently large real \(x\). Omitting the integer 1 never changes a density.

Davenport and Erdős [1] proved that positive upper logarithmic density entails an infinite divisibility chain, by showing that some \(A/a\) with \(a\in A\) has positive upper logarithmic density. In their 1966 paper [2, printed p. 435, (19)], Erdős, Sárközy and Szemerédi conjectured a lower bound \(g(a)\ge d^*_{\log}(A)\). **That original conjecture was already disproved by the same authors.** Their 1970 report [3, printed p. 40] states explicitly that it fails even with an arbitrary fixed positive multiple of the ambient density; they use concentration of the number of prime factors up to a fixed large threshold. We do not claim this counterexample as new.

The surviving question is in the continuation on printed p. 41 of [3]: after reporting a fixed-positive-coefficient \(c/\log a_i\) lower bound for infinitely many elements of a set of logarithmic density \(\alpha\), they ask whether for **every** \(c\) there is an \(a_i\) for which the density of the multipliers is greater than \(c/\log a_i\). They also explain that replacing the denominator by \((\log a_i)^{1-\varepsilon}\) fails, using a uniform small-prime count window. See the actual page images [3, PDF pages 6–7]. This is separate from their 1966 chain-count conjecture (5), subsequently catalogued as Erdős Problem #1217 and proved by Alexeev et al. [5, Theorem 1.6]. Our result concerns the comparatively less prominent multiple-density question, not a new proof of #1217.

The 1970 text uses the phrase logarithmic density for the multiplier set in this latter question without specifying upper or lower. We make the distinction explicit. Our positive result is in the upper-density convention, matching the preceding Davenport–Erdős formulation and certainly implying the assertion when the multiplier densities exist. Section 6 proves that an unrestricted claim phrased with lower density, or requiring existence of the ordinary multiplier density, would instead be false even if the ambient natural density exists and is large.

Let \(P(a)\) denote the greatest prime factor of \(a>1\).

**Theorem 1 (upper logarithmic density).** Suppose \(d^*_{\log}(A)>0\). Then
\[
                 \limsup_{\substack{a\to\infty\\a\in A}}
                      (\log P(a))\,g(a)=+\infty.              \tag{1}
\]
More strongly, fix \(0<\beta<d^*_{\log}(A)\), and put \(\theta=\beta^2/4\). As \(X\to\infty\) along the scales for which
\[
              \sum_{n\in A,\,n\le X}\frac1n\ge\beta\log X,
\]
one has
\[
 \boxed{\displaystyle
    \sum_{\substack{a\in A\\X^\theta\le a\le X}}\frac{g(a)}a
                  \longrightarrow+\infty .}                 \tag{2}
\]
The constants and the set of good scales may depend on \(A\); no universal divergence rate in (2) is asserted.

**Theorem 2 (upper doubly logarithmic density).** If \(d^*_{\log\log}(A)>0\), then (1) also holds. More precisely, choose any diverging sequence \(X_j\) on which the doubly logarithmic normalized weight of \(A\) converges to some \(\alpha>0\). Then
\[
 \boxed{\displaystyle
      \frac1{\log\log X_j}\sum_{\substack{2\le a\le X_j\\a\in A}}
                                   \frac{g(a)}a
                          \longrightarrow+\infty .}         \tag{3}
\]
This does not assume positive lower logarithmic density. Positive upper doubly logarithmic density implies positive upper logarithmic density by partial summation, but (3) is a different, global averaged conclusion, rather than the scale-local statement (2).

**Theorem 3 (lower-density obstruction).** For every real \(\alpha\in(0,1)\) there exists a set \(A\subseteq\mathbb N\) with ordinary natural density exactly \(\alpha\) for which
\[
     \liminf_{x\to\infty}\frac1{\log x}
                       \sum_{\substack{t\le x\\at\in A}}\frac1t=0
                   \qquad\text{for every }a\in A .            \tag{4}
\]
Thus a lower-density replacement in (1) is impossible, and the mere existence of the ambient natural density does not guarantee existence of the individual multiplier densities. At the endpoint \(d^*_{\log}(A)=1\), one has \(g(a)=1\) for every fixed positive integer \(a\), even those outside \(A\). If the ordinary logarithmic density of \(A\) is one, then all its multiplier logarithmic densities exist and equal one.

The geometric-prime product model and Mertens prefix chains used below are classical (the L-multiple terminology and the associated laminar sets are developed by Lichtman [4, §2]; see also Alexeev et al. [5, Example 2.3]). Our new mechanism is not the single-chain construction or the earlier density counterexample. It branches a single random prime environment into many distinct divisor chains by reversible removal of a prime factor, then integrates their count against an arbitrary finite-cylinder limit of \(A\).

## 2. Prime valuation space and density limits

Let
\[
 \mathcal Z=\prod_{p\ {\rm prime}}\mathbb Z_{\ge0},\qquad
 \mu=\bigotimes_p\mu_p,\qquad
 \mu_p(V_p=k)=(1-1/p)p^{-k}\quad(k\ge0).
\]
Write \(a\mid z\) when \(v_p(a)\le V_p(z)\) for every prime \(p\), and identify an integer with its valuation vector when evaluating finite-cylinder functions. Then
\[
           \mu(a\mid z)=1/a.                               \tag{5}
\]
We do not identify \(z\) with an ordinary finite integer. A finite cylinder is an event specified by finitely many prime valuations truncated at finite integers (individual exact-value and at-least-threshold constraints). Such a cylinder, evaluated at ordinary integers, is periodic modulo a finite product of prime powers. Its natural density equals its \(\mu\)-probability by the Chinese remainder theorem.

If \(C\) is a periodic event of density \(d\), its counting function is \(d x+O_C(1)\). Partial summation consequently gives
\[
 \sum_{n\le x}\frac{1_C(n)}n=d\log x+O_C(1),\qquad
 \sum_{2\le n\le x}\frac{1_C(n)}{n\log n}
                         =d\log\log x+O_C(1).               \tag{6}
\]
We use only these fixed-cylinder statements, not a uniform estimate in the period.

We will work with either the weights \(w_1(n)=1/n\), normalizer \(L_1(X)=\log X\), or \(w_2(n)=1/(n\log n)\) for \(n\ge2\), normalizer \(L_2(X)=\log\log X\). Set the weight at 1 to zero in either case. If
\[
       \frac1{L_i(X_j)}\sum_{n\le X_j,\,n\in A}w_i(n)
                     \longrightarrow\alpha>0,
                                                               \tag{7}
\]
then after a subsequence there exists \(f:\mathcal Z\to[0,1]\) measurable such that for every finite-cylinder function \(h\),
\[
 \frac1{L_i(X_j)}\sum_{n\le X_j,\,n\in A} w_i(n)h(n)
        \longrightarrow\int f h\,d\mu,\qquad \int f\,d\mu=\alpha.
                                                               \tag{8}
\]
Here a finite-cylinder function is constant on the cells of a finite partition by truncated valuations. For completeness, take the refining partitions that specify \(V_p\wedge k\) for the first \(k\) primes, \(k=1,2,\ldots\). The cells across all these partitions are countable. By successive subsequences and a diagonal choice, all their empirical \(A\)-weights converge simultaneously. Equation (6) implies that each limiting cell mass lies between zero and its \(\mu\)-mass; the limiting masses are consistent under refinement. Define \(f_k\) as the ratio of that mass to the cell's \(\mu\)-mass, with zero on a zero-mass cell. These are a bounded \([0,1]\) martingale on the increasing finite sigma fields, so they converge in \(L^2(\mu)\) and almost surely to some \(f\in[0,1]\). By consistency \(f_k=\mathbb E[f\mid\mathcal F_k]\), and their common integral is \(\alpha\). This proves (8), including \(L^2\) approximation by finite-cylinder functions \(f_k\).

A key comparison for every fixed \(a\ge2\) is
\[
                    \int f\,1_{\{a\mid z\}}\,d\mu
                             \le \frac{g(a)}a .              \tag{9}
\]
For \(i=1\), the left side is the subsequential limit in (8) with this cylinder. The sum of \(1/n\) over the multiples of \(a\) in \(A\) up to \(X_j\) is \(a^{-1}\sum_{t\le X_j/a,\,t\in A/a}1/t\), and \(\log(X_j/a)/\log X_j\to1\), proving (9).

For \(i=2\), let \(H_a(x)=\sum_{t\le x,t\in A/a}1/t\). For every \(\varepsilon>0\), \(H_a(x)\le(g(a)+\varepsilon)\log x\) for all sufficiently large \(x\). Partial summation in \(\sum_{t\le X/a,t\in A/a}1/[t\log(at)]\) yields an \(O_a(1)\) initial part, \(H_a(X/a)/\log X=O_a(1)\), and the integral of \(H_a(t)/(t(\log(at))^2)\). For large \(t\) the latter is at most \((g(a)+\varepsilon)\int dt/(t\log(at))\le(g(a)+\varepsilon)\log\log X+O_a(1)\). Divide by \(a\log\log X\) and let \(\varepsilon\) decrease to zero to obtain (9). No existence of the ordinary logarithmic densities of \(A/a\) is needed.

For a finite interval \(I\subset[2,\infty)\), define the random number of \(A\)-divisors
\[
 D_A(z;I)=\sum_{a\in A\cap I}1_{\{a\mid z\}}.
\]
Then (9) gives the exact bound
\[
              \mathbb E[f D_A(z;I)]
                         \le\sum_{a\in A\cap I}\frac{g(a)}a. \tag{10}
\]
Although \(I\) may later depend on \(X_j\), (9) is a statement about the one limiting function \(f\) for every integer \(a\) simultaneously. Equation (10) is a finite summation of these established inequalities; no uniform empirical convergence in \(a\) is being assumed.

## 3. Mertens prefixes, branched copies, and their moments

Scan the primes in increasing order and, at each prime \(p\), append its \(V_p\) copies one by one to the accumulated product, starting at 1. Call the resulting set of finite accumulated integers \(\mathcal L(z)\) (including 1). Almost surely each valuation is finite and there are infinitely many prime factors in the whole scan; the latter follows from independence and \(\sum_p1/p=\infty\). All the formulas below concern finite prefixes, so an exceptional terminating scan causes no difficulty. The prefixes are distinct and each divides all later ones.

For a fixed integer \(a>1\), write \(P(a)\) for its greatest prime factor. The membership event \(a\in\mathcal L(z)\) is precisely that \(V_p=v_p(a)\) for every \(p<P(a)\) and \(V_{P(a)}\ge v_{P(a)}(a)\). Hence
\[
        \mu(a\in\mathcal L(z))
            =\frac1a\prod_{p<P(a)}(1-1/p)
            \ \ge\ \frac{c_0}{a\log P(a)}
            \ \ge\ \frac{c_0}{a\log a},                     \tag{11}
\]
for an absolute \(c_0>0\), by Mertens' product theorem (smaller \(c_0\) handles the finitely many small primes). This is the classical Mertens prefix or L-multiple formula of [4,5].

Fix \(f_k\) from (8), and let \(P_0\) be the largest prime in its finite partition. For any \(P_1\ge P_0\), set
\[
 N_A(z;I,P_1)=\#\{a\in A\cap I\cap\mathcal L(z):P(a)>P_1\}.
\]
On \(a\in\mathcal L(z)\) with \(P(a)>P_1\), all the low valuations defining \(f_k\) equal those of \(a\). From (11) it follows that
\[
        \mathbb E[f_k(z)N_A(z;I,P_1)]
           \ge c_0\sum_{\substack{a\in A\cap I\\P(a)>P_1}}
                                          \frac{f_k(a)}{a\log a}.
                                                               \tag{12}
\]

Now choose a finite nonempty block \(\mathcal P\) of primes strictly exceeding \(P_0\), and let \(P_1=\max\mathcal P\),
\[
 B=\sum_{q\in\mathcal P}q^{-1},\qquad
 W(z)=\sum_{q\in\mathcal P}1_{\{V_q\ge1\}}.
\]
By divergence of the prime reciprocal sum, \(B\) may be as large as we please for any previously fixed low-prime cutoff. If \(V_q\ge1\), let \(z/q\) mean the valuation vector with one copy of \(q\) removed. Conditional on \(V_q\ge1\), this modified vector has **exactly** the original law \(\mu\), by the geometric memoryless identity \(\mu_q(V_q-1=k\mid V_q\ge1)=(1-1/q)q^{-k}\). Moreover \(f_k(z/q)=f_k(z)\), since \(q>P_0\). Define
\[
 H(z;I)=\sum_{q\in\mathcal P}1_{\{V_q\ge1\}}N_A(z/q;I,P_1).
\]
Linearity and the stated conditional law give
\[
           \mathbb E[f_k H(z;I)]
                      =B\,\mathbb E[f_k N_A(z;I,P_1)].      \tag{13}
\]
There is **no independence assumption between the different branches**. The essential second fact is their deterministic disjointness. Every counted prefix \(a\) divides \(z\). Because \(P(a)>P_1\), its full valuation vector on primes in \(\mathcal P\) is equal to that of \(z\) minus the single unit in the \(q\) coordinate. Distinct \(q\)'s therefore give distinct integers \(a\), even when some primes in \(z\) have multiplicity. Within each branch all prefixes are distinct. Consequently
\[
        H(z;I)\le D_A(z;I).                                 \tag{14}
\]
The same reason shows that \(qa\in\mathcal L(z)\): the altered coordinate lies strictly below \(P(a)\), so restoring it restores the prefix conditions. This gives the pointwise bound for \(I=[X^\theta,X]\)
\[
 H(z;I)\le W(z)\,\#\{\mathcal L(z)\cap[X^\theta,X P_1]\},
                                                               \tag{15}
\]
since in each branch the map \(a\mapsto qa\) is injective into the indicated original prefixes. Finally independence of the valuation coordinates yields
\[
         \mathbb E W=B,\qquad \mathbb E W^2
             =B^2+\sum_{q\in\mathcal P}\frac1q(1-1/q)
             \le B^2+B.                                    \tag{16}
\]

### 3.1. A uniform \(L^2\) bound on a norm shell

We prove the following bound not dependent on a low-prime cutoff: for every fixed \(0<\eta<1\),
\[
 \sup_{Y\ge3}\|\#(\mathcal L(z)\cap[Y^\eta,Y])\|_{L^2(\mu)}
                      \le K_\eta<\infty.                    \tag{17}
\]
It holds also for a prefix scan using only primes above an arbitrary fixed cutoff, with the same bound, since its products and factor counts are no larger than the corresponding full prime quantities.

Put \(\Omega_{(l,u]}=\sum_{l<p\le u}V_p\), and \(Z_{\le u}=\prod_{p\le u}p^{V_p}\). Divide the possible greatest prime factors into disjoint bands \((Y^{2^{-j-1}},Y^{2^{-j}}]\), \(j\ge0\). This covers all primes up to \(Y\); empty bands may be ignored. The number of counted prefixes in a band is at most \(\Omega_{(l,u]}\), and is zero unless \(\log Z_{\le u}\ge\eta\log Y\). This remains true in a cutoff scan because its prefix norm is bounded by the full \(Z_{\le u}\).

There is an absolute bound on the fourth moments of \(\Omega_{(l,u]}\) for all such bands. Indeed \(u=l^2\), and Mertens' reciprocal-prime estimate gives a uniform bound for \(\sum_{l<p\le l^2}1/p\) when \(l\ge2\); when \(l<2\) only finitely many primes can occur. For \(s=\log(3/2)>0\),
\[
       \mathbb E e^{sV_p}=\frac{1-1/p}{1-e^s/p}.
\]
The logarithm of this expression is at most \(C/p\) for all \(p\ge2\), with an absolute finite constant (the denominator is at least \(1/4\)). By independence the exponential moment of the band count is thus uniformly bounded, which bounds its fourth moment as well. On the other hand Chebyshev's bound on the prime logarithm sum and partial summation (or the usual Mertens logarithm-prime estimate) give
\[
       \mathbb E\log Z_{\le u}
                     =\sum_{p\le u}\frac{\log p}{p-1}
                     \le C\log u \qquad(u\ge2).
\]
For \(u<2\) the sum is zero. Markov's inequality bounds the probability of the nonzero-count event by \(C_\eta 2^{-j}\). Cauchy–Schwarz followed by a square root now bounds the \(L^2\) norm of the band count by \(C_\eta'2^{-j/4}\). Summing the norms using the triangle inequality in \(L^2\), over the geometric series, proves (17). This is also an explicit proof of the claimed cutoff-uniform version.

For the fixed block \(\mathcal P\) chosen in (13) and a given \(0<\theta<1\), we obtain
\[
 \limsup_{X\to\infty}
      \|H(z;[X^\theta,X])\|_2\le K'_\theta\sqrt{B^2+B},
                                                               \tag{18}
\]
where \(K'_\theta\) is independent of \(\mathcal P\), its maximum, and \(f_k\). To see this, for large \(X\) the upper endpoint \(XP_1\) in (15) is at most \(X^2\). All counted \(a\)'s have \(P(a)>P_1\), and hence the corresponding prefixes \(qa\) in the original scan contain the entire product \(Z_{\le P_1}\). On the event \(G_X=\{\log Z_{\le P_1}\le(\theta/2)\log X\}\), each such prefix factors uniquely into the small product and a prefix of the scan of primes greater than \(P_1\). Its latter factor belongs to \([X^{\theta/2},X^2]\). Thus the count in (15), with \(P(a)>P_1\) retained, is on this event at most \(W\) times a tail-scan prefix count in this last shell. That tail count is independent of \(W\); (17) with \(Y=X^2,\eta=\theta/4\) and (16) bound the resulting \(L^2\) norm by \(K_{\theta/4}\sqrt{B^2+B}\).

On the complement, bound the count by \(W\Omega_{p\le X^2}\), since a distinct nontrivial prefix of norm at most \(X^2\) corresponds to appending one prime at most \(X^2\). The finite random vector \((V_p)_{p\le P_1}\) is independent of all later coordinates; \(W\le|\mathcal P|\) is bounded once the block is fixed. The small product has finite positive moment \(\mathbb E[Z_{\le P_1}^{1/2}]\), by geometric summation and finiteness of the prime set. Its moment jointly with any fixed polynomial in the small factor count is finite, for example by using the moment of order \(1/4\) and bounding the geometric tails directly. It follows that
\[
 \mathbb P(G_X^c)=O_{\theta,P_1}(X^{-\theta/8}),\qquad
 \mathbb E[\Omega_{p\le P_1}^2\,1_{G_X^c}]
                         =O_{\theta,P_1}(X^{-\theta/8}).
\]
The later-factor count has second moment \(O((1+\log\log X)^2)\), since geometric means sum to \(\log\log X+O(1)\) and variances sum to \(O(1+\log\log X)\). Independence and \((u+v)^2\le2u^2+2v^2\) show
\(\mathbb E[W^2\Omega_{p\le X^2}^2\,1_{G_X^c}]=o(1)\)
for each fixed block. Therefore its \(L^2\) contribution tends to zero, and (18) follows. The order of limits matters: first a finite block is fixed, then \(X\to\infty\); the limiting bound itself is uniform in the block.

### 3.2. The global count moment

For the interval \(I=[2,X]\), there is the simpler pointwise bound
\[
 H(z;[2,X])\le W(z)\,\Omega_{p\le X}(z).
\]
Indeed each branch appends at most all prime copies of the original environment with \(p\le X\). The same bound would follow by counting all its nontrivial prefixes below \(X\). For the finite block fixed while \(X\to\infty\),
\[
 \limsup_{X\to\infty}
       \frac{\|H(z;[2,X])\|_2}{\log\log X}
                              \le \sqrt{B^2+B}.              \tag{19}
\]
To check this precisely, split the factor count into primes at most \(P_1\) and greater. The first part has a finite second moment when multiplied by the bounded \(W\), so divided by \(\log\log X\) it tends to zero in \(L^2\). The later part is independent of \(W\), has mean \(\log\log X+O_{P_1}(1)\), and variance \(O(\log\log X)\); the estimates follow from \(\mathbb E V_p=1/(p-1)\), \(\operatorname{Var}(V_p)=p/(p-1)^2\), and Mertens' reciprocal-prime estimate. Its normalized second moment tends to one, proving (19) using (16).

## 4. Proof of the upper-log theorem

Fix \(\beta\) and \(\theta=\beta^2/4\) as in Theorem 1. Suppose there is a sequence \(X_j\to\infty\) of the stated good scales on which the left side of (2) is bounded. Pass to a subsequence on which the ambient normalized harmonic weights converge to some \(\alpha\ge\beta\) (they are bounded by \(1+o(1)\)); then perform the simultaneous-cylinder subsequence of Section 2 with \(i=1\). The resulting \(f\) satisfies (8)–(10), with \(\int f=\alpha\).

Choose \(k\) so large that
\[
      \|f-f_k\|_2\le c_0\beta^2/(8(1+K'_\theta)).
                                                               \tag{20}
\]
This is possible by the finite-cylinder martingale approximation. Choose any finite prime block \(\mathcal P\) beyond \(P_0\) with \(B\ge1\). For the shell \(I_j=[X_j^\theta,X_j]\), the sum in (12) has a lower limit bounded below independently of this block. Indeed \(f_k\in[0,1]\) and \(\log a\le\log X_j\) on this interval, so that sum, without its constant \(c_0\), is at least
\[
 \frac{1}{\log X_j}
    \sum_{\substack{a\le X_j\\a\in A}}\frac{f_k(a)}a
 -\frac{1}{\log X_j}\sum_{a<X_j^\theta}\frac1a
 -\frac{1}{\log X_j}\sum_{P(a)\le P_1}\frac1a .
\]
The last sum is interpreted over positive integers with all prime factors at most \(P_1\) (including 1 harmlessly), and is finite, equal to the finite Euler product \(\prod_{p\le P_1}(1-1/p)^{-1}\). The middle term tends to \(\theta\). The first tends by (8) to \(\int f f_k=\int f_k^2\ge\alpha^2\) by Jensen. It follows from (12)–(13) that
\[
       \liminf_j\mathbb E[f_k H(z;I_j)]
                        \ge c_0 B(\alpha^2-\theta)
                        \ge \tfrac34c_0 B\beta^2 .
\]
By (14), \(f\ge0\), Cauchy–Schwarz, (18), and (20),
\[
 \begin{split}
   \liminf_j\mathbb E[f D_A(z;I_j)]
     &\ge \liminf_j\mathbb E[f_k H(z;I_j)]
                           -\|f-f_k\|_2\limsup_j\|H(z;I_j)\|_2\\
     &\ge \tfrac34c_0 B\beta^2-\tfrac18c_0\beta^2\sqrt{B^2+B}\\
     &\ge \tfrac12c_0 B\beta^2 ,
 \end{split}                                                   \tag{21}
\]
where \(B\ge1\) gives \(\sqrt{B^2+B}\le\sqrt2 B\). By (10) the left side is at most the lower limit of the sum in (2). For the same fixed \(f_k\) choose finite blocks with arbitrarily large \(B\); each time take the limit along the already chosen subsequence. Equation (21) contradicts the assumed boundedness and proves (2). In particular there is no need to pick a single infinite prime block or to estimate (18) uniformly before the \(X_j\) limit.

If (1) failed, there would be a constant \(C\) and a threshold \(a_0\) with \(g(a)\le C/\log P(a)\) for all \(a\in A\), \(a\ge a_0\). Eventually the entire shell in (2) lies above \(a_0\). By the first inequality in (11),
\[
       \sum_{a\in A\cap[X^\theta,X]}\frac{g(a)}a
           \le \frac{C}{c_0}\sum_{X^\theta\le n\le X}
                                    \mu(n\in\mathcal L(z))
           =\frac{C}{c_0}\mathbb E\#(\mathcal L(z)\cap[X^\theta,X]).
\]
The last expectation is uniformly bounded by (17). This contradicts (2) along the infinitely many good scales, completing Theorem 1. Since \(\log a\ge\log P(a)\), it implies the original unbounded logarithmic coefficient. Notice that the proof explicitly uses the shell, rather than asserting that positive upper logarithmic density must give positive upper doubly logarithmic density.

## 5. Proof of the upper-doubly-log theorem

Suppose (3) fails along the stated \(X_j\). Pass to a subsequence on which its left side is bounded, while the ambient doubly logarithmic density still converges to \(\alpha>0\). Apply Section 2 with \(i=2\) to obtain (8)–(10). Choose \(k\) with \(\|f-f_k\|_2\le c_0\alpha^2/8\); choose a finite prime block beyond its cutoff with \(B\ge1\). Now use \(I_j=[2,X_j]\). The weighted sum in (12), divided by \(\log\log X_j\), converges to \(\int f_k^2\ge\alpha^2\), because its only omission consists of \(P_1\)-smooth integers. Their total \(1/(a\log a)\) weight is finite by the same finite Euler product bound. By (13), (14), (19) and Cauchy–Schwarz,
\[
 \liminf_j\frac{\mathbb E[f D_A(z;[2,X_j])]}{\log\log X_j}
     \ge c_0 B\alpha^2-\|f-f_k\|_2\sqrt{B^2+B}
     \ge \tfrac12 c_0 B\alpha^2 .
\]
Together with (10) and arbitrary \(B\) this contradicts boundedness and proves (3). If \(g(a)\le C/\log P(a)\) for all sufficiently large \(a\in A\), (11) bounds the sum in (3) by a finite constant plus \((C/c_0)\mathbb E\#(\mathcal L(z)\cap[2,X_j])\). This expectation is at most \(\mathbb E\Omega_{p\le X_j}=\log\log X_j+O(1)\) by the geometric means used in (19). Its normalized sum is therefore bounded, contradicting (3) and proving (1) once again. Here the initial empirical weights were genuinely \(1/(a\log a)\); we did not replace a subsequential harmonic density by a doubly harmonic density.

## 6. Lower logarithmic density and the endpoint

Fix real \(0<\alpha<1\), and choose an integer \(M\ge2\) with \(1-1/M\ge\alpha\). Take a sequence \(m_j\ge M\) of integers in which every integer \(m\ge M\) occurs infinitely often, and \(m_j\le M+j\) (for example concatenate successive finite lists \(M,\dots,M+r\)). In the period \(j m_j\), choose \(\lfloor\alpha j m_j\rfloor\) residues excluding multiples of \(m_j\); there are \(j(m_j-1)\ge\alpha j m_j\) permitted residues. The resulting periodic set has density \(\alpha_j=\lfloor\alpha j m_j\rfloor/(j m_j)\to\alpha\), no multiples of \(m_j\), and counting discrepancy at most \(2jm_j\) relative to \(\alpha_j\) on every integer interval.

Choose increasing integer endpoints \(b_0,b_1,\ldots\), \(b_0\ge M\), so fast that \(b_{j-1}\ge j^4\) for \(j\ge2\) and
\(\log b_j/\log b_{j-1}\to\infty\); these conditions can plainly be met by successive integer choices. On \([b_{j-1},b_j)\) let \(A\) be exactly the chosen residue set for \(m_j\), with no members below \(b_0\). For \(b_{j-1}\le X<b_j\) the cumulative counting discrepancy relative to the piecewise densities \(\alpha_\ell\) is \(O_M(1+\sum_{\ell\le j}\ell m_\ell)=O_M(j^3)=o(X)\), including the discrepancy on the current partial interval. The discrepancy of those piecewise densities from \(\alpha X\) is also \(o(X)\): for every \(\varepsilon>0\), all sufficiently late blocks have \(|\alpha_\ell-\alpha|\le\varepsilon\), so their total weighted discrepancy is at most \(\varepsilon X\), while the finitely many earlier blocks contribute only a fixed constant. Thus \(A\) has ordinary natural density \(\alpha\), and hence ordinary logarithmic density \(\alpha\).

For any \(a\in A\), one has \(a\ge M\). On the infinitely many blocks with \(m_j=a\) there are no multiples of \(a\) in \(A\) between \(b_{j-1}\) and \(b_j\). Set \(x_j=(b_j-1)/a\). All \(t\le x_j\) with \(at\in A\) then satisfy \(t<b_{j-1}/a\), so their reciprocal sum is at most \(1+\log b_{j-1}\). Dividing by \(\log((b_j-1)/a)\) gives a quantity tending to zero along these blocks. This is (4). In view of Theorem 1 some individual upper multiplier densities must be positive, so one cannot generally require that all ordinary multiplier densities exist. The construction works for all real densities strictly between zero and one, and is a counterexample to a lower-density interpretation, not to the positive upper-density theorem.

If \(d^*_{\log}(A)=1\), choose \(Y_j\to\infty\) with \(\sum_{n\le Y_j,n\notin A}1/n=o(\log Y_j)\). For any fixed \(a\ge1\),
\[
 \sum_{\substack{t\le Y_j/a\\at\notin A}}\frac1t
      =a\sum_{\substack{n\le Y_j\\a\mid n,\ n\notin A}}\frac1n
      \le a\,o(\log Y_j).
\]
Therefore the upper logarithmic density of \(A/a\) equals one. If the logarithmic density of \(A\) exists and equals one, the same estimate holds for all sufficiently large \(Y\) rather than just a sequence; all multiplier logarithmic densities then exist and equal one. This proves the remaining distinctions.

## References and scope

[1] H. Davenport and P. Erdős, *On sequences of positive integers*, Acta Arith. 2 (1937), 147–151. The original positive-upper-log-density divisibility chain and positive multiplier-density mechanism; see also the authors' later elementary treatment of multiples and the historical discussion in [3,4]. No first claim on the Davenport–Erdős theorem.

[2] P. Erdős, A. Sárközy and E. Szemerédi, *On divisibility properties of sequences of integers*, Studia Sci. Math. Hungar. 1 (1966), 431–435, https://www.renyi.hu/~p_erdos/1966-09.pdf . Actual printed p. 435 display (19), verified from the page image, conjectures a conditional relative logarithmic density at least the ambient upper logarithmic density. Their chain conjecture is display (5), p. 432, distinct from (19).

[3] P. Erdős, A. Sárközy and E. Szemerédi, *On divisibility properties of sequences of integers*, in *Number Theory, Debrecen 1968*, Colloquia Mathematica Societatis János Bolyai 2 (published 1970), pp. 35–49, https://www.renyi.hu/~p_erdos/1970-09.pdf . Actual page images, printed pp. 40–41 (PDF pages 6–7): first they explicitly disprove the 1966 conjecture (19), even with a constant factor improvement, then report a lower bound \(c/\log a_i\) for infinitely many indices and ask whether every \(c\) is possible. They give the near-sharp exponent obstruction immediately afterward. This latter question is our precise historical target. Their numbered display (11) on p. 40 is the separate primitive-set conjecture, later #1196, not the multiple-density question. We distinguish upper and lower interpretations as in Sections 1 and 6.

[4] J. D. Lichtman, *A proof of the Erdős primitive set conjecture*, Forum Math. Pi 11 (2023), e18, DOI 10.1017/fmp.2023.16, https://arxiv.org/abs/2202.02384 . Definition 1.7, Theorem 1.8 and §2 concern L-divisibility and L-multiples, and Theorem 1.10 concerns dense L-chains. The Mertens-prefix hit formula is the probabilistic version of the density of L-multiples. These are antecedents; we do not claim to introduce L-chains or to improve Theorem 1.10.

[5] B. Alexeev, K. Barreto, Y. Li, J. D. Lichtman, L. Price, J. I. Shah, Q. Tang and T. Tao, *Primitive sets and von Mangoldt chains: Erdős Problem #1196 and beyond*, arXiv:2605.00301v1, https://arxiv.org/html/2605.00301v1 . Actual Example 2.3 (Mertens process), Theorem 1.1 (#1196), Theorem 1.6 (#1217), and the distinct von Mangoldt chain and zeta process. The 2026 paper provides the modern motivation for this work. Its Theorem 1.6 settles the older chain-count question, not the multiplier-density coefficient question treated here.

**Audit scope.** The exact 1966 and 1970 page images were checked directly, including the authors' own disproof of their first conjecture. Targeted current semantic searches of Sárközy–Szemerédi–Davenport relative multiplier log density, the \(c/\log a_i\) strengthening, and divisibility cones located the credited historical articles and the newer primitive-set and chain-count results, not the branch-amplification theorem above. Broad own-repository queries for those source and theorem terms and untruncated relevant category trees (additive combinatorics, analysis, combinatorics, number theory, probability) did not locate a matching manuscript. Live raw WRS (14,045 entries) and AIRR (5,195 entries) were checked under the source bibliography, density/multiple and conditional-divisibility variants, with no relevant match. The novelty statement concerns the precise surviving unbounded-coefficient claim, including its upper-log shell and doubly-log averaged strengthenings. Two independent cold reviews accepted the core mathematical proof; the stronger greatest-prime-factor conclusion and arbitrary-real-density obstruction above are direct extensions of the reviewed bounds and construction.

