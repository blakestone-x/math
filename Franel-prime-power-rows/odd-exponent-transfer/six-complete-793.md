# Complete rational-zero classification for Franel multiplier six

Let \(p>6\) be prime, \(P=p^q,\ U=P/p\) with \(q\ge1\), and use the branch \(e\bmod p-1\) and transfer \(\Delta_e\) defined in [batch 783](three-integer-roots-783.md) with \(a=6\). Then the only possible rational zeros in \(\mathbb Z_p\) are 0 and 1. More precisely:
- \(0\) is a zero if \(e\) is odd. For even \(e\), it is a zero exactly when \(5^e,10^e\bmod p\) are the two distinct primitive cube roots of unity.
- \(1\) is a zero exactly when \(e\) is odd and \(5^{e-1}=10^{e-1}=1\bmod p\).

No irrational root statement is made.

## Nonintegral rational exponents

Even branches are covered by [centered prime isolation](centered-prime-isolation-787.md). For odd \(e\), choose a prime \(5P/3<\ell<2P\). [Nagura's theorem](https://www.jstage.jst.go.jp/article/pjab1945/28/4/28_4_177/_article/-char/en) gives this for \(P\ge17\); for \(P=7,11,13\), take \(\ell=13,19,23\). Here \(\ell>p\), \(\ell>6U-1\), \(\ell^2>6P-1\), and \(\lfloor(6P-1)/\ell\rfloor=3\). Writing \(\delta=6P-3\ell\), the valuation-zero support of the child binomial coefficients is the union of the four integer intervals \([j\ell,j\ell+\delta)\), \(0\le j\le3\); all other valuations are one by the single-floor carry test. We have odd \(0<\delta<P\).

The first interval contributes \(+1\) to the local alternating sum in block 0. The second starts at even local position \(\ell-P\) in block 1 and its first piece has odd length \(2P-\ell\); its block-2 piece has even length \(4P-2\ell\). Reflection of \(0,\ldots,6P-1\) preserves local parity and supplies the other two intervals. Thus the zero-support vector of local alternating sums is \((1,1,0,0,1,1)\). Since the full row has vector \((1,1,1,1,1,1)\), the weighted valuation-one coefficient modulo \(p\) is \(2\cdot 10^e\ne0\bmod p\) by the Lucas block weights \(1,5,10,10,5,1\). The [Kummer argument of batch 775](all-full-row-prime-isolation-775.md) now excludes every nonintegral rational exponent in the odd branches as well. Negative integers are excluded by batch 783.

## Reduction for nonnegative integers

For \(m\ge0\) use fair binomial probabilities \(b_T(j)=2^{-(6T-1)}\binom{6T-1}{j}\). Set \(s=e-m\bmod2\), \(u=\omega(5)^{e-m}\), \(v=\omega(10)^{e-m}\), where \(\omega\) denotes the Teichmüller lift. For each \(T\), write \(O_T,B_T,C_T\) for the first, second and third block sums of \(b_T(j)^m\) with sign \((-1)^{ks}\) at local index \(k\). Write \(\Delta F=F_U-F_P\) for these quantities. Reflection preserves local parity; the normalized discrepancy vanishes exactly when
\[
\Delta O+u\Delta B+v\Delta C=0.
\]
For \(m=0\) the local alternating sums are always 1, proving the claim for odd \(e\). In the even case this reduces to \(1+u+v=0\), which for unit complex numbers holds precisely for the two different nontrivial cube roots.

At \(m\ge1\), let \(a_T=b_T(T-1)\), \(c_T=b_T(2T-1)\), and \(x_T=b_T(3T-1)\). Comparing factorial factors gives
\[
 \frac{a_{T+1}}{a_T}<\frac{729}{3125},\quad
 \frac{c_{T+1}}{c_T}\le\frac{729}{1024},\quad
 \frac{x_P}{x_U}\le\sqrt{\frac{6U+1}{6P+1}}<\frac12 .
\]
The first ratio pairs \(6T\) with \(T\) and \(6T+j\) with \(5T+j\) for \(1\le j\le5\), with normalization \(1/64\). For the second, pair \(6T,6T+3\) with \(2T,2T+1\), and \(6T+1,6T+2,6T+4,6T+5\) with \(4T+1,\ldots,4T+4\). Their upper factors are two 3s and four \(3/2\)s, again normalized by \(1/64\). The final estimate uses \(x_T=\binom{6T}{3T}2^{-6T}\) and the squared successive ratio \(((2j+1)/(2j+2))^2\le (2j+1)/(2j+3)\).

## Alternating local parity

For \(s=1\), the odd-length first two blocks have positive alternating sums, bounded above by \(a_T^m,c_T^m\) and below by \(4a_T^m/5,c_T^m/2\). This is obtained by retaining the last two terms of an increasing alternating sequence: the second-to-last/last ratios are \((T-1)/(5T+1)<1/5\) and \((2T-1)/(4T+1)<1/2\), with a nonexistent term zero. Using \(P-U\ge6\) and the tip ratios gives \(\Delta O,\Delta B>0\).

The signed half-moment \(H_T\), viewed backwards from the center-left index \(3T-1\), is \(O_T-B_T+C_T\). By the [odd-row Fourier monotonicity of batch 787](four-rational-complete-787.md), \(\Delta H\ge(x_U^m-x_P^m)/2>x_U^m/4\). In that Fourier proof the sign convention is exactly positive at the center-left index, so it applies to every odd row, not only rows from multiplier four. Also,
\[
\frac{a_U}{x_U}=\prod_{j=U}^{3U-1}\frac{j}{6U-j}\le1/10,
\]
directly for \(U=1\), while the first two factors are at most \(1/5,1/3\) for \(U\ge2\). Hence \(\Delta H>2\Delta O\), giving \(\Delta C=\Delta H-\Delta O+\Delta B>\Delta O+\Delta B\). This excludes cancellation for all \(u,v\), including nonreal values.

## Unsigned local parity: phases

Put \(r=729/1024\). The unsigned outer parent sum is at least \(a_U^m\) and the child at most \(P(729/3125)^{P-U}a_U^m<a_U^m\), since \(P-U\ge6P/7\) and the right-hand factor is decreasing from \(P=7\). Thus \(\Delta O>0\). For \(U\ge7\), the second parent is at least \(c_U^m\) and child at most \(P r^{P-U}c_U^m<c_U^m/2\), using \(P\ge49\), \(49r^{42}<1/2\), and monotonicity of \(P r^{6P/7}\). The inequality \(a_U/c_U\le2^{-U}\) follows by taking all \(U\) factors \(j/(6U-j)\) for \(U\le j\le2U-1\). Thus \(\Delta O\le U a_U^m\le U2^{-U}c_U^m<c_U^m/2<\Delta B\).

At \(U=1\), the second child mass is less than \(1/8\): for \(P=7\) its numerator over \(2^{41}\) is 30267666406, and \(P\ge11\) is bounded by \(P r^{P-1}(5/32)<(4/5)(5/32)=1/8\). Every child term is at most \(5/32\), so the child \(m\)-moment is smaller than \((1/8)(5/32)^{m-1}\). The second parent is \((5/32)^m\), giving \(\Delta B>(1/32)(5/32)^{m-1}\ge(1/32)^m\ge\Delta O\).

For real rational coefficients \(0<A<B\), an equation \(A+Bu+Cv=0\) with roots of unity \(u,v\) cannot hold if either phase is nonreal. If just \(u\) is nonreal this follows by imaginary parts; if just \(v\) is nonreal it forces \(C=0\) and then \(A=B\). If both are nonreal, \(C\ne0\); taking squared moduli of \(A+Bu=-Cv\) and \(A+Cv=-Bu\) gives \(u+u^{-1},v+v^{-1}\) rational algebraic integers and hence each is \(-1,0,1\). Also \(v\in\mathbb Q(u)\). The Gaussian case has both real parts zero, impossible. In the sixth-root field the absolute imaginary parts agree, forcing \(|C|=B\), so the real part gives \(A=0\) or \(A=B\), also impossible. Apply this to \(\Delta O,\Delta B,\Delta C\).

For \(m=1\) the usual unsigned moment is 1 at both widths, giving \(\Delta C=-\Delta O-\Delta B\). For real signs, the only vanishing option is \(u=v=1\) since \(0<\Delta O<\Delta B\); together with \(s=0\) this proves the stated root test at 1.

## Unsigned local parity: higher exponents

At \(U=1\), for any real phases and \(m\ge2\) the full parent absolute moment is at least \(2(10^m-5^m-1)/32^m\). The full child absolute moment is at most \(x_P^{m-1}\le x_7^{m-1}<(1/8)^{m-1}\), since \(x_7=269128937220/2^{41}<1/8\). The parent bound is \(148/1024>1/8\) at \(m=2\); for \(m\ge3\) it is greater than \((5/16)^m>(1/8)^{m-1}\).

For \(U\ge7\), let \(L_T=\sum_j b_T(j)^m\) and \(h=3U-1\). One fair averaging step gives the adjacent-term Jensen gap of at least \(x_U^m/[4(3U+1)^2]\), by retaining a pair \(x_U,t x_U\) where \(t=h/(h+2)\), and using
\[
 (1+t^m)/2-((1+t)/2)^m\ge (1-t^{m/2})^2/4\ge (1-t)^2/4.
\]
Subsequent averaging only decreases the full moment. The full weighted parent-minus-child discrepancy differs from \(v(L_U-L_P)\) by at most \(4\Delta O+4\Delta B\le8U c_U^m\). Hence no zero can occur if \(32U(3U+1)^2(c_U/x_U)^m<1\). The product \(c_U/x_U=\prod_{j=2U}^{3U-1}j/(6U-j)\le \exp[-(U+1)/4]\), since each factor is \(1-2(3U-j)/(6U-j)\) with denominator at most \(4U\). Therefore the strict condition holds for \(U\ge35\) by upper bounding it by \(512U^3 e^{-(U+1)/2}<1\) at and above 35. The latter decreases there, and \(e^{18}>7^9\) proves the base comparison.

The remaining \(U\ge7\) are the primes \(7,11,13,17,19,23,29,31\), with \(P=U^2\). The [exact checker](verify-six-complete-793.cjs) computes the first exponent meeting the strict criterion by integer powers and tests every smaller one at every real sign pair. It covers 32 profiles, of which 2 vanish modulo 101 and none survive modulo 103. It uses Lucas residues and checks the needed finite constants; [recorded output](six-complete-793.out).

An [independent isolation checker](verify-six-prime-isolation-793.cjs) replays the valuation support directly by factorial valuations for 24 sample prime-power profiles, checking 77,220 row entries and 235 odd-branch sums. [Replay](six-prime-isolation-793.out).
