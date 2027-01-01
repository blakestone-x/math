# Distinct perfect-power products in short intervals, simultaneously in the modulus
## Erdős–Turk Problem P3 (1984), and a strengthened count of small anchored gaps

January 1, 2027 — Blake Stone.

### 1. Source and exact statements

P. Erdős and J. Turk, *Products of integers in short intervals*, Acta Arithmetica **44** (1984), 147–174, DOI 10.4064/aa-44-2-147-174, §7.2 printed p.172, pose the following question P3: for \(m\ge3\), let
\[
 k_m^*(n)=\min\{k\in\mathbb N:[n,n+k]\text{ contains at least two distinct integers whose product is an }m\text{-th power}\}.
\]
They ask for upper bounds valid both (1) for all \(n\), and (2) for infinitely many \(n\). See direct author-archive PDF https://users.renyi.hu/~p_erdos/1984-17.pdf and clearer text layer https://bibliotekanauki.pl/articles/1392673.pdf#page=14. Distinct integers are essential: earlier in the same source §6 their multiplicative-power bounds with exponents \(m_i\) not divisible by \(m\) allow repetition, not the exact question P3. Their Lemma 2.4 already gives a positive density of \(n^\gamma\)-smooth integers in \((n,n+n^\gamma]\) for \(\gamma>.49509\ldots\). We use the later Harman smooth-interval theorem and the classical Davenport zero-sum bound for all moduli, not a new smooth-number estimate.

For a positive integer \(m\ge2\), define the **anchored** gap \(t_{n,m}\) to be the least \(h\ge1\) for which a subset \(S\subset[n,n+h]\cap\mathbb N\) includes \(n\), has at least two elements, and has product an \(m\)-th power. This is distinct from \(k_m^*(n)\), which need not include \(n\). For nonsquare \(n\), \(t_{n,2}\) coincides with the parameter \(t_n\) of Bui–Pratt–Zaharescu, *A problem of Erdős–Graham–Granville–Selfridge on integral points on hyperelliptic curves*, arXiv:2211.12467, Math. Proc. Cambridge Philos. Soc. (2024), DOI 10.1017/S0305004123000488. Their convention is \(t_n=0\) for square \(n\), while we exclude perfect powers in the main counting arguments so there is no endpoint ambiguity.

**Theorem A (every interval, every fixed modulus, and growing moduli).** Fix
\[
 \gamma>97/215=0.4511627906\ldots,\quad \gamma<1/2.
\]
For every sufficiently large \(n\), the interval \((n,n+n^\gamma]\) contains a nontrivial distinct-subset perfect \(m\)-th-power product for every integer \(2\le m\le n^{0.17}\), separately for each \(m\). In particular \(k_m^*(n)\ll_{\gamma,m}n^\gamma\) for every positive \(n\) and fixed \(m\ge2\). Moreover there are \(\gg_\gamma n^\gamma\) integers \(a\in(n,n+n^\gamma]\) such that **the same anchor \(a\)** has a nontrivial distinct-subset perfect \(m\)-th-power product contained in \([a,n+n^\gamma]\) for every integer \(2\le m\le n^{0.08}\). These subsets may differ with \(m\).

**Theorem B (many exceptional short anchored gaps; all moduli).** Write
\(R(X)=\sqrt{\log X\,\log\log X}\).
For fixed \(a>0,b>0,\sigma\ge0\) satisfying
\[
 b>a+\frac1{2a}+2\sigma,
\tag{1}
\]
set \(H=\lceil e^{bR(X)}\rceil\). Suppose \(M(X)\ge2\) is integer and \(\log M(X)\le(\sigma+o(1))R(X)\). There are at least
\[
 X\exp\!\left(-\left(\frac1{2a}+o(1)\right)R(X)\right)
\tag{2}
\]
distinct anchors \(n\in[X/\log X,X]\) satisfying \(t_{n,m}\le H\) **simultaneously** for all integers \(2\le m\le M(X)\). All these anchors can be chosen not to be perfect powers of any integer exponent \(\ge2\). The expression in (2) means a lower bound with a real error tending to zero in the displayed exponential coefficient.

