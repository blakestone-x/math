# Squarefree almost-prime polynomial values without the cubic restriction

## The Booker–Browning and Franze–Kao degree gaps, and uniform short intervals for moving coefficient families

### Abstract

Conditional on the reported moving-binary-form inequality, we remove the degree-at-most-three restriction in the squarefree almost-prime theorems of Booker–Browning (2016) and in the explicitly stated squarefree limitation of Franze–Kao (2020) at prime arguments. All their previously established almost-prime bounds are retained, not recalculated. In particular, their weighted-sieve bounds for an arbitrary irreducible degree now hold with distinct prime factors. We also prove a uniform version for separable integral polynomials of bounded total degree whose coefficient heights grow as a sufficiently small power of the argument scale. Every interval of prescribed positive-power length contains quantitatively many squarefree polynomial values with a bounded number of prime factors; the analogous prime-argument result holds down to lengths \(X^{1/2+\beta}\) under Dirichlet GRH. The new moving-family result avoids uniform number-field Chebotarev by using a crude dimension bound from the degree itself. The crucial ingredient is a power-saving large-square-divisor estimate, credited to the fixed-polynomial shifted-product method of Pouly and its height-uniform extension in our earlier companion. No generic weighted-sieve improvement is claimed.

## 1. Historical question and conditional input

The 2016 paper of A. R. Booker and T. D. Browning, *Square-free values of reducible polynomials* [1, actual Theorem 1.1], proves
\[
 \#\{n\le x:\ \Omega(H(n))\le r,\ H(n)\text{ squarefree}\}
 \gg_H \frac{x}{(\log x)^\kappa}
 \tag{1}
\]
for a squarefree polynomial \(H\in\mathbb Z[T]\), with \(\kappa\) irreducible factors, no fixed prime divisor, and all irreducible factor degrees at most three. Here and below squarefree means nonzero and not divisible by any prime square, and \(\Omega(v)=\Omega(|v|)\) counts prime factors with multiplicity. Their §1, Eq. (1.1), isolates the degree restriction in the power-saving estimate for arguments having a large prime-square divisor; it does not occur in the rough almost-prime lower bound of their §3.

For prime arguments, C. S. Franze and P. H. Kao [2, actual Theorem 1 and §9] prove almost-prime bounds for the product of \(g\) distinct irreducible factors, each of degree \(k\), under a local condition on unit residue classes. Their concluding remarks explicitly note that squarefree almost-prime values are supplied by Booker–Browning only when the factor degrees are at most three. Thus removing this cubic restriction is a concrete historical question common to the two papers. The fixed-polynomial squarefree density without the almost-prime requirement was already obtained conditionally by Granville [3], and at prime arguments by Pasten [4]; we do not claim either result as new.

The new arithmetic input is the following rational specialization of the uniform moving-binary-form theorem reported by OpenAI [5, Theorem B, p.2]. For fixed \(d\ge3\) and \(\eta>0\), every primitive squarefree integral binary form \(F\) of degree \(d\), and \(n\ge2\) with \(F(n,1)\ne0\), satisfies
\[
 (d-2-\eta)\log n\le
 \log\operatorname{rad}(F(n,1))
       +C_{d,\eta}(1+\log H(F)),
 \tag{MB}
\]
where \(H(F)\) is maximum coefficient height. We assume (MB) throughout. The foundational reported claim is not independently proved here.

Only the following previously established consequence of (MB) is needed. Fix \(D\ge1\) and \(\xi>0\). There exist \(\theta_0,\delta_0>0\) such that whenever \(X\) is sufficiently large, \(H\in\mathbb Z[T]\) is primitive separable with \(1\le\deg H\le D\), coefficient height at most \(X^{\theta_0}\), and \(I\subset[X/2,3X]\) is an interval of length \(U\ge X^\beta\), one has, after reducing \(\delta_0\le\beta\),
\[
 \#\{n\in I\cap\mathbb Z: H(n)\ne0,\
    B^2\mid H(n)\text{ for some integer }B>X^\xi\}
 \ll_{D,\xi} U X^{-\delta_0}.
 \tag{2}
\]
This is the exact height-uniform spacing lemma of our earlier companion [6, Lemma 2]; that paper proves it by selecting sufficiently many separated shifts with no common roots, applying (MB) to their homogenized product times \(Y\), and comparing the product of large square divisors with the powerful quotient \(H/\operatorname{rad}H\). It explicitly credits the fixed-polynomial multi-shift argument of Pouly [7, Appendix A.4 Proposition A.4], and the earlier pair-shift work of Murty–Pasten [8, §6]. Formula (2) is imported with that attribution, not rediscovered. The use of an arbitrary large integer square divisor is stronger than needed for the present transfer, which only asks for a prime square.

