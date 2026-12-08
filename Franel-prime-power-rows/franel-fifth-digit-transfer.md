# Fifth-digit ordinary Franel transfer and the second critical discriminant

Fix a prime \(p\ge11\), \(1\le a<p\), and an even exponent branch \(e\bmod p-1\). Work coefficientwise in \(R=\mathbb Z_p\langle r\rangle\), using \(\psi_e(b;r)=\omega(b)^e\langle b\rangle^r\) on unit binomial entries. For the corrected ordinary rows and increments put
\[
 L_q=(1-ap^q r)F_{ap^q-1}(r)/p^q,\qquad A_q=(L_q-L_{q-1})/p^{3q}\quad(q\ge1).
\]
Use the [fourth-digit transfer](https://github.com/blakestone-x/math/blob/11e72fe6748ca7f615cfec18081b88b466baa340/Franel-prime-power-rows/franel-fourth-digit-transfer.md) notation: \(w_{N,j}=\psi_e((-1)^{j-1}\binom{N-1}{j-1};r)\), \(W_j=w_{a,j+1}\), \(S=\sum W_j\); \(H_i(K)=\sum_{1\le j<K,p\nmid j}j^{-i}\); \(\eta=\lim_s H_2(p^s)/p^s\), \(\theta=\lim_s H_4(p^s)/p^s\). Let
\[
\begin{gathered}
 c_2=-r(r-1)(r+1)/12,\qquad f_e(y)=(1-\psi_e(1-y;r))/y,qquad
 G_e(y)=\big[(1+(r-1)y/2)f_e(y)-r\big]/y^2,\\
 U(y)=c_2 f_e(y)+\tfrac r2(1-y)G_e(y),\qquad
 \mathcal K_e(y)=U(y)-3rc_2/2,\\
 V_2=c_2(1-3r/2)+\sum_{j=1}^{ap-1}w_{ap,j}\mathcal K_e(ap/j).
\end{gathered}
\]
At principal arguments use the integral analytic expansions in \(r\); at the unit macro ratios use the actual branch. Denote the [normalized limit shape](https://github.com/blakestone-x/math/blob/c55716570a7e043bd81d3849de4f5f22af315013/Franel-prime-power-rows/normalized-defect-limit.md) by \(V\), so \(A_q\to a^4\eta V\).

**Theorem.** Without assuming \(\eta\ne0\) or imposing any residue condition on \(S\),
\[
                   A_q\equiv a^4\eta V_2\pmod{p^5}\quad(q\ge3),
              \qquad V\equiv V_2\pmod{p^5}. \tag{1}
\]
Thus the fifth shape digit requires just the length-\(ap\) row, not the length-\(ap^4\) kernel from the general limit theorem. This is a fifth-digit assertion from \(q=3\) onwards; **no fifth-digit comparison at \(q=1\) or \(q=2\)** is asserted.

## 1. Harmonic precision and the packet moments

Write \(\xi=H_6(p)/p\bmod p\). The unit sums of inverse powers 2, 4, 6, 8 are divisible by \(p^s\) on a complete block of length \(p^s\); pair signs for the odd powers. In particular \(H_6(K)/K\equiv\xi\bmod p\) for all multiples \(K\) of \(p\). Indeed the standard translation proof for the inverse-square quotient applies also to power six: at \(K=p^su\), the linear term uses \(H_7(p^s)\in p^s\mathbb Z_p\) and gives congruence modulo \(p^{2s}\) before division; for the step \(u=p\), the sum of translations in the linear and quadratic terms contributes one extra \(p\), giving precision \(p^{2s+1}\). Divide by \(p^s u\) with these precisions retained.

The exact harmonic expansions needed now are
\[
 \frac{H_2(K)}K\equiv\eta+\theta K^2+\xi K^4,qquad
 -\frac{H_1(K)}{K^2}\equiv\eta/2+\theta K^2/4+\xi K^4/6\pmod{p^5}. \tag{2}
\]
To derive them, the Washington formulas used in the fourth transfer give
\[
 \eta\equiv H_2/K+H_3+K H_4/2-K^3H_6/6\pmod{p^5},\qquad
 \theta\equiv H_4/K+2H_5+5K H_6/3\pmod{p^3},
\]
with all harmonic arguments \(K\). For the first congruence the even Bernoulli term of index 6 is already of order at least five (its denominator is prime to \(p\)); the odd indices above 1 vanish, and the remaining terms of index at least 8 have valuation at least \(j-2\) by the Bernoulli denominator bound. For the second congruence index 4 has order at least four; all higher terms are harmless by the same bound. Reflection gives \(H_5\equiv-5K H_6/2\bmod p^3\) and \(H_3\equiv-3KH_4/2+5K^3H_6/2\bmod p^5\). In the latter use the former through the necessary precision, and discard \(K^4H_7\) and the subsequent terms. It follows that \(KH_4\equiv\theta K^2+(10/3)\xi K^4\bmod p^5\). Substituting in the \(\eta\) formula proves the first part of (2). For the second use the exact reflection identity
\[
 -2H_1/K^2=H_2/K+H_3+KH_4+K^2H_5+K^3H_6+\cdots
\]
and substitute the same congruences. In particular the precision \(\eta\bmod p^5\) may be computed as \(H_2(p^2)/p^2-p^4\theta\), with \(H_2(p^2)\) taken modulo \(p^7\), and \(\theta\bmod p=H_4(p)/p\).

For a fine row \(N=ap^q\), \(q\ge3\), put \(M=N/p\), \(W_t^\flat=w_{M,t+1}\), and \(M_j=\sum_{0\le t<M} W_t^\flat t^j\). For \(0\le j\le4\), all \(M_j\) are divisible by \(p^2\); for \(q\ge4\) they are divisible by \(p^3\). The exact boundary needed at \(q=3\) is
\[
        (M_0,M_1,M_2)\equiv p^2\bar S(1-ar)(1,-1/2,1/6)\pmod{p^3}. \tag{3}
\]
Here is a single argument covering the two ranges. Write \(t=pb+v\), \(0\le v<p\), and \(h_v=\sum_{i=1}^v i^{-1}\). Completed unit prefixes in the coarse row have logarithm of order at least \((q-1)+2\ge4\). Thus its weight modulo \(p^3\) is \(w_{M/p,b+1}(1-rM h_v)\). The correction is zero modulo \(p^3\) after summation: if \(q=3\) it uses \(\sum_b w_{M/p,b+1}\equiv0\bmod p\), and otherwise \(p^3\mid M\). In the translated monomial sum, the linear term \(pj\sum_v v^{j-1}\sum_b b w_{M/p,b+1}\) vanishes modulo \(p^3\) by the two complete residue sums modulo \(p\) (the latter by Lucas). The quadratic term vanishes because \(\sum_v v^{j-2}\equiv0\bmod p\); terms of degree higher than \(j\) are simply absent. Therefore
\[
 M_j\equiv \big(\textstyle\sum_v v^j\big)\sum_b w_{M/p,b+1}\pmod{p^3}.
\]
The normalized cubic tower gives divisibility of the last sum by \(p^{q-2}\). At \(q=3\), its quotient by \(p\) reduces to \(\bar S(1-ar)\), as also proved by the coarse-row calculation in the fourth transfer. The first three unit-sum quotients are \(1,-1/2,1/6\bmod p\). This proves (3) and the claimed suppression for all \(q\ge4\).

## 2. Abel transfer to fifth precision, including the \(q=3\) boundary

Use the reflected Abel expression from the fourth transfer, with \(y_k=N/k\) and \(B_k=\sum_{1\le i\le k,p\nmid i}i^{-2}\). The endpoint in \(A_q/a^4\) is \(\eta c_2\bmod p^5\) by (2). At a retained index \(p\mid k\), let \(s=v_p(k)\ge1\), \(d=q-s\). The deleted-prefix logarithm divided by \(N k^2\) is, to precision \(p^5\),
\[
                 -H_1(k)/k^2-\tfrac{y_k}2 H_2(k)/k.
\]
Indeed the third term has order at least \(2d+2s=2q\) by reflection in \(H_3\), the fourth at least \(3d+2s\ge2q\), the fifth and sixth at least \(4q\), and terms \(\nu\ge7\) at least \((\nu-3)q-v_p(\nu)\ge5\). The logarithm itself has order at least \(q+2s\ge5\), so later exponential powers after division contribute zero modulo \(p^5\). Inserting (2), the retained bracket is
\[
 \eta U(y_k)+\theta k^2[c_2 f_e(y_k)+r(1/4-y_k/2)G_e(y_k)]
 +\xi k^4[c_2 f_e(y_k)+r(1/6-y_k/2)G_e(y_k)]\pmod{p^5}.
\]
The last term requires only its constant kernel, and the middle term only its constant kernel except possibly a linear piece at \(q=3,s=1\). That piece is a scalar times \(p^4\sum_{p\nmid u}u W_{u-1}^\flat\), where \(k=pu\), and vanishes by the first unit residue sum on each Lucas macroblock. The \(\xi k^4\) term vanishes likewise using the fourth unit residue sum. For the \(\theta k^2\) term, its constant kernel is \(5rc_2/4\); its weighted sum is \(p^2(M_2+2M_1+M_0)\bmod p^5\). Here the retained-end weights agree with \(W_{u-1}^\flat\bmod p^5\) by deleted-prefix order \(q+2s\), and the omitted endpoint adds zero. This contribution vanishes for \(q\ge4\); at \(q=3\) it leaves
\[
                     p^4\bar S(1-ar)r c_2\,5\theta/24. \tag{4}
\]

For omitted indices \(k=pt+j\), \(1\le j<p\), the main bracket is \(c_2 r B_k/k+c_3/k^3\). At \(q=3,4\) the only additional terms, from the degree-four kernel, the first-order correction of \(f_e\), and the prefix weight, are \(N\) times packet expressions of the form \(Q_0+ptQ_1\bmod p^2\). This follows by expanding the unit denominators, the local inverse-first prefix and \(H_2(pt)\), exactly as for the omitted packets in the fourth transfer. The expansion is adequate since \(q+2\ge5\); terms quadratic in \(N\) vanish. The full prefix at a translated unit packet is \(1\bmod p^5\) since its inverse-first sum is in \(p^2\). Thus the main brackets use \(W_t^\flat\); the additional terms average to zero using \(M_0,M_1\in p^2R\). For \(q\ge5\) these corrections are individually zero modulo \(p^5\). The coefficients from degree \(\nu\ge5\) of the principal kernel contribute order at least \((\nu-3)q-v_p((\nu+1)!)\ge5\); the first such coefficient has unit denominator.

The cube packet sum has constant and linear terms \(H_3(p)-3ptH_4(p)\), and later coefficients of orders at least four. At \(q\ge4\) it vanishes upon averaging since every coefficient has order at least two and \(M_j\in p^3R\) for \(j\le4\). At \(q=3\), use \(M_1\equiv-M_0/2\bmod p^3\) and \(H_3(p)+3pH_4(p)/2\equiv0\bmod p^4\) to get the same conclusion. The inverse-square Abel packet sum is
\[
 T+ptT_1+p^2t^2T_2+p^3t^3T_3+p^4t^4T_4\pmod{p^5},\qquad T=\sum_{j=1}^{p-1}B_j/j .
\]
Taylor-expanding the unit packet and \(H_2(pt)\equiv\eta pt+\theta(pt)^3\bmod p^5\) gives this form; the coefficients to the earlier precision are those of the fourth transfer, with \(T_1\in p\mathbb Z_p\), \(T+3\eta/2\in p^2\mathbb Z_p\). The constant term joins \(3\eta/2\) from the retained \(U(0)\). At \(q\ge4\) all these residual terms then vanish by the moments. At \(q=3\) only the constant, linear, and quadratic residuals matter, and (3) gives, together with (4), the total
\[
 p^4\bar S(1-ar)r c_2\left[
          \frac{T+3\eta/2}{p^2}-\frac{T_1}{2p}+\frac{T_2}{6}+\frac{5\theta}{24}\right].
]
The bracket is exactly the universal \(\Lambda_p\bmod p\) of the fourth transfer, already proved zero there by Vandermonde calibration. This insertion of the exact \(q=3\) moments is needed; indiscriminately assuming them divisible by \(p^3\) would not justify the boundary. The remaining bracket sum is therefore \(\eta\) times
\[
 c_2(1-3r/2)+\sum_{p\mid k,\ 1\le k<N}w_{N,k}\mathcal K_e(N/k).
 \tag{5}
\]

## 3. Shrinking the retained sum to one fine anchor

In (5), at depths \(d=0,1\) reduce to the length-\(ap\) kernel. At depth zero, boundary index \(k=p^i j\) in a level-\(i\) deletion has prefix order at least \(3i\ge6\) for \(i\ge2\). At depth one, the lowest deletion has \(i=2\), prefix order four, but the kernel then has order at least one, so the product agrees modulo \(p^5\). At higher depths \(d=2,3,4\), scale weights to the level-\(d\) row of length \(ap^d\). All deletions here have prefix order at least \(d+3\ge5\). Depths \(d\ge5\) vanish individually. The principal Taylor cut is valid: the degree-\(n\) kernel coefficient has denominator dividing a unit times \((n+3)!\), so for \(p\ge11\) later powers cannot lower the asserted residue orders.

For depths 3 and 4 only the linear coefficient can contribute. It averages to zero since weights can be frozen in each translated unit packet modulo \(p^2\) or \(p\) respectively, and translated inverse sums vanish at these precisions. At depth two the quadratic term similarly vanishes by the inverse-square residue sum. For its linear coefficient one more digit is needed. In a translated unit packet of the level-two row, write the indices \(pb+v\) with \(1\le v<p\); modulo \(p^3\) the weight is \(w_{ap,b+1}(1-rap^2 h_{v-1})\). Hence
\[
 \sum_{v=1}^{p-1}\frac{1-rap^2 h_{v-1}}{pb+v}
            \equiv H_1(p)-pbH_2(p)\pmod{p^3}.
]
The quadratic translation involves \(H_3(p)\), and the prefix correction is zero because \(\sum h_{v-1}/v=\mathcal H(1,1)\equiv0\bmod p\). Both remaining coefficients have order at least two, and both \(\sum_b w_{ap,b+1}\) and \(\sum_b b w_{ap,b+1}\) vanish modulo \(p\) by Lucas. The aggregate inverse-weighted sum is thus zero modulo \(p^3\), which kills the depth-two linear term after its \(p^2\) factor. This proves (5) reduces to \(V_2\). The same argument reduces the length-\(ap^4\) precision-five kernel from the normalized-limit construction, proving the separate shape assertion without dividing by \(\eta\).

## 4. After both previous critical tests vanish

Consider a genuine double leading residue of \(f_q=A_q/(a^4\eta)\) with \(\eta\) a unit, as in the [moving-double theorem](https://github.com/blakestone-x/math/blob/55fb9632179e854af7970e39cd36ca3cf88a7cea/Franel-prime-power-rows/franel-moving-double-residues.md). Suppose the first local discriminant vanishes and the fourth critical-value digit also vanishes in the higher increments. Choose an integral lift \(r_1\) of their common stationary residue modulo \(p^2\). The prior tests give \(V_2(r_1)\in p^4\mathbb Z_p\), \(V_2'(r_1)\in p^2\mathbb Z_p\); put
\[
 C_4=V_2(r_1)/p^4\bmod p,\qquad E=V_2'(r_1)/p^2\bmod p,\qquad
 D=V_2''(r_1)/2\bmod p\ne0.
\]
By (1), at every \(q\ge3\),
\[
             \overline{f_q(r_1+p^2 z)/p^4}=D z^2+E z+C_4,
                 \qquad \Delta_2=E^2-4DC_4\pmod p. \tag{6}
\]
Every possible root of the original disc is in this smaller disc, since the previous quadratic has just its double residual stationary point. Equivalently the exact critical value divided by \(p^4\) is \(C_4-E^2/(4D)\bmod p\); the subtraction is essential because the critical point is displaced from \(r_1\) by order two. The normalized square invariant is therefore \(\Delta_2/(4D^2)\bmod p\) after dividing by \(p^4\). If \(\Delta_2\ne0\), a square gives exactly two simple roots of each higher increment, separated by order two, and a nonsquare gives none. If \(\Delta_2=0\), the next digit remains undecided. This is a finite exact conditional test from the length-\(ap\) kernel and not a claim that a named branch attains its hypotheses. Neither the fifth test \((6)\) nor (1) is applied at \(q=2\).

Run `python3 -B verify_franel_fifth_digit_transfer.py` for harmonic denominators, coarse moments, explicit kernel shrinking, small literal (q=3,4) rows and exact stationary algebra tests. The last diagnostics do not assert a new named Franel residue or a result outside the proved precision.
