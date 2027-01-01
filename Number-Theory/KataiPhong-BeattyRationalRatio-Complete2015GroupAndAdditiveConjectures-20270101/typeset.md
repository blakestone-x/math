# Beatty rigidity at rational ratios and the complete 2015 Kátai–Phong group and additive conjectures

Blake Stone — January 1, 2027

## Abstract

We prove the remaining rational-ratio case of the repaired Beatty rigidity conjecture for completely multiplicative unimodular functions when both distinct slopes are irrational. The proof turns the rational-multiplier carry structure into approximate constant blocks of function values and iterates those block identities to suppress consecutive gaps on a density-one collection of residue classes. Combined with our rational-affine-dependent, rational-base, and independent-slope results, it establishes complete rigidity for all distinct positive slopes at least one of which is irrational. Two classical conjectures explicitly posed by Kátai and Phong in 2015 follow in their full stated scope: the Beatty quotients generate every positive rational number, and a real completely additive function with asymptotically constant difference along the two Beatty sequences must be a multiple of the logarithm. In fact any logarithmic-density-one subcollection of indices generates the full group, and the additive conclusion holds under convergence in logarithmic probability.

## 1. Rational-ratio rigidity

Let \(f,g:\mathbb N\to\mathbb T\) be completely multiplicative functions. Let \(\alpha,\beta\) be distinct positive irrational numbers such that \(\alpha/\beta\) is rational. Suppose
\[
 \frac1{\log X}\sum_{n\le X}
 \frac{|g(\lfloor\beta n\rfloor)-C f(\lfloor\alpha n\rfloor)|}{n}
 \longrightarrow0 . \tag{1}
\]
Finitely many indices with zero floor terms are ignored. As usual \(|C|=1\).

**Theorem 1.** Under these hypotheses there is \(t\in\mathbb R\) such that
\[
 f(n)=g(n)=n^{it},\qquad C=(\beta/\alpha)^{it}.
 \tag{2}
\]
Conversely (2) gives pointwise vanishing absolute error and thus (1).

Write \(\alpha=a\gamma,\ \beta=b\gamma\) for coprime distinct positive integers \(a,b\) and an irrational positive \(\gamma\). Define \(m=\lfloor\gamma n\rfloor\), \(u=\{\gamma n\}\). The two other floors are
\[
 \lfloor\alpha n\rfloor=am+\lfloor a u\rfloor,\qquad
 \lfloor\beta n\rfloor=bm+\lfloor b u\rfloor. \tag{3}
\]

We use the precise Bohr transfer in our preceding rational-affine and rational-difference companions. Namely, Frantzikinakis–Host arXiv:1804.08556v3 Corollary 1.4 gives irrational-frequency logarithmic cancellation for products of fixed shifted complex disk-valued multiplicative functions. The affine version with positive integer slopes follows for completely multiplicative unit factors by multiplying their arguments by constants to unify slopes and expanding the fixed residue class into additive Fourier characters. Consequently for any fixed nonempty interval Bohr constraint \(\{\vartheta m+c\}\in J\), with irrational \(\vartheta\), a bounded nonnegative squared difference between unit affine factors has zero restricted logarithmic mean only if its unrestricted mean is zero. This follows from Fourier approximation of the interval and ordinary equidistribution, as in the companions. The established input and its application to Bohr correlations are attributed to Frantzikinakis–Host and Teräväinen–Walker; we do not claim a new general correlation theorem here.

Whenever a pair of integers \((i,j)\) satisfies that
\(\{u\in(0,1):\lfloor au\rfloor=i,\ \lfloor bu\rfloor=j\}\)
contains an open interval, we claim
\[
 \frac1{\log X}\sum_{m\le X}
 \frac{|g(bm+j)-C f(am+i)|^2}{m}
 \longrightarrow0 . \tag{4}
\]
Choose a nonempty open interval \(I\) in this set of fractional parts. There exists a nonnegative integer \(h\) with \((h\gamma,(h+1)\gamma)\cap I\) containing a nonempty open interval. Set \(n=\lfloor m/\gamma\rfloor+1+h\). Then
\(\gamma n-m=\gamma(h+1-\{m/\gamma\})\), and a nonempty open interval \(J\subset(0,1)\) of \(\{m/\gamma\}\) places this expression in \(I\). On that irrational interval Bohr set of \(m\), the prescribed floors (3) hold. The map \(m\mapsto n\) is injective because \(\lfloor\gamma n\rfloor=m\), with \(n\asymp m\). The weighted squared error is at most twice its absolute error, and its restricted logarithmic mean is zero by (1). The affine Bohr transfer removes the restriction, proving (4). This also covers \(\gamma<1\); we do not insist on the first inverse offset.