## 2. Transfer principle

For an integer \(v\ne0\), write \(P^-(v)\) for the least prime factor of \(|v|\), with \(P^-(\pm1)=\infty\). For each \(X\), let \(H\) satisfy the hypotheses of (2), and let \(S_X\subset I\cap\mathbb Z\) be any collection of distinct arguments with \(H(n)\ne0\) and \(P^-(H(n))>X^\xi\). The selection of \(S_X\) may impose arbitrary further restrictions on the argument or the value. Then
\[
 \#\{n\in S_X:H(n)\text{ squarefree}\}
 =|S_X|+O_{D,\xi}(U X^{-\delta_0}).
 \tag{3}
\]
Indeed every failed squarefree test has a prime divisor \(p>X^\xi\) whose square divides \(H(n)\), hence is counted on the left of (2). No independence between roughness, the other selection conditions, and the squarefree tests is asserted or needed.

In particular, any existing rough almost-prime lower bound \(|S_X|\gg U/(\log X)^C\) for fixed \(C\) survives with the identical bound on \(\Omega(H(n))\). For fixed \(H\), the same assertion on \([1,x]\) follows by discarding \(n\le\sqrt x\), subdividing the remainder into dyadic intervals with scales \(X\le x\), and noting that a square divisor greater than \(x^\xi\) is greater than \(X^\xi\). This gives a total error \(O_H(x^{1-\delta})\) for some \(\delta>0\), after decreasing the exponent to at most \(1/2\). A fixed bound on the polynomial's roots excludes \(H(n)=0\) at all sufficiently large arguments.

This simple transfer is important because a mere \(o(x)\) squarefree exceptional estimate is insufficient for the classical weighted-sieve lower bound of order \(x/(\log x)^C\). The actual power saving in (2) is exactly the quantitative input required.

## 3. Two historical degree gaps

### Theorem 1 (integer arguments: unrestricted irreducible degrees)

Assume (MB). Let \(H\) be a nonconstant separable integral polynomial, degree \(h\), with \(\kappa\) irreducible factors in \(\mathbb Q[T]\), and no fixed prime divisor. Then (1) holds for every \(r\) supplied by the rough almost-prime sieve of Booker–Browning [1, §3], with no restriction on the degrees of the individual irreducible factors. In particular, for \(\kappa=1\) and \(h\ge1\), the admissible choice \(r=h+1\) is valid, and the stronger \(r=h\) for \(h\le2\) is retained wherever the previously established rough bound applies.

For \(\kappa\ge2\) let \(f_\kappa,F_\kappa\) denote their lower and upper DHR sifting functions and \(\beta_\kappa\) the sifting limit. For each choice \(w>0\), \(v>w+1\), \(v>\beta_\kappa\) for which the DHR bound of [1, Eq. (3.1)] is applicable, its admissible integer \(r\) is retained. Explicitly the threshold in the source is
\[
 R(v,w)=\frac{hv}{v-w}
  +\frac{\kappa}{f_\kappa(v)}
     \int_w^{v-1}F_\kappa(u)
      \left(\frac1{v-u}-\frac1{v-w}\right)\,du .
 \tag{4}
\]
The source uses \(r\ge\lfloor R(v,w)\rfloor\); the result here transfers exactly its established choices and does not require reoptimizing or independently certifying numerical table entries.

**Proof.** The no-fixed-prime-divisor hypothesis implies \(H\) is primitive. In [1, actual §3, display immediately before Theorem 3.1 and its final concluding paragraph], the DHR argument produces for every such \(r\) and fixed \(v>1\)
\[
 \#\{n\le x:\Omega(H(n))\le r,\ (H(n),P(x^{1/v}))=1\}
   \gg_H x/(\log x)^\kappa ,
 \tag{5}
\]
with \(P(z)\) the product of primes up to \(z\). This step in their proof uses the sieve dimension and degree \(h\), not the largest irreducible factor degree; their introductory discussion and §4 explicitly impose degree at most three only to prove the large-prime-square estimate. Use (3) on (5) with \(\xi=1/(2v)\). The error is \(O_H(x^{1-\delta})=o(x/(\log x)^\kappa)\). All original choices of \(r\) therefore remain valid. \(\square\)

