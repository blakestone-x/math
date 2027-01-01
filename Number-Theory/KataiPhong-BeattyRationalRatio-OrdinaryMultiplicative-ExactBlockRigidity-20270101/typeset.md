# Ordinary multiplicative rigidity for two irrational Beatty slopes of rational ratio

Blake Stone — January 1, 2027

## Abstract

Let \(\alpha,\beta>0\) be distinct irrational numbers with rational ratio. We prove that if two ordinary multiplicative functions \(f,g:\mathbb N\to\mathbb T\) agree up to a nonzero constant along their two Beatty sequences in absolute logarithmic mean, then both are the same Archimedean twist \(n^{it}\), and the constant is forced. Unlike the preceding rational-ratio theorem for complete multiplicativity, arbitrary prime-power values are allowed. The key is an exact block-constancy rigidity theorem for ordinary multiplicative functions: if the function is logarithmically almost constant on every aligned block of a fixed integer length \(a\ge2\), it is a pure twist. The proof uses Tao's logarithmic Elliott inverse, the all-scale pretentiousness criterion, and an elementary independent-local-product argument, with an explicit analysis of all prime-power defects. Combined with the earlier irrational-ratio classification, this completes the ordinary two-function classification when both slopes are irrational.

## 1. Statements and conventions

Write \(\mathbb T=\{z\in\mathbb C:|z|=1\}\). Ordinary multiplicativity means \(f(mn)=f(m)f(n)\) for relatively prime \(m,n\), and \(f(1)=1\); it does not require \(f(p^k)=f(p)^k\).

For any bounded expression \(E(n)\), write
\[
 \langle E\rangle_X=\frac1{\log X}\sum_{1\le n\le X}\frac{E(n)}n.
\]
Finitely many indices with a zero floor are omitted. Relations in logarithmic mean are unchanged by these omissions.

**Theorem 1 (block rigidity).** Fix an integer \(a\ge2\). Suppose \(f:\mathbb N\to\mathbb T\) is multiplicative and for every \(i=1,\ldots,a-1\),
\[
 \langle |f(am+i)-f(am)|^2\rangle_X\longrightarrow0.
 \tag{1}
\]
Then \(f(n)=n^{it}\) for some real \(t\) and every \(n\ge1\).

**Theorem 2 (rational-ratio irrational slopes).** Let \(\alpha,\beta>0\) be distinct irrational numbers with \(\alpha/\beta\in\mathbb Q\). Let \(f,g:\mathbb N\to\mathbb T\) be ordinary multiplicative and let \(C\in\mathbb C\setminus\{0\}\). If
\[
 \left\langle\left|g(\lfloor\beta n\rfloor)-C f(\lfloor\alpha n\rfloor)\right|\right\rangle_X\longrightarrow0,
 \tag{2}
\]
then there exists a single \(t\in\mathbb R\) with
\[
 f(n)=g(n)=n^{it}\quad(n\ge1),\qquad C=(\beta/\alpha)^{it}.
 \tag{3}
\]
Conversely these choices satisfy (2), even pointwise with the error tending to zero.

The absolute mean condition in (2) implies \(|C|=1\) by the reverse triangle inequality, and is equivalent to its squared-error version since the errors are bounded. The rational-ratio case in the previous complete-multiplicative solution of the 2015 Kátai–Phong conjectures is [1, Theorem 1]. We remove its complete-multiplicative assumption here. The original 2015 hypotheses and the separate false literal 2023 disk/signed-log formulations are distinguished in [1,2].

## 2. Fixed pretentiousness from one block relation

For multiplicative unit functions the pretentious distance is
\[
 \mathbb D(f,\chi n^{it};X)^2=\sum_{p\le X}\frac{1-\operatorname{Re}(f(p)\overline{\chi(p)}p^{-it})}{p}.
\]
By (1) with \(i=1\), \(\langle f(am+1)\overline{f(am)}\rangle_X\to1\). In particular the modulus of the sum exceeds \(\tfrac12\log X\) for every sufficiently large \(X\).