If \(a\ge2\), every internal breakpoint \(i/a\) for \(1\le i\le a-1\) is not a breakpoint of \(\lfloor b u\rfloor\), by coprimality. Choose two small open intervals on its immediately opposite sides, avoiding all other breakpoints. The corresponding carry pairs are \((i-1,j)\) and \((i,j)\) with the same \(j\), so subtracting (4) for them gives
\[
 \frac1{\log X}\sum_{m\le X}
 \frac{|f(am+i)-f(am+i-1)|^2}{m}\to0 .
\]
Summing finitely many gaps by the squared triangle inequality, and using \(f(am)=f(a)f(m)\) by complete multiplicativity, gives the simultaneous family
\[
 \frac1{\log X}\sum_{m\le X}
 \frac{|f(am+i)-f(a)f(m)|^2}{m}\to0
       \quad (0\le i<a). \tag{5}
\]
The \(i=0\) case is exact. Interchanging the roles of \(a,b\) gives the same block family for \(g\) with base \(b\) whenever \(b\ge2\).

**Block iteration.** For any completely multiplicative unimodular function \(F\) satisfying (5) at an integer base \(a\ge2\), we show for every fixed \(r\ge1\) that
\[
 \frac1{\log X}\sum_{m\le X}
 \frac{|F(a^r m+i)-F(a)^r F(m)|^2}{m}\to0
       \quad(0\le i<a^r). \tag{6}
\]
The assertion for \(r=1\) is (5). Write \(i=a j+\ell\), \(0\le\ell<a\), \(0\le j<a^{r-1}\). Use (5) at the fixed affine index \(N=a^{r-1}m+j\). Its nonnegative squared error has vanishing logarithmic mean over this progression because that sum is bounded by a fixed constant times the unrestricted error sum up to \(O(X)\), using injectivity and comparable weights. It gives
\[
 F(a^r m+i)\ \text{equals}\ F(a)F(a^{r-1}m+j)
\]
up to zero logarithmic squared mean. Apply the induction hypothesis to the latter quantity, multiplying by the unit \(F(a)\). The squared triangle inequality proves (6), with no uniformity assertion in the growing parameter \(r\).

Subtract (6) for consecutive \(i,i+1\) to obtain zero logarithmic squared consecutive gap on every residue class modulo \(a^r\) except the final class \(-1\). More precisely reindex \(n=a^r m+i\) and compare the weights, and sum finitely many such classes. Since the squared gap is at most four, its overall limiting upper logarithmic mean is at most \(4/a^r\). Let \(r\to\infty\) after these averaging limits. The full consecutive squared mean is zero. Klurman's established Proposition 5.5 (arXiv:1603.08453v1) then gives \(F(n)=n^{it}\) identically.

If both \(a,b\ge2\), apply this to each function separately. In the allowed carry pair \(i=j=0\), (4) now has the form that the logarithmic squared mean of
\(\lvert b^{it_g}m^{i(t_g-t_f)}-Ca^{it_f}\rvert\)
vanishes. If \(t_g\ne t_f\), the logarithmic mean of \(m^{i(t_g-t_f)}\) is zero, by partial summation or \(\int_1^X x^{i(t_g-t_f)-1}dx=O(1)\); the squared mean would tend to two. Hence \(t_g=t_f=t\) and the constant is \(C=(b/a)^{it}\).

At least one of \(a,b\) is at least two because they are distinct positive integers. If \(a\ge2,b=1\), first obtain \(f(n)=n^{it}\) from the block proof. Then the pair \(i=j=0\) in (4) shows that \(g(m)m^{-it}\) has zero logarithmic squared difference from a unit constant \(\lambda=Ca^{it}\). For any fixed integer \(k\ge1\), restricting that nonnegative mean to multiples of \(k\) gives the same zero mean for \(g(km)(km)^{-it}\). But complete multiplicativity makes this latter function equal to \(g(k)k^{-it}\,g(m)m^{-it}\). The squared triangle bound between the two constant limits therefore forces \(g(k)k^{-it}\lambda=\lambda\) for every \(k\). Thus \(g(k)=k^{it}\) identically, \(\lambda=1\), and \(C=(b/a)^{it}\). The case \(a=1,b\ge2\) follows by swapping the functions and slopes. This proves Theorem 1, including all reciprocal rational ratios and both slope orders. It makes no claim for arbitrary ordinary multiplicative functions at rational ratios; complete multiplicativity was used in the initial block identities.

