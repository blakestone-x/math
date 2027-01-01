# Density-gap rigidity of consecutive quotients: the Kátai–Phong finite-law conjecture and the role of complete additivity

## Abstract

For a completely multiplicative function \(f:\mathbb N\to\mathbb T\), we prove that if one nonempty open arc has zero upper logarithmic occurrence density among \(f(n+1)\overline{f(n)}\), then \(f(n)=n^{it}h(n)\), where h has finite order. More precisely, the positive-upper-logarithmic support is either the whole circle or a full finite cyclic group, and in the finite case every root occurs in arbitrarily small neighborhoods with positive lower logarithmic density. This settles the finite-law conjecture for completely multiplicative functions in Kátai–Phong (2021, Conjecture 4), and proves the stronger missing-arc assertion in the completely additive case. Their Conjectures 5 and 6 as literally stated for ordinary additive functions are false: a single-prime divisibility indicator with irrational coefficient has a three-point limiting difference law but no logarithm-plus-torsion representation. We explicitly credit the pointwise Kátai–Subbarao theorem already proved by Klurman–Mangerel, and the 2025 fixed-arithmetic-progression concentration and aperiodicity machinery of Charamaras–Mountakis–Tsinas. The new argument uses a fixed CRT progression and relative log-density estimates rather than pointwise recurrence.

## 1. Statements and source scope

Write \(\mathbb T=\{z\in\mathbb C:|z|=1\}\) and let
\[
R_f(n)=f(n+1)\overline{f(n)}
\]
for a completely multiplicative unimodular function f. A subset \(S\subseteq\mathbb N\) has upper logarithmic density
\[
\overline d_{\log}(S)=
 \limsup_{X\to\infty}\frac1{\log X}\sum_{\substack{n\le X\\n\in S}}\frac1n,
\]
and lower logarithmic density is defined with liminf. We say a point z belongs to the logarithmic support of \(R_f\) if every open arc neighborhood \(I\) of z satisfies \(\overline d_{\log}\{n:R_f(n)\in I\}>0\). This is not the same as the pointwise set of subsequential limits.

**Theorem 1 (density-gap rigidity).** Either the logarithmic support is all \(\mathbb T\), or there are \(t\in\mathbb R\) and a completely multiplicative \(h:\mathbb N\to\mathbb T\) of finite order such that \(f(n)=n^{it}h(n)\) for every n. In the latter case let K be the minimal positive integer with \(h^K\equiv1\). Then the logarithmic support is exactly \(\mu_K=\{z:z^K=1\}\). More strongly, every open neighborhood of each \(z\in\mu_K\) is visited by \(R_f\) with positive lower logarithmic density. If f has at least one pretentious power in the sense defined below, but is not a finite-order twist of \(n^{it}\), every nonempty open arc is likewise visited with positive lower logarithmic density. In the general full-circle case we claim only positive **upper** logarithmic density.

**Corollary 2.** Suppose the empirical distribution of \(R_f(n)\) converges weakly to a probability measure with finite support \(A\subset\mathbb T\), with positive mass at every point of A. Then there are \(t\in\mathbb R\) and a completely multiplicative h of exact finite order K such that \(f(n)=n^{it}h(n)\) and \(A=\mu_K\). The natural limiting masses, assumed to exist, equal the natural limiting masses of \(R_h(n)\).

The exact source is Imre Kátai and Bui Minh Phong, *On a conjecture regarding multiplicative functions*, Annales Univ. Sci. Budapest., Sect. Comp. 52 (2021), 187–194, DOI 10.71352/ac.52.187; primary PDF https://ac.inf.elte.hu/Vol_052_2021/doi/187_52.pdf . Conjecture 4 in their Section 2 (p.189) assumes complete multiplicativity and (2.1) concentration in mean distance to A and (2.2) positive limiting nearest-point proportions for every member of A. It predicts that every member of A is a root of unity of some common order, and concludes the finite-order logarithmic twist. Theorem 1 of that paper proves the cases of at most two support points and part of the three-point case. Corollary 2 proves the full statement, including the stronger exact cyclic support. Their Conjectures 5 and 6 on p.192–193 concern an ordinary additive function \(H\) and the distribution of \(H(n+1)-H(n)\pmod1\). Theorem 1 above proves the intended density-gap and finite-law conclusions in the completely additive case; Section 5 below disproves their literal ordinary-additive assertions.