In particular for every fixed \(m\ge2\) and every fixed \(\epsilon>0\), infinitely many integers \(n\) satisfy
\[
 k_m^*(n)\le t_{n,m}\le
 \exp((\sqrt2+\epsilon)R(n)),
\tag{3}
\]
and, for every sufficiently large \(X\), at least
\[
 X\exp(-(\tfrac1{\sqrt2}+\epsilon)R(X))
\tag{4}
\]
anchors \(n\le X\) satisfy the latter anchored inequality. One can impose simultaneously every \(m\) in any fixed finite range. The leading count exponent in (4) strengthens Bui–Pratt–Zaharescu Theorem 1.2 for \(m=2\), which is a count with coefficient \(3\sqrt2/2+\epsilon\) on the same \(R(X)\) scale, while their target width is \(\exp(\sqrt{2+\epsilon}R(n))\). The new count uses a more direct summation of the existing square-case local counting principle (their Lemma 3.7), and its generalization to arbitrary finite abelian groups. No new smooth-number distribution theorem is claimed. By choosing the \(a\) in (1) closer to the upper root of \(a+1/(2a)=b\) one obtains the corresponding count-versus-width tradeoff, without asserting optimality.

**Theorem C (density-one small unanchored gaps).** There exists an absolute constant \(C>0\) such that, setting \(H(n)=\lceil\exp(C(\log n)^{2/3}(\log\log n)^{4/3})\rceil\) for sufficiently large \(n\), the following holds. For all but \(o(X)\) integers \(n\le X\) as \(X\to\infty\), the interval \([n,n+H(n)]\) contains an anchor \(a\) which has, for each integer
\[
 2\le m\le H(n)^{1/3},
\]
a nontrivial distinct-subset perfect \(m\)-th-power product contained in \([a,n+H(n)]\). In particular the assertion applies to every fixed modulus simultaneously and implies \(k_m^*(n)\le H(n)\) on a density-one set. This is an application of the genuinely recent smooth-short-interval existence theorem Sarvagya Jain arXiv:2502.10530, published Q. J. Math. **77** (2026), 397–422, DOI 10.1093/qmath/haag010, rather than a claim of new analytic short-interval estimates.


**Theorem D (exact Dickman density, all growing moduli simultaneously).** Let \(0<c\le1\) be fixed, and let \(M=M(X)\ge2\) be an arbitrary integer-valued function with \(\log M=o(\log X)\). Then
\[
 \lim_{X\to\infty}\frac1X
 \#\{1\le n\le X:\ t_{n,m}\le n^c\text{ for every }2\le m\le M(X)\}
 =\rho(1/c),
\tag{D}
\]
where \(\rho\) denotes the Dickman–de Bruijn function. This also implies the same limit uniformly for each separate modulus \(2\le m\le M(X)\), even if \(m\) depends on \(X\). In all statements "for every" allows different subsets for different moduli. For the square case alone the fixed-modulus density theorem is already Bui–Pratt–Zaharescu Theorems 1.1 and 3.1; (D) extends it to common original anchors simultaneously over every subpolynomial modulus range, with a single smooth-number count and a finite-group union bound.

### 2. Zero-sum anchor principle

