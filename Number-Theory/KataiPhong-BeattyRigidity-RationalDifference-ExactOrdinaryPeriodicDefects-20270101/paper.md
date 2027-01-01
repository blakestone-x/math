# Exact Beatty rigidity for irrational slopes with rational difference

Blake Stone — January 1, 2027

## Abstract

We complete the rational-difference family of Kátai's Beatty multiplicative rigidity question for arbitrary ordinary unimodular multiplicative functions, including two distinct initial functions and the absolute logarithmic hypothesis. If the difference of the two irrational positive slopes is a nonzero integer \(q\), every solution is a common Archimedean twist times a unimodular multiplicative function depending only on \(\gcd(n,|q|)\); every such function is indeed a solution. If their difference is nonintegral rational, the periodic defect disappears and the only solutions are pure common Archimedean twists. In particular complete multiplicativity always forces pure rigidity in this dependent rational-difference family, despite the genuine parity counterexample for ordinary multiplicativity. The key mechanism uses shifted dilations, Bohr-set correlation transfer, and a positive fraction of residue classes for every sufficiently large prime; the Chinese remainder theorem amplifies these partial classes into a full shifted-gap relation. An elementary reduction to Klurman's consecutive-gap theorem then gives the exact prime-power defects.

## 1. Source and exact theorem

Let \(\mathbb T\) be the complex unit circle. Let \(f,g:\mathbb N\to\mathbb T\) be ordinary multiplicative functions, with \(f(1)=g(1)=1\). For positive irrational slopes \(\alpha,\beta\) with nonzero rational difference impose
\[
 \frac1{\log X}\sum_{n\le X}
 \frac{|g(\lfloor\beta n\rfloor)-C f(\lfloor\alpha n\rfloor)|}{n}
 \longrightarrow0 . \tag{1}
\]
Finitely many zero floor arguments are ignored. The hypothesis forces \(|C|=1\) by the reverse triangle inequality. Pointwise vanishing absolute error and natural-mean vanishing absolute error each imply (1).

**Theorem.**

(a) Suppose \(\beta-\alpha=q\in\mathbb Z\setminus\{0\}\) and put \(Q=|q|\). Then (1) holds if and only if there exist \(t\in\mathbb R\) and an ordinary unimodular multiplicative function \(h\) of the form
\[
 h(n)=\prod_{p^e\parallel Q} h_p(\min(v_p(n),e)),\qquad
 h_p(0)=1,\quad h_p(j)\in\mathbb T\ (1\le j\le e),
 \tag{2}
\]
such that
\[
 f(n)=g(n)=n^{it}h(n),\qquad C=(\beta/\alpha)^{it}.
 \tag{3}
\]
The local parameters in (2) are arbitrary. When \(Q=1\) the product is empty and \(h=1\). The function \(h\) depends only on \(\gcd(n,Q)\) and is \(Q\)-periodic.

(b) Suppose \(\beta-\alpha=a/b\) is a reduced nonintegral rational with \(a\ne0,\ b\ge2\). Then (1) holds if and only if
\[
 f(n)=g(n)=n^{it},\qquad C=(\beta/\alpha)^{it} \tag{4}
\]
for some real \(t\).

(c) In both cases, even if only one of \(f,g\) is completely multiplicative, the conclusion is the pure twist (4).

The condition that the slopes differ by a nonzero rational ensures that their ratio is irrational, since otherwise \(\alpha,\beta\) would be rational by subtracting the ratio equation. This is therefore a genuine dependent-slope portion of Kátai's original question, not the rationally independent case of our preceding companion. The general dependent family with a nonunit rational coefficient on the other slope is not addressed here.

The direct historical source is I. Kátai, *Some old and new problems on arithmetical functions*, Annales Univ. Sci. Budapest., Sect. Comp. 55 (2023), 133–150, DOI 10.71352/ac.55.133, §9 Conjecture 7, p.148, https://ac.inf.elte.hu/Vol_055_2023/doi/133_55.pdf . The original signed logarithmic display and closed-disk-valued class are weaker than (1); our preceding manuscript analyzes the resulting literal counterexamples. The present classification treats the natural unimodular absolute-logarithmic interpretation used by the earlier complete-multiplicative \(\sqrt2\) theorem of Kátai–Phong. In particular the known parity dependence of the slopes \(\sqrt2,\sqrt2+2\), explicitly noted by Teräväinen–Walker, is a real obstruction here, and (2) gives exactly all such defects for any integer difference.

