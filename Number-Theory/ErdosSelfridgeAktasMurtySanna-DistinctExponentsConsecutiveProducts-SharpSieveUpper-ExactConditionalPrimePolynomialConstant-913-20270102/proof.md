# Distinct prime-factor exponents in consecutive products: a two-logarithm sieve upper bound and exact conditional asymptotic

January 2, 2027. Candidate for independent proof audit. We prove an unconditional upper bound for the counting function in Erdős Problem 913 of order \(\sqrt X/\log^2 X\), and the matching asymptotic with a positive explicit convergent constant under the stated ordinary Bateman–Horn conjecture. Infinitude remains open unconditionally.

## 1. Problem, statements, and actual antecedents

Let
\[
 S(X)=\#\{1\le n\le X:\text{all positive prime exponents of }n(n+1)
                                      \text{ are distinct}\}.
\]
Erdős, *Miscellaneous problems in number theory*, Congr. Numer. 34 (1982), 25–45, p.28, https://www.renyi.hu/~p_erdos/1982-08.pdf, asks for infinitely many such n. He anticipates three-exponent examples through a prime quadratic at prime arguments; his printed plus sign yields a local obstruction modulo 3 except the single prime 3, while the standard minus-sign version \(8p^2-1\) is the familiar sufficient family. The original infinitude is not claimed here. The July 28, 2026 working report at https://www.erdosproblemaday.com/report/913, §2 Lemmas 2.1–2.3 and Proposition 2.4, already records the exact powerful-neighbor reduction and unconditional \(S(X)=O(\sqrt X)\), and §6 explicitly records the sufficient conditional family \(8p^2-1\). We credit all of those facts and do not claim the first powerful-number reduction or conditional infinitude. The special-number average results of Aktaş–Murty, *On the number of special numbers*, Proc. Indian Acad. Sci. (Math. Sci.) 127 (2017), 423–430, DOI 10.1007/s12044-016-0326-z, and Sanna, *On the number of distinct exponents in the prime factorization of an integer*, arXiv:1902.09224, concern ambient special integers, not our consecutive product. Sanna's 2022 *On the exponents in the factorizations of r consecutive numbers*, Quaest. Math. 45, 1221–1228, DOI 10.2989/16073606.2021.1938277, treats individual numbers' prescribed counts of distinct exponent values, not their disjointness in the consecutive product.

**Theorem 1.** Unconditionally,
\[
                       S(X)\ll \frac{\sqrt X}{(\log X)^2}
                        \quad(X\to\infty).
\tag{1}
\]
The proof gives a possibly ineffective absolute constant, because Siegel's classical lower bound for real Dirichlet L-values is used. This improves the earlier powerful-neighbor upper bound by two logarithms.

We next state the precise conditional constant. Call an integer \(a\) **3-full** if every prime exponent is at least 3, including \(a=1\). Let \(\mathcal A\) consist of ordered pairs of 3-full positive integers \((a,b)\) with \(\gcd(a,b)=1\) and such that the positive prime exponent multiset of \(ab\) is pairwise distinct. Thus all these exponents are at least 3, and neither the eventual exponent 1 nor exponent 2 is included. For each such pair, sign \(\varepsilon\in\{-1,1\}\), and integer \(r\in[0,b-1]\) with
\[
                        ar^2+\varepsilon\equiv0\pmod b,
\tag{2}
\]
form the integral polynomials
\[
 f_{a,b,r,\varepsilon}(u)=r+bu,\qquad
 g_{a,b,r,\varepsilon}(u)
 =ab u^2+2ar u+(ar^2+\varepsilon)/b .
\tag{3}
\]
Omit the sign \(\varepsilon=-1\) when a is a square. For remaining tuples these polynomials are irreducible over \(\mathbb Q\), and have positive leading coefficients. For each prime \(\ell\), let \(R_\ell\) be the number of residue classes u modulo \(\ell\) on which the product of the two polynomials in (3) vanishes. Define their usual Bateman–Horn singular series
\[
 {\mathfrak S}(a,b,r,\varepsilon)=
       \prod_{\ell\ {\rm prime}}
       \frac{1-R_\ell/\ell}{(1-1/\ell)^2}.
\tag{4}
\]
It is zero when a prime covers all classes. Otherwise the product is taken in increasing prime order; its convergence to a positive number follows also from the local computation in §4 below. Put
\[
 \mathscr C
 =2\sum_{(a,b)\in\mathcal A}
       \ \sum_{\substack{\varepsilon\in\{-1,1\}\\
                 \varepsilon=-1\text{ omitted when }a\text{ square}}}
       \ \sum_{\substack{0\le r<b\\ ar^2+\varepsilon\equiv0\bmod b}}
       \frac{\mathfrak S(a,b,r,\varepsilon)}{b\sqrt a}.
\tag{5}
\]