Apply the contrapositive of Tao [3, Theorem 1.3] with the two affine forms \(am+1,am\), nonzero determinant \(-a\), functions \(f,\bar f\), \(\omega=X\), and \(\varepsilon=1/4\). That theorem explicitly covers ordinary 1-bounded multiplicative functions (no complete assumption). There is a fixed \(A\) depending on \(a,\varepsilon\) such that, for every sufficiently large \(X\), a character \(\chi_X\) of period at most \(A\) and a real \(|t_X|\le AX\) give \(\mathbb D(f,\chi_X n^{it_X};X)^2<A\), with the conjugation convention for the character immaterial. Enlarging constants covers small \(X\).

The all-scale criterion of Charamaras–Mountakis–Tsinas [4, Lemma 2.10, p.8 of v2] is precisely that bounded infimum over \(|t|\le BX\), character modulus at most fixed \(B\), for all scales \(X\). It supplies a single real \(t\) and single Dirichlet character \(\chi\) such that
\[
 \mathbb D(f,\chi n^{it};\infty)<\infty.
 \tag{4}
\]
We can replace the character by its inducing primitive character at a cost at finitely many primes. All-scale boundedness is essential; a mere subsequence of nonzero correlations would not suffice for this deduction. Equation (1) supplies the all-scale hypothesis.

## 3. Independent local ratios for pretentious functions

We include a self-contained local-product step for the affine ratios needed here. Write \(q\) for the conductor in (4), and \(\widetilde\chi\) for its completely multiplicative extension by setting \(\widetilde\chi(p)=1\) at primes dividing \(q\), and \(\widetilde\chi(p)=\chi(p)\) elsewhere. Set
\[
 F(n)=f(n)n^{-it}\overline{\widetilde\chi(n)}.
\]
Then \(F\) is ordinary multiplicative and \(\sum_p(1-\operatorname{Re}F(p))/p<\infty\).

Factor \(\chi=\prod_{p\mid q}\chi_p\) on units, where \(\chi_p\) is a unit character modulo \(p^{v_p(q)}\). For \(p\mid q\) put \(d_p=\prod_{\ell\mid q,\ell\ne p}\chi_\ell(p)^{-1}\). For a nonzero \(x\in\mathbb Z_p\) define
\[
 H_p(x)=
 \begin{cases}
 F(p^{v_p(x)})d_p^{v_p(x)}\chi_p(xp^{-v_p(x)}),&p\mid q,\\
 F(p^{v_p(x)}),&p\nmid q.
 \end{cases}\tag{5}
\]
Every \(H_p\) has modulus one, is continuous on the punctured \(p\)-adic integers, and \(H_p(1)=1\). Its restriction to the positive integers is ordinary multiplicative: for coprime integers at most one has positive \(p\)-valuation, and the unit characters are multiplicative. Also
\[
 f(n)n^{-it}=\prod_p H_p(n)\quad(n\ge1).
 \tag{6}
\]
Indeed the product of the \(F(p^{v_p(n)})\) is \(F(n)\). The product of the bad-prime unit characters differs from \(\widetilde\chi(n)\) by the cross factors \(\chi_\ell(p)^{v_p(n)}\), precisely canceled by the \(d_p\). For positive integers the nontrivial factors of (6) are finite.

Fix \(i\in\{1,\ldots,a-1\}\). Let \(U_p\) be independent Haar-uniform elements of \(\mathbb Z_p\), and set \(W_{p,i}=H_p(aU_p+i)\overline{H_p(aU_p)}\). The finitely many possible zero arguments in the \(p\)-adic domain have Haar probability zero. We show that the weak natural and logarithmic limits of the integer quotient
\[
 f(am+i)\overline{f(am)}
\]
are both the law of \(\prod_p W_{p,i}\), with the tail product defined by convergent sums of real phases.