There is an important earlier result which is distinct from our statement: O. Klurman and A. P. Mangerel, *Rigidity theorems for multiplicative functions*, Math. Ann. 372 (2018), 651–697, DOI 10.1007/s00208-018-1724-6, Theorem 1.4, already proved the Kátai–Subbarao **pointwise limit-point** classification (including the full circle or a finite cyclic group). See also their Remark 2.16 on positive upper density for the finite-order case. We do not claim that theorem as new. The new issue here is allowing infinitely many exceptional occurrences on an arc of zero density, and deriving an exact rigidity conclusion from that weaker hypothesis.

## 2. Published analytic inputs and fixed pretentious powers

For multiplicative functions \(g_1,g_2:\mathbb N\to\{z:|z|\le1\}\), put
\[
\mathbb D(g_1,g_2;X)^2=
\sum_{p\le X}\frac{1-\Re(g_1(p)\overline{g_2(p)})}{p}.
\]
We write \(\mathbb D(g_1,g_2)<\infty\) if the same sum over all primes is finite. A function is called pretentious here if it has finite distance to some fixed \(\chi(n)n^{it}\) with \(\chi\) a Dirichlet character and t real. It is strongly aperiodic if for every fixed \(B\ge1\), the infimum of the distance at scale X over \(\chi\) of modulus at most B and \(|t|\le BX\) tends to infinity. We will not silently identify these two notions of nonpretentiousness.

We use the following established results.

1. Tao, *The logarithmically averaged Chowla and Elliott conjectures for two-point correlations*, Forum Math. Pi 4 (2016), e8, DOI 10.1017/fmp.2016.6, arXiv:1509.05422, Theorem 1.3 and Corollary 1.5. For fixed nonproportional integer affine forms with positive leading coefficients, the logarithmically averaged two-point correlation of bounded multiplicative functions tends to zero if one factor is strongly aperiodic. The quantitative version implies: for every \(\eta>0\) there exists \(B\) depending only on \(\eta\) and these forms such that if the normalized absolute correlation at sufficiently large X is at least \(\eta\), one factor (the one designated in the theorem) has distance bounded by B to \(\chi(n)n^{it}\) at scale X, with character modulus at most B and \(|t|\le BX\). We use the quantitative inverse only for \(n,n+1\), and the vanishing conclusion on fixed affine forms. See also the exact restatement as Theorem A of the following source.
2. D. Charamaras, A. Mountakis and K. Tsinas, *On multiplicative recurrence along linear patterns*, J. Lond. Math. Soc. 112 (2025), e70292, DOI 10.1112/jlms.70292, arXiv:2412.03504v2 (August 24, 2025), primary PDF https://arxiv.org/pdf/2412.03504v2. Their Lemma 2.10 (an earlier result of Elliott) says: if the above infimum with fixed B is bounded for **all** large X, there is a fixed character and a fixed real t to which the function has finite distance. Their Corollary 2.6 says a finite-valued nonpretentious multiplicative function is strongly aperiodic. Their Corollary 2.7 gives a more general result when some power is pretentious. We use Corollary 2.6 on a finite-valued auxiliary function.
3. The same 2025 source, Lemma 2.13, is a logarithmically averaged concentration estimate along fixed arithmetic progressions, with an absolute implicit constant. In the special case needed here, if \(F:\mathbb N\to\mathbb T\) is multiplicative with \(\mathbb D(F,1)<\infty\), \(N\) is a prime, Q is an integer divisible by all primes \(\le N\), and \((a,Q)=1\), then
\[
\frac1{\log X}\sum_{j\le X}\frac1j
 \left|F(Qj+a)-\exp\left(\sum_{\substack{p\le X\\p\nmid Q}}
                         \frac{F(p)-1}{p}\right)\right|
\le C_0\left(\mathbb D(F,1;N,X)+N^{-1/2}+o(1)\right). \tag{2.1}
\]
Here \(\mathbb D(F,1;N,X)^2\) is the tail sum over \(N<p\le X\). The \(o(1)\) is as \(X\to\infty\) with the progression fixed, and can depend on its coefficients. We use the principal character of conductor 1 and Archimedean parameter 0 in that lemma. The constant is absolute; crucially this estimate is normalized over the progression parameter j, not over all integers n in a larger interval containing a tiny proportion of selected residues. No uniformity in varying progressions is needed.
4. Klurman–Mangerel, loc. cit., Lemma 2.8, uses the standard nearest-root construction to split a function with a pretentious power into a finite-valued factor and a 1-pretentious factor after removing its Archimedean twist. We give the short construction below for transparency.

