# The p=3 second transfer digit for every aligned multiplier block

At width \(P=3^s\), \(s\ge3\), fix any positive integer multiplier \(a\), and any \(0\le i<a\). Use the normalized odd block transfer \(D_i(z)\) of the [aligned-block definition](https://github.com/blakestone-x/math/blob/f87f72e5dd9df22239ef51b5bcd694c477a797f2/Franel-prime-power-rows/odd-exponent-transfer/arbitrary-block-prime-three-digit.md) (divide the row entries by the common top binomial before taking their principal parts); put \(f_i=D_i/3^{3s-1}\). Then modulo 9 coefficientwise \(f_i=\sum_{j=1}^5 c_j z^j\), with
\[
\begin{aligned}
 c_1&=a(8+7i(i+1))-\tfrac12 a^2(5i+7)-8a^3,\\
 c_2&=5a^2+4a^4,\qquad c_3=3a^3+3a^5,\\
 c_4&=5a^4,\qquad c_5=6a^5.
\end{aligned}
\]
Only the linear coefficient depends on the block. The theorem allows \(3\mid a\) and does not require the common top binomial to be a 3-adic unit.

Use the [formal driver theorem](three-multiplier-two-all-depth-767.md), after shifting the block by \(iP\). Its driver weights are \(b_r=(a-i)^r-(-i)^r\), so \(b_1=a,\ b_2=a(a-2i),\ b_3=a^3+3ai(i-a)\). Multiples of \(P\) are excluded because their product is the common top binomial up to sign. In restoring external prefixes, the nonunit logarithm \(W\) is zero modulo 9: denominators of valuation \(s-1\) in each earlier aligned block occur as \((P/3)(3j+1)\) and \((P/3)(3j+2)\); their reciprocal sum has an extra factor of 3, and all other terms already have valuation at least two.

Let \(S=3^{3s-1}\) and \(D\) be the unit prefix. The contribution of earlier full block \(j\) to \(D/S\bmod3\) is \(2aj+a-a^2\). In detail, the aligned first reciprocal sum is \(F_1-jP F_2\equiv-(j+\tfrac12)P F_2\bmod P^2\), the aligned inverse-square sum is \(F_2\bmod P\), and the aligned inverse-cube sum vanishes mod3. Expand \(\log(1-aP/v)\) and use \(F_2/(P/3)=2\bmod3\). Summing \(j<i\) gives \(D/S=a i(i-a)\bmod3\). In the unit-prefix correction \(e^{zW}(e^{zD}-1)\mathfrak S e^{z(w+d)}\), only the constant and linear coefficients of the signed exponential can affect \(f_i\bmod9\), since all its logs have valuation at least one. The linear coefficient is \(-3a/2\bmod9\) by the even denominator \(2P/3\). Thus degree two has correction \(-3a^2 i(i-a)/2\) and higher coefficients are unaltered. The external normalization \(R^z\) is also 1 modulo 9, once applied to the already \(S\)-divisible residual.

The driver \(K,T\) formulas from batch 767 yield \(c_2=5a^2+a b_3+3b_2^2-3a^2 i(i-a)/2\) and \(c_3=3a^3+3a^2 b_3\) mod9. Substituting the driver weights makes both independent of \(i\), as displayed.

For \(c_4,c_5\), work in local coordinates. By the width-join bounds, only the proper join \(\delta=2\) can contribute to \(c_4\) before the top, and none to \(c_5\). At that proper join only \(MW^3/6\) can contribute at precision \(9S\), and the signs and middle child yield \(3a^4/2\equiv-3a^4\bmod9\) (the aligned first harmonic digit is 1 and the log digit is \(-a\)). At the top only middle cross terms survive. The first moment divided by \(3^{3s-3}\) is \(4a\bmod9\), from the aligned harmonic quotient \(8+7\cdot2\), because the normalized degree-two first-log digit \(-(2\cdot1+1)/2\) is zero mod3. Higher first-log moments do not affect that digit. The log increment \(W/3\) has first digit \(-a\) and cubing mod9 needs only the first digit. The second moment divided by \(3^{3s-2}\) has first digit \(-a^2\), and the third moment's first digit vanishes. Thus the top \(MW^3/6,KW^2/2\) give \(2a^4,3a^4/2\) toward \(c_4\); the proper and top terms total \(5a^4\bmod9\). For \(c_5\) the top \(MW^4/24,KW^3/6\) total \(-3a^5/8-3a^5/2\equiv6a^5\bmod9\). All degrees at least six vanish modulo \(9S\) by the same tails as the [multiplier-one second-digit proof](https://github.com/blakestone-x/math/blob/5555feb3f8e4e326ca677fb81a0d8c31d7af1717/Franel-prime-power-rows/odd-exponent-transfer/three-all-depth-second-digit-747.md).

Finally compute \(c_1\) directly on the unshifted interval, so no separate prefix correction is necessary. Let \(B_r(k)\) be the prefix of inverse \(r\)th powers over unit indices through \(k\). The signed prefix sums select all previous blocks and the even offsets in the current block. The aligned harmonic formula of 747 gives
\(\mathfrak S(-B_1-(1-1/3)\log(-2))/(P^2/3)\equiv8+7i(i+1)\bmod9\).
For \(B_2\) use \(iF_2+E_2-2iP E_3\), since shifting full blocks changes sum only beyond precision; after division by \(P/3\) this is \(8i+7-6i\cdot8\equiv5i+7\bmod9\). For \(B_3\) the previous blocks are zero and the even offsets give 8 modulo 9. Expand the unit log through cubic degree and divide by \(S\); this yields the stated linear coefficient. Higher log terms vanish as \(s\ge3\).

The [exact direct signed-log replay](verify-all-aligned-second-digit-769.js) checks every block on depths 3–6, multipliers 1–14, and Taylor degrees 1–7 (420 blocks), including amplitudes divisible by three. The proof above does not rely on the finite scope.