For \(N\) exceeding primes dividing \(aq\), the finite factor products at primes \(p\le N\) have the model law in the natural limit. To see this, bound valuations at each selected prime by \(V\); then the factors are determined by congruences modulo fixed prime powers, even with character unit parts. The excluded residue probability tends to zero as \(V\to\infty\): each affine form has at most one root on \(\mathbb Z_p\) and the neighborhood of a root has probability \(O_{a,p}(p^{-V})\). The Chinese remainder theorem gives independence of finite residues upon averaging over natural \(m\); then increase \(V\). These finite product weak limits also hold in logarithmic means by partial summation.

For the infinite tail choose real phases \(\theta_{p,k}\in[-\pi,\pi]\) with \(F(p^k)=e^{i\theta_{p,k}}\), \(\theta_{p,0}=0\), and put \(\theta_p=\theta_{p,1}\). From \(1-\cos x\ge 2x^2/\pi^2\) on this interval we have \(\sum_p\theta_p^2/p<\infty\). For \(p>N\), the two random affine values \(aU_p+i,aU_p\) are individually Haar-uniform because \(p\nmid a\). Thus the local phase difference
\[
 D_{p,i}=\theta_{p,v_p(aU_p+i)}-\theta_{p,v_p(aU_p)}
\]
has mean zero and variance \(O(\theta_p^2/p+p^{-2})\), using the geometric valuation probabilities. Independent mean-zero summands with summable variances have partial sums Cauchy in \(L^2\); by the continuity of the exponential in \(L^2\) the tail products converge in \(L^2\). The limit has modulus one and is jointly measurable in the independent variables. Removing any fixed factor yields an independent residual product by this same limit construction.

For the integer averages use the same cutoff \(N\). Replacing \(F(p^k)\) for \(p>N,k\ge2\) by \(e^{ik\theta_p}\), or equivalently ignoring all higher-valuation tails outside an exceptional set, creates a natural limiting upper exceptional proportion \(O_a(\sum_{p>N}p^{-2})\). In fact for \(p>N\) each form is invertible in its leading coefficient modulo \(p^2\), and among \(1\le m\le X\) the congruence has at most \(X/p^2+1\) solutions. Only primes at most \(O_a(\sqrt X)\) occur, so the sum of the integer-rounding errors divided by \(X\) tends to zero. On the complement the real tail phase is
\[
 S_N(m)=\sum_{p>N}\theta_p(1_{p\mid am+i}-1_{p\mid am}).
 \tag{7}
\]
The upper limiting natural mean square of (7) is \(O_a(\sum_{p>N}\theta_p^2/p)\), as follows. For primes \(\le X^{1/4}\) put \(Y_p=1_{p\mid am+i}-1_{p\mid am}\). Its exact mean on residues modulo \(p\) is zero and its mean square there is at most \(2/p\). Averaging in \(m\le X\) instead changes the mean square by \(O(1/X)\). For distinct primes \(p,r\) the joint residue mean of \(Y_pY_r\) modulo \(pr\) is zero by CRT. Its empirical mean differs by \(O(1/X)\), because the expression is a sum of four indicators each supported on one residue class modulo \(pr\), and such an indicator has empirical mean \(1/(pr)+O(1/X)\). There are at most \(X^{1/2}\) ordered prime pairs in this range and phases are bounded, giving total \(o(1)\) error. For primes \(> X^{1/4}\), at most \(O_a(1)\) can divide the product of the two positive values \(am+i,am\) for each \(m\le X\), by taking logarithms of their size \(O_a(X^2)\). Cauchy–Schwarz bounds their squared contribution by a constant times the sum of \(\theta_p^2\) over those dividing either form. Its empirical expectation is at most
\[
 C_a\sum_{X^{1/4}<p\le C_a X}\theta_p^2(1/p+1/X)
 \le C'_a\sum_{p>X^{1/4}}\theta_p^2/p=o(1).
\]
This proves the needed natural mean-square tail estimate, with no interchange of an increasing prime modulus and the limit \(X\).

