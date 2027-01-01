# Exact quotient laws of multiplicative functions with a pretentious power: a profinite root-lift law and conditional ordinary densities

## Abstract

For every completely multiplicative unimodular function \(f\) with at least one pretentious power, we determine the full logarithmic limiting distribution of \(f(n+1)\overline{f(n)}\) explicitly. At its minimal pretentious exponent k, the law is the uniform k-th-root lift of a product of independent p-adic local factors specified by a single character and a square-summable pretentious residual phase. The reported OpenAI ordinary two-point corrected Elliott theorem of September 24, 2026 implies the same limiting law in ordinary natural density. Conditional on that new analytic theorem, the positive lower logarithmic recurrence established in the companion for functions with a pretentious power becomes positive lower natural-density recurrence at every point of its support. In particular finite-order twists have an exact natural limiting root law with all masses positive, removing the limiting-distribution assumption from the positive direction of Kátai–Phong's finite-law characterization. We credit the classical pretentious correlation and additive-function local-distribution methods; the conditional uniform root-lift law uses the new ordinary two-point input only on strongly aperiodic powers.

## 1. Setting and theorem

The standard pretentious distance and the meaning of pretentiousness and strong aperiodicity are as in the companion *Density-gap rigidity of consecutive quotients: the Kátai–Phong finite-law conjecture and the role of complete additivity*. Let \(f:\mathbb N\to\mathbb T\) be completely multiplicative, \(R_f(n)=f(n+1)\overline{f(n)}\), and define probability empirical measures
\[
 \nu_X=\frac1{\lfloor X\rfloor}\sum_{n\le X}\delta_{R_f(n)},\qquad
 \nu_X^{\log}=\frac{1}{\sum_{n\le X}1/n}\sum_{n\le X}\frac{\delta_{R_f(n)}}n.
\]
Assume \(f^j\) is pretentious for some positive integer j and choose the least such integer k. Choose a fixed Dirichlet character \(\chi\bmod q\) and a real s with
\[
 \mathbb D(f^k,\chi(n)n^{is})<\infty.
\]
Extend \(\chi\) to a unimodular completely multiplicative function \(\widetilde\chi\) by giving the value 1 at primes dividing q. Define
\[
 F(n)= f(n)^k n^{-is}\overline{\widetilde\chi(n)} .
\tag{1}
\]
Then \(F\) is completely multiplicative and unimodular with \(\mathbb D(F,1)<\infty\).

**Theorem.** The following statements hold.

(a) Unconditionally the measures \(\nu_X^{\log}\) converge weakly to a probability \(\nu\). There is an explicit random variable \(W\in\mathbb T\), specified by independent p-adic variables in Section 2, such that \(\nu\) is obtained by sampling W and then choosing a uniformly random k-th root of W.

(b) Assuming OpenAI, *Ordinary two-point correlations of multiplicative functions*, September 24, 2026, Theorem 1.2 and Corollary 1.3, the measures \(\nu_X\) converge weakly to the same probability \(\nu\). This assumption is applied only to uniformly nonpretentious multiplicative functions, using the exact original-factor condition (1.2) of that source.

(c) The support of \(\nu\) is the whole circle unless \(f(n)=n^{it}h(n)\) for a finite-order completely multiplicative h. In that exceptional case, if K is the least positive exponent with \(h^K\equiv1\), the support is exactly \(\mu_K\), and every mass is positive. Under the assumption in (b), every nonempty open arc meeting this support has positive lower **natural** occurrence density for \(R_f\). In particular every finite-order twist has an ordinary finite-root limiting law with all roots in its support and explicitly determined Fourier coefficients.

(d) Without assuming the existence of a pretentious power, if none exists, there is an increasing sequence \(X_l\to\infty\) along which \(\nu_{X_l}^{\log}\) converges to Haar probability. Thus if a full logarithmic limiting law exists in that case it must be Haar, and the same is true of any full ordinary limiting law (by partial summation). We make no assertion that the full limiting law always exists in the absence of a pretentious power.