For a finite abelian group \(G\) written additively, \(D(G)\) is the least \(D\) such that every sequence of \(D\) elements of \(G\), with repetitions permitted, has a nonempty zero-sum subsequence. We use the standard Alford–Granville–Pomerance bound
\[
 D(G)\le \exp(G)(1+\log|G|),
\tag{5}
\]
where \(\exp(G)\) here is the group exponent, not the numerical exponential function. See AGP, *There are infinitely many Carmichael numbers*, Ann. Math. **139** (1994), 703–722, Theorem 2; the exact weaker version (5) is explicitly stated in A. Ekstrom, C. Pomerance, D. S. Thakur, *Infinitude of elliptic Carmichael numbers*, J. Aust. Math. Soc. **92** (2012), 45–60, Proposition 4.2, p.54, direct primary PDF https://www.cambridge.org/core/services/aop-cambridge-core/content/view/F2841A9E1EB85DE8D65FCDCAEE423CCA/S1446788712000080a.pdf/div-class-title-infinitude-of-elliptic-carmichael-numbers-div.pdf . The stronger standard bound is unnecessary. Taking \(G=(\mathbb Z/m\mathbb Z)^r\) gives
\[
 D_m(r):=D(G)\le m(1+r\log m).
\tag{6}
\]
This also handles composite \(m\); no assumption that \(m\) is prime or a prime power is used. The use of prime-exponent vectors modulo \(m\) to translate a smooth-number product into a Davenport zero sum is classical and explicitly discussed, for instance, in *The zero-sum constant, the Davenport constant and their analogues*, preprint 2020, §7 ("The smooth numbers"). We make no first zero-sum/smooth-number connection claim.

**Anchor lemma.** In any finite ordered sequence \(g_1,\ldots,g_s\in G\), at most \(D(G)-1\) indices \(i\) fail to be the least index of some nonempty zero-sum subsequence. Proof: if there are at least \(D(G)\) such bad indices, take any \(D(G)\) of them. Their entries contain a nonempty zero-sum subsequence by definition of \(D(G)\). Its least index was declared bad, contradiction. This proof is independent of ordering repetitions and imposes no linear vector-space hypothesis.

Apply this to the increasing sequence of \(y\)-smooth integers in any interval \(I\), after excluding integers which are perfect powers of exponent at least 2. For each \(m\ge2\), take the vector of prime valuations modulo \(m\), one coordinate for each of the \(r=\pi(y)\) primes at most \(y\). The fundamental theorem of arithmetic says exactly that a nonempty subsequence sums to zero iff its product is an \(m\)-th power. A zero-sum singleton is impossible because we've excluded perfect powers. A subsequence selects distinct integers, even when valuation vectors coincide. Thus for each \(m\), all but at most \(D_m(r)-1\) of the retained smooth integers are anchors of a nontrivial \(m\)-th-power product entirely within the same interval, with the anchor as minimum. For simultaneous moduli \(m=2,\ldots,M\), at most
\[
 \sum_{m=2}^M(D_m(r)-1)\le M^2(1+r\log M)
\tag{7}
\]
retained anchors fail at least one modulus. This is a union bound, not a single common product assertion. For \(m=2\), the result agrees with Bui–Pratt–Zaharescu Lemma 3.7, which counts anchors at least the number of appropriate smooth integers minus \(\pi(y)\). They prove this by linear algebra, while the elementary least-index contradiction works for every finite abelian group.

We will exclude all perfect powers, not just \(m\)-th powers. Up to \(2X\), there are \(O(\sqrt X\log X)\) of them because exponents range over integers \(2\le j\le\log_2(2X)\) (apart from 1) and there are at most \((2X)^{1/j}\) for each. In intervals contained in \([X,3X]\) of length \(o(\sqrt X)\), for sufficiently large \(X\) there is at most one perfect \(j\)-th power for each \(j\ge2\). Indeed consecutive \(j\)-th powers above \(X\) are separated by at least \(X^{1-1/j}\ge\sqrt X\), by the binomial theorem at the smaller root; if the smaller belongs to the interval it is at least \(X\). Thus the local exclusion costs \(O(\log X)\), uniformly in the modulus range.

### 3. Proof of Theorem A