We explicitly distinguish these old analytic tools from the new density-gap application. Charamaras–Mountakis–Tsinas Theorem 1.1 already proves positive upper logarithmic recurrence near the **identity** for appropriate pairs of linear forms, including \(n,n+1\), and Remark 1 gives positive lower log density in specified cases. We do not claim a new identity recurrence theorem. The relevant new assertion is that a **missing arbitrary open arc** forces a finite-order twist, in the 2021 source's density setting.

### Lemma 1. A missing arc gives a fixed pretentious power.

Suppose some nonempty open arc I has \(\overline d_{\log}\{n:R_f(n)\in I\}=0\). Choose a continuous nonnegative function \(\phi\) supported in I whose Haar integral \(m>0\). Then its logarithmic average along \(R_f(n)\) tends to zero. Uniformly approximate \(\phi\) by a trigonometric polynomial
\[
P(z)=\sum_{j=-J}^{J}c_jz^j
\]
to within \(m/8\), using the standard trigonometric polynomial approximation theorem. Its constant coefficient satisfies \(|c_0-m|\le m/8\). The logarithmic average of \(P(R_f(n))\), normalized by \(\log X\), has modulus at most \(m/8+o(1)\). As \((1/\log X)\sum_{n\le X}1/n\to1\), the nonconstant terms must have combined absolute contribution bounded below by a positive constant for every sufficiently large X. Since the negative-frequency moments are conjugates of the positive ones, there exist \(\eta>0\) and fixed J such that at each sufficiently large X some \(1\le j\le J\) satisfies
\[
\left|\frac1{\log X}\sum_{n\le X}
                 \frac{f(n+1)^j\overline {f(n)^j}}{n}\right|\ge\eta.\tag{2.2}
\]
Apply the inverse consequence of Tao's theorem to the designated factor \(f^j\) on the affine forms \(n+1,n\), reducing \(\eta\) slightly if needed. For each such X, there are a character \(\chi_X\) of bounded modulus and \(|t_X|\ll X\) such that \(\mathbb D(f^j,\chi_X n^{it_X};X)\ll1\). The bounds are uniform in the finitely many j.

Now put \(L=\operatorname{lcm}(1,\ldots,J)\). Raise the two functions to \(L/j\); at primes coprime to the character modulus, \(|u^r-v^r|\le r|u-v|\) for unit complex u,v, and at the remaining primes the contribution is unchanged. Thus at every sufficiently large X,
\[
\mathbb D(f^L,\chi_X^{L/j}n^{it_X L/j};X)\ll1,\quad
 |t_X L/j|\ll X.\tag{2.3}
\]
The character modulus is still bounded. A fixed enlargement of the bounds covers the finitely bounded initial X as well. Charamaras–Mountakis–Tsinas Lemma 2.10 now supplies a fixed character and fixed real exponent at finite overall distance from \(f^L\). This proves the lemma. Notice the use of the common multiple L: we have not asserted that one of the indices j in (2.2) recurs on a sufficiently dense sequence of scales without proof.

### Lemma 2. Structure at the minimal pretentious power.

Suppose some power of f is pretentious and choose k least positive with this property. Choose a fixed \(\chi\) modulo q and a real s such that \(\mathbb D(f^k,\chi n^{is})<\infty\). Remove the twist by writing \(f_0(n)=f(n)n^{-is/k}\). Then \(f_0^k\) pretends to \(\chi\), and k remains the minimal pretentious power (multiplying by a fixed twist does not affect the existence of a pretentious approximation).

Define \(\widetilde\chi\) completely multiplicatively by agreeing with \(\chi\) on primes not dividing q and assigning 1 to all primes dividing q. Let m be the order of \(\chi\) on the units modulo q. For every prime p choose \(g(p)\) to be a kth root of \(\widetilde\chi(p)\) nearest to \(f_0(p)\) on the unit circle, and extend g completely multiplicatively. Then
\[
g^k=\widetilde\chi,\qquad g^{km}\equiv1,\qquad
\mathbb D(f_0,g)<\infty.\tag{2.4}
\]
Indeed the principal difference of arguments \(\theta\) between \(f_0(p)\) and \(g(p)\) can be chosen with \(|\theta|\le\pi/k\), and \(1-\cos\theta\le 1-\cos(k\theta)\). At primes not dividing q the latter quantity equals \(1-\Re(f_0(p)^k\overline{\chi(p)})\), whose sum weighted by \(1/p\) is finite; the finitely many primes dividing q cause no issue. Define \(F=f_0\overline g\); it is completely multiplicative, unimodular, and \(\mathbb D(F,1)<\infty\).

