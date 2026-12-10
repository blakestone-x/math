# Explicit prime and depth bounds for every exceptional rational Franel parameter

For \(2\le a<p\) with \(p\) an odd prime and \(0\le e<p-1\), consider the [full-row transfer](all-full-row-prime-isolation-775.md). Write \(X=a+2\).

* At **depth one**, every prime \(p\ge X^{a^2+3}\) has the standard rational-zero classification below.
* At **all depths** \(q\ge1\), every prime \(p\ge X^{2a^2+3}\) has that same classification. More sharply at \(q\ge2\) the sufficient condition is \(p^{q-1}\ge X^{2a^2+3}\), or \(q\ge2a^2+4\), by the [uniform norm and width theorem](uniform-polynomial-depth.md).
* Thus any exception for a fixed multiplier lies in an explicit finite parameter region: at depth one \(a<p<X^{a^2+3}\); at depths \(2\le q<2a^2+4\) additionally \(p^{q-1}<X^{2a^2+3}\). A profile inside the region is **not** asserted to be exceptional. The bounds are not claimed sharp.

The standard rational zeros in \(\mathbb Z_p\) are: \(0\) iff \(e\) is odd or the even-branch cyclotomic integer \(\sum_{j=0}^{a-1}\omega(\binom{a-1}j)^e\) is zero; \(1\) iff \(\binom{a-1}j^{e-1}\equiv(-1)^{j(e-1)}\pmod p\) for all \(j\). This gives simple explicit bounds for the [earlier effective fixed-multiplier theorem](general-large-prime-rational-799.md), not a previously unknown eventual phenomenon. It does not resolve irrational zeros or prove an absence of exceptions everywhere.

## The remaining depth-one case

In this section \(U=1,\ P=p,\ N=ap-1,\ Q=2^{a-1}\), and \(p\ge X^{a^2+3}\). This ensures \(p>8a^2,\ p>Q^4/a\) and \(p^3>9Q^2/a\), for instance \(X^{a^2}\ge4^{a^2}\ge Q^4\) and \(X^{a^2+3}>8a^2\). Therefore the [large-prime first-depth theorem](large-prime-first-depth.md) gives precisely the standard first-moment criterion, excludes unsigned \(m\ge2\) and every \(m\ge2\) at even multipliers, and shows that the only remaining case has odd \(a\), signed local parity and exact **separate zeros** of the parent and child. All relevant block phases are real signs.

For \(a=3,5,7\) the parent cannot be zero: these multipliers are prime, so \(\binom{a-1}j\equiv(-1)^j\bmod a\). A zero signed parent forces \(\sum_{j=0}^{a-1}w_j(-1)^{jm}\) divisible by \(a\), a sum of an odd number \(a\) of signs, hence equal to \(a\) or \(-a\). Every \(w_j\) is consequently a common sign times \((-1)^{jm}\). At even \(m\) the resulting parent has all terms of one sign; at odd \(m\ge2\) it is up to sign an ordinary globally alternating binomial-power sum of an even-index row, nonzero by the positive circle convolution proved below (applied to the parent row \(N=a-1\)). This argument in fact applies to all prime multipliers.

So assume \(a\ge9\) is odd, \(m\ge2\), and a root exists. The [single-depth exponent ceiling](linear-integer-ceiling.md) gives \(m<a/2\). We compare rates in the child alone; no lower Gaussian bound uniform in a sequence of widths is being imported from the positive-depth comparison.

## A vanished child forces the two rates extremely close

Let \(x=\max_k 2^{-N}\binom Nk\). For \(1\le j\le b=(a-1)/2\) let \(c_j=2^{-N}\binom N{jp-1}\), the last probability in left outer block \(j\); let \(B_j\) be that block's alternating sum of probability \(m\)-th powers, starting with positive sign. As proved in [the large-prime outer-block estimates](large-prime-first-depth.md), \(c_j^m/2\le B_j\le c_j^m\) and \(c_{j-1}/c_j<e^{-2}\) for successive outer blocks. These estimates are for the child itself: an odd alternating sum of an increasing convex sequence is at least half its last entry, and each of the \(p\) backward binomial ratios is at most \(j/(a-j)\), whose \(p\)-th power is smaller than \(e^{-2}\).

Normalize the central sign to \(+1\); remove the matching centered global alternating profile whose \(i\)-th block has local coefficient \((-1)^{b+i-1}\). Reflection pairs the noncentral blocks. Their *difference* at any left block is zero or \(\pm4 B_i\), including the factor two for reflection. The absolute global moment is \(J>0\) as below. If no left correction occurs, a child zero is impossible. Otherwise let \(j\) be the last nonzero correction and \(c=c_j\). Earlier corrected blocks have total before the factor four at most \(c^m/(e^{2m}-1)\). Since \(m\ge2\), at a child zero
\[
                   c^m<J<5c^m.                                      \tag{1}
\]

