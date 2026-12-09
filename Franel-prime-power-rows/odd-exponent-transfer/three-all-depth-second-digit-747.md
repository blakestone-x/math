# The complete second Franel transfer digit at three, at every depth

Let \(P=3^q,\ U=P/3,\ R=2^{P-U}\). Define the odd-branch interpolation
\[
 H_q(z)=\sum_{k=0}^{P-1}(-1)^k\exp\!\left(z\log\!\left((-1)^k\binom{P-1}{k}\right)\right),
 \qquad D_q(z)=H_q(z)-R^zH_{q-1}(z).
\]
The signed binomial units are principal, and at positive odd integer \(z\) the interpolant is the ordinary binomial power sum. For every \(q\ge3\) we prove the coefficientwise congruence
\[
 \frac{D_q(z)}{3^{3q-1}}\equiv z+6z^3+5z^4+6z^5\pmod9 .
\]
At \(q=2\) the normalized polynomial is \(z+6z^2+6z^3+8z^4+6z^5\pmod9\), checked directly on the nine and three literal entries. Hence for every \(q\ge2\), and every \(h\in3\mathbb Z_3\setminus\{0\}\),
\[
 v_3(D_q(1+h))=3q+v_3(h).
\]
In fact the only roots in \(\mathbb Z_3\) are 0 and 1. There are two additional roots in the closed unit disk over \(\mathbb C_3\), and they generate \(\mathbb Q_3(\sqrt3)\) at \(q=2\) and \(\mathbb Q_3(\sqrt{-3})\) at every \(q\ge3\).

For \(q\ge2\) the complete valuation on \(\mathbb Z_3\) is
\[
 v_3(D_q(z))=
 \begin{cases}
 3q-1+v_3(z), & z\equiv0\pmod3,\\
 3q+v_3(z-1), & z\equiv1\pmod3,\\
 3q-1, & z\equiv2\pmod3 .
 \end{cases}
\]
For the first and third cases use the known leading polynomial \(z-z^4\):
divide out the exact root \(z=0\) on its residue disk, or evaluate at \(z=2\).
At depth one let \(X=\exp(z\log(-2))\). Then \(D_1=2-X-X^2=(1-X)(X+2)\),
so \(v_3(D_1(z))=2+v_3(z)+v_3(z-1)\), including the exact roots by the convention \(v_3(0)=\infty\).

## Signed scale setup and bounds

We use the aligned signed sums and scale bounds of [prime-three.md](prime-three.md) and the amplitude-degree grading of [arbitrary-block-prime-three-digit.md](arbitrary-block-prime-three-digit.md). Here the fixed amplitude is \(P=3^q\), and the local calculation ultimately computes \(D_q/R^z\), with no effect modulo \(3^{3q+1}\) since \(v_3(\log R)=q\). For \(k\in[0,P)\), put
\[
 d(k)=\sum_{t\le k,\,3\nmid t}\log(1-P/t)-\log R,\qquad
 w_s(k)=\sum_{t\le k,\,3\mid t,\,3^s\nmid t}\log(1-P/t).
\]
The residual on an aligned interval of width \(3^s\), signed starting with plus, is the signed sum of \(e^{zw_s}(e^{zd}-1)\). On each of the three subblocks at a join, \(W=w_s-w_{s-1}\) is constant with valuation \(\ge\delta=q-s+1\), so the join multiplies the subblock residual by \(e^{zW}\) and combines with signs \(+,-,+\).

Write \(M,K,T\) for the coefficients of \(z,z^2,z^3\) of a residual. At scale \(s\), their valuations are respectively \(\ge q+2s-1,2q+s-1,3q-1\). For a proper scale \(s<q\), the coefficient of \(z^4\) is divisible by \(3^{3q}\) and only a join with \(\delta=2\) can contribute on that scale modulo \(3^{3q+1}\), namely the term \(M W^3/6\). All proper-scale coefficients of degree at least five vanish modulo \(3^{3q+1}\). For the detailed check, at a join the preceding linear and quadratic bounds are \(3q-2\delta-1\) and \(3q-\delta-1\). The tails of the multiplier starting at degrees \(1,2,3,4\) have valuations at least \(\delta,2\delta,3\delta-1,4\delta-1\) for \(\delta\ge2\). Hence a quartic first arises from the linear term times the cubic multiplier, with bound \(3q+\delta-2\), while terms from the quadratic and cubic have bound \(3q+\delta-1\). For degrees at least five these estimates give the asserted higher bound, and at the first scale it follows directly from \(nq-v_3(n!)\) for \(n\ge4\). At the top join the tails starting at degrees \(1,2,3,4,5\) have bounds \(1,2,2,3,4\). These bounds also show the top series has no coefficients of degree six or higher modulo \(3^{3q+1}\).