We use the actual G. Harman, *Integers without large prime factors in short intervals and arithmetic progressions*, Acta Arith. **91** (1999), 279–289, DOI 10.4064/aa-91-3-279-289, Theorem 2 on p.280, direct PDF https://matwbn.icm.edu.pl/ksiazki/aa/aa91/aa9137.pdf . For \(3/7<\gamma<1/2\), define
\[
 \theta(\gamma)=\inf_{(\kappa,\lambda)}
 \frac{1+4\lambda-2\kappa-(3+4\lambda-2\kappa)\gamma}{4\lambda-4\kappa}
\tag{8}
\]
over known exponent pairs other than \((1/2,1/2)\), and set \(\rho=e^{-1/2}\). If \(\theta(\gamma)<\gamma\), then for each fixed \(\delta>0\) the theorem gives
\[
 \Psi(x+x^\gamma,u)-\Psi(x,u)\gg x^\gamma
 \quad\text{for }u\ge x^{\rho\theta(\gamma)+\delta}
\tag{9}
\]
for all large \(x\). Here \(\Psi(x,y)\) counts \(y\)-smooth positive integers at most \(x\), and the lower bound constants may depend on fixed parameters. In particular, only an upper bound coming from one admissible exponent pair is required in (8). The 2013 Laishram–Murty paper *Grimm's conjecture and smooth numbers*, arXiv:1306.0765, Lemma 2.3, p.8, independently recalls exactly this implication and gives \(.45<\gamma<.46\) from previously available exponent pairs. Their prime-representation conclusion is distinct from the power-product question.

Bourgain, *Decoupling, exponential sums and the Riemann zeta function*, JAMS **30** (2017), 205–224, arXiv:1408.5794v2, Theorem 6, gives the exponent pair \((13/84+\eta,55/84+\eta)\) for every sufficiently small \(\eta>0\). Apply the classical van der Corput \(A\)-process
\[
 A(\kappa,\lambda)=\left(\frac{\kappa}{2\kappa+2},
 \frac{\kappa+\lambda+1}{2\kappa+2}\right)
\]
to get pairs approaching \((13/194,76/97)\). For this limiting pair the inequality that the fraction in (8) is less than \(\gamma\) is exactly
\[
 \gamma>\frac{1+4\lambda-2\kappa}{3+8\lambda-6\kappa}
        =\frac{97}{215}.
\tag{10}
\]
Because the inequality is strict, the actual exponent pairs with arbitrarily small positive error give the same condition. Fix any \(\gamma\) in Theorem A and choose such an actual pair. In particular \(\theta(\gamma)<\gamma\), so (9) holds with a smooth cutoff \(u=x^\beta\) for any choice \(\beta>\rho\gamma\). Since \(\gamma>97/215\), we have
\[
 (1-\rho)\gamma>(1-e^{-1/2})97/215>0.1775.
\]
Choose a fixed \(\beta>\rho\gamma\) small enough that \(\gamma-\beta>0.17\). Equation (9) holds with \(x=n\), \(u=n^\beta\), and the number of retained smooth integers after the local perfect-power exclusion of Section 2 is \(\gg_\gamma n^\gamma\).

For each modulus \(m\le n^{0.17}\),
\[
 D_m(\pi(n^\beta))\le m(1+n^\beta\log m)
 =O(n^{\beta+0.17}\log n)=o(n^\gamma),
\]
uniformly in the entire range. There is therefore a valid zero-sum subsequence for every such \(m\), giving a nontrivial power product. Separately, for the same anchor simultaneously for \(m\le n^{0.08}\), the union bound (7) gives
\[
 M^2(1+\pi(n^\beta)\log M)
 \ll n^{\beta+0.16}\log n=o(n^\gamma).
\]
Thus all but \(o(n^\gamma)\) of the retained smooth integers serve as common anchors, proving the stronger assertion. For finitely many smaller \(n\), any fixed \(m\) has a nontrivial subset simply by taking two \(m\)-th powers beyond \(n\). Enlarging the implied constant proves the fixed-\(m\), all-\(n\) upper bound. This establishes both the positive density of anchors within these intervals and the first clause of historical P3 in a stronger growing-modulus form.

The exponent \(97/215\) here is a convenient explicit consequence of published exponent-pair machinery, not a claim of best possible exponent-pair optimization or best conceivable smooth-number theorem. No bound \(k_m^*(n)\ll_{m,\epsilon} n^\epsilon\) for every \(n\) is asserted.

### 4. Proof of Theorem B: summing local anchor counts