The proof of the pretentious local law is a two-point, completely multiplicative specialization of the classical method of approximation by local prime factors; see O. Klurman, *Correlations of multiplicative functions and applications*, Compositio Math. 153 (2017), 1620–1657, Theorem 1.3, and the established Turán–Kubilius theory. Our new assembly records the distribution, not just one correlation, as a single random root-lift law. The conditional ordinary part is a direct application of the reported ordinary Elliott input to the complementary nonpretentious powers. It is explicitly conditional on that input.

## 2. The explicit local law

Let \(X_p\), as p ranges over all primes, be independent Haar-uniform random variables on the compact ring of p-adic integers \(\mathbb Z_p\). Write \(v_p(x)\) for the p-adic valuation and \(u_p(x)=p^{-v_p(x)}x\in\mathbb Z_p^\times\) for the unit part when \(x\ne0\). The exceptional zero values of \(X_p\) or \(X_p+1\) each have probability zero and may be assigned arbitrary local factors. Put \(D_p=v_p(X_p+1)-v_p(X_p)\).

For p not dividing q, define simply
\[
 W_p=F(p)^{D_p}.
\tag{2}
\]
To specify the finitely many character factors, write \(q=\prod_{p\mid q}p^{a_p}\). By the Chinese remainder theorem on units there are local characters \(\chi_p:(\mathbb Z/p^{a_p}\mathbb Z)^\times\to\mathbb T\) whose product is \(\chi\) on globally coprime integers. For \(p\mid q\), define
\[
 c_p=\prod_{\substack{r\mid q\\r\ne p}}\chi_r(p)^{-1},\qquad
 W_p=(c_p F(p))^{D_p}
      \chi_p(u_p(X_p+1))\overline{\chi_p(u_p(X_p))}.
\tag{3}
\]
Local characters of unit p-adic arguments are read modulo their fixed prime-power conductor. To check why (3) is correct, for any positive integer n,
\[
\widetilde\chi(n)
 =\chi\left(\frac{n}{\prod_{p\mid q}p^{v_p(n)}}\right)
 =\prod_{p\mid q} c_p^{v_p(n)}\chi_p(u_p(n)).\tag{4}
\]
Indeed at each local character \(\chi_p\), division by the powers of the other bad primes \(r\mid q\) contributes \(\chi_p(r)^{-v_r(n)}\); collecting the factors belonging to each r gives \(c_r\). This is valid also for imprimitive characters and the trivial modulus q=1 (empty products).

Define
\[
 W=\prod_p W_p
\tag{5}
\]
as the limit of the finite products, including all factors at primes dividing q. The limit exists in \(L^2\). Indeed write \(F(p)=e^{i\theta_p}\) with principal argument \(\theta_p\in[-\pi,\pi]\). The distance hypothesis gives
\[
 \sum_p\theta_p^2/p<\infty,\tag{6}
\]
because \(1-\cos\theta\ge 2\theta^2/\pi^2\) on this interval. For p outside the finite character set, \(W_p=e^{i\theta_p D_p}\). The independent real variables \(\theta_pD_p\) have mean zero and variance \(O(\theta_p^2/p)\): each positive valuation ν of \(X_p\) or of \(X_p+1\) has probability \(p^{-\nu}(1-1/p)\), and their simultaneous positive valuation is impossible. In particular \(\mathbb E D_p^2=2(1-1/p)\sum_{\nu\ge1}\nu^2p^{-\nu}=O(1/p)\) uniformly in p. Thus their centered independent sums are Cauchy in \(L^2\). Continuity with the elementary inequality \(|e^{ia}-e^{ib}|\le|a-b|\) proves \(L^2\) convergence of the products to a unimodular limit. Multiplication by the finitely many character factors preserves this.