Together with \(|e^{ix}-1|\le |x|\), the finite-local convergence and the prime-square exceptional estimates show that the integer ratio of the products (6) tends weakly in natural mean to the independent random product. Test continuous functions first through their uniform continuity on the circle, and take \(X\to\infty\) for each fixed \(N\), followed by \(N\to\infty\). The deterministic twist factor \(((am+i)/(am))^{it}\to1\) has no effect. Finally natural weak convergence implies logarithmic weak convergence by partial summation for each bounded continuous test. This proves the stated local-product law.

The argument is the elementary affine specialization of classical pretentious local correlations (Klurman [5, Theorem 1.3]); the independent random local representation, including the character cross factors and higher-power tails, is reconstructed explicitly for this application. No ordinary Elliott theorem is assumed.

## 4. Exact local classification under block constancy

Under (1) the logarithmic limiting law for each \(i\) is the point mass at 1, by applying the nonnegative bounded test \(|z-1|^2\). By Section 3 its independent local product equals 1 almost surely. For any fixed prime \(p\), its factor \(W_{p,i}\) is independent of the residual product and each has modulus one. Taking expectation in this identity and absolute values gives \(|\mathbb EW_{p,i}|=1\); a unit-valued random variable with this property is constant almost surely. By continuity, the following quotient is constant for every \(x\in\mathbb Z_p\) with both arguments nonzero, since any nonempty open p-adic neighborhood has positive Haar mass:
\[
 H_p(ax+i)\overline{H_p(ax)}=c_{p,i}\in\mathbb T .
 \tag{8}
\]

**Primes not dividing \(a\).** With \(i=1\), \(x\mapsto ax\) is a bijection of \(\mathbb Z_p\). Thus for every positive integer \(n\), \(H_p(n+1)=c_{p,1}H_p(n)\). From \(H_p(1)=1\), we obtain \(H_p(n)=c_{p,1}^{n-1}\). Ordinary multiplicativity gives \(H_p(6)=H_p(2)H_p(3)\), whence \(c_{p,1}^{5}=c_{p,1}^3\), or \(c_{p,1}^2=1\). Since \(1+p^j\to1\) in \(\mathbb Z_p\), continuity also implies \(c_{p,1}^{p^j}\to1\). If \(p\) is odd this rules out \(-1\). Therefore the local factor is identically one on positive integers for every odd \(p\nmid a\); if \(p=2\nmid a\), the only possibilities on integers are 1 and the ordinary multiplicative parity factor \((-1)^{n-1}\).

**Primes dividing \(a\).** Write \(e=v_p(a)\ge1\). For \(k\) sufficiently large and arbitrary \(p\)-adic unit \(u\), choose \(x=p^k u/a\in\mathbb Z_p\). Then \(H_p(ax+1)=H_p(1+p^k u)=1\) by (5), because the unit belongs to the character's trivial neighborhood (or \(p\nmid q\)). Equation (8) with \(i=1\) forces
\[
 H_p(p^k u)=\overline{c_{p,1}}.
\]
Varying \(u\) shows that the unit character in (5) is trivial, if present. Consequently \(H_p(y)\) depends only on \(v_p(y)\) for nonzero \(y\in\mathbb Z_p\). Now \(H_p(ax+1)=1\) for all \(x\in\mathbb Z_p\), since \(p\mid a\). Again (8) implies that \(H_p(p^k)=\overline{c_{p,1}}\) for every \(k\ge e\). Thus
\[
 H_p(n)=H_p\big(p^{\min(v_p(n),e)}\big)\quad(n\ge1).
 \tag{9}
\]