## 2. Affine irrational-frequency input and Bohr transfer

We use Frantzikinakis–Host, *Furstenberg systems of bounded multiplicative functions and applications*, arXiv:1804.08556v3, Corollary 1.4: for complex disk-valued ordinary multiplicative functions \(F_i\), integer shifts \(b_i\) (coincident shifts permitted), and irrational \(\vartheta\),
\[
 \frac1{\log X}\sum_{m\le X}
 \frac{e(\vartheta m)\prod_i F_i(m+b_i)}m\longrightarrow0,
 \qquad e(t)=e^{2\pi it}. \tag{5}
\]
As in the companion, the same statement holds for unimodular ordinary multiplicative factors \(F_i(A_i m+B_i)\) on arbitrary fixed positive-integer slopes \(A_i\) and integer intercepts \(B_i\). Here and below arguments possibly nonpositive for finitely many indices may be defined arbitrarily.

For completeness, for completely multiplicative factors, multiply the affine forms by the fixed integer constants \(A/A_i\), where \(A=\prod_i A_i\), to obtain forms \(A m+(A/A_i)B_i\), and divide out the resulting unit constants. Passing to \(M=Am\), expand the residue restriction by finite additive Fourier series. Every resulting frequency \((\vartheta+j)/A\) is irrational, so (5) proves cancellation. For ordinary multiplicative factors, replace each \(F_i\) by its completely multiplicative proxy with the same prime values, preserving all original prime-power values at primes \(p\le Y\), where \(Y\) exceeds all slope prime divisors. The only discrepancy outside this set of primes comes from \(p^2\mid A_i m+B_i\), \(p>Y\), of upper natural and logarithmic proportion \(O(\sum_{p>Y}p^{-2})\) by the one-residue count modulo \(p^2\) and \(p\ll\sqrt X\). The rounding error in the count is \(O(X^{-1/2})\). Correct the retained finitely many prime-power values by a periodic unit factor, truncating exponents at \(V\): the exceptional congruences \(p^V\mid A_i m+B_i\) have upper proportions at most \(p^{-V+v_p(A_i)}\) when \(V>v_p(A_i)\). Expand the product of these periodic corrections by its finite Fourier series, retaining irrational frequencies. Take \(X\to\infty\) first, then \(V\to\infty\), then \(Y\to\infty\). Unit bounds make the total averaged discrepancy tend to zero, establishing the claimed affine form. This is the affine extension of the established FH input also used in the Bohr-correlation mechanism of Teräväinen–Walker.

In particular, if \(D(M)\) is a finite linear combination of such affine products and constants, and
\[
 {\cal B}=\{M\ge1:\{\vartheta M+c\}\in J\}
\]
for irrational \(\vartheta\), real \(c\), and nonempty open interval \(J\) on the unit circle, then
\[
 \frac1{\log X}\sum_{M\le X}
 \frac{D(M)(\mathbf1_{\cal B}(M)-|J|)}M\longrightarrow0. \tag{6}
\]
This follows by approximating the interval indicator by trigonometric polynomials in torus \(L^1\). Ordinary equidistribution and partial summation give the same limiting logarithmic approximation error over \(M\), and the nonconstant Fourier coefficients vanish by the affine extension of (5). Constant coefficients tend to \(|J|\). The argument does not assume a limiting mean for \(D\) itself.

We will use (6) with \(D(M)\) the squared difference of two unimodular quantities, hence nonnegative and bounded, and a finite linear combination of constants and affine multiplicative products (using conjugates). If its restricted logarithmic mean on \({\cal B}\) tends to zero, then its unrestricted logarithmic mean also tends to zero.

## 3. Integer difference: shifted dilations

First take a nonzero signed integer \(q=\beta-\alpha\); the argument in this section does not require \(q>0\). Write
\[
 d(n)=|g(\lfloor\beta n\rfloor)-C f(\lfloor\alpha n\rfloor)|.
\]
By (1), its logarithmic mean tends to zero. For every fixed positive integer \(k\) and fixed integer \(s\), the logarithmic mean of \(d(kn+s)\) also tends to zero: its nonnegative weighted sum is bounded by a fixed constant times the full sum up to \(kX+|s|\), because \(kn+s\) is injective for positive \(n\) and asymptotic to \(kn\).

