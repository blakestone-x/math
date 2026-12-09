# All-depth splitting for multiplier two at p=3 (batch 767)

The notation of the [two-probe reduction](three-multiplier-two-probes-761.md) and [second digit](three-multiplier-two-second-digit-762.md) applies. Set \(P=3^q,\ U=P/3\). The normalized full half-row transfer \(f_q\) of 762 splits at every depth \(q\ge4\): the two nontrivial roots are simple and lie in \(4,7\bmod9\). By the [rational-zero classification](https://github.com/blakestone-x/math/blob/2842b82090ec7154510a305da6c8c7026d315dc1/Franel-prime-power-rows/odd-exponent-transfer/multiplier-two-rational-all-odd-754.md), they are irrational. The only remaining requirement of 762 was \(c_4+c_5\equiv2\bmod27\), with \(c_i=[z^i]f_q\); we prove it below. In fact the complete third digit at every such depth is \(19z+21z^2+21z^3+8z^4+21z^5+18z^7\bmod27\). Base depths 1–3 retain their separate classifications from the [low-depth analysis](https://github.com/blakestone-x/math/blob/f87f72e5dd9df22239ef51b5bcd694c477a797f2/Franel-prime-power-rows/odd-exponent-transfer/three-multiplier-two-splitting-752.md).

In particular, the complete coefficientwise third digit at every \(q\ge4\) is
\[
 f_q(z)\equiv19z+21z^2+21z^3+8z^4+21z^5+18z^7\bmod27 .
\]
If \(\alpha_4,\alpha_7\) denote the two irrational roots in \(4,7\bmod9\), respectively, then for \(z\in\mathbb Z_3\)
\[
 v_3(D_q(z))=3q-1+v_3(z)+v_3(z-1)+v_3(z-\alpha_4)+v_3(z-\alpha_7).
\]
The quotient after factoring these four roots is a restricted-series unit, since the degree-four first digit counts exactly these four roots on the closed disk.

## A formal local moment calculation

At local width \(N=3^s,\ s\ge3\), use independent weights \(b_i\) for the log drivers \(- (N/t)^i/i\), \(1\le t<N\). For the unit prefix use \(d_r(k)=-(N^r/r)\sum_{t\le k,\,3\nmid t}t^{-r}\), also subtracting \((N-N/3)\log(-2)\) from \(d_1\); thus \(d=\sum b_r d_r\). At internal scale \(\ell\) put \(w_\ell=\sum_r b_r w_{\ell,r}\), where \(w_{\ell,r}\) sums the driver over \(t\le k,\ 3\mid t,\ 3^\ell\nmid t\). Define the scale residual on each aligned interval as \(\mathfrak S[e^{zw_\ell}(e^{zd}-1)]\), with plus at the first index, and denote its \(z,z^2,z^3\) coefficients by \(M,K,T\). Let \(S=3^{3s-1}\). At the full local scale (one interval), the following hold mod9:
\[
 K/S=b_1^2 U_0+b_1 b_2 V_0+b_1 b_3+3 b_2^2,\qquad
 T/S=b_1^3 C_0+b_1^2 b_2 E_0+3 b_1^2 b_3.
\]
For the estimates below, see the pinned [quadratic harmonic invariant](https://github.com/blakestone-x/math/blob/f87f72e5dd9df22239ef51b5bcd694c477a797f2/Franel-prime-power-rows/odd-exponent-transfer/prime-three.md), [aligned first-harmonic digits](https://github.com/blakestone-x/math/blob/f87f72e5dd9df22239ef51b5bcd694c477a797f2/Franel-prime-power-rows/odd-exponent-transfer/prime-divisible-multiplier-digit.md), [amplitude grading](https://github.com/blakestone-x/math/blob/f87f72e5dd9df22239ef51b5bcd694c477a797f2/Franel-prime-power-rows/odd-exponent-transfer/arbitrary-block-prime-three-digit.md) and [multiplier-one second digit](https://github.com/blakestone-x/math/blob/5555feb3f8e4e326ca677fb81a0d8c31d7af1717/Franel-prime-power-rows/odd-exponent-transfer/three-all-depth-second-digit-747.md). The constants are \(U_0=5,V_0=0,C_0=3,E_0=0\bmod9\) for every \(s\ge3\). The formulas are coefficientwise, evaluated only on bounded integral driver weights; one may truncate at any sufficiently high index by the same bounds.

**Join bounds.** At a join whose children have width \(V=3^{s'-1}\), let \(\delta=s-s'+1\). The newly introduced log driver \(W_r\) on each child is constant and has valuation at least \(r\delta-v_3(r)\), including any previous full blocks. The first moments before the join have bounds \(v(M_1)\ge3s-2\delta-1\), \(v(M_2)\ge3s-\delta-1\), and \(v(M_r)\ge rs-v_3(r)\) for \(r\ge3\). These are the aligned harmonic bounds in 747 for \(d_1,d_2\), and termwise for the others. The joins use \(K\mapsto K+MW\), \(T\mapsto T+KW+MW^2/2\) within their signed sum, with \(W=\sum b_rW_r\). The homogeneous degree-two part of \(K\) before the join has the usual invariant bound \(3s-\delta-1\), from prime-three.md (its driver is just \(b_1^2\)). The degree-three part of \(K\) has valuation at least \(3s-1\), since contributions are \(M_1W_2,M_2W_1\); degree four and higher at a proper scale have valuation at least \(3s\), from the listed bounds (\(\delta\ge2\)) and the base scale. At the base width 3 one has \(w=0\); the degree \(\ge4\) terms of \(d^2/2,d^3/6\) have valuations \(\ge4s-1\ge3s+1\). These estimates imply that in \(K\bmod9S\) the only possible monomials are \(b_1^2,b_1b_2,b_1b_3,b_2^2,b_2b_3\). In detail, \(M_1W_r\) for \(r\ge4\), \(M_2W_r\) for \(r\ge4\), and \(M_3W_r\) for \(r\ge2\) already vanish. In \(T\bmod9S\) only \(b_1^3,b_1^2b_2,b_1^2b_3\) can survive: use the degree-two and three bounds of \(K\) in \(KW\), and the first-moment bounds in \(MW^2/2\). In particular \(K\) of degree at least 4 times any \(W\) is too small; \(M_3\) times \(W^2/2\) is too small; for \(M_1\) the only relevant pairs are \((1,1),(1,2),(1,3)\) in the two \(W\) slots, and for \(M_2\) only \((1,1)\).

**Explicit join terms.** At the top \(\delta=1\) the three children have indices \(i=0,1,2\), and their \(W_1/3,W_2/9,W_3/9\) are
\[
 (0,0,0),\quad(-1,-1/2,-1),\quad(-3/2,-5/8,-9/8).
\]
The aligned first-driver moments satisfy \(M_1/3^{3s-3}\equiv 8+7i(i+1)\bmod9\) by 747's \(S_i\) formula; the second moments \(M_2/3^{3s-2}\equiv-(2i+1)/2\bmod3\) and \(M_3/S\equiv1\bmod3\) are the inverse-square and inverse-cube signed prefix sums from 736 (full blocks plus even offsets). At \(\delta=2\), the \(W_3/3^5\) first digits are \(0,-1,0\) on each triple of subblocks, because each previous pair of inverse unit cubes sums to zero mod3. The middle child index is \(i\equiv1\bmod3\), so its first moment \(M_1/3^{3s-5}\equiv i^2+i+2\equiv1\bmod3\), the leading aligned harmonic formula (valid at \(V\ge3\)). The signs of the three \(\delta=2\) parents sum to 1.

From \(MW\), the \(b_1b_3\) contributions divided by \(S\) are \(4\) from \(M_1W_3\) at \(\delta=1\), \(3\) from the same at \(\delta=2\), and \(3\) from \(M_3W_1\) at \(\delta=1\), altogether \(1\bmod9\). The \(b_2^2\) contribution from \(M_2W_2\) is \(3\) (only the third top child, since the middle \(M_2\) digit is zero). The \(b_2 b_3\) term \(M_2W_3\) is zero: the middle \(M_2\) digit and third \(W_3\) digit both vanish; \(M_3W_2\) is outside the precision. From \(KW+MW^2/2\), the \(b_1^2b_3\) terms are only \(K_2W_3+M_1W_1W_3\) at \(\delta=1\). Here \(K_2/3^{3s-2}\equiv-1\bmod3\) on every top child by the quadratic harmonic invariant used in 747; \(M_1/3^{3s-3}\equiv1\bmod3\) in the middle. The signs and logs give \(-3,-3\), or \(3\bmod9\).

**Calibration.** Put \(b_r=a^r\) for \(a=1,2\). This is exactly the multiplier-one or multiplier-two block zero transfer at depth \(s\), divided by the principal normalizing power, which has no effect modulo9 after division by \(S\) at \(s\ge3\). The all-depth values of \((K,T)/S\) from 747 and 762 are \((0,6)\) and \((3,3)\) respectively. Substitution in the above formulas yields \(U_0=5,V_0=0,C_0=3,E_0=0\bmod9\) using two unit determinants.

## Returning to the middle proper block

In the original depth \(q\), restrict the pre-top residual \(E\) to the middle block of width \(U\) and evaluate at \(z/3\). After translation by \(U\), its local drivers on \(1\le t<U\) become
\[
 b_r=\big(5^r-(-1)^r\big)/3
\]
because \((1-6U/(U+t))=(1-5U/t)/(1+U/t)\). The normalizing logarithm agrees since \(b_1=2\). Thus \((b_1,b_2,b_3)=(2,8,42)\); by the formal calculation the local \((K,T)/S\) are \((8,6)\bmod9\) at \(S=3^{3(q-1)-1}\).

Let \(W\) be the prefix of the excluded nonunit logarithms (multiples of 3 below \(U\)), and \(D\) the prefix of unit logarithms, each after division by 3. The exact global residual on this block at \(z/3\) is
\[
 e^{zW}E_{\mathrm{loc}}(z)+e^{zW}(e^{zD}-1)\mathfrak S e^{z(w_{\mathrm{loc}}+d_{\mathrm{loc}})}.
\]
We have \(W\equiv0\bmod9\): the only possibly relevant linear terms have \(t=U/3,2U/3\) and sum to \(-9\), while every quadratic and higher term has valuation \(\ge2\). For \(D\), the leading term is \(-2U F_1(U)\), and the quadratic log term has valuation \(\ge 3(q-1)\) by the inverse-square bound; higher terms are beyond the first normalized digit. Reflection gives \(F_1(U)\equiv-U F_2(U)/2\bmod U^2\), so \(D/S\equiv F_2(U)/(U/3)\equiv2\bmod3\). All local logs are divisible by 3; the signed sum of local logs is \(-3\bmod9\), since the alternating prefix picks the even denominator \(2U/3\), whose first driver is \(-3\), and the remaining drivers/normalization vanish at that precision. Thus restoring the prefixes adds \(-6\bmod9\) to \(K/S\) and nothing to \(T/S\). Restoring from \(z/3\) to \(z\) yields the required original middle moments
\[
 K_*=[z^2]E/3^{3q-2}\equiv2,\qquad
 T_*=[z^3]E/3^{3q-1}\equiv6\pmod9.
\]

## The final assembly modulo 27

Use normalization \(3^{3q-1}\) again. A proper-scale quartic can only arise at \(\delta=2,3\), and proper quintics vanish, by the 762 bounds. At \(\delta=3\) the only term is \(MW^3/6\); here \(W/27\equiv0,1,0\bmod3\) on each triple (amplitude 2, prior complete pairs cancel), the aligned leading \(M\) digit is \(2\) in the middle child, and the alternating signs give \(-9\bmod27\). At \(\delta=2\) the possible terms are \(MW^3/6,KW^2/2,TW\), with \(W/9\equiv0,1,0\bmod3\). The middle normalized first moment is \(2(8+7i(i+1))\equiv8\bmod9\) for \(i=1,4,7\): the aligned formula in 747 applies at width \(P/9\), and the quadratic log correction has the additional factor \(18\), so vanishes on this scale. Cubing \(W/9\) modulo9 only requires its mod3 digit. The quadratic moment digit is 2 and cubic moment digit zero, from the same aligned proper-scale moment bounds as in 762 (homogeneous quadratic scales by 2 squared and cubic by 2 cubed). For clarity, the aligned proper-scale assertion follows by taking any width \(V=3^\ell\) with \(\ell\ge2\), translating its index \(i\), and dividing its logarithms by \(3^{q-\ell}\). The local drivers are then \(b_r=((2\cdot3^{q-\ell}-i)^r-(-i)^r)/3^{q-\ell}\), with \(b_1=2\) and \(b_3\equiv0\bmod3\). In the formal leading digit (the homogeneous computation of 736), \(K/3^{3\ell-1}\equiv-b_1^2+b_1b_3\), and \(T/3^{3\ell-1}\equiv0\): the sole quartic \(z^2\) term comes from \(M_1W_3\), and the homogeneous cubic in \(z^3\) vanishes. The divided nonunit prefix has positive valuation by construction; the divided unit prefix has valuation at least \(3\ell-1\) by the aligned harmonic bounds. Restoring prefixes therefore cannot affect these two leading degrees, just as in the preceding middle-block calculation. Thus \(\delta=2\) contributes \(-12-9\bmod27\). All three top subblocks individually have proper quartic \(24\bmod27\): within each one, the three internal \(\delta=3\) parents have alternating signs summing to 1, and the middle index at \(\delta=2\) is \(1,4,\) or \(7\). The alternating sum at the top also has proper quartic \(24\).

Let \(M_*\) be the middle pre-top linear coefficient divided by \(3^{3q-3}=U^3\); then \(M_*\equiv17\bmod27\). To see it, write \(F_r,E_r\) for full and even unit sums below \(U\). The signed sum selects the full first block plus the even offsets of the middle block. Expand its logs of amplitude \(6U\) through cubic degree. Replace \(-6U E_1-4U\log(-2)\) by \(9U^2 E_2+14U^3E_3\) using the exact doubling identity of 762 at \(U\). Reflection and translation of the denominators then give
\[
 M_*\equiv -3 E_2/U-15 F_2/U-28E_3
      \equiv -(11/2)F_2/(U/3)-25 E_3\pmod{27}.
\]
For detail, the unit prefix reciprocal sums through the needed precisions are \(E_1-U(F_2/2+E_2)+U^2E_3\) for power one, \(F_2+E_2-2UE_3\) for power two, and \(E_3\) for power three; all omitted terms after multiplication by their log factors vanish modulo \(27 U^3\) for \(q\ge4\). Then use \(F_2\equiv 2E_2+2UE_3\bmod9U\). The harmonic lift gives \(F_2/(U/3)\equiv17\bmod27\), and \(E_3\equiv8\bmod27\): putting \(v=2t\), whole length-27 periods sum to zero by negation, and the endpoint \(t\equiv13\bmod27\) gives 8 by a direct sum of the nine units. Hence \(M_*\equiv17\).

At the top, \(W_0=0,\ W_1=\log(-5),\ W_2=\log(10)\), so \(w=W_1/3\equiv4\bmod9\), and \(W_2\) has valuation 2. No cross contribution from the third subblock survives: the relevant linear/quadratic terms already have sufficient valuation, and the cubic moment has zero first digit. The middle quartic \(Q_*\equiv-3\bmod9\) contributes \(-3wQ_*\equiv9\bmod27\) to \(c_5\). The middle linear terms in \(c_4+c_5\) give \(-M_*(w^3/2+3w^4/8)\equiv11\bmod27\); the quadratic terms give \(-3K_*(w^2+w^3)/2\equiv15K_*\); the cubic term is \(-3wT_*\equiv-12T_*\), with the cubic-by-quadratic term outside precision because \(3\mid T_*\). Therefore
\[
 c_4+c_5\equiv24+9+11+15K_*-12T_*
 \equiv17+15\cdot2-12\cdot6\equiv2\pmod{27}.
\]
Equivalently the separate contributions are \(c_4\equiv24-17\cdot32-3\cdot2\cdot16/2-3\cdot6\cdot4=8\bmod27\) and \(c_5\equiv9-3\cdot17\cdot256/8-3\cdot2\cdot64/2=21\bmod27\). Together with the already established \(c_1=19,c_6=0,c_7=18\), \(c_2+c_4=2\), and \(f_q(1)=0\), this proves the full third digit. The restored global factor \(R^z\equiv1\bmod27\) does not alter it. Base-field splitting and exact valuation follow by the criterion of 762 and Weierstrass preparation, without a depth cutoff.

## Exact checks

The [first checker](verify-three-multiplier-two-all-depth-767.js) separately evaluates the raw driver moments and literal aligned-top logarithms at depths 4 through 9; its [output](verify-three-multiplier-two-all-depth-767.out) records the individual quartic and quintic coefficients. An [independent direct checker](verify-three-multiplier-two-drivers-767.js) verifies the two generic moment formulas on 148 driver choices across local depths 3 through 6. The analytic argument, not finite extrapolation, supplies the unbounded result.