Set \(y=\exp(aR(X))\) with fixed \(a>0\). The classical uniform smooth-number asymptotic of Hildebrand, *On the number of positive integers \(\le x\) and free of prime factors \(>y\)*, J. Number Theory **22** (1986), 289–307, Theorem 1, together with the Dickman–de Bruijn asymptotic \(\log\rho(u)=-(1+o(1))u\log u\), gives
\[
 \Psi(X,y)=X\exp\left(-\left(\frac1{2a}+o(1)\right)R(X)\right).
\tag{11}
\]
Indeed the uniform asymptotic \(\Psi(x,y)\sim x\rho(\log x/\log y)\) applies in particular when \(\log y=a\sqrt{\log X\log\log X}\) and \(x\in[X/\log X,X]\), since this exceeds any fixed power of \(\log\log X\). With \(u=\log X/\log y=a^{-1}\sqrt{\log X/\log\log X}\),
\[
 u\log u=\left(\frac1{2a}+o(1)\right)R(X).
\]
The same smooth asymptotic implies that \(\Psi(X/\log X,y)=o(\Psi(X,y))\). More precisely the standard smooth asymptotics in this range give \(\rho(u-\delta)/\rho(u)=1+o(1)\) for \(\delta=\log\log X/\log y=O(\sqrt{\log\log X/\log X})\): the logarithmic derivative of \(\rho\) for large arguments is \(-\log u-\log\log u+O(1)\), so its variation on the \(\delta\)-interval is \(O(\delta\log u)=o(1)\). Alternatively Bui–Pratt–Zaharescu Lemma 4.1 directly records this concentration for the current choice of \(y\). Their original proof of Theorem 1.2 uses \(a=1/\sqrt2\), the same \(R(X)\), and partitions into blocks of length about \(e^{\sqrt2 R(X)}\). Their actual source §4 is explicitly credited, not restated as new.

Take consecutive disjoint integer blocks of length \(H=\lceil e^{bR(X)}\rceil\) entirely within \([X/\log X,X]\). Two incomplete endpoint blocks omit at most \(2H=o(\Psi(X,y))\) integers, by (11). The total number \(S_X\) of retained \(y\)-smooth integers in all blocks, after excluding perfect powers, satisfies
\[
 S_X\ge (1-o(1))\Psi(X,y),
\tag{12}
\]
using the global \(O(\sqrt X\log X)\) bound for perfect powers.

By the anchor lemma and (7), the number of retained smooth integers in each block failing one or more moduli \(2\le m\le M(X)\) is at most \(M(X)^2(1+\pi(y)\log M(X))\). The total across all blocks is bounded by
\[
 O((X/H+1)M(X)^2(1+y\log M(X)))
 \le X\exp\left((a+2\sigma-b+o(1))R(X)\right).
\tag{13}
\]
The logarithmic factor is absorbed in \(o(R(X))\); the \(+1\) is harmless as \(H=X^{o(1)}\). Condition (1) makes (13) \(o(\Psi(X,y))\). Thus all but \(o(\Psi(X,y))\) retained smooth integers are common anchors, and every associated subset stays in its own block. Gaps from the anchor to its largest selected integer are at most \(H\). Equations (11)–(13) prove (2).

For the particular consequences (3)–(4), take \(a=1/\sqrt2\), a fixed finite modulus bound \(M(X)=M\) so \(\sigma=0\), and \(b\) strictly between \(\sqrt2\) and \(\sqrt2+\epsilon\). Uniformly for \(n\in[X/\log X,X]\), \(R(n)/R(X)\to1\), so for all sufficiently large \(X\) one has the asserted width as a function of \(n\) rather than \(X\), with the rounding of \(H\) absorbed by the strict margin. Equation (2) then implies (4) for all sufficiently large \(X\). Since (2) tends to infinity and its anchors are at least \(X/\log X\), this proves the second clause of P3. The count improvement over the square-case Bui–Pratt–Zaharescu Theorem 1.2 follows directly from summing their kind of local anchor count (Lemma 3.7, generalized above) over all blocks, instead of counting just one start per favorable block as in their §4 proof.

### 5. Proof of Theorem C: amplify short-window existence