Booker–Browning explain at the end of their §1 that they actually computed their DHR threshold for every \(1\le\kappa\le h\le50\), while Table 1 in the paper records the degree-limited cases. The present implication makes the previously excluded degree combinations eligible conditional on (MB), retaining the source's proven rough-sieve parameters. It does not assert that these numerical bounds are minimal, or independently repeat the source's computational certification.

### Theorem 2 (prime arguments: unrestricted irreducible degrees)

Assume (MB). Let \(H=\prod_{i=1}^g H_i\) be a product of distinct irreducible integral polynomials each of degree \(k\), satisfying
\[
 \#\{u\bmod\ell:(u,\ell)=1,\ H(u)\equiv0\bmod\ell\}<\ell-1
       \qquad\text{for every prime }\ell .
 \tag{6}
\]
Then every \(r\) established by the rough almost-prime sieve of Franze–Kao [2] satisfies
\[
 \#\{p\in(x,2x]:p\text{ prime},\
         H(p)\text{ squarefree},\ \Omega(H(p))\le r\}
       \gg_H x/(\log x)^{g+1}.
 \tag{7}
\]
There is no restriction \(k\le3\). For \(g\ge2\), (7) retains their asymptotic admissible bound from Theorem 1:
\[
 r=gk+c_1g^{3/2}k^{1/2}+c_2g^2+O(g\log(gk))
 \tag{8}
\]
in the source's stated sufficiently-large-\(k\) regime, and every proven admissible finite table value. In the case \(g=1\), the one-factor bounds of Irving [9] and Kao [10] that arise from their displayed rough lower counts are likewise retained. For example the large-degree admissible \(k+O(\log k)\) bound of Irving survives with distinct prime factors.

This is conditional on (MB) only, not on GRH: the underlying prime sieve uses classical unconditional Bombieri–Vinogradov, and no additional prime progression estimate is needed in the transfer.

**Proof.** Condition (6) implies the content is 1, since otherwise every unit class modulo a content prime would be a root. The source's actual §5 Lemma 5.1 establishes the lower bound through the weighted sum \(W(\mathcal A)\) over elements simultaneously satisfying \((n,P(z))=1\), \(\Omega(n)\le r\), for \(z=X_0^{1/v}\), \(X_0\asymp x/\log x\) and fixed \(v>1\). In §6–8 the required weighted lower bound is proved, with the parameters yielding Theorem 1. Thus the source's proof actually provides
\[
 \#\{p\in(x,2x]:\Omega(H(p))\le r,\
                (H(p),P(X_0^{1/v}))=1\}
       \gg_H x/(\log x)^{g+1}.
 \tag{9}
\]
See especially the final inequality in the proof of Lemma 5.1 (the roughness constraint is still present), as well as §9 for the earlier degree-three limitation of the squarefree extension. Since \(X_0^{1/v}>x^{1/(2v)}\) for sufficiently large \(x\), use (3) in the interval \((x,2x]\), for example with \(\xi=1/(3v)\). This removes \(O_H(x^{1-\delta})\) arguments and leaves (7).

For \(g=1\), Irving's actual Lemma 3.1 [9] starts with \(z=N^\alpha\) for fixed \(\alpha>0\) and a weighted lower bound (8), in the source's notation. Its proof explicitly retains \((n,P(z))=1\) when counting elements with \(\Omega(n)\le r\); it discards only a negligible number with a repeated prime divisor between \(z\) and the upper weight cutoff. Kao's analogous proof [10, §3, displayed conditions (10) and following square-divisor estimate] likewise retains roughness while allowing potentially repeated larger prime factors. Formula (3) removes the latter at a power-saving cost. Thus the already-established quantitative almost-prime lower bounds in these proofs become squarefree without changing \(r\). The trivial factor \(H(T)=\pm T\) at prime arguments already gives squarefree primes; no special improvement is claimed there. \(\square\)

Franze–Kao §9 also notes that their ordinary almost-prime sieve extends to factors of unequal degree. The transfer (3) applies whenever that extended rough lower bound is proved. We do not need to reprove its numerical parameters here, and the explicit statement (8) is only for equal degree as in the source.

## 4. Uniform short intervals with moving coefficients

The historical statements above involve fixed polynomials. We now establish a distinct quantitative extension, not just a transfer of a fixed sieve result.

### Theorem 3