## 2. Complete corrected Beatty rigidity for all distinct slopes at least one irrational

The companion *The complete rational-affine-dependent Beatty rigidity theorem* (January 1, 2027) establishes full ordinary two-function finite-defect classification for positive irrational slopes of irrational ratio and rational dependence with 1, in particular pure common twists when the two functions are completely multiplicative. The independent-slope and rational-base companion gives pure same-function twists whenever one slope is rational and the other irrational, or when \(1,\alpha,\beta\) are rationally independent. In the rational-base case its same-function result suffices for the following theorem. The present Theorem 1 adds the case where the slopes' ratio is rational and they are both irrational.

**Theorem 2.** Let \(f:\mathbb N\to\mathbb T\) be completely multiplicative, and let \(\alpha,\beta>0\) be distinct, with at least one irrational. Suppose the absolute logarithmic relation (1) holds with \(g=f\). Then \(f(n)=n^{it}\) for some real \(t\) and \(C=(\beta/\alpha)^{it}\). Conversely these functions satisfy the pointwise relation.

All cases are covered by the preceding proofs: if one slope is rational then the other is irrational and the rational-base companion applies; if both are irrational and the ratio is rational use Theorem 1; if the ratio is irrational, use either the independent-slope companion or the rational-affine-dependent companion according to whether \(1,\alpha,\beta\) are rationally independent. The original root-two complete-multiplicative special case of Kátai–Phong (2023) is credited; this is the full corrected general form under unimodularity, complete multiplicativity and absolute logarithmic error. The survey's literal ordinary, disk-valued and signed-logarithmic formulations are not claimed because they have genuine counterexamples.

## 3. The full 2015 group-generation conjecture, with deletion robustness

The primary source I. Kátai and B. M. Phong, *Some unsolved problems on arithmetical functions*, Annales Univ. Sci. Budapest., Sect. Comp. 44 (2015), 233–235, p.233 Conjecture 1, https://ac.inf.elte.hu/Vol_044_2015/233_44.pdf , says: for distinct positive \(\alpha,\beta\) at least one of which is irrational, the multiplicative group generated by
\[
 r_n=\frac{\lfloor\alpha n\rfloor}{\lfloor\beta n\rfloor}
\]
is all \(\mathbb Q_{>0}\). The source explicitly credits its own \(\sqrt2,1\) solution. A. Dubickas, *Multiplicative group generated by quotients of integral parts*, Periodica Mathematica Hungarica 89 (2024), 355–362, DOI10.1007/s10998-024-00599-w, establishes additional groups in the regimes \(0<\alpha<1,\beta=1\) and \(0<10\alpha\le\beta<1\), and states a broader conjecture allowing distinct positive rational slopes provided at least one is not an integer. These earlier partial results are credited. We prove the full 2015 conjecture, not the still broader both-rational variant of Dubickas.

**Theorem 3.** For every such pair \(\alpha,\beta\), and every set \(S\subset\mathbb N\) of logarithmic density one, the group generated by \(r_n\) for \(n\in S\) (ignoring finitely many zero floor terms) equals \(\mathbb Q_{>0}\). In particular the full sequence and every tail generate the entire positive rational group.

Suppose otherwise that the generated subgroup \(H\) is proper. The nontrivial countable abelian group \(\mathbb Q_{>0}/H\) has a nontrivial homomorphism into \(\mathbb T\). Here is a direct justification: choose a nontrivial quotient element and a nontrivial unit-circle character on its cyclic subgroup (a root of unity of the appropriate order if the order is finite). Enumerate the remaining quotient elements. At any step, to extend a character from a subgroup \(L\) to the group generated by \(L\) and a new element \(x\), if no positive power of \(x\) belongs to \(L\) choose its unit value arbitrarily. Otherwise let \(m\) be the least positive integer with \(x^m\in L\), and choose an \(m\)-th root of the existing character's value on \(x^m\). The assignment to \(x\) gives a well-defined extension by writing each element as a product of an element of \(L\) and a power of \(x\), since any relation has exponent divisible by \(m\). Iteration gives the desired nontrivial character, whose restriction to the first cyclic subgroup is unchanged.