Fix a sufficiently large prime \(k\nmid q\). Choose a consecutive interval of integer shifts \(s\) lying in
\[
 -\frac{k}{2\alpha}\le s\le-\frac{k}{4\alpha}.
 \tag{7}
\]
It can be chosen to have length between \(c_\alpha k\) and \(k/2\) for a fixed positive \(c_\alpha\) and all sufficiently large \(k\); for example choose any contiguous subinterval of length \(\lfloor k\min(1/(8\alpha),1/4)\rfloor\). In particular, for each such \(s\),
\[
 I_s=\left(-\frac{\alpha s}{k},\frac{1-\alpha s}{k}\right)
\]
is a nonempty open interval strictly inside \((0,1)\), for large \(k\). Set \(m=\lfloor\beta n\rfloor\). Since \(\beta-\alpha=q\) is integral, \(\{\alpha n\}=\{\beta n\}\) and \(\lfloor\alpha n\rfloor=m-qn\). If this shared fractional part lies in \(I_s\), then
\[
 \lfloor\alpha(kn+s)\rfloor=k\lfloor\alpha n\rfloor,\qquad
 \lfloor\beta(kn+s)\rfloor=km+qs. \tag{8}
\]
Indeed the carry \(k\{\alpha n\}+\alpha s\) lies strictly between zero and one, while the second carry differs from it by the integer \(qs\).

Whenever in addition \(k\nmid m-qn\), coprime multiplicativity (not necessarily complete multiplicativity) gives
\[
 |g(km+qs)-f(k)g(m)|\le d(kn+s)+d(n). \tag{9}
\]
We prove that the squared difference on the left has vanishing logarithmic mean over all positive \(m\).

For this purpose fix any residue \(h\bmod k\), represented by \(0\le h<k\), and consider \(m=kM+h\). Choose an integer residue \(r\bmod k\) such that \(h-qr\not\equiv0\bmod k\). This is possible because \(q\) is invertible modulo \(k\); there are \(k-1\) permitted choices. We will choose \(n\equiv r\bmod k\) with \(m=\lfloor\beta n\rfloor\) and \(\{\beta n\}\in I_s\) on a positive Bohr set of \(M\).

Choose a nonnegative integer \(j\) for which \((j\beta,(j+1)\beta)\) meets \(I_s\) in a nonempty open interval. The intervals cover the positive line except for their endpoints, so some \(j\) works even when \(\beta<1\). Put
\[
 n=\lfloor m/\beta\rfloor+1+j .
\]
Then \(\beta n-m=\beta(j+1-\{m/\beta\})\). There exists a nonempty open interval \(J\subset(0,1)\) of \(u=\{m/\beta\}\) for which this expression lies in \(I_s\), by the choice of \(j\). Choose \(r_0\in\{0,\ldots,k-1\}\) with \(r_0+1+j\equiv r\bmod k\). The condition
\[
 \{m/(\beta k)\}\in(r_0+J)/k
 \tag{10}
\]
enforces \(\lfloor m/\beta\rfloor\equiv r_0\bmod k\) and \(\{m/\beta\}\in J\). It supplies all the required properties of \(n\), including \(k\nmid m-qn\). Within the fixed residue \(m=kM+h\), (10) is exactly a positive-measure interval Bohr constraint on \(\{M/\beta+h/(\beta k)\}\).

On this Bohr set the mapping \(M\mapsto n\) is injective since \(\lfloor\beta n\rfloor=kM+h\) identifies \(M\). Also \(n\asymp M\) for fixed \(k\) and \(\beta\). The square of the left side of (9) is at most twice its absolute value, as both terms are unimodular. Its Bohr-restricted logarithmic mean over \(M\) is thus zero by (1), the shifted-dilation error observation, injectivity and comparison of weights. The integrand is
\[
 2-2\Re\!\left(\overline{f(k)}\,g(k^2M+kh+qs)\,\overline{g(kM+h)}\right),
\]
so the Bohr transfer (6) applies to remove the restriction. We have proved the vanishing logarithmic mean over \(M\) for each residue \(h\bmod k\). Summing the finitely many residues with comparable weights proves
\[
 \frac1{\log X}\sum_{m\le X}
 \frac{|g(km+qs)-f(k)g(m)|^2}{m}\longrightarrow0
 \tag{11}
\]
for every selected shift \(s\) in (7).