We need the first quadratic and cubic digits for the three subblocks of width \(U\). The quadratic coefficient divided by \(3^{3q-2}\) is \(-1\bmod3\): in the harmonic expansion its homogeneous quadratic term is \(P^2 K_s\) where \(K_s\) is translation invariant modulo \(3^{s-1}\), and its digit at scale \(s=q-1\) follows by specializing to amplitude \(U\) and using the normalized \(z^2\) digit there *after* subtracting the homogeneous quartic \(z^2-z^4\). All terms of higher amplitude degree in the proper-scale quadratic vanish at this precision (the cubic starts at \(3q-1\)).

The cubic coefficient divided by \(3^{3q-1}\) is zero on these subblocks. To justify borrowing the homogeneous cubic from the unit-amplitude computation, use the local shift variables \(x=a-b,y=-b\) of the arbitrary-block proof, with scale width \(U\) and amplitude \(aU\). Its homogeneous cubic contribution to \(z^3\) uses just the linear logarithms, proportional to \(x-y\), so the coefficient is \(a^3\) times a constant independent of \(b\). The proper-scale bound (each local join has \(\delta\ge2\)) kills homogeneous degree \(\ge4\) mod \(3^{3q}\). The constant at \(a=1\) vanishes mod the normalized scale by the known unit-amplitude first digit; the only homogeneous degree-four correction at unit amplitude is \(z^2-z^4\), which has no cubic term. The translations into local coordinates are exact on nonprefix factors: the shifted factor with denominator \(bU+t\) becomes \((1-xU/t)/(1-yU/t)\); \(d\)'s unit prefix discrepancy has valuation \(\ge3q-3\), and \(w_s\)'s constant prefix has valuation at least 2. The former enters the cubic coefficient only times terms of total valuation \(\ge4\); the latter changes it by terms of valuation at least \((3q-2)+2\), or \((3q-3)+4\). Thus these prefix effects vanish. This proves the stated local first digits for the global residuals.

## A second digit of the aligned first moments

For \(U=3^s,\ s\ge2\), write \(F_i,E_i\) for the full and even-half inverse-power sums on its unit indices. The elementary congruences needed here are
\[
 E_3\equiv8\pmod9,\qquad \frac{E_2}{U/3}\equiv7\pmod9.
\]
Indeed every inverse cube modulo 9 is the sign of the unit mod 3, and on writing an even index as \(2t\), the complete triples cancel and the final single \(t\equiv1\bmod3\) remains. For the second identity, \(F_2(3U)\equiv3F_2(U)\pmod{9U}\): lift each unit to \(u,u+U,u+2U\); the linear term is \(-6UF_3(U)\), divisible by \(9U\), and the rest is divisible by \(U^2\). Reflection gives \(F_2\equiv2E_2+2UE_3\pmod{3U}\). At \(U=9\), \(F_2\equiv24\pmod{27}\), so the stable normalized full digit is 8 and the half digit is \(8/2-3\cdot8=7\bmod9\).

Write \(S_j=\mathcal S[-B_1(k)-(1-1/3)\log(-2)]\) on the interval \([jU,(j+1)U)\). A shifted signed prefix includes the previous complete unit blocks and the even offsets in the terminal block. Thus
\[
 S_j-S_0\equiv UE_2(j^2+j)\pmod{3U^2}.
\]
In detail the preceding blocks contribute (before the minus sign)
\(\sum_{i<j}(F_1-iUF_2+i^2U^2F_3)\); the even terminal change is
\(-jUE_2+j^2U^2E_3\). Use \(F_3\equiv0\bmod3\),
\(F_1\equiv-UF_2/2\bmod3U^2\), and the displayed reflection for \(F_2\).
The \(F_1\) congruence follows by expanding \(1/(U-t)\) and summing; terms \(U^2F_3\) and above vanish.