For every integer \(\ell\), the moments of this law are
\[
 w_\ell:=\mathbb E W^\ell=\prod_p \mathbb E W_p^\ell.\tag{7}
\]
For p not dividing q the factor is explicitly
\[
 \mathbb E W_p^\ell
  =1-\frac2p + (1-1/p)
     \sum_{\nu\ge1}p^{-\nu}
        \left(F(p)^{\ell\nu}+\overline{F(p)}^{\ell\nu}\right).
\tag{8}
\]
Here the simultaneous zero valuation has probability \(1-2/p\), also valid for p=2; the other cases are the two separate valuations. The finite factors for p dividing q are specified exactly by (3) under the uniform p-adic measure. They can be computed as limits of finite residue averages with geometrically small truncation errors: on both valuations below V the unit part modulo \(p^{a_p}\) and the valuation are determined by reduction modulo \(p^{V+a_p}\), while the excluded probability is at most \(2p^{-V}\).

For each fixed \(\ell\), the product outside q converges in the absolute-tail sense \(\sum_{p\nmid q}|1-\mathbb E W_p^\ell|<\infty\). From (8) and \(1-\cos u\le u^2/2\), the summands are bounded above by \(C_\ell\theta_p^2/p\). The formula therefore also covers zero or negative local factors, without taking a complex logarithm of the factors; a finite zero factor makes the moment zero. Equation (7) follows by independence for finite products, then by the \(L^2\) convergence and continuity of \(z\mapsto z^\ell\) on the circle.

## 3. Elementary tail estimate on fixed affine pairs

For clarity we give a self-contained relative tail bound. It both justifies passage from the integer averages to the local law and supports the conditional lower-density upgrade on prescribed progressions. It is a two-affine-form Turán–Kubilius estimate, with the limit taken **after** each progression is fixed.

Let \(L_1(j)=a_1j+b_1,L_2(j)=a_2j+b_2\) be fixed positive-leading integer affine forms, positive for \(j\ge1\). Let N exceed all prime divisors of the two slopes. For \(\theta_p\) satisfying (6) and \(|\theta_p|\le\pi\), put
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
using (6). The coefficient-dependent constant multiplies a term tending to zero with X; it does not affect the bound in (9). Combining the truncated sum and the two vanishing-L² remainders via the triangle inequality in normalized L² proves (9). The index truncation uses \(\lfloor X\rfloor\) instead of X if desired, with no change in the limit.

The same estimate for logarithmic means follows by partial summation. In this form (9) is compatible with the 2025 fixed-progression concentration result used in the companion. We emphasize that the proof works for ordinary means itself. For fixed forms with all prime divisors of slopes \(\le N\), the constant in the limiting bound is independent of their possibly huge fixed coefficients.

## 4. Passage from finite residues and powers to the distribution

First consider the fully pretentious function \(H=\widetilde\chi F\) from (1). For any integer cutoff \(N\) including the primes dividing q, put \(F_{\le N}(p)=F(p)\) for \(p\le N\), and 1 otherwise, completely multiplicatively. By (4) the quotient \(R_{\widetilde\chi F_{\le N}}(n)\) is exactly the finite local expression \(\prod_{p\le N}W_p(n)\), where \(W_p(n)\) uses the integer n in (2),(3). Its natural limiting distribution is the law of \(\prod_{p\le N}W_p\). To prove this carefully, first restrict all valuations of n,n+1 at the finitely many selected primes to be below V. On this event the expression is determined by n modulo \(\prod_{p\le N}p^{V+a_p}\), with \(a_p=0\) when p does not divide q. The ordinary integer residues modulo this fixed number are asymptotically uniform by counting intervals in progressions; the corresponding residues of the independent Haar p-adic variables are exactly uniform by CRT. The excluded integer proportion is at most \(\sum_{p\le N}2p^{-V}+o(1)\), and the excluded probability of the model is at most the same sum. Let V→∞ for the fixed N, and test against any bounded continuous function. This proves the finite-local-law convergence.