For every \(1\le j<k\), \(g^j\) is nonpretentious: otherwise raising the approximation in (2.4) to j and using the pretentious triangle inequality with a putative approximation for \(g^j\) would make \(f_0^j\), hence \(f^j\), pretentious, contradicting minimality. Each \(g^j\) is finite-valued, so Corollary 2.6 of the 2025 source implies it is strongly aperiodic. Therefore the fixed-affine-form log correlations of \(g^j\) with any bounded multiplicative second factor vanish, for all \(1\le j<k\), by Tao's theorem. This avoids any appeal to a conjectural ordinary Elliott estimate or to unsupported equality of strong and ordinary nonpretentiousness.

## 3. Fixed-CRT recurrence at every attainable multiplier

Retain the decomposition \(f_0=g F\) of Lemma 2. We prove a quantitative support statement:

**Lemma 3.** For every fixed positive integer A divisible by \(2q\) and every \(\epsilon>0\),
\[
\underline d_{\log}\{n:|R_{f_0}(n)-\overline{f_0(A)}|<\epsilon\}>0. \tag{3.1}
\]

Choose a sufficiently large prime cutoff \(N\) including all prime divisors of A and q. We will specify how large in terms of \(\epsilon,k,F\). Let
\[
M=\operatorname{lcm}\left(q,\prod_{p\le N}p\right).
\]
By the Chinese remainder theorem, choose a residue \(a\bmod M\) with \(1\le a\le M\) such that \(a\equiv1\bmod q\), \((a,M)=1\) and \((Aa+1,M)=1\). Indeed for p dividing q these follow since A is divisible by q; for all other primes \(p\le N\) choose a residue avoiding 0 and, when \(p\nmid A\), \(-A^{-1}\bmod p\). Because \(2\mid A\), at p=2 the only forbidden residue is 0. For odd p at most two residues are forbidden, leaving at least one. These conditions are compatible with the prime powers in q.

For \(u=Mj+a\) with \(j\ge1\), both u and \(Au+1\) are coprime to every prime \(\le N\). Also \(u\equiv Au+1\equiv1\bmod q\), hence by (2.4) the unit-valued ratio
\[
G_j=g(Au+1)\overline{g(u)}
\]
obeys \(G_j^k=1\). For \(1\le j_0<k\), its \(j_0\)-th logarithmic moment tends to zero along \(j\le X\), since the two affine forms \(AMj+Aa+1\), \(Mj+a\) have determinant \(AMa-M(Aa+1)=-M\ne0\), and \(g^{j_0}\) is strongly aperiodic. On \(\mu_k\) the exact indicator of 1 is \(k^{-1}\sum_{j_0=0}^{k-1}z^{j_0}\). It follows, including the trivial \(k=1\) case, that
\[
\lim_{X\to\infty}\frac1{\log X}
   \sum_{\substack{j\le X\\G_j=1}}\frac1j=\frac1k. \tag{3.2}
\]
This is a relative density in the progression variable j.

Apply (2.1) to F on the two progressions \(u=Mj+a\) and \(Au+1=AMj+(Aa+1)\). Their residues are coprime to their respective strides: \((a,M)=1\) by construction, \((Aa+1,M)=1\) likewise, and \((Aa+1,A)=1\) identically. Both strides contain every prime at most N and have the **same set of prime divisors**, because all prime divisors of A are already in M. Consequently the exponential centers in (2.1) are identical for these two applications, even if their common value depends on X and does not converge. The triangle inequality gives
\[
\limsup_{X\to\infty}\frac1{\log X}
 \sum_{j\le X}\frac{|F(Au+1)-F(u)|}{j}
\le 2C_0\big(\mathbb D(F,1;N,\infty)+N^{-1/2}\big). \tag{3.3}
\]
The tail on the right tends to zero as \(N\to\infty\). This inference does not assume uniformity over varying progressions: first choose fixed N and the associated fixed M,a, then take \(X\to\infty\), and use the absolute constant in (2.1).

