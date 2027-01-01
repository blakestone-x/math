# Power-saving local density for moving families of power-free polynomial values

## Uniform coefficient growth, simultaneous mixed powers, short intervals and arithmetic progressions

### Abstract

Assume the uniform moving-binary-form inequality reported in OpenAI's December 2026 abc manuscript. For every fixed total degree bound \(D\), maximal power exponent \(K\), and interval exponent \(\beta>0\), we prove a uniform power-saving Euler-product asymptotic for simultaneous power-free values of any family of separable integral polynomials of total degree at most \(D\), whose coefficients may grow as a sufficiently small positive power of the argument scale \(X\). Different polynomials may have different power-free exponents between \(2\) and \(K\), may share factors, and need not be primitive. The asymptotic holds in every interval of length at least \(X^\beta\) at height comparable to \(X\); under the local condition it is relative uniformly over the moving families, even when their Euler-product densities decrease. A corollary permits arbitrary progressions of small polynomially growing modulus. The essential spacing device is the shifted-product argument of Murty–Pasten and, especially, Pouly's December 2026 extension to fixed polynomials on short intervals. The new scope is the quantitatively uniform moving family and its mixed local sieve, not the fixed-polynomial theorem or the spacing mechanism itself.

## 1. Primary input and direct precedents

For a nonzero integer \(a\), let \(\operatorname{rad}(a)=\prod_{p\mid a}p\). For an integral nonzero polynomial \(f\), let \(H(f)\) be the largest absolute value of its coefficients. Say \(f\) is separable if it has no repeated complex root. Say a nonzero integer is \(k\)-power-free if \(p^k\) divides it for no prime \(p\); signs of nonzero values do not matter.

The only non-elementary arithmetic input for our theorem is the following uniform inequality, a rational specialization of OpenAI [1, Theorem B, p.2] in the December 11, 2026 reported proof of abc. For every integer \(r\ge3\) and real \(\eta>0\), there is a constant \(C_{r,\eta}\) such that every primitive squarefree integral binary form \(F\) of degree \(r\) and every positive integer \(n\ge2\) with \(F(n,1)\ne0\) satisfy
\[
 (r-2-\eta)\log n
 \le \log\operatorname{rad}(F(n,1))+C_{r,\eta}(1+\log H(F)).
 \tag{MB}
\]
Here squarefree means no multiple projective root. The specialization is exact: over \(\mathbb Q\), the discriminant term is zero, the point \((n:1)\) has height \(\log n\), the primitive coefficient vector has height \(\log H(F)\), and the counting term counts a prime just when it divides the integer \(F(n,1)\). We take (MB) as a conditional input, without independently proving the reported foundational theorem.

Granville [2, Theorem 1] proved the fixed-polynomial squarefree value density under classical abc. Murty–Pasten [3, Theorems 1.1 and 1.2, and §6] proved a fixed-polynomial logarithmic saving via a uniform radical estimate with an exponential dependence on coefficient height and the pair-shift polynomial \(f(T)f(T+h)\). Their Hensel/CRT sieve (§5) is another direct antecedent. The key change enabled by (MB) is its logarithmic height dependence rather than that exponential dependence.

More recently, Pouly [4, actual Appendix A.4, Proposition A.4] uses exactly the product of several small shifts and (MB) to prove square-divisor spacing for a **fixed** separable polynomial, for arbitrary positive-power short intervals. Appendix A.5, equation (A.3), then gives the squarefree clock with a power saving for the fixed polynomial. We explicitly credit that same multi-shift argument and fixed-polynomial short-interval conclusion. No priority is claimed over either. A second recent paper [5, §1 and Corollary 1.3] supplies fixed-family simultaneous power-free values for certain factor degrees by a different determinant method, explicitly without a uniform or power-saving error in its family assertion. E. C. Wang [7, Theorem 2.1 and displayed Lean statement] independently records a fixed-polynomial power-saving squarefree asymptotic from the same moving-form input, by the pair-shift technique. Pouly [8, Corollary 1.3 and final paragraph of §12] also treats squarefree restrictions in a moving quadratic setting for a different large-prime-factor question and much longer intervals. The contribution here is a uniform extension of the spacing and sieve to polynomially growing coefficient heights, with simultaneous mixed powers, shared factors, nonprimitive contents, exact exceptional-prime congruences, and uniform relative density.