**Theorem 2.** The constant \(\mathscr C\) in (5) converges absolutely and is strictly positive, unconditionally. If the ordinary Bateman–Horn conjecture holds for each fixed admissible pair of polynomials (3), then
\[
                         S(X)\sim \mathscr C\,\frac{\sqrt X}{(\log X)^2}.
\tag{6}
\]
No uniform Bateman–Horn estimate in a or b is assumed. The upper bounds used to justify summation and tail removal are unconditional. In particular conditional (6) is stronger than merely invoking the conjecture for the known single quadratic family. Nothing in the present paper establishes the infinitude or an asymptotic lower bound unconditionally.

## 2. Exact signature reduction and coarse tails

Because \(n,n+1\) are coprime, their prime exponent multisets concatenate without identifying primes. In a valid product at most one prime can have exponent 1 and at most one exponent 2. If neither neighbor is divisible by any exponent-1 prime, both are powerful (all exponents at least 2), and at least one is 3-full because at most one exponent equals 2. If one exponent 1 occurs, exactly one neighbor is of the form bq, q prime with exponent 1, the other being powerful. Unless this other, powerful neighbor has an exponent-2 prime, it is 3-full. Hence the solutions outside the following main structural case are bounded by twice the number of 3-full integers at most \(X+1\), with no need to impose other restrictions.

The main case has exactly one unique powerful neighbor \(U=a p^2\), where p prime occurs with exponent exactly 2 and \(p\nmid a\), and the other neighbor \(V=bq\) has q prime occurring to exponent exactly 1, \(q\nmid b\). All primes in a,b have exponent at least 3 and pairwise distinct across a,b, i.e. \((a,b)\in\mathcal A\). The equation is
\[
                         bq=a p^2+\varepsilon,\qquad\varepsilon=\pm1.
\tag{7}
\]
Also \(1\le U,V\le X+1\) and \(p,q\) are positive primes. Conversely given these equations, signature conditions and exact exponents \(p\nmid a,\ q\nmid b\), the neighbors are coprime and all exponents distinct, so give a valid n provided \(\min(U,V)\le X\). The triple \(a,b,\varepsilon\) and primes \(p,q\) are unique for any solution in this main case: the square exponent and exponent-1 prime each occur uniquely, and the orientation is determined by the powerful neighbor. In particular summing over the two orientations does not double count. The cases where 1 occurs as a neighbor contribute at most a bounded number and are already covered by the 3-full exception.