At amplitude \(U\), the exact derivative at zero of the transfer there is the logarithm of the [signed central quotient](sharpness-all-depths.md), denoted \(M(U)\). The logarithm of this quotient modulo \(3U^3\) is \(U^2E_2+2U^3E_3\); on the other hand directly expanding the unit logarithms in the aligned first moment gives \(US_0-U^2E_2/2-U^3E_3/3\). All terms of degree at least four in either log product vanish at that precision as \(s\ge2\). Consequently
\[
 S_j/(U^2/3)\equiv (3/2)\cdot7+7\cdot8+7j(j+1)
             \equiv8+7j(j+1)\pmod9.
\]
Now at amplitude \(P=3U\), let \(M_j\) be the first moment of its width-\(U\) residual. Expand \(d\) through quadratic degree modulo \(3^{3q-1}\), using that the signed \(B_2\) sum is \((2j+1)U/3\bmod U\) (preceding complete blocks and the even half). It follows that
\[
 M_j/3^{3q-3}\equiv8+7j(j+1)-3(2j+1)/2\pmod9,
\]
equal to \(2,4,2\) for \(j=0,1,2\).

## The high coefficients at the top

At a width-\(U\) join the only internal quartic contribution is the middle width-\(U/3\) subblock's \(M W^3/6\). There the added log divided by 9 is \(-1\bmod3\); it is zero for the other two positions because every full triple of unit indices contributes zero to the leading reciprocal sum. The signed harmonic quotient for that inner middle block, whose index is \(3j+1\), is \((3j+1)^2+(3j+1)+2\equiv1\bmod3\), by the [leading aligned first-harmonic formula](prime-divisible-multiplier-digit.md). Its first moment is therefore \(3^{3q-5}\) times \(1\bmod3\). The total internal quartic of each width-\(U\) block is \(-3^{3q}\bmod3^{3q+1}\).

At the top join, the added log is exactly \(0,W,0\) on the three subblocks, where \(W=\log(-2)\), and \(W/3\equiv8\bmod9\). In fact the product of both factors at \(t=U,2U\) is 1. Summing the three internal quartics with signs gives \(-3\) on the normalized modulus-9 scale. The middle cross-terms \(M_1W^3/6\), \(K_1W^2/2\), \(T_1W\), with their external minus sign, give respectively \(-4\cdot8^3/2,\ -3\cdot2\cdot8^2/2,\ 0\bmod9\). Together these give quartic coefficient 5. The quintic terms \(M_1W^4/24,\ K_1W^3/6\) each give \(-6\bmod9\) with the external sign, hence the quintic coefficient is 6.

## Low coefficients and root fields

The linear coefficient on the normalized scale is \(\log M(P)/3^{3q-1}\equiv7+6\cdot8=1\bmod9\) by the same harmonic sums. The value at 1 is zero. The value at 2 is 7 modulo 9: it equals the normalized \(M(P)-1\), already congruent to 1, times \(R^2H_{q-1}(2)\equiv7\bmod9\). Indeed the signed central binomial product for \(H_{q-1}(2)\) is \(\prod_{k\le(U-1)/2}(1-U/k)\); modulo 9 only the single multiple \(k=U/3\) matters, giving \(-2\). Solving the two equations at 1 and 2 yields quadratic coefficient 0 and cubic coefficient 6, proving the polynomial.

At depth 2 the companion calculation is simply termwise restricted exponential expansion on two literal rows. At every \(q\ge2\), translating by 1 gives a linear coefficient \(3c\bmod9\) with \(c=1\) at depth 2 and \(c=2\) otherwise, a quadratic coefficient divisible by 3 and a cubic coefficient \(-1\bmod3\). The linear term therefore has strictly smallest valuation when \(h\in3\mathbb Z_3\setminus\{0\}\). Since the reduction is \(z-z^4\), no other \(\mathbb Z_3\) roots exist, and Weierstrass preparation gives exactly four closed-disk roots over \(\mathbb C_3\). In \(\mathbb Q_3(\pi)\) with \(\pi^2=3c\), the series \(D_q(1+\pi y)/(3^{3q-1}\pi^3)\) reduces to \(y-y^3\bmod\pi\). Its two nonzero roots lift, giving \(v_3(z-1)=1/2\) and hence the exact quadratic root fields asserted. The independent replay uses literal binomial/log coefficients at depths 2–7 and modular signed-product/log derivatives at depths 1–12. The all-depth theorem does not rest on extrapolation.

Run `node verify-three-all-depth-coefficients-747.js` and `node verify-three-all-depth-derivative-747.js` to reproduce the [recorded output](verify-three-all-depth-747.out). The second checker also independently recomputes the derivative from literal binomials at depths 1 through 8.
