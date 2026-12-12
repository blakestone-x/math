# The 5-adic defect roots separate at the second digit at every level

For \(N=5^q\), put \(u_{N,k}=(-1)^k\binom{N-1}{k}\) and
\[
 D_N(r)=\frac{1-rN}{N}\sum_{k=0}^{N-1}u_{N,k}^{\,r},\qquad
 E_q(r)=\frac{D_{5^q}(r)-D_{5^{q-1}}(r)}{5^{3q}}.
\]
All signed bases are in \(1+5\mathbb Z_5\), and the powers are interpolated by the principal-unit exponential. The existing [cubic transfer](https://github.com/blakestone-x/math/blob/4a4aa1a548d769ce248d79aa3d353400f0c481d7/Franel-prime-power-rows/cubic-tower.md) makes \(E_q\) an integral restricted series. The [preceding defect-root note](franel-defect-roots.md) proves the factorization \(E_q(r)=r(r-1)(r+1)Q_q(r)\); for \(q\ge2\), \(Q_q(r)\equiv3(r+1)\pmod5\) by the [first defect digit](https://github.com/blakestone-x/math/blob/4a4aa1a548d769ce248d79aa3d353400f0c481d7/Franel-prime-power-rows/cubic-defect-digit.md). Its unique root \(\rho_q\) therefore reduces to \(-1\) modulo 5.

**Theorem.** For every integer \(q\ge2\),
\[
 E_q'(-1)\equiv15\pmod{25},\qquad
 \rho_q\equiv9\pmod{25},\qquad
 v_5(\rho_q+1)=1 .
\]
In particular the exceptional root and the exact root \(-1\) separate at the second digit at every level. This proves the formerly checked six-level congruence universally, with no extrapolation and no use of a transcendence theorem.

## 1. Differentiate the reflected kernel at the exact root

Write \(p=5,\ N=p^q,\ M=p^{q-1}\). Index the coefficients before a cut by \(w_k=u_{N,k-1}^{-1}\), \(1\le k\le N\). Then \(w_N=1\) and
\[
 w_{k+1}=\frac{w_k}{1-y},\qquad
 w_k-w_{k+1}=-y w_{k+1},\qquad y=N/k.
\]
The reflection/Abel identity in the cubic-transfer proof gives
\[
 D_N(r)=1-r+\sum_{k=1}^{N-1}u_{N,k-1}^{\,r}g_r(N/k),
\quad
 g_r(y)=\tfrac12\big[(2/y-1)(1-(1-y)^r)-r(1+(1-y)^r)\big].
\]
At \(r=-1\), \(g_{-1}(y)=0\) identically; in particular differentiation of the weights contributes nothing. The derivative of the kernel is
\[
 h(y)=-\frac{\log(1-y)}y-\frac{2-y}{2(1-y)}
     =\sum_{\nu\ge2}\Big(\frac1{\nu+1}-\frac12\Big)y^\nu .
\]
Put \(c_2=-1/6,\ c_3=-1/4,\ c_4=-3/10\). Thus \(D_N'(-1)=-1+\sum_{k=1}^{N-1}w_k h(N/k)\), with the same formula for \(M\).

We compute the difference divided by \(N^3\) modulo \(25\). A retained cut \(k=5^s u\), \(1\le s<q\), \(5\nmid u\), corresponds to the cut \(k/5\) in level \(M\); denote its coarse weight by \(w'_{k/5}\) and put \(d=q-s=v_5(y)\). The product
\[
 R_k=\prod_{\substack{1\le i<k\\5\nmid i}}(1-N/i)
\]
satisfies \(w_k=R_k^{-1}w'_{k/5}\). The retained derivative difference is therefore \(w'_{k/5}(R_k^{-1}-1)h(y)\).

## 2. Harmonic precision and the retained terms

For \(5\mid K\), write \(H_j(K)=\sum_{0<i<K,\,5\nmid i}i^{-j}\). If \(s=v_5(K)\), then \(H_2(K),H_3(K)\in5^s\mathbb Z_5\) and \(H_4(K)\in5^{s-1}\mathbb Z_5\). Indeed multiplication by 2 permutes each full block of units modulo \(5^s\), so \((2^j-1)H_j(K)\equiv0\bmod5^s\). Here \(2^2-1=3,\ 2^3-1=7,\ 2^4-1=15\).

Reflection \(i\mapsto K-i\) gives
\[
 H_3(K)\equiv-\tfrac32 K H_4(K)\pmod{5^{2s}},\qquad
 H_1(K)\equiv-\tfrac12 K H_2(K)+\tfrac14 K^3 H_4(K)
                  \pmod{5^{2s+2}}. \tag{2}
\]
For the first, expand \((K-i)^{-3}=-i^{-3}(1-K/i)^{-3}\) to degree one. For the second, reflection and expansion to degree three give
\(2H_1=-K H_2-K^2 H_3-K^3 H_4\bmod5^{4s}\); substitute the first congruence and use \(4s\ge2s+2\). In particular \(v_5(H_1(K))\ge2s\).

For a retained \(k\), expanding the reciprocal product to second degree and using (2) gives
\[
 R_k^{-1}-1\equiv \frac{N(N-k)}2H_2(k)+\frac{Nk^3}4H_4(k)
                       \pmod{5^{q+2s+2}}. \tag{3}
\]
Indeed its first two terms are \(NH_1(k)\) and \(N^2(H_1(k)^2+H_2(k))/2\); \(H_1(k)^2\) is negligible and all higher powers have valuation at least \(3q\ge q+2s+2\). Also \(R_k^{-1}-1\in5^{q+2s}\mathbb Z_5\).

In the retained product keep \(h(y)=c_2y^2+c_3y^3+c_4y^4\bmod5^{2d+2}\). For \(\nu\ge5\), \((\nu-2)d-v_5(\nu+1)\ge2\): here \(d\ge1\) and \(5^{\nu-3}>\nu+1\). After division by \(N^3\), the two cross terms between \(Nk^3H_4(k)/4\) and \(c_3y^3,c_4y^4\) vanish modulo \(25\): their valuations are at least \(q+s-1\) and \(2q-2\), respectively. Formula (3) gives the retained term modulo \(25\) as
\[
 w_k\left[\frac{H_2(k)}{2k}(y-1)(c_2+c_3y+c_4y^2)+\frac{c_2kH_4(k)}4\right]. \tag{4}
\]
The coarse weight may be replaced by \(w_k\) since they agree modulo \(25\) and the displayed bracket is integral.

## 3. Combine with the omitted cuts

For omitted \(k\), \(v_5(N/k)=q\), so their normalized contribution is
\[
 \frac{c_2}{N}W_2+c_3 W_3,\qquad
 W_j=\sum_{\substack{1\le k<N\\5\nmid k}}w_k/k^j,
 \tag{5}
\]
modulo \(25\). Terms of degree \(\nu\ge5\) in \(h\) have valuation at least \(3q+2\) before division. The degree-four term does too for \(q\ge3\). At \(q=2\) its coefficient has valuation \(-1\), but \(W_4\equiv0\bmod5\), since every \(w_k\equiv1\bmod5\) and there are 20 omitted indices.

Put \(B_i=\sum_{0<k\le i,\,5\nmid k}k^{-2}\). Abel summation and the exact weight jump give
\[
 W_2=H_2(N)-N\sum_{i=1}^{N-1}\frac{B_i}{i}w_{i+1}.
\]
For retained \(i=k\), \(B_k=H_2(k)\) and \(w_{k+1}\equiv w_k(1+y)\pmod{25}\). Combining the resulting retained portion of (5) with (4) gives
\[
 w_k\left[
       \frac{H_2(k)}{4k}
       +\frac{3}{20}y^2\frac{H_2(k)}{k}
       -\frac{k H_4(k)}{24}
       \right]\pmod{25}. \tag{6}
\]
Indeed the constant coefficient of \(H_2(k)/k\) is \(-3c_2/2=1/4\), the linear coefficient is \(-(c_2+c_3)/2=5/24\) and its product with \(y\) vanishes modulo \(25\), and the quadratic coefficient is \(-c_4/2=3/20\). The discarded terms have valuations at least two, including \(c_4y^3\).

The second term of (6) matters only when \(s=q-1\), so \(k=5^{q-1}u,\ u=1,2,3,4\). Then \(y=5/u\), \(H_2(k)/k\equiv4\pmod5\) by the harmonic calculation below, and \(w_k\equiv1\pmod5\). Its sum is zero modulo \(25\) because \(\sum_{u=1}^{4}u^{-2}=0\bmod5\). The third term only matters at \(s=1\); there \(k=5u\) and \(H_4(k)\equiv-u\bmod5\). Its sum vanishes modulo \(25\) because \(\sum_{1\le u<5^{q-1},\,5\nmid u}u^2=0\bmod5\). Thus only the first term of (6) survives.

## 4. The two harmonic averages

The needed normalized reciprocal-square sums are
\[
 \frac{H_2(5u)}{5u}\equiv19-5u^2,\qquad
 \frac{H_2(5^s u)}{5^s u}\equiv19\quad(s\ge2,\ 5\nmid u)
 \pmod{25}. \tag{7}
\]
Here are the details for the one low-level exception. Directly \(H_2(5)\equiv1+94+14+86\equiv70\bmod125\), \(H_4(5)\equiv-1\bmod5\), and (2) gives \(H_3(5)\equiv20\bmod25\). For \(K=5\), summing the expansion of \((i+hK)^{-2}\) over \(0\le h<u,\ 1\le i<5\) and dividing by \(5u\) gives
\[
 \frac{H_2(5u)}{5u}\equiv
 \frac{H_2(5)}5-(u-1)H_3(5)+
 \frac52(u-1)(2u-1)H_4(5)\equiv19-5u^2\pmod{25}.
\]
For \(u=5\) we instead need the undiscounted expansion modulo \(625\). Its cubic shift term vanishes since \(\sum_{h=0}^4h^3=0\bmod5\); the constant, linear and quadratic terms give
\[
 H_2(25)/25\equiv H_2(5)/5-4H_3(5)+90H_4(5)
 \equiv19\pmod{25}.
\]
At \(K=5^s,\ s\ge2\), the linear and quadratic translated-block correction terms have valuation at least \(3s-1\), using \(H_3(K)\in5^{2s-1}\) from (2) and \(H_4(K)\in5^{s-1}\). All higher terms have valuation at least \(3s\). This proves \(H_2(Ku)\equiv uH_2(K)\bmod5^{s+2}\) for unit \(u\). When translating five blocks, the sums of shifts and of their squares are divisible by 5, so those corrections have valuation at least \(3s\ge s+3\). Hence \(H_2(5K)/(5K)\equiv H_2(K)/K\bmod25\). This proves (7) at all levels. In particular \(H_2(N)/N\equiv19\).

Partition \(\{1,\ldots,N\}\) into the five macroblocks \(jM<k\le(j+1)M\), \(0\le j\le4\). Modulo \(25\) the weights \(w_k\) are constant on each such block, because only cuts \(k=mM\) have \(v_5(N/k)=1\). Thus the common value on block \(j\) is
\[
 a_j=1+5\sum_{m=1}^j m^{-1}\pmod{25}.
\]
There are \(5^{q-2}\) five-position packets per macroblock. Write
\[
 A=5^{q-2}\sum_{j=0}^4a_j\pmod{25}.
\]
Then \(A\equiv0\bmod5\); it is both the sum of the packet weights and the sum of weights on retained cuts including \(k=N\). Since \(w_N=1\), the retained sum excluding the endpoint is \(A-1\). Combining this with (7),
\[
 \sum_{\substack{0<k<N\\5\mid k}} w_k\,\frac{H_2(k)}k\equiv19(A-1)\pmod{25}.
 \tag{8}
\]
The \(s=1\) correction \(-5u^2\) vanishes on summing, by the same square-residue sum as in (6).

For omitted cuts, \(W_3\equiv0\bmod25\). To see this, the weighted sum differs from \(H_3(N)\equiv0\bmod25\) by zero: on every five-position packet the weight is \(1\bmod5\) and constant modulo \(25\), and the sum of unit inverse cubes in that packet is zero modulo 5.

It remains to evaluate \(S=\sum_{5\nmid i,\ 1\le i<N} B_iw_{i+1}/i\bmod25\). Write \(i=5h+v\), \(1\le v\le4\). Applying the inverse-square expansion within a packet gives
\[
 B_{5h+v}\equiv5h\eta+B_v-10h C_v\pmod{25},
 \qquad C_v=\sum_{j=1}^{v} j^{-3},\qquad \eta=4\bmod5 .
\]
Indeed \(H_2(5h)\equiv5h\eta\bmod25\) by translating the \(h\) full packets, as the sum of inverse cubes modulo 5 vanishes. Multiply by \((5h+v)^{-1}\equiv v^{-1}-5h v^{-2}\). Summing over \(v\), the packet contribution before weighting is \(K_0+5hK_1\bmod25\) for a constant \(K_1\), with
\[
 K_0=\sum_{v=1}^4 B_v/v\equiv19\pmod{25}.
\]
On each packet all four \(w_{i+1}\) equal the corresponding \(a_j\bmod25\), and each \(a_j\equiv1\bmod5\). Therefore the linear packet terms have total \(5K_1\sum_{h=0}^{5^{q-1}-1}h\equiv0\bmod25\). This proves \(S\equiv19A\pmod{25}\).

## 5. Result

Equations (5), (6), (8), and the omitted packet calculation now yield
\[
 E_q'(-1)
 \equiv 19 c_2-19c_2 A+\frac{19}4(A-1)
 =-\frac{95}{12}+\frac{95}{12}A
 \equiv15\pmod{25},
\]
because \(A\equiv0\bmod5\). This proves the normalized derivative digit uniformly, including the boundary \(q=2\).

Since \(E_q=r(r-1)(r+1)Q_q\), \(Q_q(-1)=E_q'(-1)/2\equiv20\bmod25\). Write \(\rho_q=-1+5z\). Its defining equation, Taylor-expanded once, is
\(0=Q_q(\rho_q)\equiv20+15z\bmod25\), because \(Q_q'\equiv3\bmod5\). Hence \(z\equiv2\bmod5\), which proves \(\rho_q\equiv9\bmod25\) and the claimed separation.

Run `python3 -B verify_five_defect_separation.py`. The bounded independent diagnostic passed 1,713 checks: exact harmonic ingredients (2) and (7), per-retained-cut identities (6), complete-packet reductions, and the final derivative and root digits for q=2 through 8. A separate literal binomial-coefficient calculation duplicates the endpoint checks for q=2 through 5. No claim of Lean formalization, novelty in the historical literature, or external review is made.