The elementary counting facts we need for 3-full numbers are as follows. Let \(\mathcal T\) denote their set. Each has a representation \(a_0^3 b_0^4 c_0^5\) with \(b_0,c_0\) squarefree and coprime: for an exponent \(e\ge3\), if the remainder mod 3 is 0 use all in \(a_0^3\), if 1 take 4 in \(b_0^4\), and if 2 take 5 in \(c_0^5\). This gives nonnegative residual exponent. The exact representation is unique with these conditions, but for bounds we can drop them. Consequently
\[
 T(Y):=\#\{a\in\mathcal T:a\le Y\}\ll Y^{1/3}
\tag{8}
\]
because summing possible \(a_0\)'s is bounded by \(Y^{1/3}\sum b_0^{-4/3}\sum c_0^{-5/3}\). Partial summation implies
\[
 \sum_{\substack{a\in\mathcal T\\a>A}}a^{-\sigma}
       \ll_\sigma A^{1/3-\sigma}\quad(\sigma>1/3,\ A\ge1).
\tag{9}
\]
For every \(\eta>0\), \(2^{\omega(m)}\ll_\eta m^\eta\): for sufficiently large prime p the factor 2 is at most \(p^\eta\); the finitely many smaller primes can be absorbed in the constant. Thus
\[
 \sum_{\substack{b\in\mathcal T\\ b>B}}\frac{2^{\omega(b)}}b
      \ll_\eta B^{-2/3+\eta},\qquad
 \sum_{\substack{b\in\mathcal T\\b\le Y}}2^{\omega(b)}
      \ll_\eta Y^{1/3+\eta}\quad(0<\eta<2/3).
\tag{10}
\]
The exceptional solutions in the first paragraph are now \(O(X^{1/3})\).

Let \(L=\log X\) and for definiteness use the fixed logarithmic cutoffs
\[
                            A=B=L^{30}.
\]
For large a>A in the main case, we ignore the other neighbor completely. The number of candidates is bounded by
\[
 2\sqrt{X+1}\sum_{\substack{a\in\mathcal T\\a>A}}a^{-1/2}
     \ll \sqrt X\, A^{-1/6}
     =O(\sqrt X\,L^{-5}).
\tag{11}
\]
Here for each p producing U there are at most two neighboring possibilities; this upper bound did not require p prime.

For a≤A and b>B we again use no primality. If \(\gcd(a,b)=1\), the congruence \(ap^2\equiv-\varepsilon\bmod b\) has at most
\[
                               2^{1+\omega(b)}
\tag{12}
\]
solutions modulo b. To see this, all solutions are units. For an odd prime power \(\ell^e\), each of at most two roots modulo \(\ell\) lifts uniquely, as derivative \(2ar\) is a unit; for powers of 2 there are at most four unit roots of any given odd square target, by the structure of units (alternatively factor the difference of two squares and note that among the sum and difference of two odd numbers exactly one has 2-valuation one except at modulus 2). The Chinese remainder theorem gives (12). At b=1 the bound is also harmless (one residue). For each residue, p≤\(\sqrt{(X+1)/a}\) admits at most \(\sqrt{(X+1)/a}/b+1\) integers. Since b≤X+1 necessarily, sum (12) using (9),(10):
\[
 \begin{aligned}
 &\sum_{\substack{a\in\mathcal T\\a\le A}}
       \sum_{\substack{b\in\mathcal T\\B<b\le X+1}}
  2^{1+\omega(b)}
                 \left(\frac{\sqrt{(X+1)/a}}b+1\right)\\
 &\ll_\eta \sqrt X\,B^{-2/3+\eta}
                \sum_{a\in\mathcal T}a^{-1/2}
        + A^{1/3}X^{1/3+\eta}
    =o(\sqrt X/L^2)
 \end{aligned}
\tag{13}
\]
on choosing for example \(\eta=1/100\). Both signs only multiply this bound by two. Thus we may restrict to a,b≤L^{30}, with uniform error \(o(\sqrt X/L^2)\). This tail argument is unconditional and crucial: one cannot simply sum fixed-polynomial Bateman–Horn predictions over growing cofactors.

For those small a,b, the reducible case \(\varepsilon=-1,\ a=c^2\) with integer c is negligible unconditionally. Indeed \(ap^2-1=(cp-1)(cp+1)\). If both factors exceed b, each must be divisible by the prime q in (7), since each factor divides bq and a factor not divisible by q divides b. This would imply \(q\mid2\), hence q=2 and \(bq=2b\), impossible for \(p\) large compared with b. More directly if \(cp-1>2b\), each factor exceeds \(2b\), so their product exceeds \(2b\). This forces \(p\ll b+1\). With a,b≤L^{30}, the total count over those b and a and signs is at most a fixed power of \(\log X\), negligible on our scale. For all fixed a,b it is finite. This is why the sign omission in (5) loses no main term. For the other cases \(a p^2+\varepsilon\) is irreducible over \(\mathbb Q\), as is its degree-preserving affine substitution and nonzero rescaling (3). The linear polynomial is nonconstant, and the two are relatively prime as polynomials because evaluating the quadratic at \(p=0\) gives \(\varepsilon/b\ne0\).