## 4. Chinese-remainder amplification of the shifted gap

Subtract (11) at consecutive selected shifts \(s,s+1\) using
\(\lvert z_1-z_2\rvert^2\le2\lvert z_1-w\rvert^2+2\lvert z_2-w\rvert^2\). The result is
\[
 \frac1{\log X}\sum_{m\le X}
 \frac{|g(km+qs+q)-g(km+qs)|^2}{m}\longrightarrow0 .
\]
Changing variables \(n=km+qs\), and using comparability of weights for each fixed \(k,s\), gives a zero logarithmic mean for the squared \(q\)-gap over the residue \(n\equiv qs\bmod k\). If \(q<0\), translating the starting index by the fixed shift converts these to residue classes for the gap of positive length \(Q=|q|\). Such finite translations preserve the assertion and the number of classes.

As \(s\) ranges over the interval except its final shift, the residues \(qs\bmod k\) are distinct: \(k\nmid q\) and the chosen interval has length less than \(k\). For all sufficiently large primes \(k\nmid q\), there is consequently a subset \(G_k\subset\mathbb Z/k\mathbb Z\) of at least \(\eta_\alpha k\) residues, for a fixed \(\eta_\alpha>0\), on each of which the \(Q\)-gap has zero logarithmic squared mean. For each prime the entire union of its finitely many good residues also has zero such mean.

Pick any finite list of \(r\) distinct sufficiently large allowed primes \(k_1,\ldots,k_r\). The logarithmic squared mean over the union of all their good classes is at most the sum of the \(r\) vanishing nonnegative averages, hence tends to zero. The remaining integers satisfy \(n\bmod k_i\notin G_{k_i}\) for every \(i\). By the Chinese remainder theorem their natural density, and therefore logarithmic density by partial summation or harmonic sums on residue classes, is exactly
\(\prod_{i=1}^r (1-|G_{k_i}|/k_i)\le(1-\eta_\alpha)^r\).
Since the squared gap of two unimodular values is at most four, we obtain
\[
 \limsup_{X\to\infty}\frac1{\log X}\sum_{n\le X}
 \frac{|g(n+Q)-g(n)|^2}{n}
 \le 4(1-\eta_\alpha)^r .
\]
The limit is first taken with the finite prime list fixed. Arbitrarily long lists exist because only finitely many primes divide \(q\). Sending \(r\to\infty\) proves the exact full mean relation
\[
 \frac1{\log X}\sum_{n\le X}
 \frac{|g(n+Q)-g(n)|^2}{n}\longrightarrow0. \tag{12}
\]
There is no equidistribution or correlation estimate with a growing modulus hidden in this two-stage argument.

Swapping \(f,g\), \(\alpha,\beta\) and replacing \(C\) by \(C^{-1}\) preserves the absolute-logarithmic hypothesis. The signed difference then becomes \(-q\), and the same proof yields (12) for \(f\).

## 5. Exact shifted-gap rigidity on unimodular multiplicative functions

We recall Klurman, *Correlations of multiplicative functions and applications*, arXiv:1603.08453v1, Proposition 5.5, p.35: if an ordinary multiplicative \(F:\mathbb N\to\mathbb T\) has vanishing logarithmic squared gap at shift one, then \(F(n)=n^{it}\) identically for some real \(t\). We use it as an established input.

Let \(G\) be any ordinary unimodular multiplicative function satisfying (12) for a positive integer \(Q\). Define
\[
 \widetilde G(m)=G(Qm)/G(Q).
\]
This is also ordinary multiplicative. In fact write \(e_p=v_p(Q)\), with \(G(p^0)=1\); explicitly its prime-power values are
\(
 \widetilde G(p^\nu)=G(p^{e_p+\nu})/G(p^{e_p})
\)
for every prime and \(\nu\ge0\), and factoring \(G(Qm)/G(Q)\) over primes gives exactly their coprime products. Restricting the nonnegative sum (12) to \(n=Qm\) shows that \(\widetilde G\) has vanishing consecutive squared gap in the logarithmic mean. Indeed the denominator \(Qm\) changes the weighted sum by the fixed factor \(Q\), and \(|G(Q)|=1\). Klurman's theorem gives \(\widetilde G(m)=m^{it}\) identically.

