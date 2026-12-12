# Three infinite odd-multiplier families with no large-prime signed higher root at depth one

At depth one let \(2\le a<p\), where \(p\) is an odd prime and \(p\ge8a^2\). In local signed parity \(s=e-m\equiv1\pmod 2\), **no integer \(m\ge2\) is a root** when any of the following holds:

1. \(a\) is an odd prime;
2. \(a=\ell+2\) for an odd prime \(\ell\);
3. \(a=2^r+1\) with \(r\ge1\).

The phrase "three infinite families" refers to the union of the three listed infinite families, not to prime gaps or their intersections. More generally case 2 works for \(a=\ell^r+2\), \(\ell\) an odd prime, \(r\ge1\), at every \(m>r+v_\ell(m)\). No case asserts anything about integer zeros at smaller primes without a separate argument.

**Stronger complete depth-one range.** Write \(Q=2^{a-1}\). For *all even multipliers*, and for the odd multipliers in 1–3, at every prime
\[
                           p>\max\{8a^2,Q^3/a\}
\]
the only possible rational roots in \(\mathbb Z_p\) are 0 and 1. Precisely, 0 occurs exactly for odd \(e\) or when the even-branch cyclotomic sum \(\sum_{i=0}^{a-1}\omega(\binom{a-1}{i})^e\) is zero; 1 occurs precisely when \(\binom{a-1}{i}^{e-1}\equiv(-1)^{i(e-1)}\bmod p\) for every \(i\). This gives an explicit exponential prime threshold for these families **at depth one**; it is not a uniform statement at every depth or a sharp bound. No literature priority is claimed.

## A symmetric signed binomial-power sum

Put \(N=a-1,\ h_j=\binom{N}{j}\). The [large-prime first-depth theorem](large-prime-first-depth.md) makes all phases real at an integer root in our regime. For odd \(a\) and signed \(m\ge2\) it forces the exact zero
\[
                      L=\sum_{j=0}^N w_j h_j^m=0,
 \qquad  w_j\in\{1,-1\},\quad w_{N-j}=w_j .
\]
We rule this out for **all** such signs, not just those realizable at \(p\).

If \(a\) is prime, \(h_j\equiv(-1)^j\bmod a\) by \((1+X)^{a-1}\equiv(1+X^a)/(1+X)\bmod a\). So \(\sum_j w_j(-1)^{jm}\) is a multiple of \(a\). It is an odd sum of \(a\) signs, hence is either \(a\) or \(-a\), forcing every sign identical after the factor \((-1)^{jm}\). For even \(m\), \(L\) is then a nonzero ordinary power sum, and for odd \(m\), it is up to sign the global alternating power sum \(\sum_j(-1)^j h_j^m\). This last sum never vanishes for any \(m\ge2\) when \(N=2b\): the Fourier transform of the centered normalized binomial masses \(f(k)=2^{-2b}\binom{2b}{b+k}\) is \(\widehat f(\theta)=\cos(\theta/2)^{2b}\ge0\). The Fourier series of \(f(k)^m\) at \(\theta=\pi\) is the \(m\)-fold normalized circle convolution of \(\widehat f\) evaluated at \(\pi\). Its integrand is nonnegative everywhere and positive near all angles equal to \(\pi/m\) (the last angle is fixed by the sum), so the integral is strictly positive. The original alternating sum differs by the nonzero factor \((-1)^b2^{2bm}\).

If \(a=\ell^r+2\), then \(N=\ell^r+1\), and \((1+X)^N\equiv(1+X)(1+X^{\ell^r})\bmod\ell\). Every coefficient except the two endpoints and their two neighbors is divisible by \(\ell\). Thus by reflection
\[
                L\equiv2(w_0+w_1(1+\ell^r)^m)\pmod{\ell^m}.
\]
For this to vanish modulo \(\ell\), the signs must be opposite. The exact valuation of the remaining difference \((1+\ell^r)^m-1\) is \(r+v_\ell(m)\): raising \(1+\ell^s u\), \(\ell\nmid u\), to an \(\ell\)-free positive power preserves the valuation \(s\) of its difference from 1; raising it to the power \(\ell\) increases that valuation by exactly 1 by the binomial expansion, since \(\ell\) is odd. Thus \(r+v_\ell(m)<m\) rules out \(L=0\). At \(r=1\) this inequality holds for every \(m\ge2\), because for \(v=v_\ell(m)\ge1\), \(m\ge3^v>1+v\), and for \(v=0\) it is immediate.

If \(N=2^r\), all non-end coefficients are even. For \(m\ge2\), reflection gives \(L\equiv2w_0\not\equiv0\bmod4\). These arguments establish all signed assertions above.

## Obtaining the complete rational test at the stated prime threshold

At \(m=1\), the [same first-depth theorem](large-prime-first-depth.md) already proves the displayed standard phase criterion except possibly in the even-multiplier signed case where \(p^3\le9Q^2/a\) is necessary. This cannot hold here: \(Q\ge a\), so \(p>Q^3/a\ge Q^2\), and \(Q^4a>9\). At \(m\ge3\), apart from the odd signed case just excluded, the same theorem bounds \(p\le Q^{2m/(m-1)}/a\le Q^3/a\).

For unsigned \(m=2\), the normalized real parent is a nonzero \(L/Q^2\). Lucas gives \(p\mid L\): each length-\(p\) child block consists modulo \(p\) of \(p\) identical weighted squared binomial coefficients, and the normalizer is a \(p\)-unit. Since the normalized child has modulus at most its peak mass \(x_p\le1/\sqrt{ap}\), we get \(p^3\le Q^4/a\), hence \(p\le Q^3/a\) as \(Q^5\ge a^2\). For even multipliers in signed parity, the large-prime theorem's alternating half-row estimate bounds the normalized child by \(3x_p^2\le3/(ap)\) and proves it nonzero. Thus \(p\le3Q^2/a\), which is at most \(Q^3/a\) for \(a\ge3\); for \(a=2\) the bound is 6, already ruled out by \(p>8a^2\). To see the factor 3 directly, in each reflected half the central signed block has modulus at most its tip power \(x_p^2\) by monotonicity; the other blocks are bounded by their tip powers, at most \(x_p^2 e^{-4}/(1-e^{-8})<x_p^2/2\) collectively by the even-multiplier tips of [805](uniform-integer-depth-two-805.md). Together the two halves contribute less than \(3x_p^2\).

Negative integers are excluded by [783](three-integer-roots-783.md), and the zero test is [798](general-eventual-rational-798.md). Noninteger rationals are excluded at \(a\le4{,}205{,}000\) by [802](odd-prime-windows-802.md). For larger \(a\), that same paper's prime windows have left endpoints \(x\ge(a-1)p/2\ge p>89693\) and relative width at least \(1/a\). Here \(\log p>3(a-1)\log2-\log a>a-3/2>a^{1/3}\), using \(\log 2>1/2,\log a<a/2\). Dusart's explicit interval from 802 thus fits strictly inside every needed window; the even branches are already covered by [801](bertrand-franel-801.md).

[Optional direct BigInt regression](verify-signed-parent-families.cjs) / [output](signed-parent-families.out). The finite regression only illustrates the analytic results.