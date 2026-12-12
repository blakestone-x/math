# A ternary boundary for the signed Franel tower

Let \(3\nmid a\) and \(r\ge1\) be integers. Define
\[
T_N(r)=\sum_{j=0}^{N-1}(-1)^{jr}\binom{N-1}{j}^{\,r},
\qquad A_N(r)=\frac{1-rN}{N}T_N(r).
\]
For every \(q\ge1\) put \(N=a3^q\). Then
\[
A_N(r)\equiv A_{N/3}(r)\pmod{3^{3q}}
\]
whenever **(i)** \(9\mid r\); **(ii)** \(r\) is odd and \(r\equiv1\pmod9\); or **(iii)** \(a=1\) and \(r\equiv-1,0,1\pmod9\). This is an integer-exponent statement, not a ternary analytic continuation result. For \(a=1\) there is a complete modulus classification: the step is divisible by \(3^{3q}\) if and only if \(r\equiv -1,0,1\pmod9\); otherwise its valuation is exactly \(3q-1\), at every \(q\).

## Adjacent terms and unit sums

Write \(w_j=(-1)^j\binom{N-1}{j}\), \(f_j=w_j^r\). If \(a\) is even and \(r\) is odd, reflection gives \(T_N(r)=0\) at both levels. Otherwise \(f_{N-1-j}=f_j\). Summation by parts and this reflection give
\[
 A_N(r)=1-r+\sum_{k=1}^{N-1}K_N(k),\qquad
 K_N(k)=\left(\frac{k}{N}-\frac12\right)(f_{k-1}-f_k)-
 \frac r2(f_{k-1}+f_k).
\]
For example summation by parts yields \(T_N/N=1+\sum (k/N)(f_{k-1}-f_k)\), and the unweighted differences telescope to zero; also \(\sum(f_{k-1}+f_k)=2(T_N-1)\). Since \(w_k=(1-N/k)w_{k-1}\), the expression at \(y=N/k\) is \(K_N(k)=w_{k-1}^r g_r(y)\), with the integer-exponent polynomial
\[
g_r(y)=(1/y-1/2)(1-(1-y)^r)-(r/2)(1+(1-y)^r)
=-\frac{r(r^2-1)}{12}\,y^2+y^3 U_r(y),\quad U_r\in\mathbb Z[1/2][y].
\]
The displayed quadratic coefficient is a multiple of 3 in all the asserted cases.

For \(M\) divisible by \(3^s\), \(s\ge1\), let \(S_j(M)=\sum_{1\le i<M,\ 3\nmid i}i^{-j}\). The elementary bounds \(v_3(S_2(M))\ge s-1\) and \(v_3(S_1(M))\ge2s-1\) follow as follows. Inverse squares over the units modulo \(3^s\) have sum divisible by \(3^{s-1}\): lift each unit from level \(s-1\) to its three translates, whose linear corrections cancel modulo \(3^{s-1}\), and induct from \(s=1\). The sum to \(M\) is a concatenation of such unit blocks. For the inverse first powers, use \(i\mapsto M-i\), giving \(2S_1(M)\equiv-M S_2(M)\bmod 3^{2s}\).

## Divisible and unit indices

If \(k=3\ell\) and \(s=v_3(k)\), both signed binomials \(w_{k-1},w_k\) are their coarse analogues times the same unit ratio \(R=\prod_{i<k,\ 3\nmid i}(1-N/i)\). This follows by canceling divisible factors in their product formulas. Quadratic expansion, using the two harmonic bounds and the identity for the second elementary symmetric sum, gives
\[
v_3(R-1)\ge \min(q+2s-1,2q+s-1,3q).
\]
Indeed the linear term has valuation \(\ge q+2s-1\); the quadratic term has valuation \(\ge2q+s-1\); terms of degree at least three have valuation \(\ge3q\). The coefficient \(k/N\) is identical to the coarse coefficient \(\ell/(N/3)\), so \(K_N(k)=R^rK_{N/3}(\ell)\).

For \(s<q\), the coarse term has valuation at least \(2(q-s)+1\) by the polynomial \(g_r\) and its extra ternary factor. This offsets the one-power loss in the ratio bound. For \(s\ge q\) the raw adjacent expression is integral and the ratio bound is at least \(3q-1\). In case (i), raising to \(r\) gains at least one further power by the elementary lifting-the-exponent identity. In case (iii) high \(s\) cannot occur. In case (ii), the raw expression gains one power itself: write \(x=k/N\in\mathbb Z_3\) and recall \(r\equiv1\pmod3\). If \(x\equiv0\) then \(w_{k-1}=(-1)^{k-1}x\binom Nk\equiv0\), and the coefficient of \(f_k\) is \((1-r)/2-x\equiv0\). If \(x\equiv1\) then \(w_k=(-1)^k(1-x)\binom Nk\equiv0\), and the coefficient of \(f_{k-1}\) is \(x-(1+r)/2\equiv0\). If \(x\equiv2\), the difference coefficient vanishes and \(w_k\equiv-w_{k-1}\pmod3\), so \(f_k+f_{k-1}\equiv0\) by oddness. Thus all divisible-index terms transfer at the claimed depth.