## 2. Main theorem

Fix an integer \(D\ge1\), an integer \(K\ge2\), and \(0<\beta\le1\). For any finite family \({\bf f}=(f_1,\ldots,f_s)\) of nonconstant separable polynomials in \(\mathbb Z[T]\), let \(d_i=\deg f_i\), and assume
\[
 \sum_{i=1}^s d_i\le D.
\]
The number of polynomials is thus at most \(D\). Choose arbitrary integers \(2\le k_i\le K\). Define
\[
 \Omega_p=\{a\bmod p^K:\text{ some }p^{k_i}\mid f_i(a)\},\qquad
 c_{\bf f,\bf k}=\prod_p(1-|\Omega_p|/p^K).
 \tag{1}
\]
This uses the joint forbidden residue set, not a product of the individual constants. The local condition is \(|\Omega_p|<p^K\) for every prime.

**Theorem 1.** Assume (MB). There exist \(\theta,\sigma>0\) and constants depending only on \(D,K,\beta\) and the constants in (MB), such that for all sufficiently large real \(X\), every such family with
\[
 H(f_i)\le X^\theta\quad(1\le i\le s)
\]
and every real interval \(J\subset[X/2,3X]\) of length \(U\ge X^\beta\) satisfy
\[
 \#\{n\in J\cap\mathbb Z:\ \text{every }f_i(n)\ne0
              \text{ is }k_i\text{-power-free}\}
 =U c_{\bf f,\bf k}+O_{D,K,\beta}(U X^{-\sigma}).
 \tag{2}
\]
The word “every” requires all values to be nonzero as well as power-free. All constants, including the threshold on \(X\), are uniform in the polynomial coefficients, the exponents, and the interval position. If the local condition holds, there is also a uniform relative asymptotic
\[
 \#\{\cdots\}=U c_{\bf f,\bf k}(1+O_{D,K,\beta}(X^{-\sigma/2})).
 \tag{3}
\]
In particular the count is positive for all sufficiently large \(X\). Without the local condition the count is identically zero.

The existence of the positive constants is asserted relative to uniform constants in (MB); no small numerical value of those constants or optimal exponent is assumed. The case of any fixed \(\beta>0\) is permitted, but no assertion is made for lengths smaller than every positive power of \(X\).

### 2.1. A uniform spacing lemma

**Lemma 2.** Assume (MB). Fix \(D\ge1\) and \(\xi>0\). There exist constants \(\theta_0,\delta_0>0\), depending only on \(D,\xi\) and (MB), such that for every sufficiently large \(X\), every primitive separable \(g\in\mathbb Z[T]\) of degree between one and \(D\) and \(H(g)\le X^{\theta_0}\), and every interval \(I\subset[X/2,3X]\) of length at most \(X^{\delta_0}\), the number of integer \(n\in I\) with
\[
 g(n)\ne0,\qquad b^2\mid g(n)\text{ for some integer }b>X^\xi
 \tag{4}
\]
is bounded solely in terms of \(D,\xi\). The bound is uniform in \(g\). For an interval of length \(U\ge X^\beta\) with \(\delta_0\le\beta\), the number in (4) is consequently \(O_{D,\xi}(U X^{-\delta_0})\).

*Proof.* This is the height-uniform extension of Pouly's Proposition A.4 [4]. Choose a fixed integer \(m\ge2\) with \(m\xi\ge3\), and fix \(\eta=1/4\). If \(d=\deg g\), there are at most \(d(d-1)\) nonzero integer differences of roots of \(g\). Therefore among any set of more than \((m-1)(D(D-1)+1)\) distinct bad arguments in \(I\), one can choose \(m\) whose pairwise differences avoid all those exceptional root differences: greedily choose a point and delete it and at most \(D(D-1)\) other points each time. Denote the selected arguments by \(n+h_1,\ldots,n+h_m\) with \(n\) the least. Then \(0\le h_j\le X^{\delta_0}\). The polynomial
\[
 G(T)=\prod_{j=1}^m g(T+h_j)
\]
is primitive by Gauss's lemma, is separable by the choice of differences, and has degree \(md\). Its homogenization times the additional factor \(Y\),
\[
 F(T,Y)=Y\prod_{j=1}^m Y^d g(T/Y+h_j),
\]
is a primitive squarefree binary form of degree \(md+1\): the root \(Y=0\) is simple since each homogenized factor has nonzero leading coefficient, and the other roots are exactly the finite roots of the shifted product.