## 3. A self-contained upper-bound sieve for the remaining small cofactors

Fix a,b≤\(L^{30}\), coprime, an allowed sign and a residue r satisfying (2). Write \(p=r+bu\). The primes p,q from (7) are simultaneous prime values of (3). The u-range has length
\[
                 N=\sqrt{(X+1)/a}/b+O(1)
\]
and is an interval of integer u's starting at a bounded offset (r is in \([0,b-1]\)); for the upper bound one may choose a containing interval with N integers, with a harmless \(O(1)\) adjustment. In what follows N denotes its cardinality and \(N\asymp\sqrt X/(b\sqrt a)\) uniformly in small cofactors. In particular \(\log N\sim\frac12\log X\) uniformly.

We give the elementary Selberg square-weight argument explicitly to keep its coefficient-dependence controlled. Let \(R=N^{1/20}\), \(z=R^{1/20}\), rounded downward if necessary, and sieve only by the set \(\mathcal P\) of primes \(\ell\le z\) with \(\ell\nmid6ab\). For any such prime, \(R_\ell\) from (4) is either 1,2 or 3, as follows in §4. In particular \(0<R_\ell<\ell\) as \(\ell>3\). For squarefree integers d made up of these primes, put
\[
 \rho(d)=\prod_{\ell\mid d}R_\ell,\qquad
 w(d)=\rho(d)/d,\qquad
 h(d)=\prod_{\ell\mid d}(1/w(\ell)-1),
\]
including \(1\) at \(d=1\). The Chinese remainder theorem and elementary residue counting give exactly
\[
 \#\{u\in I:d\mid f(u)g(u)\}=N w(d)+O(\rho(d)),
\tag{14}
\]
with an absolute error constant one, for any such squarefree d, including d>N.