For the full function H, the ratio differs from the finite approximation only by \(e^{iS_N(n)}\) with forms \(n+1,n\) and the principal phases of F (orientation consistent with (2)). By (9),
\[
 \limsup_{X\to\infty}\frac1X\sum_{n\le X}
  |R_H(n)-R_{\widetilde\chi F_{\le N}}(n)|
   \le C^{1/2}\left(\sum_{p>N}\theta_p^2/p\right)^{1/2}\to0.
\]
Here we used \(|e^{ia}-1|\le|a|\) and Cauchy–Schwarz. The random finite products converge in \(L^2\) to W by Section 2. Taking \(X\to\infty\) at fixed N and then \(N\to\infty\) therefore gives
\[
 \frac1X\sum_{n\le X}R_H(n)^\ell\longrightarrow w_\ell
\quad(\ell\in\mathbb Z),\tag{10}
\]
using the Lipschitz inequality \(|z^\ell-z'^\ell|\le|\ell||z-z'|\) on \(\mathbb T\). Fourier approximation by trigonometric polynomials yields weak natural convergence to the law of W. By partial summation the logarithmic measures converge to the same law. This pretentious part is **unconditional**. It is also consistent with the general pretentious correlation formula of Klurman (2017); we have not used any new ordinary cancellation conjecture for it.

Return to f with minimal pretentious exponent k. By Charamaras–Mountakis–Tsinas (2025), Corollary 2.9, a positive power \(f^j\) is pretentious exactly when \(k\mid j\). This follows directly from the pretentious triangle inequality and Bézout on the set of exponents with a fixed-character approximation: the gcd of two pretentious powers is pretentious, while every multiple of a pretentious power is also pretentious. For negative j, pretentiousness is preserved by conjugation. Further, when \(j\ne0\) and \(k\nmid j\), the nonpretentious \(f^j\) has a pretentious power, namely \((f^j)^k\), so Corollary 2.7 of that source gives strong aperiodicity. Tao's logarithmic two-point theorem then gives
\[
 \frac1{\log X}\sum_{n\le X}\frac{R_f(n)^j}{n}\to0
 \quad(k\nmid j). \tag{11}
\]
For these same j the reported ordinary two-point theorem of OpenAI, September 24, 2026, Theorem 1.2, gives
\[
 \frac1X\sum_{n\le X}R_f(n)^j\to0
 \quad(k\nmid j), \tag{12}
\]
**conditional on that theorem**. Its condition (1.2) is that for each fixed Dirichlet character \(\chi\), \(\inf_{|t|\le X}\mathbb D(f^j,\chi n^{it};X)\to\infty\), which follows from the stronger aperiodicity property just stated. The two original factors in the correlation are \(f^j,\overline{f^j}\), and both are uniformly nonpretentious in this case. We only use Theorem 1.2 for fixed shifts 0 and 1; Corollary 1.3 will additionally give the relative progression upgrade below.

For \(j=k\ell\) with integer \(\ell\), equation (1) gives
\[
 R_f(n)^{k\ell}
 =(1+1/n)^{is\ell}\,R_H(n)^\ell.
\]
The prefactor tends to 1 and is bounded in modulus by 1. Its deviation has ordinary and logarithmic mean zero (by the usual Cesàro and logarithmic mean properties for sequences tending to zero). Thus the limit of both ordinary and logarithmic \(k\ell\)-th moments is \(w_\ell\) by (10), unconditionally.

Combining the two cases, the limiting moments equal
\[
 \widehat\nu(j):=
 \begin{cases}
   w_{j/k},&k\mid j,\\
   0,&k\nmid j .
 \end{cases}\tag{13}
\]
These are exactly the moments of the uniform k-th-root lift of W: choose any measurable representative of its k-th root (e.g. using the principal argument), and multiply it by an independent uniformly random member of \(\mu_k\). Uniformity makes the result independent of the chosen representative. Moments not divisible by k vanish by the geometric-series sum; the others are the corresponding moments of W. As all integer moments converge, polynomial approximation on the compact circle proves the two distribution assertions of the theorem, with the ordinary limit explicitly conditional on (12).