Consequently for \(p\nmid Q\), \(G(p^\nu)=p^{it\nu}\) for every \(\nu\). For \(p^e\parallel Q\), \(G(p^{e+\nu})=G(p^e)p^{it\nu}\) for every \(\nu\ge0\). Divide out the twist \(n^{it}\): the residual multiplicative function is one at every power of \(p\nmid Q\), and has a constant value on powers \(p^\nu\) with \(\nu\ge e\) for \(p^e\parallel Q\). Its lower prime-power values are unconstrained except for normalization and unit modulus. This is exactly (2). Conversely any function of that form times \(n^{it}\) has the required shift-\(Q\) gap tending pointwise to zero. This fixed-shift consequence of Klurman's theorem is elementary; we include the proof and do not assert a new general small-increment classification. In particular Kátai–Phong, *Multiplicative functions with small increments*, Annales Univ. Sci. Budapest., Sect. Comp. 46 (2017), 105–114, Theorem B, treats a closely related completely multiplicative class allowed to vanish at primes dividing the shift (https://ac.inf.elte.hu/Vol_046_2017/105_46.pdf). Our use concerns full unimodularity.

Applying the consequence to each function in §4 gives \(f(n)=n^{it_f}h_f(n)\), \(g(n)=n^{it_g}h_g(n)\), with both residual functions of form (2).

## 6. Reconstructing the common twist and defect

For a uniformly sampled positive index \(n\) the residue of \(m=\lfloor\alpha n\rfloor\) modulo \(Q\) is equidistributed: it is the interval index of \(\{\alpha n/Q\}\) in the \(Q\) intervals of length \(1/Q\). Irrationality gives ordinary and logarithmic density \(1/Q\) for each such residue. Since \(\lfloor\beta n\rfloor=\lfloor\alpha n\rfloor+q n\), the two floor residues coincide.

On a fixed residue \(u\bmod Q\), substitute the prime-power classifications into (1) and divide by the unit \(f(\lfloor\alpha n\rfloor)\). Because \(\lfloor\alpha n\rfloor/(\alpha n)\to1\) and similarly for \(\beta\), the ratio differs by a term tending to zero from
\[
 A_u n^{i(t_g-t_f)},\qquad
 A_u=\beta^{it_g}\alpha^{-it_f}h_g(u)\overline{h_f(u)}\in\mathbb T.
\]
Thus the restricted logarithmic mean of
\(\lvert A_u n^{i(t_g-t_f)}-C\rvert^2\)
is zero, again using the unit bound to convert the absolute error into squared error.

If \(\omega=t_g-t_f\ne0\), then for every residue set above,
\[
 \frac1{\log X}\sum_{\substack{n\le X\\\lfloor\alpha n\rfloor\equiv u\pmod Q}}
    n^{i\omega-1}\longrightarrow0.
\]
Indeed its indicator has partial sums \(Y/Q+o(Y)\); partial summation against \(Y^{i\omega-1}\) gives the density times the full sum, whose integral \(\int_1^X Y^{i\omega-1}dY\) is bounded, plus \(o(\log X)\). The latter follows by bounding the derivative by \((1+|\omega|)Y^{-2}\) and integrating the \(o(Y)\) error. Expanding the squared difference then yields limiting average \(2/Q>0\), contradiction. Therefore \(t_f=t_g=t\).

For every residue \(u\), vanishing of the average now forces \(A_u=C\), since the summand is constant and that residue has positive density. At the residue \(1\bmod Q\) both defects are one, giving \(C=(\beta/\alpha)^{it}\). Here if \(Q=1\) the unique residue is interpreted as the residue of \(1\), and both defects are already the constant one. Hence \(h_g(u)=h_f(u)\) for every residue, proving (3). The converse of part (a) holds: periodicity makes the residual factors coincide at both floor arguments, and the ratio of the twists tends to \((\beta/\alpha)^{it}\) pointwise.

If either function is completely multiplicative, the common residual \(h\) is completely multiplicative as well. At a prime \(p^e\parallel Q\), the consecutive equal upper values \(h(p^e)=h(p^{e+1})\) and complete multiplicativity imply \(h(p)=1\); all prime powers then equal one. Thus \(h=1\), proving the complete-multiplicative assertion for integers.