Fix an integer \(D\ge1\) and real \(0<\beta<1\). There exist \(\theta>0\), \(\delta>0\), an integer \(R=R(D,\beta)\), and \(c>0\), depending only on the displayed fixed parameters and (MB), with the following property. Let \(X\) be sufficiently large and let \(H\in\mathbb Z[T]\) be a primitive separable polynomial with \(1\le\deg H\le D\), coefficient height \(\le X^\theta\), and no fixed prime divisor. Let \(I\subset[X/2,3X]\) be any interval of length \(U\ge X^\beta\). Then
\[
 \#\{n\in I\cap\mathbb Z:\ H(n)\text{ squarefree},\
                         \Omega(H(n))\le R\}
       \ \ge\ c U/(\log X)^D .
 \tag{10}
\]
In addition, the same statement counts only arguments with every prime factor of \(H(n)\) larger than \(X^{\beta/(2s_D)}\) up to replacing a strict bound at the endpoint by a weak bound, where \(s_D>\beta_D\) is any fixed real with \(f_D(s_D)>0\). One valid choice is
\[
 R=\left\lceil 2s_D(D+1)/\beta\right\rceil .
 \tag{11}
\]

If \(0<\beta<1/2\) and GRH holds for Dirichlet \(L\)-functions, replace the no-fixed-prime-divisor hypothesis by the unit-class condition (6), and require \(U\ge X^{1/2+\beta}\). Then with possibly decreased \(\theta,\delta,c\) and with the same choice (11),
\[
 \#\{p\in I:p\text{ prime},\ H(p)\text{ squarefree},\
                                   \Omega(H(p))\le R\}
       \ \ge\ c U/(\log X)^{D+1} .
 \tag{12}
\]
The coefficient family may change arbitrarily with \(X\); no fixed splitting field, fixed irreducible-factor pattern, or lower bound on a moving discriminant is required. The constants and threshold are independent of the chosen polynomial and interval. The bound \(R\) is sufficient, not an optimized almost-prime constant.

### Proof