If f has no pretentious powers, the companion's Lemma 1 common-multiple inverse argument also gives a log-Haar subsequence directly. For any fixed \(J\ge1,\eta>0\), there must be arbitrarily large X at which all the nonzero Fourier moments of orders \(1,\ldots,J\) of the logarithmic empirical measure have magnitude less than \(\eta\). Otherwise for each sufficiently large X some such moment has magnitude at least \(\eta\). Tao's inverse bound followed by raising to \(L=\operatorname{lcm}(1,\ldots,J)\) gives an all-scale bounded pretentious infimum for \(f^L\), and the fixed-character criterion (Charamaras–Mountakis–Tsinas Lemma 2.10) makes that power pretentious, contradiction. Choose an increasing diagonal sequence with \(J=l,\eta=1/l\). The moments converge to those of Haar; trigonometric approximation proves the logarithmic Haar subsequence. If the full ordinary limiting law existed, bounded continuous test functions with natural mean convergent have the same logarithmic mean limit by partial summation; it would therefore be Haar. This proves (d) without invoking an ordinary inverse theorem or claiming an ordinary subsequence result from the reported qualitative uniform theorem.

## 5. Support and the natural-density upgrade under the reported ordinary theorem

The companion already proves the support assertions of Theorem (c) unconditionally for logarithmic means: for a completely multiplicative f with a pretentious power, every target point has positive lower log recurrence unless f has a finite-order twist, and in that case precisely the roots in its image have positive lower log recurrence. To translate this to the support of the actual limiting probability \(\nu\) in (13), if I is an open neighborhood of a claimed support point, choose a smaller open neighborhood with closure contained in I. Its positive lower log occurrence proportion gives, by the upper-bound half of the Portmanteau theorem applied to the smaller closed neighborhood, a strictly positive lower bound on \(\nu(I)\). Conversely, a full finite-order twist has consecutive quotients with distance tending to zero from its finite root set, so its limiting probability lies on that set. This proves the exact support statement. Conditional on ordinary convergence, the lower-bound half of the Portmanteau theorem for open sets now already gives positive lower natural occurrence density for every open set meeting the support.

There is also a direct relative fixed-progression proof of this ordinary positivity, which supplies a concrete witness mechanism and shows why the strengthened limit is not being inferred from upper-density information. Use the companion's minimal-power split \(f_0=gF_0\) after twisting, with \(g^k=\widetilde\chi\), g finite-valued, and \(\mathbb D(F_0,1)<\infty\). This \(F_0\) is the kth-root residual from the companion, not necessarily F in (1); the notation distinguishes them. Let \(A\) be a fixed integer multiple of \(2q\). Choose N large, containing all prime divisors of A, and \(M=\mathrm{lcm}(q,\prod_{p\le N}p)\), with the CRT residue \(a\bmod M\) such that \(a\equiv1\bmod q\), \((a,M)=(Aa+1,M)=1\). On \(u=Mj+a\), every small prime is excluded from u and \(Au+1\), and
\[
 G_j=g(Au+1)\overline {g(u)}\in\mu_k .
\]
For powers \(1\le j_0<k\), \(g^{j_0}\) is strongly aperiodic by minimality and finite-valuedness, exactly as in the companion. Under the reported OpenAI Corollary 1.3 the ordinary averages of \(G_j^{j_0}\) vanish on these fixed nonproportional affine forms \(AMj+(Aa+1),Mj+a\), determinant \(-M\). The original multiplicative factors here are \(g^{j_0},\overline{g^{j_0}}\), uniformly nonpretentious, so the actual original-factor hypothesis of that corollary is satisfied. Fourier expansion on \(\mu_k\) yields
\[
 \lim_{X\to\infty} X^{-1}\#\{j\le X:G_j=1\}=1/k.
\]
The principal phases of \(F_0\) satisfy (6). Since u and \(Au+1\) have no primes \(\le N\), their entire residual phase difference is \(S_N(j)\) for these forms. The slopes have all their prime divisors at most N. Thus (9) and Markov's inequality make the upper natural proportion of j with
\(|F_0(Au+1)\overline{F_0(u)}-1|\ge\epsilon\) less than \(1/(2k)\) by choosing N sufficiently large. The chosen progression is fixed after N, and the bound in (9) is relative to its index; no dependence on the density \(1/M\) weakens the result. Intersection with \(G_j=1\) proves positive lower natural density, in j, of \(|f_0(Au+1)\overline{f_0(u)}-1|<\epsilon\). Complete multiplicativity gives \(R_{f_0}(Au)\) within \(\epsilon\) of \(\overline{f_0(A)}\) for all these j. The fixed index mapping \(n=A(Mj+a)\) transfers a lower density \(c>0\) to \(c/(AM)>0\) in n. As in the companion, when \(f_0\) has infinite order unbounded or irrational powers of its values permit choices \(A=2q\,r^\ell\) with \(\overline{f_0(A)}\) arbitrarily close to any target; for finite order the image is its full cyclic subgroup and each root can be hit exactly. The Archimedean quotient factor tends to one. This supplies the full lower ordinary density conclusion in its exact scope, separately from Portmanteau.