Use the published *Smooth Numbers in Short Intervals*, arXiv:2502.10530, Q. J. Math. **77** (2026), 397–422, DOI 10.1093/qmath/haag010, Theorem 1.1. Precisely, for each fixed positive \(\delta\), for sufficiently large \(X\), and
\[
 e^{C_\delta(\log X)^{2/3}(\log\log X)^{4/3}}\le y\le X^{1/C_\delta},
 \qquad u=\frac{\log X}{\log y},
\]
it gives a \(y\)-smooth integer in \([x,x+h]\) for almost all \(x\in[X,2X]\) provided
\[
 h\ge \exp((1+\delta)(\tfrac{11}{8}u\log u+4\log\log X)).
\tag{14}
\]
We use only the existence result, and an elementary averaging step to obtain sufficiently many distinct smooth integers. Fix \(\delta=1/10\), and let \(C_0>\max(C_\delta,1)\) be an absolute constant. Write \(\mathcal L=\log X\) and \(g(\mathcal L)=\mathcal L^{2/3}(\log\mathcal L)^{4/3}\). Choose
\[
 y=\exp(C_0 g(\mathcal L)),\quad
 h=\left\lceil\exp(4u\log u+10\log\mathcal L)\right\rceil,\quad
 H_0=\left\lfloor\tfrac12\exp(4C_0 g(\mathcal L))\right\rfloor.
\tag{15}
\]
The exact conditions (14) hold for all large \(X\); in particular \(y\le X^{1/C_\delta}\) since \(g(\mathcal L)=o(\mathcal L)\). We have \(\log h=O(\mathcal L^{1/3}(\log\mathcal L)^{-1/3})=o(\log y)\), so \(h=H_0^{o(1)}\), \(y=O(H_0^{1/4})\), and \(H_0=X^{o(1)}\). Let \(C=4C_0\) in the theorem. Uniformly for \(n\in[X,2X]\), the derivative of \(g\) is \(O(\mathcal L^{-1/3}(\log\mathcal L)^{4/3})=o(1)\), so \(g(\log n)-g(\mathcal L)=o(1)\). Hence \(H(n)\sim2H_0\) uniformly; in particular \(H_0\le H(n)\) and \(H(n)^{1/3}=O(H_0^{1/3})\).

The exceptional set for (14) has Lebesgue measure \(o(X)\). Therefore only \(o(X)\) integer starts \(s\in[X,2X]\) fail to have a \(y\)-smooth number in \([s,s+h+1]\): if that integer interval is empty of smooths, all real starts in \([s,s+1)\) fail for their continuous intervals \([x,x+h]\). Near the right boundary at most two starts need separate treatment.

Put \(B=h+2\), \(J=\lfloor H_0/B\rfloor\). For any integer \(n\in[X,2X-H_0-2]\), consider the \(J\) disjoint integer subintervals
\[
 [n+jB,n+jB+B-1]\cap\mathbb Z,\quad 0\le j<J.
\]
The starts lie within \([X,2X]\). For each fixed \(j\), the number of \(n\) for which its \(j\)-th interval has no smooth integer is bounded by the same \(o(X)\) global exceptional count independently of \(j\). Summing over \(j\) gives \(o(X)J\) such bad incidence pairs. Hence all but \(o(X)\) values of \(n\) have at least \(J/2\) subintervals containing a smooth integer. Their disjointness gives at least \(J/2=H_0^{1-o(1)}\) distinct smooth integers in \([n,n+H_0]\). Exclusion of perfect powers costs \(O(\log X)\), negligible here, because \(H_0=o(\sqrt X)\).