Set \(G=\cos(\pi/(2m))\). For even \(N\) the centered normalized binomial probability masses have Fourier transform \(f(\theta)=\cos(\theta/2)^N\), \(2\pi\)-periodic and nonnegative. Hence \(J=f^{*m}(\pi)\) with normalized circle measure, as follows by taking Fourier coefficients; global versus centered alternation differs only by a sign. Every lift of the integration angles in \([-\pi,\pi]\) sums to an odd multiple of \(\pi\); concavity of \(\log\cos(\theta/2)\) gives \(J\le G^{mN}\). The integral is positive for every \(m\ge2\), by a neighborhood of equal angles \(\pi/m\), also proving the small-prime sign observation above.

For an explicit lower bound restrict the first \(m-1\) angles to within \(1/(mN)\) of \(\pi/m\). The last then lies within \(1/N\) of \(\pi/m\). For \(N\ge3\) these angles lie in \((-2\pi/3,2\pi/3)\), where the log cosine has derivative of magnitude at most \(\sqrt3/2<1\). Thus each factor contributes at least \(e^{-1}G^N\). The normalized cube measure is \((\pi mN)^{-(m-1)}\), so
\[
   \frac{e^{-m}G^{mN}}{(\pi mN)^{m-1}}\ \le J\le G^{mN}.            \tag{2}
\]

Put \(t=(a-2j)/a\) and \(R=a/[2j^{j/a}(a-j)^{(a-j)/a}]\), so \(1/2\le R<1\). As in [the exact entropy-tip bound](resonance-third-depth.md),
\[
 R^{N+1} e^{-2\operatorname{atanh}t}\le c/x\le R^{N+1}.
\]
For clarity, with \(S=N+1\), \(-\log(c/x)=2\sum_{h=1,3,\ldots,St}\operatorname{atanh}(h/S)\). By monotonicity this differs from \(\int_0^{St}\operatorname{atanh}(h/S)\,dh=-S\log R\) by a quantity from zero to \(2\operatorname{atanh}t\). The lower correction factor is \(j/(a-j)\ge1/a\); further \(1/(N+1)\le x\le1\). Hence
\[
 \frac{R^{N+1}}{a(N+1)}\le c\le R^{N+1}.                            \tag{3}
\]

If \(G>R\), the lower bound of (2) and the upper bounds of (1),(3) yield
\(N\log(G/R)<1+(1-1/m)\log(\pi mN)+(\log5)/m+\log R\).
If \(R>G\), the other three bounds give \(N\log(R/G)<\log(a(N+1)/R)\).
In either case,
\[
                  N|\log(R/G)|<3+\log(4am(N+1)).                     \tag{4}
\]

## An algebraic-integer bound valid on either side

Write \(A=a^a,\ B=j^j(a-j)^{a-j},\ H=2^{a+1}a^a\). Let \(z=2G=\zeta_{4m}+\zeta_{4m}^{-1}\), a totally real algebraic integer of degree \(d=\varphi(4m)/2\le m\). As in the [polynomial depth proof](uniform-polynomial-depth.md), every conjugate has absolute value at most 2. We do **not** assume \(G<R\): if \(G=R\), \(z^a=A/B\) is rational. Odd \(a\) makes the real \(a\)-th root unique, so all conjugates of \(z\) coincide, implying that \(z\) is a rational integer. But \(1<2G<2\) for \(m\ge2\). Thus \(\eta=A-Bz^a\) is a nonzero algebraic integer of either sign. The other conjugates have modulus smaller than \(H\), so \(|\eta|\ge H^{-(d-1)}\) by its nonzero integer norm. Since \(\max(A,Bz^a)<H\), the mean-value theorem for log yields
\[
             a|\log(R/G)|=|\log(A/(Bz^a))|>H^{-d}.
\]
Now \(H<X^{2a}\), since \(2^{a+1}\le4^a\le X^a\); by \(m<a/2\), \(H^m<X^{a^2}=T\). As \(N/a>p/2\),
\[
                           N|\log(R/G)|>p/(2T).                       \tag{5}
\]

At \(p_0=X^{a^2+3}\), \(p_0/(2T)=X^3/2\), whereas (4)'s upper bound is at most \(3+\log(2a^3p_0)<4+(a^2+6)\log X\), less than \(X^3/2\). Indeed \(X\ge11\) gives \(\log X<X/4\) (check at 11 and differentiate), and \(16+(a^2+6)X<2X^3\). For \(p\ge p_0\), \(p/(2T)-\log p\) is increasing, so (4),(5) remain incompatible. This excludes the last possible higher integral branch.

## Other rational zeros

Negative integers are excluded by [783](three-integer-roots-783.md), and the all-depth test at zero is [798](general-eventual-rational-798.md). [802](odd-prime-windows-802.md) excludes nonintegers for all \(a\le4{,}205{,}000\). For larger \(a\), at all \(q\ge1\) and \(p\ge X^{a^2+3}\) every required odd-branch prime window begins at \(x\ge(a-1)p^q/2\ge p>89693\), and its relative length is at least \(1/a\). Since \(\log x>a^{1/3}\), Dusart's prime interval from 802 ends strictly inside the window. This supplies all its odd-branch isolation primes; [801](bertrand-franel-801.md) applies to even branches without a cutoff. For the remaining deeper-depth width regions use both integer and noninteger arguments in the cited polynomial-depth theorem.

[Exact checks of several elementary bounds used above](verify-first-depth-prime-height.cjs) / [output](first-depth-prime-height.out). These are optional regressions; the quantifiers are proved analytically.