For finite-order h with exact order K, this result gives a particularly simple natural limiting law: equations (1)–(13) apply to h, with some k dividing K; the Archimedean twist at its minimal pretentious power is zero, as proved in the companion. The law is supported on \(\mu_K\) and no mass vanishes. Its masses are determined by finite discrete Fourier inversion using moments (13),
\[
 \Pr_{\nu}\{z\}=\frac1K\sum_{j=0}^{K-1}z^{-j}\widehat\nu(j),
 \qquad z\in\mu_K.
\]
Under the reported ordinary theorem the natural limit exists automatically, not only when imposed as a hypothesis. The companion unconditionally proved the converse: if the empirical difference law has a finite support, the function is exactly a finite-order twist. Hence conditional on the stated ordinary Elliott input, finite support of the limiting natural law is equivalent to the finite-order-twist property, with the full root masses characterized as above.

## 6. Primary inputs and priority scope

- D. Charamaras, A. Mountakis, K. Tsinas, On multiplicative recurrence along linear patterns, J. Lond. Math. Soc. 112 (2025), e70292, DOI 10.1112/jlms.70292, arXiv:2412.03504v2, Corollaries 2.6–2.7 and 2.9, Lemma 2.10. These established strong aperiodicity facts and the all-scale pretentious criterion are essential.
- T. Tao, The logarithmically averaged Chowla and Elliott conjectures for two-point correlations, Forum Math. Pi 4 (2016), e8, DOI 10.1017/fmp.2016.6, arXiv:1509.05422. Theorem 1.3 and Corollary 1.5 supply logarithmic vanishing and the quantitative inverse used in the Haar-subsequence argument.
- O. Klurman, Correlations of multiplicative functions and applications, Compositio Math. 153 (2017), 1620–1657, DOI 10.1112/S0010437X17007163, arXiv:1603.08453. Established local-product asymptotics for pretentious correlations are antecedents of Sections 2–4.
- O. Klurman and A. P. Mangerel, Rigidity theorems for multiplicative functions, Math. Ann. 372 (2018), 651–697, Theorem 1.4 and Remark 2.16. Earlier complete pointwise Kátai–Subbarao classification and positive upper recurrence for roots credited.
- I. Kátai and B. M. Phong, On a conjecture regarding multiplicative functions, Annales Univ. Sci. Budapest., Sect. Comp. 52 (2021), 187–194, DOI 10.71352/ac.52.187, Conjecture 4 (finite-density-law rigidity). The unconditional positive rigidity and literal additive counterexamples are established in the companion, not dependent on the new ordinary two-point theorem.
- Conditional enabling input: OpenAI, Ordinary two-point correlations of multiplicative functions, September 24, 2026, Theorem 1.2 and Corollary 1.3, exact uniform nonpretentiousness condition (1.2). Immutable official PDF https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf . Theorem 1.2 concerns ordinary correlations of two original factors under uniform nonpretentiousness of at least one; Corollary 1.3 explicitly extends it to fixed nonproportional affine forms. The conclusion here is conditional on that reported theorem, not a new proof of ordinary Elliott or Chowla.

The exact local-product formula for a pretentious function is classical; we provide a direct two-point proof for clarity and to specify the corrected character factors \(c_p\). The result concerns the full distribution of consecutive quotients for a function with some pretentious power, assembled via the complementary nonpretentious power cancellation and uniform root-lift mechanism. No assumption of independent integer prime factors without a finite CRT and tail justification is used. No natural full-limit claim is made in the absence of a pretentious power, and no general ordinary distribution theorem for arbitrary multiplicative functions is asserted. Independent source-priority and cold audit requested.