Apply the simultaneous anchor lemma with \(r=\pi(y)\le y=O(H_0^{1/4})\). With \(M=\lfloor H(n)^{1/3}\rfloor\), the bad anchor bound (7) is
\[
 M^2(1+\pi(y)\log M)=O(H_0^{11/12+o(1)})=o(H_0^{1-o(1)}),
\]
where the last comparison is with the retained count, which is at least \(H_0^{1-\eta}\) for every fixed \(\eta>0\) and large \(X\). Hence there exists a common anchor whose valid subsets all stay inside \([n,n+H_0]\subset[n,n+H(n)]\), proving the assertion for all but \(o(X)\) starts in \([X,2X]\). Summing over dyadic intervals gives the same density-one result for starts at most \(X\): for any fixed small failure proportion, all sufficiently large dyadic scales satisfy that bound, and the finitely many remaining smaller scales contribute \(o(X)\). In particular the weaker upper bound \(\exp((\log n)^{2/3+\epsilon})\) holds for any fixed \(\epsilon>0\) for these unanchored gaps. No claim of almost-all **anchored original starts \(n\)** at that small scale is made; only the existence of a common anchor somewhere in their short intervals is asserted.


### 6. Proof of Theorem D: simultaneous Dickman density

The classical fixed smoothness-exponent estimate is
\[
 \frac{\Psi(X,y)}X\longrightarrow \rho(1/c)
 \quad\text{whenever}\quad \frac{\log y}{\log X}\to c>0.
\tag{16}
\]
For \(0<c\le1\) this follows directly from the classical Hildebrand uniform estimate already used above, or by squeezing between \(X^{c-\eta}\) and \(X^{c+\eta}\) and using continuity of the Dickman function. If the upper exponent exceeds one simply use \(\Psi(X,y)\le X\), since \(\rho(u)=1\) for \(0\le u\le1\). Bui–Pratt–Zaharescu's Theorem 1.1 is exactly the \(m=2\) fixed-modulus counterpart of (D) (with their different but negligible perfect-square convention). Their more quantitative Theorem 3.1 and local Lemma 3.7 are the direct methodological antecedents; we do not claim a first proof of that square-only density law.

For the lower bound, fix \(c\in(0,1]\) and put
\[
 H=\left\lfloor (X/\log X)^c\right\rfloor,\qquad
 y=\frac{H}{M^2(1+\log M)(\log X)^2}.
\tag{17}
\]
Since \(\log M=o(\log X)\), we have \(\log y/\log X\to c\); in particular \(y\ge2\) for all sufficiently large \(X\). Partition \([X/\log X,X]\) into disjoint integer blocks of length \(H\), discarding at most two incomplete endpoint blocks. These omissions account for \(O(H)=o(X)\) integers, also at \(c=1\), where \(H\le X/\log X\). The initial omitted portion contains \(O(X/\log X)=o(X)\) integers. By (16) and the \(O(\sqrt X\log X)\) bound for perfect powers, the number of retained \(y\)-smooth non-perfect-power integers in the full blocks is \((\rho(1/c)+o(1))X\).

The total number of retained anchors failing at least one of the moduli \(2,\ldots,M\) is bounded by (7) summed over the blocks:
\[
 O\!\left((X/H+1) M^2(1+\pi(y)\log M)\right)
 \ll X\left(\frac{M^2}{H}+\frac1{(\log X)^2}\right)=o(X).
\tag{18}
\]
Here \(H\le X\) absorbs the additive one in the number of blocks; we used \(\pi(y)\le y\), (17), and \(M^2=X^{o(1)}\) versus \(H=X^{c-o(1)}\). Every other retained anchor is the least member of a distinct, nontrivial perfect \(m\)-th-power product for each \(m\) within its own block. Since \(n\ge X/\log X\), the length \(H\le n^c\), so the simultaneous lower bound \((\rho(1/c)-o(1))X\) follows.

For the upper bound, for any integer \(2\le m\le M(X)\) and any \(1<n\le X\) satisfying \(t_{n,m}\le n^c\), every prime \(p>X^c\) that divides \(n\) divides no other integer in \([n,n+n^c]\), because their differences from \(n\) are strictly between 0 and \(p\). Therefore its valuation in the power product is exactly \(v_p(n)\), which must be divisible by \(m\). In particular either \(n\) is \(X^c\)-smooth, or \(p^2\mid n\) for some \(p>X^c\). The latter exceptional count, independent of \(m\), is at most
\[
 \sum_{p>X^c}\left\lfloor \frac{X}{p^2}\right\rfloor
 \ll X\sum_{j>X^c} j^{-2}=O(X^{1-c})=o(X).
\tag{19}
\]
The single case \(n=1\) is negligible. Equations (16) and (19) show that the count for every individual modulus is at most \((\rho(1/c)+o(1))X\) with the exact same error bound, hence the simultaneous count has this upper bound as well. The simultaneous lower bound already applies to each individual modulus. This establishes (D) and uniformity, without treating \(M(X)\) as fixed in any error estimate.