It follows from (6), on positive integers, that \(f(n)=n^{it}h(n)\), where
\[
 h(n)=h_A(\gcd(n,a))\,s^{\,n-1},
 \qquad s\in\{1,-1\},
 \tag{10}
\]
with \(s=1\) if \(a\) is even and \(h_A\) a unit-valued function of divisors of \(a\) with \(h_A(1)=1\). Here \(h_A\) is the product of the finitely many prime-power functions (9), and the optional factor \(s^{n-1}\) is exactly the single possible parity defect when \(a\) is odd. In particular \(h\) is periodic with period dividing \(2a\).

Condition (1) and the twist ratio tending to one imply that the periodic expression \(h(am+i)\overline{h(am)}\) equals one exactly for every positive \(m\) and each \(i\): any offending residue would have positive logarithmic density. By (10), for every \(i=1,\ldots,a-1\),
\[
 h_A(\gcd(i,a))\, s^i=h_A(a).
 \tag{11}
\]
If \(a\) is odd and \(s=-1\), compare \(i=1\) and \(i=a-1\) (here \(a\ge3\)); their gcd is the same, while their parity differs. This contradicts (11). Hence \(s=1\) in all cases. Taking \(i=1\) gives \(h_A(a)=1\), and every proper divisor of \(a\) occurs as \(\gcd(i,a)\), by taking \(i\) equal to that divisor. Equation (11) shows \(h_A\equiv1\). Thus \(h\equiv1\), proving Theorem 1 including \(a=2\). No premise on the prime-power values was used beyond ordinary multiplicativity.

## 5. From the two Beatty rows to block relations

Express \(\alpha=a\gamma,\ \beta=b\gamma\), with \(\gcd(a,b)=1,\ a\ne b\) positive integers and \(\gamma>0\) irrational. For \(m=\lfloor\gamma n\rfloor\) and \(u=\{\gamma n\}\),
\[
 \lfloor\alpha n\rfloor=am+\lfloor au\rfloor,\qquad
 \lfloor\beta n\rfloor=bm+\lfloor bu\rfloor .
\]
Take any carry pair \((i,j)\) attained on a positive-length open subinterval of \(u\in(0,1)\). We claim
\[
 \langle |g(bm+j)-C f(am+i)|^2\rangle_X\to0.
 \tag{12}
\]
We explain the transfer including ordinary factors. The precise input is Frantzikinakis–Host [6, Corollary 1.4], the irrational-frequency logarithmic cancellation for products of shifted bounded multiplicative functions, with complex factors permitted. Its affine version and the nonnegative Bohr transfer were proved in [2, Section 2]: for completely multiplicative factors unify slopes by multiplying arguments by fixed integers and expand a fixed residue restriction into finitely many additive frequencies; for ordinary factors use completely multiplicative proxies with identical prime values, truncate the prime-power correction to finitely many primes and valuation levels, and expand this fixed periodic correction, then let the truncations tend to infinity. The omitted tail outside a finite prime cutoff has upper logarithmic proportion \(O(\sum_{p>N}p^{-2})\) on fixed affine forms once leading-coefficient primes are included. Finite valuation truncations have vanishing omitted density. The squared-error function is a constant plus the real part of a complex affine two-factor correlation, so its nonzero irrational Fourier frequencies have zero logarithmic mean. Equidistribution and approximation of interval indicators show that restricting to a fixed positive-length irrational Bohr interval multiplies its unrestricted logarithmic average by the interval length up to \(o(1)\).

For clarity about the inverse parameter when \(\gamma\) is larger or smaller than one, choose a point \(u_0\) in the interior of the carry interval. There is an integer \(h\ge0\) and a positive-length open interval \(J\subset(0,1)\) of values \(v=\{m/\gamma\}\) such that \(\gamma(h+1-v)\) lies in the carry interval and in \((0,1)\) on \(J\): pick \(h\) with \(h<u_0/\gamma<h+1\) and vary \(v=h+1-u_0/\gamma\) slightly (choose \(u_0\) away from the finitely many endpoints of these steps). For \(m\) with \(\{m/\gamma\}\in J\), set \(n=\lfloor m/\gamma\rfloor+1+h\). Then \(\gamma n=m+\gamma(h+1-v)\), so its integer part is \(m\) and it has precisely the desired carries. The map from these \(m\)'s to \(n\) is injective, since the recovered \(\lfloor\gamma n\rfloor\) is \(m\), and \(n\asymp_\gamma m\); its image for \(m\le X\) lies in \(n\le O_\gamma(X)\). The nonnegative squared errors in (2) therefore imply the same zero logarithmic mean for (12) restricted to \(J\). The frequency \(1/\gamma\) is irrational, so the just-stated Bohr transfer removes that restriction. This proves (12).