For \(3\nmid k\), reduction of \(g_r(N/k)\) modulo \(3^{3q}\) leaves only the quadratic term, whose scalar coefficient carries \(3^{2q+1}\). The weighted sum \(\sum_{3\nmid k}k^{-2}f_{k-1}\) is divisible by \(3^{q-1}\): use summation by parts with unit inverse-square prefixes. The full prefix at \(N-1\) has that valuation, and the intermediate prefix at \(k\) with \(v_3(k)=s\) has valuation \(\ge\max(0,s-1)\). The corresponding difference \(f_{k-1}-f_k\) has valuation at least \(\max(0,q-s)\) by the adjacent-binomial relation and integrality, so every product has valuation \(\ge q-1\). This completes the three cases.

## Exact leading ternary defect for every multiplier

Put \(\eta=2\in\mathbb F_3\), \(C_r=-r(r^2-1)/12\in\mathbb Z_3\), \(W_j=((-1)^j\binom{a-1}{j})^r\bmod3\), and let \(K_a(j)\) be the raw adjacent expression at base row \(a\). For all \(3\nmid a\), fixed integer \(r\ge1\), and all \(q\ge1\), the step is divisible by \(3^{3q-1}\); its leading digit is independent of \(q\):
\[
\frac{A_{a3^q}(r)-A_{a3^{q-1}}(r)}{3^{3q-1}}
\equiv
\eta\left[C_r a^2\sum_{j=0}^{a-1}W_j
+\frac{ar}{2}\sum_{j=1}^{a-1}j(j-a)K_a(j)\right]\pmod3 .
\tag{*}
\]
The raw base expression is well defined modulo 3 because \(a\) is a unit. If \(a\) is even and \(r\) odd, symmetry makes both sides zero: the base weights are antisymmetric and \(K_a(a-j)=-K_a(j)\). In all other cases apply the earlier reflection identity.

Put \(P=3^q\). By Lucas' theorem the signed-binomial powers are congruent to \(W_j\) throughout each block of indices \(jP,\ldots,(j+1)P-1\). The low three-adic digits contribute signs \(\binom2d\equiv(-1)^d\), canceled by the sign already in the binomial. We have \(S_2(3^s)\equiv 2\cdot3^{s-1}\pmod{3^s}\) for \(s\ge1\). At the base level this is \(1+1/4\equiv2\pmod3\). The lift from \(s-1\) multiplies the sum by 3 at precision \(3^s\): in the three translates of each unit the linear correction has an extra factor \(\sum_{j=0}^2 j=3\), and the quadratic correction is in \(3^{2s-2}\). Thus for \(k=3^su\) we have \(S_2(k)/3^{s-1}\equiv \eta u\pmod3\) by complete blocks.

For retained \(k\) of valuation \(1\le s<q\), the product \(R-1\) modulo \(3^{q+2s}\) is just \(-N S_1(k)\), so its leading residue after removing \(3^{q+2s-1}\) is \(a\eta u^2/2\). The coarse \(K\) has leading residue \(C_r a^2 W_j/u^2\) after removing \(3^{2(q-s)}\), where \(k\) is interior to block \(j\). The retained contribution per such index at precision \(3^{3q-1}\) is therefore \(rC_r a^3\eta W_j/2\). There are \(m=3^{q-1}-1\) such indices per block.

At a retained block boundary \(k=jP\), expand the ratio quadratically:
\[
 R-1\equiv -N S_1(k)-N^2S_2(k)/2
 \equiv N(k-N)S_2(k)/2\pmod{3^{3q}}.
\]
The squared \(S_1(k)\) part of the second elementary symmetric sum is negligible, and the second congruence uses pairing modulo \(3^{2q}\). The leading residue of \(R-1\) is now \(a j(j-a)\eta/2\). The coarse raw expression is congruent to \(K_a(j)\), since the two weights are the neighboring macroblock values and the rational coefficient \(k/N=j/a\) is unchanged. This gives the second term of (*).

At all omitted indices use \(C_rN^2\sum_{3\nmid k} k^{-2} f_{k-1}\) modulo \(3^{3q}\). In the prefix summation by parts, divide the weighted sum by \(3^{q-1}\). The endpoint and the block-boundary terms then sum to
\(\eta[a W_{a-1}+\sum_{j=1}^{a-1}j(W_{j-1}-W_j)]=\eta\sum_jW_j\).
Intermediate unit indices vanish. An interior retained index \(k=3^su\) in block \(j\) contributes \((\eta u)(ra W_j/u)=\eta r aW_j\), from its prefix and adjacent difference. Thus the omitted part contributes \(\eta C_r a^2 (1+ram)\sum_jW_j\) after removing \(3^{3q-1}\). Adding the retained interior terms multiplies the first term by \(1+3ram/2\equiv1\pmod3\), proving (*).

For \(a=1\) the boundary sum is empty and \(W_0=1\), leaving \(2C_r=-r(r^2-1)/6\) modulo 3. It vanishes exactly when \(r\equiv-1,0,1\pmod9\), which proves the claimed complete modulus classification and in particular the sharp failure at \(r=2\).

[Exact finite replay](verify_ternary_tower.js) computes literal signed binomial rows and checks 1,650 leading residues, 354 asserted cubic steps, and six sharp-failure levels. See also the related [meander tower](https://github.com/rbajaj5/a183068-supercongruence/blob/main/related-results/MeanderAdjacentBinomialTowers.md), which uses an adjacent-binomial cancellation for a different family at \(p=3\).