Lift such a character to \(\mathbb Q_{>0}\) and restrict it to \(\mathbb N\), giving a nontrivial completely multiplicative \(f:\mathbb N\to\mathbb T\). Nontriviality on \(\mathbb Q_{>0}\) implies nontriviality on positive integers because every positive rational is their quotient. By construction \(f(\lfloor\alpha n\rfloor)=f(\lfloor\beta n\rfloor)\) for every \(n\in S\) with positive arguments. Outside \(S\) the error is at most two; logarithmic density one gives the absolute logarithmic hypothesis (1) with \(g=f,C=1\). Theorem 2 implies \(f(n)=n^{it}\). If \(t=0\), the character is trivial, contradiction.

For \(t\ne0\), all retained ratios \(r_n\) belong to the discrete subset of the positive line \(\{\exp(2\pi j/t):j\in\mathbb Z\}\). Since \(r_n\to\alpha/\beta>0\), along \(n\in S\) they must all equal that limit for every sufficiently large retained \(n\). If \(\alpha/\beta\) is irrational this is impossible, because every \(r_n\) is rational.

If \(\alpha/\beta=a/b\) is rational, both slopes are irrational by the at-least-one hypothesis; write \(\alpha=a\gamma,\beta=b\gamma\), coprime positive integers \(a\ne b\), irrational \(\gamma>0\). Then (3) gives \(r_n=(am+i)/(bm+j)\). Equality with \(a/b\) would require \(bi=aj\); by coprimality and \(0\le i<a,\ 0\le j<b\), this forces \(i=j=0\). But at least one of \(a,b\) is at least two, and the fractional part \(\{\gamma n\}\) is equidistributed, so a fixed open interval of positive length gives a nonzero carry in (3). The indices with this property have positive logarithmic density, and deleting a set of logarithmic density zero leaves infinitely many retained indices in it. Their ratios differ from \(a/b\), contradiction. This proves Theorem 3.

## 4. The full 2015 additive conjecture, with logarithmic-probability robustness

The same actual source Kátai–Phong 2015, p.233 Conjecture 2, asks: if \(F:\mathbb N\to\mathbb R\) is completely additive and
\(F(\lfloor\alpha n\rfloor)-F(\lfloor\beta n\rfloor)\to C\)
for distinct positive \(\alpha,\beta\), at least one irrational, then
\(F(n)=C\log n/\log(\alpha/\beta)\).
We prove that assertion with weaker convergence.

**Theorem 4.** Let \(\alpha,\beta\) satisfy these assumptions and let \(F\) be real completely additive. Suppose \(F(\lfloor\alpha n\rfloor)-F(\lfloor\beta n\rfloor)\) tends to a real constant \(C\) in logarithmic probability, meaning that for every \(\epsilon>0\) the indices with absolute deviation exceeding \(\epsilon\) have logarithmic density zero. Then
\[
 F(n)=\frac{C}{\log(\alpha/\beta)}\log n
 \qquad\text{for every }n\ge1. \tag{7}
\]
In particular this proves the original pointwise hypothesis. Conversely (7) gives the stated pointwise limit of the difference.

Fix any real \(\lambda\). The function \(f_\lambda(n)=e^{i\lambda F(n)}\) is completely multiplicative and unimodular. Continuity of the unit exponential and the uniform bound two turn the assumed convergence in logarithmic probability into the vanishing absolute logarithmic mean of
\[
 f_\lambda(\lfloor\alpha n\rfloor)
     -e^{i\lambda C} f_\lambda(\lfloor\beta n\rfloor).
\]
Indeed the mean is bounded by \(|\lambda|\epsilon\) on the good indices and by twice the exceptional logarithmic proportion, and then \(\epsilon\downarrow0\). Applying Theorem 2, with the slope order chosen as in this display, gives a real \(t_\lambda\) such that
\[
 e^{i\lambda F(n)}=n^{it_\lambda}\quad\text{for all }n,
 \qquad e^{i\lambda C}=(\alpha/\beta)^{it_\lambda}.
\]
Let \(r=\alpha/\beta\ne1\). For each \(n,\lambda\) there are integers \(j,\ell\), possibly depending on both, with
\[
 \lambda F(n)-t_\lambda\log n=2\pi j,\qquad
 \lambda C-t_\lambda\log r=2\pi\ell.
\]
Eliminate \(t_\lambda\) to get
\[
 \lambda\left(F(n)-C\frac{\log n}{\log r}\right)
 \in 2\pi\left(\mathbb Z+\frac{\log n}{\log r}\mathbb Z\right)
 \quad\text{for every real }\lambda.
\]
The right side is a countable set. If the bracket were nonzero for any fixed \(n\), its multiples over all real \(\lambda\) would form an uncountable set, contradiction. This proves (7) without requiring any regularity of the possible choices \(t_\lambda\). Its converse follows from the elementary floor-ratio limit. Hence both explicitly stated 2015 conjectures are solved in their full original scope.