No two interior carry breakpoints \(i/a\) and \(j/b\) coincide, by coprimality. At each \(i/a,\ 1\le i<a\), the same second carry occurs on a short interval on both sides. The two instances of (12) on these adjacent intervals give
\[
 \langle |f(am+i)-f(am+i-1)|^2\rangle_X\to0
\]
by the squared triangle inequality, using \(|C|=1\). A finite telescoping sum gives (1) for \(f\) at block length \(a\), whenever \(a\ge2\). Interchanging the two rows gives the corresponding condition for \(g\) whenever \(b\ge2\). Thus any row whose integer multiplier is at least two is a pure twist by Theorem 1.

If both \(a,b\ge2\), write \(f(n)=n^{it},g(n)=n^{iu}\). The carry pair \((0,0)\) occurs on a nonempty interval near zero. Equation (12) there gives
\[
 \langle |b^{iu}m^{iu}-Ca^{it}m^{it}|^2\rangle_X\to0.
\]
The normalized logarithmic mean of \(m^{i(u-t)}\) tends to zero if \(u\ne t\) (by integral comparison), whereas the squared difference would then have limiting mean 2. Hence \(u=t\) and \(C=(b/a)^{it}\).

Suppose instead \(b=1\), \(a\ge2\). The same low carry pair gives \(\langle |g(m)m^{-it}-Ca^{it}|^2\rangle_X\to0\). Denote the ordinary multiplicative function on the left by \(G(m)=g(m)m^{-it}\) and the unit constant by \(L=Ca^{it}\). For any fixed positive integer \(d\), restrict \(m\) to \((m,d)=1\), a set of positive logarithmic density. The two bounded nonnegative errors \(|G(m)-L|^2\) and \(|G(dm)-L|^2\) have zero unrestricted (and hence restricted) logarithmic mean; for the latter this follows by changing variables and bounding by the full error up to \(dX\). Since \(G(dm)=G(d)G(m)\) on this coprime set, the triangle inequality forces the constant \(|G(d)L-L|^2=0\). Therefore \(G(d)=1\) for every \(d\), and \(L=1\). This gives (3). The \(a=1\) case is symmetric. The converse follows from \(\lfloor\beta n\rfloor/\lfloor\alpha n\rfloor\to\beta/\alpha\). Theorem 2 is proved.

## 6. Full both-irrational classification and prior scope

For distinct positive irrational slopes, the rational ratio case is now Theorem 2. The rationally independent case already has pure-twist rigidity [7]. For irrational ratio with \(1,\alpha,\beta\) rationally dependent, [2] gives the complete finite-defect classification: writing \(D\beta=A\alpha+B\) in primitive form with \(D>0\) and nonzero \(A,B\), both are a common twist times ordinary multiplicative periodic defects depending only on the gcd with \(|B|\), and a finite exact attainable-residue compatibility condition. Consequently no both-irrational slope case for the ordinary two-function absolute-logarithmic rigidity problem remains untreated. The case of a rational slope and an irrational slope has the separately established same-function rigidity, but no full two-function rational-base classification is asserted here.