There is a constant \(A_{D,m}\) such that
\[
 \log H(F)\le m\log H(g)+mD\log(1+X^{\delta_0})+A_{D,m}.
 \tag{5}
\]
For example, expand every binomial \((T+h_j)^i\), bound each coefficient by a constant depending only on \(D\) times \(H(g)(1+h_j)^D\), and bound the finite convolution of coefficient vectors. Let \(C=\max(1,\max_{1\le d\le D}C_{md+1,1/4})\). Since \(n\ge X/2\), (MB) gives
\[
 \log\operatorname{rad}(G(n))
 \ge (md-1-\tfrac14)\log X-C\big(m\theta_0+mD\delta_0\big)\log X-O_{D,m,C}(1).
 \tag{6}
\]
Each argument is at most \(3X\), so
\[
 \log |G(n)|\le(md+m\theta_0)\log X+O_{D,m}(1).
\]
Subtracting (6),
\[
 \log\frac{|G(n)|}{\operatorname{rad}(G(n))}
 \le \big(\tfrac54+m(1+C)\theta_0+CmD\delta_0\big)\log X+O_{D,m,C}(1).
 \tag{7}
\]
On the other hand choose an integer \(b_j>X^\xi\) satisfying \(b_j^2\mid g(n+h_j)\). Then \((\prod b_j)^2\mid G(n)\), and for any positive integers \(B^2\mid A\) one has \(B\mid A/\operatorname{rad}(A)\): for any prime with \(v_p(B)=e\ge1\), \(v_p(A)-1\ge2e-1\ge e\). This argument works without any assumption that the square divisors in the selected factors are relatively prime. Hence the left side of (7) exceeds \(m\xi\log X\ge3\log X\). We may choose, for instance,
\[
 0<\theta_0\le\frac1{8m(1+C)},\qquad
 0<\delta_0\le\frac1{8CmD}.
\]
Then the logarithmic coefficient on the right of (7) is at most \(3/2\), a contradiction for all sufficiently large \(X\), uniformly. This proves the fixed bound per interval. Cover an interval of length \(U\) by at most \(1+\lceil U/X^{\delta_0}\rceil\) intervals of length at most \(X^{\delta_0}\) to prove the last assertion. Decreasing either exponent preserves the result.

The input (MB) is what allows both the shift lengths and the coefficient heights to grow polynomially. The use of several shifts and the greedy exclusion of root differences are directly antecedent to [4]; the uniformity in \(g\) comes from the explicit size bounds in (5)–(7).

### 2.2. Separating the exceptional primes and the moving family

