# Complete rational classification for multiplier eight

Let \(p>8\) be prime, \(P=p^q\), \(U=P/p\), and use the multiplier-eight full-row transfer of [batch 783](three-integer-roots-783.md). Its rational roots in \(\mathbb Z_p\) are exactly as follows.

- \(0\) on every odd branch \(e\). On an even branch, \(0\) occurs precisely if the multiset \(1,7^e,21^e,35^e\bmod p\) consists of two antipodal pairs, with multiplicities.
- \(1\) precisely if \(e\) is odd and \(7^{e-1}\equiv21^{e-1}\equiv35^{e-1}\equiv1\bmod p\).

No irrational-root claim is made. Negative integers are covered by batch 783 and noninteger rationals by [centered isolation](centered-prime-isolation-787.md), whose all-branch range includes multiplier eight.

## Zero and the block notation

The Teichmüller block weights come from \(1,7,21,35,35,21,7,1\). At exponent zero, the odd branch gives local alternating sum 1 independently of width; an even branch reduces to the vanishing sum of four roots of unity with the indicated weights. If four complex unit numbers \(z_i\) sum to zero, their third elementary symmetric sum is also zero because it is their product times \(\sum\bar z_i\). Their monic polynomial is then even, so its roots pair antipodally. Conversely such pairs sum to zero. Teichmüller lifting preserves this antipodal test.

For \(m\ge1\) let \(b_T(k)=2^{-(8T-1)}\binom{8T-1}k\). The first four length-\(T\) blocks give parent-minus-child moments \(A,B,C,D\), with local signs \((-1)^{k(e-m)}\) where \(k\) is the local index. The zero condition, by reflection and Lucas, is \(A+uB+vC+wD=0\), where \(u=\omega(7)^{e-m},v=\omega(21)^{e-m},w=\omega(35)^{e-m}\). Let \(a_{T,j}=b_T(jT-1)\) for \(j=1,2,3\) and \(x_T=b_T(4T-1)\). Factorial comparison gives 
\[
\frac{a_{T+1,j}}{a_{T,j}}\le r_j=\frac{(8/j)^j(8/(8-j))^{8-j}}{256}.
\]
Pair numerator offsets \(0,\ldots,7\) with denominator factors \(jT+i\), \(0\le i<j\), using offsets \(\{0\},\{0,4\},\{0,2,5\}\), respectively; pair remaining factors in increasing order with \((8-j)T+i\), \(1\le i\le8-j\). The three bounds increase with \(j\) and \(r_3=65536/84375<7/9\). In each unsigned block the normalized moment is between the tip to power \(m\) and \(T\) times that power. In each signed block the previous-to-last ratios are less than \(1/7,1/3,3/5\), and pairing the odd-length alternating sum bounds it between \(2/5\) and 1 times the tip to power \(m\). As \(P\ge11U\), the unsigned child-to-parent tip bound \(P r_3^{P-U}\le P(7/9)^{10P/11}\) decreases from \(P=11\), where it is less than 1. The corresponding signed child bound is at most \((7/9)^{10}<2/5\). These estimates yield \(A,B,C>0\) in either parity.

## All alternating phases

Write \(H_T\) for the alternating half-row moment with positive sign at the center-left index \(4T-1\). Then \(\Delta H=-A+B-C+D\). By the odd-row Fourier argument in [batch 787](four-rational-complete-787.md), \(\Delta H\ge(x_U^m-x_P^m)/2>x_U^m/4\); indeed \(x_T=\binom{8T}{4T}2^{-8T}\) and the central-binomial squared-ratio bound gives \(x_P/x_U\le\sqrt{(8U+1)/(8P+1)}<1/2\). If \(U\ge11\), then \(a_{U,2}/x_U=\prod_{j=2U}^{4U-1}j/(8U-j)\le(3/5)^U\), using the first \(U\) factors only, so \(\Delta H>2B\). If \(U=1,m\ge2\), the same conclusion holds because \(a_{1,2}/x_1=1/5\). In the last case \(U=1,m=1\), \(H_1=20/128\) and \(2B\le14/128\). The alternating prefix identity gives \(H_P=x_P\,4P/(8P-1)\le x_{11}\,44/87<6/128\). The bound follows from \(x_{11}=\binom{87}{43}2^{-87}<9/100\). Thus in all signed phases \(D=\Delta H+A-B+C>A+B+C\), and no unit twists cancel.

## Unsigned phases

At \(m=1\), \(D=-(A+B+C)\) because the unsigned normalized full mass is constant. Since \(A,B,C>0\), the equation requires \(w\) to equal the positively weighted average of \(1,u,v\) on the unit circle. Hence \(u=v=w=1\), which gives the tests above.

For \(U=1,m\ge2\) the absolute parent full moment is at least \(2(35^m-21^m-7^m-1)/128^m\) by the reverse triangle inequality. At \(m=2\) the parent bound is \(1468/16384>x_{11}\). For \(m\ge3\) the parent lower bound is greater than \((35/128)^m>(9/100)^{m-1}\). The entire child absolute moment is at most \(x_P^{m-1}\le x_{11}^{m-1}\), excluding cancellation.

At \(U\ge11,m\ge2\), fair binomial averaging gives an unsigned full gap at least \(x_U^m/[4(4U+1)^2]\). Retain the adjacent pair \(x_U,t x_U\) at \(t=(4U-1)/(4U+1)\) in one averaging step and use the normalized Jensen gap at least \((1-t^{m/2})^2/4\ge(1-t)^2/4\). All subsequent averaging decreases the full unsigned moment. The twisted gap differs from \(w\) times the ordinary full gap by at most \(4(A+B+C)\le12U a_{U,3}^m\). Hence no zero is possible if
\[
48U(4U+1)^2(a_{U,3}/x_U)^m<1 .
\]
The tip ratio is \(\prod_{j=3U}^{4U-1}j/(8U-j)\le \exp[-(U+1)/5]\), using \(1-2(4U-j)/(8U-j)\) and \(8U-j\le5U\). This implies the strict criterion at \(U\ge50\), since \(1200U^3e^{-2(U+1)/5}<1\) at 50 and decreases thereafter. At 50, \(e^{20}>7^{10}>1200\cdot 50^3\).

The remaining \(11\le U<50\) are primes with \(P=U^2\). The [exact checker](verify-eight-complete-798.cjs) uses the rational tip product to identify the remaining exponents and tests every even \(r=e-m\pmod{p-1}\), including nonreal possibilities. The cleared cyclotomic combination is reduced modulo primes \(\lambda\equiv1\bmod p-1\), using a primitive \((p-1)\)-th root in the auxiliary field. Lucas digits evaluate the integer binomials. For the 107 residual profiles, 8 survive the first auxiliary prime per profile and none survive the second. [Replay](eight-complete-798.out).