Choose N sufficiently large that the right side of (3.3) is less than \(\epsilon/(4k)\), increasing it as needed to contain the fixed prime divisors. By Markov's inequality the upper log proportion of \(j\) with \(|F(Au+1)-F(u)|\ge\epsilon/2\) is less than \(1/(2k)\). Combining with (3.2), the lower logarithmic proportion of \(j\) with both \(G_j=1\) and \(|F(Au+1)-F(u)|<\epsilon/2\) is at least \(1/(2k)\). For each such j the decomposition and unimodularity give
\[
|f_0(Au+1)\overline{f_0(u)}-1|
=|F(Au+1)\overline{F(u)}-1|<\epsilon/2.
\]
Complete multiplicativity gives \(f_0(Au)=f_0(A)f_0(u)\), so
\[
R_{f_0}(Au)=\overline{f_0(A)}\, f_0(Au+1)\overline{f_0(u)}.
\]
Thus the desired distance is less than \(\epsilon/2<\epsilon\).

Finally the image index \(Au=A(Mj+a)\) has fixed positive step \(AM\). The harmonic weight \(1/(A(Mj+a))\) equals \(1/(AMj)+O_{A,M,a}(j^{-2})\). The upper cutoff \(Au\le Y\) corresponds to \(j\le (Y/A-a)/M\); the logarithm of that cutoff divided by \(\log Y\) tends to one. Applying these observations to the preceding lower log proportion proves that the lower logarithmic density in actual indices is at least \(1/(2kAM)>0\). This proves (3.1). The density can be very small; it need not be uniform in A or in the arc.

## 4. Completion of the rigidity theorem

An elementary algebraic observation will be useful. If a completely multiplicative unimodular function \(w\) is not of finite order, the values \(w(r)^\ell\), over \(r\in\mathbb N\) and \(\ell\ge0\), approximate any prescribed point of \(\mathbb T\). Indeed if an irrational argument occurs, nonnegative integer powers of that value are dense. Otherwise all values are roots of unity, but their orders must be unbounded: bounded orders would divide a single common multiple, forcing finite order. Roots of a primitive order tending to infinity have gaps tending to zero, so their nonnegative powers approximate any fixed point. If instead w has minimal finite order K, its image is exactly \(\mu_K\). The image is a finite multiplicatively closed set containing 1, hence a subgroup (inverses are positive powers); its order equals K by minimality.

Suppose first that f has some pretentious power and remove its fixed Archimedean twist as in Lemma 2. If \(f_0\) is not of finite order, given any target \(z\in\mathbb T\) and any tolerance \(\epsilon>0\), we can choose \(A=2q\,r^\ell\) with
\[
|\overline {f_0(A)}-z|<\epsilon/3.
\]
This follows from the preceding observation applied to \(w=f_0\), since \(f_0(A)=f_0(2q)f_0(r)^\ell\). Lemma 3 (with tolerance \(\epsilon/3\)) shows that \(R_{f_0}(n)\) comes within \(2\epsilon/3\) of z on a set of positive lower logarithmic density. Restoring the twist changes the quotient by the factor \((1+1/n)^{is/k}\to1\). Removing finitely many indices has no effect on either logarithmic density, so the \(\epsilon\)-neighborhood of z is visited by \(R_f\) with positive lower logarithmic density. This proves the stronger positive-lower-density statement under the existence of a pretentious power and the nonfinite-twist assumption.

If some arc has zero upper logarithmic density, Lemma 1 gives a pretentious power, and the preceding argument forces \(f_0\) to be of finite order. This proves the rigidity implication. Conversely if \(f(n)=n^{it}h(n)\) with h of finite order K, \(R_f(n)\) has distance tending to zero from \(\mu_K\), so any open arc at positive distance from those roots has zero upper logarithmic density. The support is a subset of \(\mu_K\).