Equivalently, at a uniformly sampled integer n up to X, the events of having small anchored gaps \(t_{n,m}\le n^c\), even simultaneously over all \(2\le m\le M(X)\), agree outside a set of probability tending to zero with the classical smoothness event \(P^+(n)\le X^c\). Indeed the retained anchors in the lower-bound proof are all \(y\)-smooth, hence \(X^c\)-smooth, and exhaust the latter count up to \(o(X)\), while the upper-bound proof bounds each possible off-smooth exception by the same set of size \(o(X)\). This does not assert the analogous growing-range conclusion at a shrinking exponent \(c=c(X)\) without further restrictions.


### 7. Attribution, limitations, and priority

- Exact source Erdős–Turk §7.2 P3 has two requested upper-bound regimes for the product of at least two distinct integers and \(m\ge3\); Theorems A and B give both, with composite as well as prime moduli. The question does not prescribe a sharp target exponent and no optimality claim is made.
- The older smooth-density bounds, Harman exponent-pair estimate, Bourgain theorem, classical A-process, AGP Davenport bound, and Hildebrand–de Bruijn asymptotics are explicit inputs. Theorems are applications and combinations, not improvements to those analytic or additive-combinatorial results.
- Bui–Pratt–Zaharescu's 2024 Theorem 1.2 and local count Lemma 3.7 are directly credited. The strengthened anchored count follows by summing the local count globally, and their proof §4 instead used one start per good block; the stronger square-case count is a direct corollary of their own local ingredient. The finite-group anchor lemma extends it to arbitrary moduli. Their other hyperelliptic and height results are not claimed strengthened.
- Terence Tao, *A result of Bui–Pratt–Zaharescu, and Erdös problem #437*, 9 August 2024, https://terrytao.wordpress.com/2024/08/09/a-result-of-bui-pratt-zaharescu-and-erdos-problem-437/ , explicitly combines the same smoothness scale with zero-sum subsets to count the square partial products of an increasing sequence, proving the lower count exponent \(\sqrt2\) and an upper bound with exponent \(1/\sqrt2\) for his distinct quantity \(L(X)\). That is a count of concatenated disjoint zero-sum blocks, not the overlapping anchored-start count of Theorem B. His related argument and conjecture are credited; no result on the optimal partial-product sequence count is claimed.
- Newer Grimm and divisibility results such as Korsky, *A Divisibility Problem of Erdős on Consecutive Integers*, hexagon:2612.00203v1, and *Products of three integers in short intervals and Erdős problem 962*, hexagon:2612.09613v1, provide one or some smooth integers in shorter intervals, sufficient for their different divisibility question. They do not assert the dense uniform smooth supply or a distinct-subset power product needed here; no priority is claimed for their question.
- Current preliminary priority screen: exact own GitHub main searches for source DOI, 2211.12467, 97/215 and "Erdos Turk perfect power intervals" return no matching packet (an adjacent independently pursued P1 and conditional all-moduli manuscript is distinct); raw WRS 14045 and AIRR 5021 exact source/author/semantic searches give no matching record. Targeted current/historical primary searches for P3, smooth Davenport power products, and the stronger anchored Bui count returned the listed antecedents, including explicit old smooth-to-Davenport mapping, but no exact combined bounds or anchored count found. Bui's square-case *method* is not novel. Latest live priority and independent cold review requested.
- No all-\(n\) subpolynomial bound, sharp lower bound, exact optimal asymptotic, original-start anchored universal bound, simultaneous single subset across all moduli, or other Erdős–Turk problem is claimed.