## References and exact scope

- I. Kátai and B. M. Phong, *Some unsolved problems on arithmetical functions*, Annales Univ. Sci. Budapest., Sect. Comp. 44 (2015), 233–235, actual p.233 Conjectures 1 and 2, primary https://ac.inf.elte.hu/Vol_044_2015/233_44.pdf . The at-least-one-irrational condition is explicit in the original.
- I. Kátai, *Some old and new problems on arithmetical functions*, Annales Univ. Sci. Budapest., Sect. Comp. 55 (2023), 133–150, DOI10.71352/ac.55.133, §9 Conjecture 7. Its later irrational-ratio rigidity question is included in Theorem 2 under the repaired unimodular complete-multiplicative absolute-logarithmic formulation; the literal survey's disk, ordinary and signed variants have counterexamples.
- I. Kátai and B. M. Phong, *On the multiplicative group generated by \(\{\lfloor\sqrt2 n\rfloor/n:n\in\mathbb N\}\)*, Acta Math. Hungar. 145 (2015), 80–87, DOI10.1007/s10474-014-0464-7, original root-two group and additive cases; subsequent papers II–V, including DOI10.7546/nntdm.2023.29.2.348-353, give the earlier complete-multiplicative absolute-logarithmic root-two theorem.
- A. Dubickas, *Multiplicative group generated by quotients of integral parts*, Periodica Mathematica Hungarica 89 (2024), 355–362, DOI10.1007/s10998-024-00599-w, earlier special-case progress and broader both-rational conjecture explicitly distinguished.
- N. Frantzikinakis and B. Host, arXiv:1804.08556v3 Corollary 1.4, established complex irrational-frequency logarithmic cancellation; J. Teräväinen and A. Walker, arXiv:2303.12574v1 (Math. Z. 2025), established adjacent Bohr correlations and rational-ratio carry structure for Liouville. O. Klurman, arXiv:1603.08453v1 Proposition 5.5, established consecutive-gap rigidity.
- Our preceding manuscripts on rational-base/independent-slope Beatty rigidity, exact rational differences, and full rational-affine dependence (January 1, 2027). Theorem 2 combines these substantive companion results with the rational-ratio case proved here. The earlier \(\sqrt2\) and modern general Beatty-correlation antecedents, including Hexagon 2612.03286v3 complex inverse theorem for independent slopes, are explicitly credited in those companions.

The exact current/historical searches found the old named conjectures and their root-two and Dubickas partial results but no complete result for all distinct slopes at least one irrational. The new rational-ratio iteration completes the cases of the corrected complete-multiplicative rigidity theorem, yielding the full original 2015 group and additive conjectures. Neither a both-rational group theorem nor ordinary-multiplicative rigidity at rational ratios is asserted. The argument is unconditional using the established FH and Klurman results, without invoking any reported OpenAI theorem or unproved hypothesis.

### Exact companion references

- [Rational-base and independent-slope rigidity](https://github.com/blakestone-x/math/tree/2bb1bddf6b90e76c65f569c5191a65d9f16e8638/Number-Theory/KataiPhong-BeattyRigidity-AllIrrationalRationalBase-IndependentSlopes-20270101).
- [Rational-difference exact classification](https://github.com/blakestone-x/math/tree/c3cb177fd5acc6de1cc728296f4606c0c2ecf178/Number-Theory/KataiPhong-BeattyRigidity-RationalDifference-ExactOrdinaryPeriodicDefects-20270101).
- [Rational-affine dependence and corrected irrational-ratio conjecture](../KataiPhong-BeattyRigidity-AllRationalAffineDependence-FullCorrectedIrrationalRatioConjecture-20270101/paper.md).