To see that no root is lost and to get a positive lower logarithmic density statement, apply Lemmas 2 and 3 to h itself, which has a pretentious power since \(h^K=1\). If the Archimedean parameter of that approximation is s, we may take it equal to zero. To justify this, any finite-valued completely multiplicative h has some finite order K; raising a finite-distance approximation for \(h^k\) to \(K\) times the order of its character gives finite distance between 1 and \(n^{isK m}\). For a fixed nonzero real v, \(\mathbb D(1,n^{iv})=\infty\) (by the prime number theorem and partial summation, or the pole and non-pole of \(\zeta\) at \(1\) and \(1+iv\)). Hence s=0. Alternatively minimize the positive power pretending to an untwisted character and use the same observation to establish minimality among all pretentious powers. We thus have \(h_0=h\). Its image is \(\mu_K\). For any \(z\in\mu_K\), pick r with \(h(r)=\overline z/h(2q)\) and choose \(A=2qr\), so \(\overline{h(A)}=z\) exactly. Lemma 3 gives positive lower log density in every neighborhood of z. For a sufficiently small neighborhood this is precisely occurrence of the root for \(R_h\), which already takes values in \(\mu_K\). The negligible Archimedean quotient factor again transfers the result to \(R_f\). This completes Theorem 1.

For Corollary 2, a finite-support natural limiting measure misses an open arc disjoint from its support; by weak convergence one can choose a smaller open arc with closure disjoint from the support, whose natural occurrence density is zero. Natural density zero implies logarithmic density zero by partial summation: if \(S(X)=o(X)\) then
\[
\sum_{\substack{n\le X\\n\in S}}\frac1n
=S(X)/X+\int_1^X S(t)t^{-2}\,dt=o(\log X).
\]
Theorem 1 gives the finite-order twist. The twist changes each quotient by a factor tending to 1, so any continuous test function has the same limiting average for \(R_h\) as for \(R_f\). Since \(R_h\) lies exactly in \(\mu_K\), the weak limit is supported there, and its mass at each root is the natural occurrence density of that root for \(R_h\) (choose a continuous function equal to 1 at that root and 0 at all other roots). No root can have mass zero because natural density zero would imply log density zero, contrary to the positive lower log density just proved. Thus \(A=\mu_K\).

The source conditions (2.1)–(2.2) imply exactly the finite-support weak convergence used here: let \(B(n)\in A\) be a nearest point, with any deterministic tie rule. Mean distance \(|R_f(n)-B(n)|\to0\) implies a zero-density ambiguous region if \(|A|>1\), since any tie between distinct points has distance at least half their minimum separation. Hence the empirical law of \(B(n)\) tends to the specified positive masses according to (2.2), and uniform continuity transfers every continuous test function to \(R_f(n)\). If \(|A|=1\), no ties occur. Therefore Corollary 2 proves the source's entire Conjecture 4 with its exact hypotheses.

If \(H\) is **completely additive**, \(f(n)=e^{2\pi i H(n)}\) is completely multiplicative. Theorem 1 implies that if \(H(n+1)-H(n)\pmod1\) avoids any positive-length interval with zero natural density, then for some \(\tau\in\mathbb R\) and some K
\[
H(n)\equiv\tau\log n+E(n)\pmod1,\qquad KE(n)\equiv0\pmod1.
\]
Indeed \(E(n)=H(n)-\tau\log n\) is completely additive and the corresponding exponential is h. This proves the completely additive version of Conjecture 6. For the completely additive finite-law version of Conjecture 5, the limiting distribution on \([0,1)\) pushes forward under the circle exponential to the corresponding limiting measure on \(\mathbb T\). Corollary 2 gives the exact natural masses for \(E(n+1)-E(n)\pmod1\) via its finite cyclic support; the identification is on the circle with residues represented in \([0,1)\), so no ambiguity at the phase boundary is needed.

## 5. Ordinary additivity: explicit counterexamples to Conjectures 5 and 6 as written

The source carefully distinguishes its notation \(\mathcal A\) for additive functions from \(\mathcal A^*\) for completely additive ones (p.187, Introduction). In Section 3, p.192, Conjecture 5 says that \(H(n)\) is an additive function and its modular consecutive difference has a finite supported limiting law. Conjecture 6 (p.193) takes \(H\) and its difference “as above” and supposes the ordinary density of the modular difference in an interval tends to zero. Neither statement in that section imposes complete additivity. This matters.