Write \(f_i=c_i g_i\) with \(c_i\) its positive integral content and \(g_i\) primitive, allowing a negative leading coefficient. Let \(g\) be a primitive least common multiple of all \(g_i\) in \(\mathbb Z[T]\), up to sign. It is separable since each \(g_i\) is separable; it has degree at most \(D\), and each \(g_i\) divides \(g\) integrally (Gauss's lemma). This avoids a false assumption of pairwise coprimality of the polynomials.

There is a coefficient bound
\[
 H(g)\le C_D H^D,\qquad H=\max_i H(f_i).
 \tag{8}
\]
For completeness, for a polynomial \(P(T)=a\prod_j(T-\alpha_j)\), define its Mahler measure \(M(P)=|a|\prod_j\max(1,|\alpha_j|)\). Jensen's formula and Cauchy–Schwarz give \(M(P)\le(\sum_j|a_j|^2)^{1/2}\), and elementary symmetric functions give \(H(P)\le2^{\deg P}M(P)\). Measure is multiplicative and is at least one on any nonzero integral polynomial. As the primitive lcm \(g\) divides the integral product \(\prod_i g_i\), these facts yield
\[
 M(g)\le\prod_i M(g_i)\le\left(\prod_i\sqrt{d_i+1}\right)H^s.
\]
Since \(s\le D\) and \(H\ge1\), this proves (8).

Define the nonzero integer
\[
 B_0=\prod_{i=1}^s c_i\,|\operatorname{lc}(g_i)|\,|\operatorname{disc}(g_i)|,
\]
taking the discriminant of a linear polynomial to be one, and set
\[
 B=\prod_{p\mid B_0}p^K
 \quad\text{(empty product one)}.
\]
Call these primes exceptional; all other primes are good. The discriminant is a fixed-degree homogeneous polynomial in the coefficient vector, of degree \(2d_i-2\) for degree \(d_i\ge2\). Consequently
\[
 B\le |B_0|^K\le C_{D,K} H^{2DK}.
 \tag{9}
\]
At each good prime \(p\), the polynomial \(g_i\) has no multiple roots modulo \(p\), has its original degree there, and \(c_i\) is a unit. Hensel lifting says each root modulo \(p\) has exactly one lift modulo \(p^{k_i}\). Therefore among classes modulo \(p^K\), at most \(d_i p^{K-k_i}\) are forbidden by \(f_i\). By the union bound,
\[
 |\Omega_p|\le D p^{K-2}\qquad(p\nmid B).
 \tag{10}
\]

For squarefree positive integers \(q\) coprime to \(B\), let \(\rho(q)\) denote the number of classes modulo \(q^K\) that belong to the forbidden set at every prime dividing \(q\), and set \(\rho(1)=1\). CRT and (10) give
\[
 \rho(q)=\prod_{p\mid q}|\Omega_p|
 \le D^{\omega(q)}q^{K-2}.
 \tag{11}
\]
At the exceptional primes, keep the full exact congruence condition. Let \(A_B\) be the set of classes modulo \(B\) that belong to no forbidden set at its primes. Then
\[
 a_B:=|A_B|/B=\prod_{p\mid B}(1-|\Omega_p|/p^K).
 \tag{12}
\]
This definition includes content primes and any multiple roots; no Hensel bound is used at an exceptional prime. If \(a_B=0\), all values fail the joint condition, and the conclusion is immediate. If a good prime has \(|\Omega_p|=p^K\), the same immediate conclusion holds (it can happen only for bounded small primes). Otherwise (10) guarantees absolute convergence of the good-prime Euler product.

### 2.3. Truncated square-divisor sieve and power saving

Set
\[
 \xi=\frac{\beta}{8K},\qquad Z=X^\xi.
\]
Use Lemma 2 with degree bound \(D\) and this \(\xi\), decreasing its \(\delta_0\) if necessary so \(\delta_0\le\beta/4\). Choose the height exponent \(\theta>0\) in Theorem 1 so small that
\[
 \theta\le\min\left\{\frac{\theta_0}{2D},\frac{\beta}{32DK},\frac14\right\}.
 \tag{13}
\]
Then (8) permits Lemma 2 for \(g\), uniformly for sufficiently large \(X\). Also (9) gives \(B\ll_{D,K}X^{\beta/16}\). Nonzero integer roots of any \(f_i\) have absolute value at most \(1+H\) by the elementary Cauchy root bound, so all evaluations on \(J\subset[X/2,3X]\) are nonzero for large \(X\).

At each such argument \(n\), set
\[
 M(n)=\prod_{\substack{p\nmid B\\ n\bmod p^K\in\Omega_p}}p.
\]
This is a finite squarefree integer (every value is nonzero). For every prime in the product, it divides some \(f_i(n)\) to exponent at least \(k_i\ge2\), and is coprime to the corresponding content. Thus \(p^2\mid g_i(n)\), and hence \(p^2\mid g(n)\). Distinct primes give
\[
 M(n)^2\mid g(n).
 \tag{14}
\]
The joint desired indicator is now exactly
\[
 {\bf1}_{n\bmod B\in A_B}\sum_{q\mid M(n)}\mu(q).
\]
Truncate the sum to \(q\le Z\). The sum is unchanged unless \(M(n)>Z\), which by (14) is a special case of (4) for \(g\). Lemma 2 gives at most \(O(U X^{-\delta_0})\) such arguments. At every such argument the error is at most \(1+\tau(M(n))\le 1+\tau(|g(n)|)\). Because \(|g(n)|\ll_D X^{D+\theta_0}\) uniformly, the standard elementary divisor bound \(\tau(v)\ll_\varepsilon v^\varepsilon\) implies \(\tau(|g(n)|)\ll_{D,\varepsilon}X^\varepsilon\) for any prescribed positive exponent \(\varepsilon\), after decreasing its exponent in the divisor bound. Hence the total truncation error is \(O_{D,K,\beta,\varepsilon}(U X^{-\delta_0+\varepsilon})\).

The resulting sum is over squarefree \(q\le Z\) coprime to \(B\), with weight \(\mu(q)\). For each such \(q\), CRT gives exactly \(|A_B|\rho(q)\) allowed residue classes modulo \(Bq^K\), since the two moduli are coprime. Every class occurs \(U/(Bq^K)+O(1)\) times among the integers of \(J\), with an absolute endpoint-error constant, even for nonintegral endpoints. Therefore the number sought equals
\[
 U a_B\sum_{\substack{q\le Z\\(q,B)=1}}
       \frac{\mu(q)\rho(q)}{q^K}
 +O\left(B\sum_{q\le Z}D^{\omega(q)}q^{K-2}
           +U X^{-\delta_0+\varepsilon}\right),
 \tag{15}
\]
where all sums containing \(\rho(q)\) are restricted to squarefree \(q\). For fixed \(D\) and any \(\varepsilon>0\), \(D^{\omega(q)}\ll_{D,\varepsilon}q^\varepsilon\): primes larger than \(D^{1/\varepsilon}\) each give \(D\le p^\varepsilon\), and the contribution of the finitely many smaller primes is bounded independently of \(q\). Thus the endpoint error is
\[
 O_{D,K,\varepsilon}(B Z^{K-1+\varepsilon}).
\]
The absolutely convergent infinite series corresponding to the main term is the good-prime Euler product by (11); the absolute tail after \(Z\) is \(O_{D,\varepsilon}(Z^{-1+\varepsilon})\) for \(0<\varepsilon<1\). Combining with (12) yields \(U c_{\bf f,\bf k}\). In particular (15) implies
\[
 \#\{\cdots\}
 = U c_{\bf f,\bf k}
 +O\left(
 U Z^{-1+\varepsilon}
 +X^{\beta/16}Z^{K-1+\varepsilon}
 +U X^{-\delta_0+\varepsilon}\right).
 \tag{16}
\]
Choose \(0<\varepsilon<\min\{\delta_0/4,1/4\}\). The first term divided by \(U\) is at most \(X^{-3\xi/4}\). Since \(U\ge X^\beta\) and \(\xi=\beta/(8K)\), the second term divided by \(U\) is at most a constant times
\[
 X^{\beta/16+\xi(K-1+\varepsilon)-\beta}
 \le X^{-13\beta/16}.
\]
The third term divided by \(U\) is at most \(X^{-3\delta_0/4}\). Any fixed positive \(\sigma\le\min\{\xi/2,\delta_0/2,\beta/2\}\) works in (2). This direct arbitrary-square-divisor truncation controls the full range of medium and large square divisors together; no estimate of a residual sum over medium primes is omitted.

### 2.4. Uniform lower bound for the positive density

Suppose no prime forbids every residue. For any prime \(p\), if \(v_p(c_i)\ge k_i\), the polynomial \(f_i\) alone would forbid every residue, contrary to the local condition. Thus \(v_p(c_i)<k_i\). A forbidden class from \(f_i\) necessarily satisfies \(g_i(n)\equiv0\pmod p\). Since \(g_i\) is primitive, its reduction is a nonzero polynomial over \(\mathbb F_p\), with at most \(d_i\) roots (degree can drop). Consequently for *all* primes, including exceptional ones,
\[
 |\Omega_p|/p^K\le D/p.
 \tag{17}
\]
For \(p\le2D\) the positive local factors are at least \(p^{-K}\); their product is bounded below in terms of \(D,K\). For good primes \(p>2D\), (10) gives a product bounded below in terms of \(D\) by the convergent series \(\sum_p D/p^2\). For exceptional primes \(p>2D\), (17) gives
\[
 \prod_{\substack{p\mid B\\p>2D}}(1-|\Omega_p|/p^K)
 \ge \exp\left(-2D\sum_{\substack{p\mid B\\p>2D}}\frac1p\right).
\]
To bound the sum without needing any prime-number estimate, split at \(T=\max(3,\log B)\), with \(\log B=0\) for \(B=1\). The small primes contribute at most \(\sum_{2\le j\le T}1/j\le1+\log T\). The number of primes dividing \(B\) above \(T\) is at most \(\log B/\log T\), so their reciprocal sum is at most \(\log B/(T\log T)\le1\). It follows that
\[
 c_{\bf f,\bf k}\gg_{D,K}(1+\log B)^{-2D}
 \gg_{D,K,\beta}(1+\log X)^{-2D}.
 \tag{18}
\]
Divide (2) by this lower bound to absorb the fixed logarithmic power into \(X^{\sigma/2}\). This proves (3) and Theorem 1.

## 3. Arithmetic progressions with moving modulus

**Corollary 3.** Assume (MB). Fix \(D,K,\beta\) as in Theorem 1. There exist positive constants \(\theta',\gamma,\sigma'\) such that for every sufficiently large \(X\), all families as above with \(H(f_i)\le X^{\theta'}\), every interval \(J\subset[X,2X]\) of length \(U\ge X^\beta\), every integer \(1\le r\le X^\gamma\), and every residue \(a\bmod r\), the number of qualifying \(n\in J\) in that progression equals
\[
 \frac{U}{r}\,c_{{\bf f}(a+rT),{\bf k}}
 +O_{D,K,\beta}\left(\frac{U}{r}X^{-\sigma'}\right).
 \tag{19}
\]
The product \(c_{{\bf f}(a+rT),{\bf k}}\) is exactly (1) for the composed polynomials, hence the Euler-product density conditional on the progression. If it is positive, (19) is also uniformly relative with a positive power saving, and if a local factor vanishes the count is zero.

*Proof.* Choose the representative \(0\le a<r\), put \(Y=X/r\), and write \(n=a+rj\). The arguments \(j\) lie in a real interval of length \(U/r\) contained in \([Y/2,3Y]\) for sufficiently large \(Y\). Let \(\bar\theta,\bar\sigma\) be the parameters supplied by Theorem 1 for \(D,K,\beta/2\). The coefficient heights of the composed polynomials obey
\[
 H(f_i(a+rT))\le C_D H(f_i)r^{d_i}
               \le C_D X^{\theta'+D\gamma}
\]
by the binomial theorem, and their degrees and separability are unchanged. They may acquire content; this is why Theorem 1 allowed nonprimitive polynomials. Choose
\[
 \theta'\le\bar\theta/4,\qquad
 \gamma\le\min\{1/2,\beta/4,\bar\theta/(8(D+1))\}.
\]
Then \(\theta'+D\gamma<(1-\gamma)\bar\theta\), so the displayed coefficient height is at most \(Y^{\bar\theta}\) for all large \(X\). Also \(U/r\ge X^{\beta-\gamma}\ge Y^{\beta/2}\). Theorem 1 at scale \(Y\) applies to the composed family and the interval of integers \(j\). Its absolute error is \(O((U/r)Y^{-\bar\sigma})\), bounded by \(O((U/r)X^{-\bar\sigma/2})\). Its relative version works identically, with the corresponding smaller exponent. This proves (19).

The corollary does not assert uniformity over moduli of arbitrary power size; the permitted positive exponent \(\gamma\) decreases with the fixed degree, exponents and desired interval scale. It makes no assertion of primality or cancellation of the Möbius function's sign on these values.

## 4. Fixed-polynomial and historical context

The classical problem of squarefree values of arbitrary fixed irreducible polynomials was answered conditionally by Granville [2]. Recent reported work [5] establishes unconditional quartic and higher power-free results for certain degrees, with a fixed-family Euler product; those scopes are credited and not subsumed as unconditional statements here. Murty–Pasten [3] introduced the relevant two-shift improvement over Granville's unspecified error under ordinary abc. Pouly [4] already proved, *under (MB)*, the exact multi-shift large-square-divisor spacing and positive-power short-interval squarefree clock for fixed polynomials. The present proof is a quantitative uniformity upgrade, not a fresh solution of those older fixed-polynomial statements.

The specific gain from the new moving-form inequality is that shrinking the positive allowed height exponent and interval-block exponent controls a uniform, logarithmic coefficient cost at fixed product degree. Consequently the same underlying spacing argument survives moving polynomials of polynomially growing height. The exact exceptional-prime sieve then handles nonprimitive and shared-factor families without replacing the true joint local factor by a product of individual densities. This remains a conditional consequence of the reported source. No independent proof of (MB), nor a claim about the ordinary abc conjecture alone implying the moving-height estimates, is made.

## References

[1] OpenAI, *The abc conjecture*, December 11, 2026, Theorem B (moving binary forms), p.2. Immutable primary PDF: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-abc-conjecture-December-11-2026/paper.pdf .

[2] A. Granville, *ABC allows us to count squarefrees*, International Mathematics Research Notices (1998), 991–1009, DOI 10.1155/S1073792898000592, author primary https://dms.umontreal.ca/~andrew/PDF/polysq3.pdf .

[3] M. Ram Murty and H. Pasten, *Counting squarefree values of polynomials with error term*, International Journal of Number Theory 10 (2014), 1743–1760, DOI 10.1142/S1793042114500535, author manuscript dated February 20, 2014, Theorems 1.1 and 1.2, §5 Hensel/CRT sieve, §6 pair-shift blocks: https://people.math.harvard.edu/~hpasten/preprints/SqfErrIJNT.pdf .

[4] B. Pouly, *Growing moments and sample paths of random multiplicative functions at polynomial values*, Hexagon 2612.02115v1, December 2026, actual Appendix A.4 Proposition A.4 (multi-shift square-divisor spacing for fixed polynomials) and Appendix A.5 equation (A.3) (short-interval squarefree clock). https://hexagonmath.org/pdf/2612.02115v1 . This is exact methodological and fixed-polynomial prior.

[5] OpenAI, *Squarefree values of quartics and power-free values of polynomials*, September 24, 2026, Corollary 1.3 and §1.1. Primary: https://github.com/openai/math/tree/main/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026 . The simultaneous fixed-family assertion is expressly not uniform and has no asserted power-saving error.

[6] Browning–Shparlinski, *Square-free values of random polynomials*, Journal of Number Theory 261 (2024), 220–240, arXiv:2305.15493, DOI 10.1016/j.jnt.2024.02.013. Average-over-coefficients results, not individual uniform estimates.

[7] E. C. Wang, *Five Conditional Diophantine and Dynamical Consequences of Effective abc / ATG in Lean 4*, December 2026, Theorem 2.1 and Path 1, direct archived version https://isitsolved.com/journal/dcfb666e79f2 . The fixed-polynomial conditional power saving is a direct antecedent.

[8] B. Pouly, *Prime factors of quadratic values beyond the four-thirds power*, Hexagon 2612.09024v2, December 2026, Corollary 1.3 and last paragraph of §12, https://hexagonmath.org/pdf/2612.09024v2 . Its moving-quadratic, longer-interval squarefree restrictions are adjacent to our scope; its primary goal is the large-prime-factor and primitive-divisor proportion.

### Scope and priority

The precise candidate contribution is uniformity over simultaneously moving coefficient families, with power savings in every fixed positive-power interval range, mixed exponents, exact bad-prime factors, uniform relative density, and small moving progression moduli. All core spacing ideas are credited above. Fixed-polynomial power-saving under the same input is already in [4] and is not claimed as new. Available recent, historical, own-repository, raw WRS and raw AIRR searches found no identical full uniform moving-family statement; this is scoped provisional priority, not an exhaustive priority guarantee.