The original 2015 Kátai–Phong Conjectures 1 and 2 concern at least one irrational slope and completely additive or subgroup hypotheses, and were proved in [1], together with the earlier cases [2,7]. The present paper strengthens the rational-ratio component from complete to ordinary multiplicativity with two genuinely different functions permitted a priori. It is not the first resolution of the original group or additive conjectures. Earlier two-point Beatty work Teräväinen–Walker [8] and the recent Goel [9] results creditably address distinct independence/correlation and irrational-ratio settings. In particular Goel's complex varying-function inverse theorem concerns the rational independence of \(1,\alpha,\beta\), not the rational-ratio dependence treated here.

References:

[1] B. Stone, *Beatty rigidity at rational ratios and the complete 2015 Kátai–Phong group and additive conjectures*, January 1, 2027. https://github.com/blakestone-x/math/tree/1a29c204e072833b15beccc95a045f7a0c44fca3/Number-Theory/KataiPhong-BeattyRationalRatio-Complete2015GroupAndAdditiveConjectures-20270101 .

[2] B. Stone, *The complete rational-affine-dependent Beatty rigidity theorem*, January 1, 2027. https://github.com/blakestone-x/math/tree/1a29c204e072833b15beccc95a045f7a0c44fca3/Number-Theory/KataiPhong-BeattyRigidity-AllRationalAffineDependence-FullCorrectedIrrationalRatioConjecture-20270101 .

[3] T. Tao, *The logarithmically averaged Chowla and Elliott conjectures for two-point correlations*, arXiv:1509.05422, Theorem 1.3, p.5. https://arxiv.org/pdf/1509.05422 .

[4] D. Charamaras, A. Mountakis and K. Tsinas, *On multiplicative recurrence along linear patterns*, arXiv:2412.03504v2, Lemma 2.10 p.8. J. Lond. Math. Soc. 112 (2025), e70292. https://arxiv.org/pdf/2412.03504v2 .

[5] O. Klurman, *Correlations of multiplicative functions and applications*, Compositio Math. 153 (2017), 1622–1657, arXiv:1603.08453v1, Theorem 1.3 and Proposition 5.5. https://arxiv.org/pdf/1603.08453v1 .

[6] N. Frantzikinakis and B. Host, *Logarithmic averages of multiplicative functions and applications*, arXiv:1804.08556v3, Corollary 1.4. https://arxiv.org/pdf/1804.08556v3 .

[7] B. Stone, *Beatty rigidity for arbitrary irrational slopes over a rational base and independent slopes*, January 1, 2027. https://github.com/blakestone-x/math/tree/2bb1bddf6b90e76c65f569c5191a65d9f16e8638/Number-Theory/KataiPhong-BeattyRigidity-AllIrrationalRationalBase-IndependentSlopes-20270101 .

[8] J. Teräväinen and A. Walker, *On a Bohr set analogue of Chowla's conjecture*, Math. Z. (2025), DOI10.1007/s00209-025-03770-2. https://link.springer.com/article/10.1007/s00209-025-03770-2 .

[9] D. Goel, Hexagon 2612.03286v3, Theorem 1.4 (complex inverse on independent slopes); 2612.02548v1 ordinary real correlations. https://hexagonmath.org/pdf/2612.03286v3 and https://hexagonmath.org/pdf/2612.02548v1 .

The 2015 source is I. Kátai and B. M. Phong, *Some unsolved problems on arithmetical functions*, Annales Univ. Sci. Budapest., Sect. Comp. 44 (2015), 233–235, https://ac.inf.elte.hu/Vol_044_2015/233_44.pdf . The 2023 source is I. Kátai, *Some old and new problems on arithmetical functions*, Annales Univ. Sci. Budapest., Sect. Comp. 55 (2023), 133–150, DOI10.71352/ac.55.133, §9 Conjecture 7. Both exact source formulations are treated in [1,2].

Targeted recent/historical exact searches on ordinary multiplicative rational-ratio Beatty rigidity found [1,2,7], Teräväinen–Walker and Goel's distinct correlation scopes, and general pretentious antecedents, but no exact block-rigidity theorem or ordinary rational-ratio classification. Independent current and mathematical audits are requested.