Fix a prime \(p\ge3\) and a real irrational \(\alpha\in(0,1/4)\). Define
\[
H(n)=\alpha\,{\bf1}_{p\mid n}.
\]
For coprime m,n at most one is divisible by p, whence \(H(mn)=H(m)+H(n)\). Thus H is additive, but it is not completely additive since \(H(p^2)=H(p)\ne2H(p)\). Its modular consecutive difference \(\delta(n)\) has the exact frequencies
\[
\begin{array}{c|c|c}
n\bmod p &\delta(n)\pmod1 &\text{natural density}\\ \hline
0 &1-\alpha &1/p\\
-1 &\alpha &1/p\\
\text{all others}&0&1-2/p.
\end{array}
\]
The three values are distinct and the masses are positive. Also any interval contained strictly between \(\alpha\) and \(1-\alpha\) (for example \([1/3,2/3)\)) has occurrence density zero, in fact no occurrences.

Suppose the representation predicted by either conjecture held: there exist real \(\tau\), a function E and a positive integer \(\ell\) with \(H(n)\equiv\tau\log n+E(n)\pmod1\) and \(\ell E(n)\equiv0\pmod1\) for all n. It follows that \(\ell H(n)-\ell\tau\log n\in\mathbb Z\) for all n. At two distinct primes \(r,s\ne p\) we get \(\ell\tau\log r,\ell\tau\log s\in\mathbb Z\). If \(\tau\ne0\), their ratio would make \(\log r/\log s\) rational, impossible by unique prime factorization (a positive rational equality would give \(r^u=s^v\) for positive integers u,v). Thus \(\tau=0\). At n=p the same condition now demands \(\ell\alpha\in\mathbb Z\), contradicting irrationality. There is no such representation even if E were allowed to be arbitrary rather than additive. Hence both Conjectures 5 and 6 in their literal ordinary-additive form are false. If the intended class was completely additive, the positive conclusions in Section 4 establish the corrected version.

## 6. Attribution and scope

The proof above relies on Tao's published logarithmic two-point theorem, Elliott's bounded-all-scales pretentiousness criterion, the Klurman–Mangerel pointwise rigidity antecedent and nearest-root method, and the 2025 Charamaras–Mountakis–Tsinas finite-value aperiodicity and fixed-AP concentration results. We claim no new proof of any of those analytic theorems. Their combination with a fixed CRT progression gives a density-relative proof at arbitrary target points. In particular, we did not apply a concentration estimate on an arbitrary tiny subset where it has no relative error guarantee, nor did we identify strong aperiodicity with plain absence of a fixed pretentious approximation for general functions.

A first-priority source screen using the exact Kátai–Phong 2021 title, conjecture numbers, density-gap formulations, quotient rigidity and author names returned the established older pointwise result and current identity recurrence results, not an exact proof of the 2021 density-gap assertion for arbitrary targets. The later 2022 Kátai–Phong memorial survey discusses older pointwise conjectures rather than this density variant. Own repository exact source/author and raw WRS 14,045-entry and AIRR 5,021-entry targeted checks returned no match. Independent current and historical source checks and cold proof review are requested.

No ordinary Elliott theorem, ordinary full-circle equidistribution, or existence of a natural limiting distribution for all f is claimed. The finite-law assertion assumes the empirical distribution exists, as does the source conjecture. In the general full-circle alternative, an arc has positive upper logarithmic density; stronger lower logarithmic recurrence is proved when at least one pretentious power exists. For finite-order twists all roots have positive lower logarithmic occurrence density. The counterexamples concern exactly the literal additive (not completely additive) source class.

### References

- I. Kátai and B. M. Phong, On a conjecture regarding multiplicative functions, Annales Univ. Sci. Budapest., Sect. Comp. 52 (2021), 187–194, Conjectures 4–6, DOI 10.71352/ac.52.187.
- T. Tao, The logarithmically averaged Chowla and Elliott conjectures for two-point correlations, Forum Math. Pi 4 (2016), e8, DOI 10.1017/fmp.2016.6, arXiv:1509.05422.
- O. Klurman and A. P. Mangerel, Rigidity theorems for multiplicative functions, Math. Ann. 372 (2018), 651–697, Theorem 1.4, Lemma 2.8, Remark 2.16, DOI 10.1007/s00208-018-1724-6.
- D. Charamaras, A. Mountakis and K. Tsinas, On multiplicative recurrence along linear patterns, J. Lond. Math. Soc. 112 (2025), e70292, Lemma 2.10, Corollaries 2.6–2.7, Lemma 2.13, Theorem A, DOI 10.1112/jlms.70292, arXiv:2412.03504v2.