## 7. Nonintegral rational differences

By swapping the functions and slopes if necessary we may assume \(\beta-\alpha=a/b>0\), with \(\gcd(a,b)=1\), \(a\ge1,b\ge2\). Restrict (1) to \(n=bN\), a nonnegative sum on a fixed arithmetic progression. It gives exactly the hypothesis for the positive irrational slopes \(b\alpha,b\beta\), whose integer difference is \(a\). The integer theorem just proved therefore gives
\[
 f(n)=g(n)=n^{it}h(n),\qquad C=(\beta/\alpha)^{it},
\]
with \(h\) of form (2) for \(Q=a\), hence \(a\)-periodic. If \(a=1\), it is already trivial.

It remains to show this periodic defect is trivial even when \(a>1\). Restrict the original relation instead to \(n=bN+1\). Write \(s=\lfloor a/b\rfloor\) and \(\tau=\{a/b\}\in(0,1)\). Then
\[
 \lfloor\beta n\rfloor-\lfloor\alpha n\rfloor
  =aN+s+\mathbf1\{\{\alpha n\}\ge1-\tau\}.
\]
For every residue \(u\bmod a\), each of the two alternatives \(\lfloor\alpha n\rfloor\equiv u\bmod a\), \(0<\{\alpha n\}<1-\tau\) and \(\lfloor\alpha n\rfloor\equiv u\bmod a\), \(1-\tau<\{\alpha n\}<1\) has strictly positive ordinary density among \(N\): the sequence \(\{(\alpha/a)(bN+1)\}\) is equidistributed because \(b\alpha/a\) is irrational, and these conditions specify positive-length intervals in its unit circle. The same is true for logarithmic density. The threshold equality need not be considered.

Divide the original Beatty relation by its twist factors, whose ratio tends to the already identified \(C\). The remaining unit ratio must tend to one in absolute logarithmic mean. On each of the two positive-density classes above it is the constant \(h(u+s)/h(u)\), respectively \(h(u+s+1)/h(u)\), by \(a\)-periodicity. It follows that \(h(u+s)=h(u)=h(u+s+1)\) for every residue \(u\). Thus \(h\) is invariant under two consecutive translations on the cyclic group of residues modulo \(a\); taking their difference gives invariance under translation by 1. Since \(h(1)=1\), \(h=1\) everywhere, proving part (b). Pure twists obviously give pointwise vanishing error and hence (1). This completes the theorem.

## 8. Attribution and scope

The primary source Kátai 2023 §9 Conjecture 7 and the earlier Kátai–Phong complete-multiplicative \(\sqrt2\) theorem (NNTDM 29(2), 348–353, DOI10.7546/nntdm.2023.29.2.348-353) are expressly credited. The preceding companion establishes the all-irrational rational-base and rationally independent two-function statements, and records the different literal-source obstructions. Frantzikinakis–Host arXiv:1804.08556v3 Corollary 1.4 supplies the general complex irrational-frequency correlation input, Teräväinen–Walker arXiv:2303.12574v1 (published Math. Z. 2025) provides the adjacent Bohr-correlation framework and explicitly observes the parity dependence at \(\sqrt2,\sqrt2+2\), and Klurman arXiv:1603.08453v1 Proposition 5.5 is the established consecutive-gap rigidity theorem. Recent Hexagon manuscript 2612.02548v1 concerns real-valued Beatty correlation laws. A. Goel, Hexagon 2612.03286v3, Theorem 1.4, also treats complex multiplicative functions varying with the cutoff, proving a bounded pretentious-distance and Archimedean-height inverse theorem for rationally independent slopes. These are adjacent, rather than exact classification for fixed functions with rationally dependent slopes.

The new point is the complete rational-difference classification using the shifted-dilation/CRT amplification argument, which deals with complex ordinary multiplicative functions and exactly distinguishes integral from nonintegral rational differences. Current and historical exact-source/semantic searches did not locate this classification. The elementary shifted-gap reduction and prime-power periodic structure, the general FH cancellation and the parity example are not priority claims. No general statement about the rational-affine-dependent case with a nonunit coefficient, arbitrary signed log averages, or disk-valued functions is claimed.