For integer arguments define \(\rho(\ell)=\#\{u\bmod\ell:H(u)=0\bmod\ell\}\); for prime arguments use \(\rho_1(\ell)=\#\{u\bmod\ell:(u,\ell)=1,H(u)=0\bmod\ell\}\). Primitive means the reduction modulo every prime is a nonzero polynomial of degree at most \(D\); hence \(\rho(\ell),\rho_1(\ell)\le D\), even at bad discriminant primes and with arbitrary coefficient growth. Define the multiplicative local density on squarefree moduli by
\[
 g(\ell)=\rho(\ell)/\ell
 \quad\hbox{or}\quad
 g(\ell)=\rho_1(\ell)/(\ell-1),
 \qquad
 g(d)=\prod_{\ell\mid d}g(\ell).
 \tag{13}
\]
The required local hypotheses mean \(0\le g(\ell)<1\) for all primes. For \(\ell>2D+2\), both densities satisfy \(g(\ell)\le D/(\ell-1)<1/2\). For the finitely many smaller primes, their integrality implies \(1-g(\ell)\ge1/\ell\). In particular the sieve-dimension inequality holds uniformly:
\[
 \prod_{w\le\ell<z}(1-g(\ell))^{-1}
 \le \left(\frac{\log z}{\log w}\right)^D
                    \left(1+\frac{C_D}{\log w}\right)
 \qquad(2\le w\le z),
 \tag{14}
\]
and
\[
 V(z):=\prod_{\ell<z}(1-g(\ell))
       \gg_D(\log z)^{-D}.
 \tag{15}
\]
To verify (14), for \(w>2D+2\) take logarithms and bound
\(-\log(1-g(\ell))\le D/\ell+O_D(\ell^{-2})\). The classical Mertens estimate for \(\sum_{\ell\le z}1/\ell\) with error \(O(1/\log z)\) gives
\(D\log(\log z/\log w)+O_D(1/\log w)\), and exponentiation proves (14). For \(w\le2D+2\), use the fixed finite product bound and choose \(C_D\) larger to cover this range. The same argument from \(w=2\) gives (15). This uses only a dimension *upper bound* \(D\), not an irreducible-factor-count asymptotic requiring a splitting field uniform in \(H\).

Set \(Q=X^{\beta/2}\), \(z=X^{\beta/(2s_D)}\), where \(s_D>\beta_D\) is fixed. The classical lower-bound DHR sieve [11, Theorem 9.1; [2] actual Eq. (20)] applied with (14) and these parameters gives
\[
 S(\mathcal A,z)\ge
 M\,V(z)\left(f_D(s_D)-O_D
     \left(\frac{(\log\log Q)^2}{(\log Q)^{1/(2D+2)}}\right)\right)
       -2\sum_{\substack{d<Q\\d\mid P(z)}}4^{\omega(d)}|r_d|.
 \tag{16}
\]
Here \(\mathcal A\) is the sequence of values \(H(n)\) at the arguments in question, with multiplicities indexed by the distinct arguments; \(S\) is the number whose values are divisible by no prime below \(z\); \(\#\{a\in\mathcal A:d\mid a\}=M g(d)+r_d\); and the underlying theorem requires (14). One may also take a larger \(s_D\) and use the equivalent fundamental-lemma lower bound. Its constants in (16) depend on \(D\) and the constant \(C_D\) of (14), both uniform. No weighted-sieve optimization is needed for Theorem 3.

For integer arguments take \(M=U\). CRT counts exactly \(\rho(d)=\prod_{\ell\mid d}\rho(\ell)\) root classes, so \(|r_d|\le C\rho(d)\le C D^{\omega(d)}\). Thus the remainder sum in (16) is \(O_{D,\varepsilon}(Q^{1+\varepsilon})\) for any fixed \(\varepsilon>0\), using \(A^{\omega(d)}\ll_{A,\varepsilon} d^\varepsilon\) for fixed \(A\). Choosing \(\varepsilon\) sufficiently small gives \(O(X^{3\beta/4})\), which is \(o(U/(\log X)^D)\) uniformly. Because \(f_D(s_D)>0\), equations (15)–(16) give, for a fixed constant \(c_D>0\),
\[
 S(\mathcal A,z)\ge c_D U/(\log X)^D .
 \tag{17}
\]

For prime arguments let \(M=\operatorname{Li}(\sup I)-\operatorname{Li}(\inf I)\asymp U/\log X\). Under Dirichlet GRH the standard uniform progression estimate, differenced at the two endpoints of \(I\), is
\[
 \#\{p\in I:p\equiv a\bmod d\}
  =M/\varphi(d)+O(\sqrt X\,\log^2(Xd)),
 \qquad (a,d)=1.
 \tag{18}
\]
As \(d<Q<X/2\) for large \(X\), each prime argument in \(I\) is coprime to \(d\). Therefore the CRT root-class count gives \(r_d=O(\sqrt X\,D^{\omega(d)}\log^2(Xd))\). The weighted remainder is
\(O_{D,\varepsilon}(\sqrt X\,Q^{1+\varepsilon}\log^2 X)\), which is \(O(X^{1/2+3\beta/4}\log^2 X)\) for sufficiently small \(\varepsilon\), and thus \(o(U/(\log X)^{D+1})\) because \(U\ge X^{1/2+\beta}\). Equations (15)–(16) now give \(S(\mathcal A,z)\ge c_D U/(\log X)^{D+1}\) uniformly.

In both cases reduce \(\theta\le1/4\). The Cauchy root bound \(1+H(H)\) shows that \(H(n)\ne0\) for all \(n\in I\) at large \(X\). Also \(|H(n)|\le(D+1)X^\theta(3X)^D\le X^{D+1}\) for all sufficiently large \(X\). Every rough value counted above therefore has
\[
 \Omega(H(n))\le \log|H(n)|/\log z
                   \le 2s_D(D+1)/\beta ,
 \tag{19}
\]
with the same inequality trivially for \(H(n)=\pm1\). Whether the endpoint prime \(z\), if prime, is excluded by the chosen convention for \(P(z)\) is immaterial: the remaining possible prime factors are at least \(z\).

Now choose \(\xi=\beta/(4s_D)\), so any prime factor at least \(z\) is strictly greater than \(X^\xi\). Reduce \(\theta\) to the permitted exponent in (2), and \(\delta_0\) if necessary to at most \(\beta\). The total number of these rough values which are not squarefree is \(O(U X^{-\delta_0})\) by (3). This is \(o(U/(\log X)^{D+1})\), uniformly, in both cases. Subtract it from the respective rough lower bound, and use (19). This proves (10)–(12). \(\square\)

Theorem 3 can be applied to a moving product of separable polynomials having no shared roots, using the total degree and bounding the product coefficient height accordingly. When the product is squarefree, every individual value is squarefree and their prime supports are pairwise disjoint. Thus the result also gives a simultaneous rough squarefree almost-prime family statement with a bound on the sum of all prime-factor counts. The no-fixed-prime-divisor local condition must be checked on the whole product, not just the individual factors.

## 5. Sources and priority scope

[1] A. R. Booker and T. D. Browning, *Square-free values of reducible polynomials*, Discrete Analysis 2016:8, 1–18, DOI 10.19086/da.732. Actual arXiv:1511.00601v2, https://arxiv.org/pdf/1511.00601v2 . §1 Theorem 1.1 and Eq. (1.1), §3 unrestricted-degree DHR rough bound and Eq. (3.1), §4 degree-limited large-square estimates, and §5 numerical sieve parameters are direct precedents. All their sieve bounds are their work, not recomputed here.

[2] C. S. Franze and P. H. Kao, *Almost-prime values of reducible polynomials at prime arguments*, J. Number Theory 210 (2020), 292–312, DOI 10.1016/j.jnt.2019.09.013. Actual arXiv:1812.11280v1, https://arxiv.org/pdf/1812.11280v1 ; Theorem 1, §5 Lemma 5.1, Eq. (20), and §9 explicit degree-three limitation of squarefree extension. Publisher article text confirms the concluding remark. All almost-prime constants in this paper are credited to their authors.

[3] A. Granville, *ABC allows us to count squarefrees*, Int. Math. Res. Not. 19 (1998), 991–1009. Fixed-polynomial squarefree density conditional on abc.

[4] H. Pasten, *The abc conjecture, arithmetic progressions of primes and squarefree values of polynomials at prime arguments*, Int. J. Number Theory (2014), Theorem 1.1, https://people.math.harvard.edu/~hpasten/preprints/SqfPrimIJNT.pdf . Fixed-polynomial squarefree prime-argument density conditional on number-field abc.

[5] OpenAI, *The abc conjecture*, December 11, 2026, Theorem B p.2, https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-abc-conjecture-December-11-2026/paper.pdf . Conditional reported moving-binary-form inequality (MB).

[6] B. Stone, *Power-saving local density for moving families of power-free polynomial values* (2027), height-uniform large-square-divisor spacing Lemma 2; companion note. This provides (2), including uniformity in the moving coefficients.

[7] B. Pouly, *Growing moments and sample paths of random multiplicative functions at polynomial values*, Hexagon 2612.02115v1, https://hexagonmath.org/pdf/2612.02115v1 , Appendix A.4 Proposition A.4. Exact fixed-polynomial multi-shift spacing under (MB), and consequently already the fixed-polynomial large-square power saving used by (3).

[8] M. Ram Murty and H. Pasten, *Counting squarefree values of polynomials with error term*, Int. J. Number Theory 10 (2014), 1743–1760, DOI 10.1142/S1793042114500535, §6 pair-shift argument, https://people.math.harvard.edu/~hpasten/preprints/SqfErrIJNT.pdf .

[9] A. J. Irving, *Almost-prime values of polynomials at prime arguments*, Bull. Lond. Math. Soc. 47 (2015), 593–606, DOI 10.1112/blms/bdv035; actual arXiv:1410.3333, https://arxiv.org/pdf/1410.3333 , Theorem 1.1 and Lemma 3.1. Existing almost-prime bound.

[10] P.-H. Kao, *Almost-prime polynomials at prime arguments*, J. Number Theory 184 (2018), 85–106, DOI 10.1016/j.jnt.2017.08.011; actual arXiv:1606.03505, https://arxiv.org/pdf/1606.03505 , §3 rough weighted-sieve proof.

[11] H. G. Diamond and H. Halberstam, *A higher-dimensional sieve method*, Cambridge Tracts in Mathematics 177 (2008), Theorem 9.1, lower-bound sieve and sifting functions. The exact lower bound used in (16) is also quoted in the actual Franze–Kao [2, §4 Eq. (20)].

Theorems 1 and 2 are direct named historical corollaries of the new moving-form arithmetic input together with established sieve technology, explicitly crediting Pouly's fixed-polynomial spacing as the main quantitative bridge. Theorem 3 is the new uniform moving-coefficient short-interval statement. The separate issue of optimal almost-prime constants for moving polynomial families is not addressed. The paper neither proves prime values of irreducible polynomials nor claims an unconditional high-degree squarefree almost-prime theorem. Current targeted primary, historical, own-repository, raw WRS and raw AIRR searches did not locate an identical full joint uniform statement; this is a scoped priority assessment, not an exhaustive priority guarantee.
