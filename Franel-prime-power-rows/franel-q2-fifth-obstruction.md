# The exact level-two obstruction to the fifth Franel digit

Fix a prime \(p\ge11\), \(1\le a<p\), and an even branch \(e\bmod p-1\). Use \(\psi_e(b;r)=\omega(b)^e\langle b\rangle^r\) for exponent interpolation on the ordinary Franel branch. Write
\[
 L_q=(1-ap^q r)F_{ap^q-1}(r)/p^q,\quad A_q=(L_q-L_{q-1})/p^{3q},\quad
 R=\mathbb Z_p\langle r\rangle .
\]
The normalization is the same as in the [fifth-digit transfer](https://github.com/blakestone-x/math/blob/16521137848bd9eead86e73ad8ba14da5a01266c/Franel-prime-power-rows/franel-fifth-digit-transfer.md), which proves \(A_q\equiv a^4\eta V_2\bmod p^5\) for all \(q\ge3\), not \(q=2\). Here \(w_{N,j}=\psi_e((-1)^{j-1}\binom{N-1}{j-1};r)\), \(W_j=w_{a,j+1}\), and \(S=\sum_{j=0}^{a-1}W_j\). Let \(H_i(K)=\sum_{1\le j<K,p\nmid j}j^{-i}\), \(\eta=\lim_s H_2(p^s)/p^s\) and \(\theta=\lim_s H_4(p^s)/p^s\). Congruences of analytic functions are coefficientwise in \(R\).

Put \(f_e(y)=(1-\psi_e(1-y;r))/y\), \(g_e(y)=(1+(r-1)y/2)f_e(y)-r\), and \(G_e(y)=g_e(y)/y^2\). For principal \(y\), let \(c_i=[y^i]g_e(y)\), so \(c_2=-r(r-1)(r+1)/12\). As usual
\[
 \mathcal K_e(y)=c_2(f_e(y)-r)+\tfrac r2[(1-y)G_e(y)-c_2],\qquad
 V_2=c_2(1-3r/2)+\sum_{j=1}^{ap-1}w_{ap,j}\mathcal K_e(ap/j).
\]
Define the additional kernel and its first three principal coefficients
\[
 U_4(y)=c_2 f_e(y)+\tfrac r4(1-2y+2y^2-y^3)G_e(y),\qquad
 d_i=[y^i]U_4(y)\ (i=0,1,2).
\]

**Theorem.** With the two residue polynomials \(\mathcal B_{p,a,e},D_{p,a}\) below,
\[
           A_2\equiv a^4\eta V_2+
               a^4p^4(\bar\theta\,\mathcal B_{p,a,e}+\bar S\,D_{p,a})\pmod{p^5}. \tag{1}
\]
The conditional obstruction is not identically zero in general. The scalar \(D_{p,a}\) is independent of the exponent class \(e\). Its computation requires four unit packets of length \(p\) and two coarse packet probes of length \(p\) (each of the latter serves four moments). The remaining branch data are a length-\(a\) weighted sum. Neither a fine row of length \(ap^2\), nor the nonvanishing of \(\eta\), is required for the correction.

## 1. The computable formula and its precision

The macro-anchor term, reduced coefficientwise modulo \(p\), is
\[
 \mathcal B_{p,a,e}=a^2c_2+
       \sum_{j=1}^{a-1}\bar W_{j-1} j^2 U_4(a/j)
       -\sum_{j=1}^{a}\bar W_{j-1}(d_0j^2+a d_1j+a^2d_2). \tag{2}
\]
All unit ratios in this expression are evaluated on the stated branch. In particular the second sum includes \(j=a\), while the first does not.

For the packet scalar, put \(N=ap^2\). For an integer \(t\ge0\), \(1\le v<p\), let \(k=pt+v\), \(B_k=\sum_{1\le i\le k,p\nmid i}i^{-2}\), and use the principal-unit weight relative to the end of the packet
\[
 \lambda_{t,v}=\prod_{i=v}^{p-1}(1-N/(pt+i))^{-r}.
\]
Define
\[
 \begin{split}
 R(t)={}&3r c_2\eta/2+
      \theta\big[p^2d_0(t+1)^2+p^3 a d_1(t+1)+p^4 a^2 d_2\big]\\
 &+\sum_{v=1}^{p-1}\lambda_{t,v}
   \left[c_2(B_k/k)f_e(N/k)+c_3/k^3+N c_4/k^4+N^2 c_5/k^5\right].
 \end{split} \tag{3}
\]
These packets are principal, so (3) is independent of \(e\). Modulo \(p^4\) the function is a polynomial \(\sum_{j=0}^3 R_j t^j\), with \(R_0,R_1,R_2\in p^2R\) and \(R_3\in p^3R\). Recover the four coefficients by interpolating at \(t=0,1,2,3\). For these evaluations \(\eta\bmod p^4\), \(\theta\bmod p^2\) suffice. The terms visibly divisible by \(p^4\) in (3) can be dropped in this interpolation.

For \(0\le j\le3\), define the coarse packet moment and its averaged value modulo \(p^3\):
\[
 P_j(t)=\sum_{v=0}^{p-1}(pt+v)^j
        \prod_{i=1}^{v}(1-ap/(pt+i))^r,qquad
 C_j=P_j(0)+\tfrac{a-1}{2}\big[P_j(1)-P_j(0)\big]\pmod{p^3}.
\]
Then \(C_j\in pR\), and set
\[
                    D_{p,a}=\frac{\sum_{j=0}^3 R_j C_j}{p^4}\bmod p . \tag{4}
\]
The numerator is divisible coefficientwise by \(p^4\), as proved below. Lifts of the \(R_j\bmod p^4\), \(C_j\bmod p^3\) do not affect the answer: the former errors multiply \(pR\) and the latter multiply \(p^2R\), so both disappear modulo \(p^5\). This specifies all the digits needed to implement (1).

## 2. Derivation at the level-two boundary

Use the reflected Abel formula for \(A_2/a^4\) as in the [fourth-digit transfer](https://github.com/blakestone-x/math/blob/11e72fe6748ca7f615cfec18081b88b466baa340/Franel-prime-power-rows/franel-fourth-digit-transfer.md) and the fifth-digit transfer. Set \(\widetilde W_t=w_{N,p(t+1)}\), \(0\le t<ap\); this includes the fine endpoint at \(t=ap-1\). For omitted indices \(k=pt+v\), the actual weight is **exactly** \(\widetilde W_t\lambda_{t,v}\). The normalized omitted bracket in (3) is the reflected Abel bracket modulo \(p^5\): principal terms of degree at least six in \(g_e\) have order at least \((\nu-3)\cdot2-v_p((\nu+1)!)\ge5\) after dividing by \(N^3\). The degree-six denominator is a unit and the inequality holds for all later degrees at \(p\ge11\). The endpoint is \(c_2(\eta+\theta N^2)\bmod p^5\) by the harmonic fifth-digit formula.

At a retained \(k=pu<N\), take \(y=N/k\). The deleted-prefix logarithm divided by \(Nk^2\) uses the first four terms
\[
 -H_1(k)/k^2-y H_2(k)/(2k)-y^2H_3(k)/3-y^3 kH_4(k)/4\pmod{p^5}.
\]
The fifth and sixth terms have order at least eight by harmonic divisibility, and later logarithm terms have order at least five after this divisor. Inserting the harmonic expansions from the fifth transfer, the retained bracket becomes \(\eta U(y)+\theta k^2 U_4(y)\) plus two possible precision-four terms at \(p\nmid u\), with \(U=c_2 f_e+r(1-y)G_e/2\). The first is \(7\xi r c_2 k^4/6\), \(\xi=H_6(p)/p\bmod p\), from the inverse-square and inverse-first expansions. The second is \(-r^2\eta^2 c_2 Nk^2/8\) from the quadratic exponential term, which is needed since the deleted logarithm has order four at \(v_p(k)=1\). At \(p\mid u\) both terms disappear modulo \(p^5\). On summation the two possible terms vanish: \(\widetilde W_{u-1}\bmod p\) is constant on each length-\(p\) Lucas macroblock of \(u\), so the weighted unit sums of \(u^4\) and \(u^2\) are zero modulo \(p\). This removal does not require \(\bar S=0\).

In the \(\eta U\) contribution separate \(3r c_2/2\) per retained weight. The remaining \(\mathcal K_e\) sum becomes the length-\(ap\) kernel: the difference between \(\widetilde W_{u-1}\) and the coarse weight \(w_{ap,u}\) has order at least four by deleted-prefix scaling; if \(p\nmid u\) the kernel itself has order at least one, and if \(p\mid u\) the weight difference has order at least six. The retained constant combined with the endpoint \(\eta c_2\) gives the first term of (3) summed over **all** packets, and the constant in \(\eta V_2\).

In the retained \(\theta\)-term at \(p\nmid u\), use
\[
                     k^2 U_4(N/k)\equiv
           p^2d_0u^2+p^3a d_1u+p^4a^2d_2\pmod{p^5}.
\]
Extend this polynomial sum to **all** \(1\le u\le ap\); its added indices are \(u=pj\), \(1\le j\le a\), including the endpoint. Subtract their polynomial contributions and add the true retained macro contributions only for \(j<a\), together with the precision-four endpoint \(c_2\theta a^2 p^4\). The result is precisely \(p^4\bar\theta\mathcal B_{p,a,e}\) and the polynomial part of (3). Therefore
\[
 A_2/a^4-\eta V_2\equiv p^4\bar\theta\mathcal B_{p,a,e}
                         +\sum_{t=0}^{ap-1}\widetilde W_t R(t)\pmod{p^5}. \tag{5}
\]

To compute the last sum, expand translated unit denominators in \(pt\), use \(H_2(pt)\equiv\eta pt+\theta(pt)^3\bmod p^5\), and expand the relative prefix \(\lambda_{t,v}\) in \(N\) through degree two. For \(t=0\), the harmonic prefix is zero. This gives a polynomial in \(t\) modulo \(p^5\) of degree at most four, with coefficient of \(t^j\) divisible by \(p^j\). The constant coefficient is in \(p^2R\): the only lower-order candidates combine as \(c_2r(T+3\eta/2)+c_3H_3(p)\), using \(T=\sum_{v=1}^{p-1}B_v/v\), and both brackets are in \(p^2\mathbb Z_p\) by the established harmonic congruences. The coefficient of \(t\) is also in \(p^2R\): the inverse-square Abel packet's slope \(p T_1\) has \(T_1\in p\mathbb Z_p\) (the same slope as in the fourth transfer), the cube slope is \(-3pH_4(p)\), and all other terms already have a factor \(p^2\). This proves the valuations and interpolation assertions for (3).

Since \(\widetilde W_t\equiv w_{ap,t+1}\bmod p^4\), replace the weights in (5) modulo \(p^5\), using \(R(t)\in p^2 R\). All the coarse moments \(M_j=\sum_{t=0}^{ap-1}w_{ap,t+1}t^j\), \(0\le j\le4\), are divisible by \(p\) by Lucas and complete residue sums. Consequently the coefficient of degree four drops out, and coefficients of degrees 0 to 3 need only be retained modulo \(p^4\). More precisely \(M_j\equiv S C_j\bmod p^3\) for \(j\le3\): write the coarse index as \(pt+v+1\), remove its completed prefixes modulo \(p^3\), and use the coarse packet \(P_j(t)\). Its local product with \(h_v^{(b)}=\sum_{i=1}^{v}i^{-b}\) expands to
\[
 1-rap h_v^{(1)}+p^2\left[ra t h_v^{(2)}
              +\frac{r^2a^2(h_v^{(1)})^2-ra^2 h_v^{(2)}}2\right]\pmod{p^3}.
\]
The quadratic translation term from \((pt+v)^j\) vanishes after summation, since \(\sum_v v^{j-2}=0\bmod p\) when present. Thus \(P_j(t)\equiv P_j(0)+t(P_j(1)-P_j(0))\bmod p^3\). Using exact anchor symmetry \(\sum tW_t=(a-1)S/2\) gives the desired moment relation. It also gives \(C_j\in pR\) directly from the constant complete residue sum in a packet.

Equation (5) now equals \(p^4\bar\theta\mathcal B_{p,a,e}+S\sum_{j=0}^3 R_j C_j\bmod p^5\). The already proved **fourth**-digit transfer at \(q=2\), applied just to \(e=0\), forces the last scalar sum to be in \(p^4R\), since \(\bar S=a\ne0\) on that branch and the scalar is independent of \(e\). This does not assume the fifth-digit result. Dividing as in (4) now proves (1) for all even branches.

## 3. Degree, endpoints, and alternating cancellation

The retained/endpoint macro terms in (2) can be reindexed as
\[
 \mathcal B_{p,a,e}=\sum_{j=0}^{a-1}\bar W_j\big[P_4(j)-d_0(j+1)^2-a d_1(j+1)-a^2d_2\big],
\]
where, with \(Z(X)=X(X-a)(X^2-aX+a^2)\), the same quartic as in the [bottom correction theorem](https://github.com/blakestone-x/math/blob/9c50f01e53ceb90cb55554ff2760b1f26c3353aa/Franel-prime-power-rows/bottom-franel-correction.md) is
\[
 P_4(X)=\frac{c_2}{a}[(X+1)^3-X^3]+\frac{r}{8a^2}\left[
 Z(X+1)(2(X+1)/a-1-r)-Z(X)(2X/a-1+r)\right].
\]
Indeed the adjacent-weight identities telescope the \(f_e\) term using \(W_{j-1}f_e(a/j)=(j/a)(W_{j-1}-W_j)\); its endpoint at \(j=a\) is canceled by \(a^2c_2\) since \(W_{a-1}=1\). The \(G_e\) term uses the same adjacent identity and the polynomial \(Z\), which is zero at both 0 and \(a\). Thus the macro reindexing does not introduce any boundary assumption, even at \(a=p-1\). The degree-five terms of the difference cancel and the degree-four coefficient is \(r(5-ar)/(4a^3)\); the subtracted degree-two polynomial does not affect it.

For an alternating anchor \(\bar W_j=(-1)^j\binom{a-1}{j}\), \(\bar S=0\). If \(a\ge7\) is odd, the index range is exactly \(j=0,\ldots,a-1\); this signed sum is the \((a-1)\)-st finite difference, which annihilates every degree-four polynomial. Thus the fifth transfer **does** extend to \(q=2\) on all these alternating branches. For the alternating \(a=5\) branch, the fourth difference instead gives \(4!\) times the displayed leading coefficient. Consequently
\[
                    A_2-a^4\eta V_2\equiv
                     p^4\theta\,6a r(5-ar)\pmod{p^5}\qquad(a=5).
\]

**Named transfer witnesses, not lifting examples.** At \((p,a,e,r)=(11,3,2,2)\), \(\mathcal B=6,D_{p,a}=9\), and \((A_2-a^4\eta V_2)/p^4\equiv4\bmod11\); this disproves general zero correction. On the alternating \((149,5,38)\) branch at \(r=2\), the correction in the same normalization is \(126\bmod149\), as predicted by the fourth difference. The checker includes two indexing cross-checks, at the legal endpoint \((11,10,2,r=3)\) and the alternating \((103,7,52,r=2)\), where the correction is zero.

**Local use.** Under the unit-harmonic assumptions of the [second critical discriminant](https://github.com/blakestone-x/math/blob/16521137848bd9eead86e73ad8ba14da5a01266c/Franel-prime-power-rows/franel-fifth-digit-transfer.md), suppose both earlier tests vanish. For \(q=2\), replace the constant \(C_4\) in the second local quadratic by \(C_4+(\bar\theta\mathcal B+\bar S D_{p,a})(r_1)/\bar\eta\), where \(r_1\) is the stationary lift modulo \(p^2\). The correction in (1) affects only that constant after the substitution \(r=r_1+p^2z\). Thus the nonzero second discriminant criterion applies to the corrected quadratic without assuming it agrees with higher levels. There is no conclusion from a zero second discriminant, no claim that a named degenerate branch realizes these hypotheses, and no change to the bottom step \(q=1\).

Run `python3 -B verify_franel_q2_fifth_obstruction.py` for exact packet interpolation, coarse moments, quartic endpoint reindexing, and four small corrected-row witnesses.