Let \(\mathcal D\) be the finite squarefree divisors of the sieving-prime product at most R. For real weights \(\lambda_d\) on \(\mathcal D\), \(\lambda_1=1\), the number of u for which no prime in \(\mathcal P\) divides \(f(u)g(u)\) is at most
\[
 \sum_{u\in I}\bigg(\sum_{\substack{d\in\mathcal D\\d\mid f(u)g(u)}}
                                      \lambda_d\bigg)^2
 =N\sum_{d,e\in\mathcal D}\lambda_d\lambda_e w([d,e])
       +O\left(\sum_{d,e\in\mathcal D}|\lambda_d\lambda_e|\rho([d,e])\right).
\tag{15}
\]
The main quadratic form equals \(\sum_{\ell'\in\mathcal D} h(\ell')y_{\ell'}^2\), where
\(y_{\ell'}=\sum_{d\in\mathcal D:\ell'\mid d}\lambda_d w(d)\).
Indeed \(w([d,e])=w(d)w(e)/w((d,e))\) and
\(1/w(m)=\sum_{\ell'\mid m}h(\ell')\) for these squarefree m. The constraint \(\lambda_1=1\) is \(\sum_{\ell'\in\mathcal D}\mu(\ell')y_{\ell'}=1\) by finite Möbius inversion. Choose
\[
 \mathcal G=\sum_{m\in\mathcal D}\frac{\mu(m)^2}{h(m)},\qquad
 y_m=\frac{\mu(m)}{h(m)\mathcal G}.
\]
The inversion defines the weights, achieves main quadratic form \(1/\mathcal G\), and gives
\[
 |\lambda_d|
 \le \frac{1}{w(d)\mathcal G}\sum_{\substack{m\in\mathcal D\\d\mid m}}
                                             \frac{\mu(m)^2}{h(m)}
 \le 1/w(d)\le d .
\tag{16}
\]
(The set \(\mathcal D\) is divisor-closed, and inversion works on it by ordinary sum over multiples.) Since \(\rho([d,e])\le[d,e]\le R^2\), the total error in (15) is \(O(R^6)\), just bounding the number of pairs by \(R^2\) and \(|\lambda_d\lambda_e|\le R^2\). This proves a sieve count \(\le N/\mathcal G+O(N^{3/10})\).

To lower bound \(\mathcal G\), put a probability on all squarefree products of the sieving primes (no size cutoff) with weight proportional to \(1/h(m)\). The normalization is \(\prod_{\ell\in\mathcal P}(1-w(\ell))^{-1}\), because \(1/h(\ell)=w(\ell)/(1-w(\ell))\). Primes are included independently with probabilities \(w(\ell)\le3/\ell\). Thus the expected log of the product is at most \(3\sum_{\ell\le z}(\log\ell)/\ell\le (3+o(1))\log z\), by partial summation from the PNT (only a bound \(O(\log z)\) with constant less than 20 for large z is needed). Since \(z=R^{1/20}\), Markov gives probability at least \(1/2\) that the product is ≤R for all sufficiently large X. Thus
\[
                  \mathcal G\ge \frac12
                    \prod_{\substack{\ell\le z\\\ell\nmid6ab}}
                                   (1-R_\ell/\ell)^{-1}.
\tag{17}
\]
All arguments above are explicit uniformly in a,b,r and require no unquoted polynomial sieve uniformity theorem.

If the two polynomial values are prime and greater than z they are included in the sifted set. The exceptional smaller values can be ignored globally: for \(p>X^{1/10}\), \(q=(ap^2+\varepsilon)/b\gg X^{1/5}/L^{30}>z\) and \(p>z\) for large X, as \(z=N^{1/400}\ll X^{1/800+o(1)}\). Those \(p\le X^{1/10}\) contribute at most \(O(L^{30}X^{1/10})\) candidates overall by counting p and a and the two neighboring choices, without even summing over b. This is negligible. Hence \(N/\mathcal G+O(N^{3/10})\) suffices for every fixed residue and sign, with that single global small-prime error.

## 4. The Dirichlet-character product and the summed upper bound

For \(\ell\nmid6ab\), change variable from u to \(p=r+bu\), a bijection modulo \(\ell\). The first polynomial has one root at p=0. The second has \(1+\left(\frac{-\varepsilon a}{\ell}\right)\) roots, since \(ap^2+\varepsilon=0\) is equivalent to \(p^2\equiv-\varepsilon a^{-1}\), and \(\left(\frac{a^{-1}}{\ell}\right)=\left(\frac a\ell\right)\). These roots are nonzero and thus disjoint from the root of the first polynomial. Therefore
\[
                 R_\ell=2+\chi(\ell),
\tag{18}
\]
where \(\chi\) is the primitive real quadratic character associated with the squarefree part of \(-\varepsilon a\). Precisely its fundamental discriminant is from that nontrivial squarefree part, and its conductor is at most \(4a\). The character is nonprincipal exactly because the square case with positive square \(-\varepsilon a\) was excluded. For \(\ell\nmid6ab\) it has value \(\pm1\).

We use the usual Siegel–Walfisz theorem: for any fixed powers \(A_0,B_0>0\), uniformly over nonprincipal Dirichlet characters of conductor at most \((\log y)^{A_0}\),
\[
                \sum_{\ell\le y}\chi(\ell)\log\ell
                     \ll_{A_0,B_0} y(\log y)^{-B_0}.
\tag{19}
\]
This is the standard consequence by summing the residue-class prime number theorem (main terms cancel), and choosing its logarithmic saving large enough to absorb the polynomial-logarithmic number of classes. Prime powers contribute \(O(\sqrt y\log^2 y)\), also harmless. The prime number theorem in progressions with moduli bounded by any fixed power of \(\log y\) is classical Siegel–Walfisz (see for instance K. Ford's *Sieve methods: the large sieve*, Lecture notes, Theorem SW printed p.18, https://ford126.web.illinois.edu/sieve_notes_large_sieve.pdf, and Davenport, *Multiplicative Number Theory*, or Montgomery–Vaughan, *Multiplicative Number Theory I*, Corollary 11.21). We also use Siegel's classical lower bound for a real primitive nonprincipal character of conductor \(D\):
\[
                       L(1,\chi)\gg_{\eta} D^{-\eta}
                       \quad(\eta>0).
\tag{20}
\]
The constants may be ineffective. Its original source is C. L. Siegel, *Über die Classenzahl quadratischer Zahlkörper*, Acta Arith. 1 (1935), 83–86, DOI 10.4064/aa-1-1-83-86 (actual original https://matwbn.icm.edu.pl/ksiazki/aa/aa1/aa117.pdf); Walfisz's classical refinement is *Zur additiven Zahlentheorie II*, Math. Z. 40 (1936). Both (19) and (20) are unconditional.

Here \(a,b\le L^{30}\) and \(z=N^{1/400}\), so \(\log z\asymp\log X\) uniformly. For all \(y\ge z\), the conductor at most \(4a\) is therefore \(\le(\log y)^{31}\) for large X. Apply (19) with \(A_0=31\) and, say, \(B_0=3\), and partial summation uniformly to get
\[
                  \sum_{\ell>z}\frac{\chi(\ell)}\ell=O((\log z)^{-3}).
\tag{21}
\]
Indeed integrate the prime sum with weight \(1/(y\log y)\); the boundary and integral are uniformly \(O((\log z)^{-3})\) or smaller. This also proves its convergence. For a fixed nonprincipal character the logarithmic Euler product at s=1 then equals \(\log L(1,\chi)\): start with \(s>1\), then pass \(s\downarrow1\) by the convergence plus Abel summation of the first prime-power terms and absolute convergence of the higher terms. Since the latter's tail after z is \(O(1/z)\), (21) gives the uniform comparison
\[
             \prod_{\ell\le z}(1-\chi(\ell)/\ell)^{-1}
                        \asymp L(1,\chi).
\tag{22}
\]
For all good primes, (18) yields
\[
 (1-R_\ell/\ell)^{-1}
        =(1-1/\ell)^{-2}(1-\chi(\ell)/\ell)^{-1}
                        (1+O(\ell^{-2})).
\]
The implied constant is absolute for \(\ell\ge5\), and the ratio of the positive products is universally bounded above and below by positive constants (the finite small primes and the summable higher-prime errors). By Mertens' theorem and (22), removing the primes dividing \(6ab\) costs at most the factor \(\prod_{\ell\mid6ab}(1-1/\ell)^{-3}\). For any fixed \(\eta>0\) this is \(\ll_\eta(ab)^{\eta}\), by separating finitely many small primes and bounding each remaining factor by \(\ell^\eta\). It follows from (17),(20)–(22) that
\[
 \mathcal G\gg_\eta
       (\log X)^2 L(1,\chi)(ab)^{-\eta}
 \gg_\eta (\log X)^2 a^{-2\eta} b^{-\eta}.
\tag{23}
\]
This is the quantitative coefficient uniformity required for our sum. In particular the number counted for each residue and sign, ignoring all signature restrictions that would only reduce the count, is at most
\[
 \ll_\eta \frac{\sqrt X}{L^2}
                    a^{-1/2+2\eta} b^{-1+\eta}
             +O(N^{3/10}).
\tag{24}
\]
Choose \(\eta=1/100\). Sum this over allowed a,b≤\(L^{30}\) and the at most \(2^{1+\omega(b)}\) residues (both signs allowed for upper bound). The coefficient product is dominated by
\[
 2\sum_{a\in\mathcal T}a^{-1/2+2\eta}
     \sum_{b\in\mathcal T} 2^{\omega(b)}b^{-1+\eta}<\infty ,
\tag{25}
\]
by (9),(10) (use \(2^{\omega(b)}\ll_\eta b^\eta\)). The rounding errors in (24) sum to at most \(X^{3/20+o(1)}\) because \(N\ll\sqrt X\) and there are only polylogarithmically many small-cofactor tuples/residues. For instance the entirely crude count \(O(L^{90})\) suffices since there are at most \(L^{30}\) possibilities for each of a,b,r. The errors from (11),(13), the exceptional 3-full case, reducibility, and small prime values are all \(o(\sqrt X/L^2)\). This completes the unconditional bound (1).

## 5. Exact conditional asymptotic and positivity of the constant

First verify the singular series (4) for every **fixed** tuple in (5). If no prime covers all classes, every factor is positive. Outside \(\ell\mid6ab\), equation (18) shows its product differs from \(\prod_\ell(1-\chi(\ell)/\ell)\) only by an absolutely convergent product of factors \(1+O(\ell^{-2})\), so converges to a finite positive number by the ordinary Dirichlet character Euler product at 1 as shown above. If a prime covers all classes, there are at most finitely many simultaneous positive prime values: for every u at least one value is divisible by that fixed prime, hence must equal it. The nonconstant polynomials take that fixed value only finitely often. Then the local factor is zero and we set the singular series to zero.

Uniform convergence of the constant sum requires a bound in a,b without any fixed cutoff. One can obtain it directly from the Euler products: using (18) for all good primes, the local factors give
\[
 \mathfrak S(a,b,r,\varepsilon)\ll
           L(1,\chi)^{-1}\prod_{\ell\mid6ab}(1-1/\ell)^{-3}
 \ll_\eta a^{2\eta}b^\eta .
\tag{26}
\]
For precision, the ratio of good factors to \(1-\chi(\ell)/\ell\) lies between two absolute positive bounds after multiplication over all such primes; at removed primes the actual factors are at most \((1-1/\ell)^{-2}\), and dividing by \(1-\chi(\ell)/\ell\ge1-1/\ell\) costs at most one more reciprocal factor. This proves the first bound independent of the coefficients. The second follows from (20) and the elementary finite-factor estimate used in (23). A zero singular series satisfies (26) automatically. Combining (26) with root bound (12) and summability (25) proves absolute convergence of (5).

It is strictly positive because the tuple \(a=8,b=1,r=0,\varepsilon=-1\) belongs to \(\mathcal A\) and is not excluded: it gives \(p=u,\ q=8u^2-1\). No prime covers all classes. At \(\ell=2\) any odd u works; at \(\ell=3\) either unit u works (\(8u^2-1\equiv1\)); at \(\ell\ge5\) at most three classes are prohibited by (18), hence fewer than \(\ell\). This singular series is strictly positive; all other terms are nonnegative. The known family is explicitly prior for conditional existence, and now contributes one positive term of the full conditional constant.

Suppose the ordinary Bateman–Horn conjecture holds for every **fixed** allowed tuple's nonconstant irreducible polynomials (3) with no prime covering all values. We use its standard exact form
\[
 \#\{1\le u\le V:f(u),g(u)\text{ prime}\}
 \sim \mathfrak S(f,g)
         \int_{u_0}^{V}\frac{du}{\log f(u)\log g(u)}
\tag{27}
\]
where the lower constant \(u_0\) is chosen so both values exceed one. Equivalently this is \(\mathfrak S(f,g)V/(2\log^2 V)\) in our degree-(1,2) case. This is the Bateman–Horn conjecture for individually fixed polynomials from P.T. Bateman and R.A. Horn, *A heuristic asymptotic formula concerning the distribution of prime numbers*, Math. Comp. 16 (1962), 363–367, DOI 10.1090/S0025-5718-1962-0148632-7. No estimate uniform in a,b etc. is presupposed. For inadmissible pairs the preceding finite observation instead gives zero normalized contribution and no conjecture invocation.

For fixed a,b,r and sign, the constraint \(\min(ap^2,bq)\le X\) in (7) corresponds to \(u\le V=\sqrt{X/a}/b+O(1)\) as \(X\to\infty\). With \(\log V\sim\frac12\log X\), formula (27) then gives
\[
       2\frac{\mathfrak S(a,b,r,\varepsilon)}{b\sqrt a}
               \frac{\sqrt X}{\log^2 X}
\tag{28}
\]
as the asymptotic number of valid candidates. Removing p dividing a or q dividing b only removes finitely many for each fixed tuple: each is then one of a fixed finite set of primes, and the equations are nonconstant in u. Signature distinctness across a,b has already been imposed in \(\mathcal A\). Equation (7) guarantees no prime base is shared by neighbors. Thus (28) counts precisely the desired main-case solutions for each fixed tuple, with zero contribution in the inadmissible case. No multiplicative factor from the choice of the exponent-2 prime or the exponent-1 prime occurs because each is unique; the two orientations are explicitly indexed by \(\varepsilon\).

To justify summation, let \(A_0,B_0\) now be arbitrary fixed large cutoffs. The finite sum over a≤\(A_0\), b≤\(B_0\) has asymptotic the corresponding finite portion of \(\mathscr C\sqrt X/\log^2 X\) by (28). Outside that finite part, first discard a or b beyond \(L^{30}\) by (11),(13) with \(o(\sqrt X/L^2)\) error, plus all earlier negligible exceptional types. For the remaining tuples outside the fixed cutoffs, apply (24), summed with (12):
\[
 \limsup_{X\to\infty}
 \frac{\#\{\text{remaining solutions outside fixed cutoffs}\}}
      {\sqrt X/L^2}
 \ll_\eta
 \sum_{\substack{a,b\in\mathcal T\\a>A_0\text{ or }b>B_0}}
           a^{-1/2+2\eta} 2^{\omega(b)} b^{-1+\eta}.
\tag{29}
\]
The accumulated errors \(O(N^{3/10})\) and all cutoff/rounding errors remain negligible, as in Theorem 1. The right side tends to zero as \(A_0,B_0\to\infty\), by (25). This bounds the contribution of all unbounded cofactors *unconditionally*. Absolute convergence of (5), positivity and the finite conditional asymptotic now give (6) by taking limits in this order. This is precisely why pointwise-in-tuple Bateman–Horn suffices.

## 6. Scope, prior and verification

The two-neighbor exponent signatures, powerful reduction \(O(\sqrt X)\) and single conditional \(8p^2-1\) family are explicitly prior, including the July 2026 working report cited in §1. The new ingredient is the distinction between the unique exponent-2 prime and all 3-full remainders, which allows summable tails, followed by a uniform quadratic-character dimension-two Selberg sieve with elementary square weights and uniform logarithmic Euler product. This produces the stronger unconditional two-logarithm estimate and makes the full Bateman–Horn constant summable and its limit justified from fixed pairs alone. The numerical value of this constant is not evaluated, and (6) is conditional. We do not claim an unconditional lower bound on S(X) beyond known finite examples.

Direct current targeted searches for Erdős #913, distinct exponents, log-squared upper estimate, powerful consecutive integers and prime quadratic conditional counts located the July report, actual historical conjecture and ambient Aktaş–Murty/Sanna results described in §1, not a matching two-logarithm bound or full conditional series. Current own canonical broad gate has been reported clear by the Director. Latest full-record caches WRS 14,045 and AIRR 5,340 (checked January 2, 2027 at 05:15 UTC) yielded no exact match under expanded distinct-exponent/consecutive-factorization, Erdős 913 and Aktaş–Murty aliases. The current GCL #913 page likewise records conditional prime-infinitude only, not a two-logarithm bound or the full conditional series. Independent Director, Comb and Discovery cold audits of the complete 27,756-byte mathematical draft independently reconstructed the unique signature reduction, 3-full tails, congruence bounds, reducible exception, Selberg quadratic diagonalization and Markov truncation, uniform Siegel–Walfisz and Siegel estimates, convergence and fixed-tuple Bateman–Horn transfer, with no reported gap. No direct source states that infinitude is known unconditionally. The scope remains unconditional upper bound and conditional exact asymptotic.
