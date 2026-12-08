# A fourth-digit transfer for every higher ordinary Franel increment

Let \(p\ge11\) be prime, \(1\le a<p\), and \(e\bmod p-1\) be even. For a unit \(b\), use \(\psi_e(b;r)=\omega(b)^e\langle b\rangle^r\) on the ordinary analytic Franel branch. Put
\[
 L_q=(1-ap^q r)F_{ap^q-1}(r)/p^q,qquad
 A_q=(L_q-L_{q-1})/p^{3q}\quad(q\ge1),\qquad R=\mathbb Z_p\langle r\rangle .
\]
For a multiple \(K\) of \(p\), put \(H_i(K)=\sum_{1\le j<K,p\nmid j}j^{-i}\). Use the harmonic limits \(\eta=\lim_s H_2(p^s)/p^s\), \(\theta=\lim_s H_4(p^s)/p^s\), and the [normalized defect limit](https://github.com/blakestone-x/math/blob/c55716570a7e043bd81d3849de4f5f22af315013/Franel-prime-power-rows/normalized-defect-limit.md) \(A_q\to a^4\eta V\). Every congruence is coefficientwise in \(R\). In particular, no claim about nonvanishing of \(\eta\) is required here.

Use the signed row weights \(w_{N,j}=\psi_e((-1)^{j-1}\binom{N-1}{j-1};r)\), \(1\le j\le N\), and anchor weights \(W_j=w_{a,j+1}\) with \(S=\sum_{j=0}^{a-1}W_j\). Let
\[
 f_e(y)=\frac{1-\psi_e(1-y;r)}y,\qquad
 G_e(y)=\frac{(1+(r-1)y/2)f_e(y)-r}{y^2},\qquad
 c_2=-r(r-1)(r+1)/12 ,
\]
and \(\mathcal K_e(y)=c_2(f_e(y)-r)+\tfrac r2((1-y)G_e(y)-c_2)\). These use the principal expansions for \(y\in p\mathbb Z_p\), and the exact Teichmüller evaluation at unit ratios \(y=a/j\), \(1\le j<a\). Denote the explicit length-\(a\) short anchor by \(\mathcal V\); in this notation \(\mathcal V=c_2(1-3r/2)+\sum_{j=1}^{a-1}W_{j-1}\mathcal K_e(a/j)\). Set
\[
 V_2=c_2(1-3r/2)+\sum_{j=1}^{ap-1}w_{ap,j}\mathcal K_e(ap/j) .
\]
This is the length-\(ap\) kernel from the normalized-limit construction, not a fine increment.

**Theorem.** At every \(q\ge2\), without any condition on \(\eta\) or \(\bar S\),
\[
                    A_q\equiv a^4\eta V_2\pmod{p^4}. \tag{1}
\]
The kernel stabilizes at this precision: \(V\equiv V_2\bmod p^4\). In fact the fourth digit needs only the small anchor:
\[
 \begin{split}
 V_2-\mathcal V&\equiv p^3\eta J\pmod{p^4},\\
 J&=\frac{ar}{2}\sum_{j=1}^{a-1}\bar W_{j-1}j(j-a)\overline{\mathcal K_e(a/j)}
       +a^2\bar S(1-3ar/2)\frac{r^2(r-1)(r+1)(2r-1)(2r+1)}{360}
       \quad\text{in }\mathbb F_p[r].
 \end{split} \tag{2}
\]
In the sum in (2), the kernel depends on the branch, but after multiplying by the weight and summing, this is a degree-at-most-four weighted polynomial moment in the anchor index. In particular \(J=0\) for an alternating anchor of odd length \(a\ge7\), and \(J=(6/25)r^2(5-5r)\) on the alternating length-five anchor. These are assertions for higher increments \(q\ge2\), **not** for the bottom step \(q=1\).

## 1. Abel reduction and the fourth-digit remainder

The [previous fourth-digit theorem](https://github.com/blakestone-x/math/blob/26c96d1d581fb0d375a19e9a7ee8675577ac752c/Franel-prime-power-rows/fourth-franel-drift.md) assumes \(\eta\in p\mathbb Z_p\) and at \(q=2\) the condition \(\bar S=0\). We keep its harmonic and local Abel identities and isolate the two places where those hypotheses were used. For any positive multiple \(K\) of \(p\), its harmonic congruences modulo \(p^4\) are
\[
 H_2(K)/K\equiv\eta+\theta K^2,quad
 -H_1(K)/K^2\equiv\eta/2+\theta K^2/4,quad
 H_3(K)\equiv-3\theta K^2/2,quad KH_4(K)\equiv\theta K^2. \tag{3}
\]
These do not require \(\eta\in p\mathbb Z_p\). As in that proof, write \(N=ap^q\), \(M=N/p\), \(B_k=\sum_{1\le i\le k,p\nmid i}i^{-2}\), \(y_k=N/k\), and \(W_t^\flat=w_{M,t+1}\) for \(0\le t<M\). The endpoint of the normalized reflected Abel sum \(A_q/a^4\) is \(\eta c_2\bmod p^4\). Its retained bracket at \(p\mid k\) is
\[
 \eta U(y_k)+\theta k^2 U_4(y_k),\quad
 U=c_2 f_e+\tfrac r2(1-y)G_e,\quad
 U_4=c_2 f_e+\tfrac r4(1-2y+2y^2-y^3)G_e, \tag{4}
\]
weighted by \(w_{N,k}\). This follows by the fourth-order logarithm expansion of the deleted unit prefix using (3); the bound on the discarded terms in that proof is independent of \(\eta\). Note \(U(0)=3r c_2/2\), \(U_4(0)=5r c_2/4\), and \(U-U(0)=\mathcal K_e\).

Let \(M_j=\sum_{0\le t<M}W_t^\flat t^j\). For \(q\ge3\), \(M_j\equiv0\bmod p^2\) for \(0\le j\le3\) by the earlier weighted packet lemma, whose proof in this range is independent of \(\eta\). For \(q=2\) the needed moments are instead
\[
  (M_0,M_1,M_2)\equiv p\bar S(1-ar)(1,-1/2,1/6)\pmod{p^2},
  \qquad M_3\equiv0\pmod p . \tag{5}
\]
To see this, write \(t=pd+v\) and \(h_v=\sum_{i=1}^v i^{-1}\). The weight modulo \(p^2\) is \(W_d(1-rap h_v)\) by deleting completed unit packets. For \(j=0,1,2\), the translation term \(jpd\sum v^{j-1}\) vanishes modulo \(p^2\), and \(\sum_{v=0}^{p-1}v^j/p\bmod p\) equals \(1,-1/2,1/6\) respectively. The sums \(\sum_v v^j h_v\) have those same residues, by interchanging sums and using the polynomials for the initial sums of \(1,v,v^2\). For example the inner sums modulo \(p\) are the negatives of the degree \(j+1\) initial sums through \(i-1\), so dividing by \(i\) leaves constant terms \(1,-1/2,1/6\) after summing the \(p-1\) unit indices. The last assertion follows by the ordinary unit residue sum.

For \(q=2\), the \(\theta k^2 U_4\) part of (4) only needs \(k=pu\) with unit \(u\). Its constant kernel term gives \(p^2\theta U_4(0)\sum_u W_{u-1}^\flat u^2\), using \(w_{N,pu}\equiv W_{u-1}^\flat\bmod p^4\) from deleted-prefix scaling. Extend the sum to all \(u\): the added indices have \(u^2\equiv0\bmod p^2\); the endpoint adds another zero. Now \(M_2+2M_1+M_0\equiv M_2\bmod p^2\) by (5). The linear kernel part is already multiplied by \(p^3\) and uses a zero first residue moment; higher terms vanish. Thus the entire retained \(\theta\)-remainder for \(q=2\) is
\[
                p^3\bar S(1-ar) r c_2\,5\theta/24\pmod{p^4}. \tag{6}
\]
For \(q\ge3\) this remainder vanishes by the same weighted moment argument.

For completeness, consider the omitted packets at \(k=pt+j\), \(1\le j<p\). Put \(B_j=\sum_{i\le j}i^{-2}\) and \(C_j^{\mathrm h}=\sum_{i\le j}i^{-3}\), \(D_j^{\mathrm h}=\sum_{i\le j}i^{-4}\) within the first unit packet. The earlier fourth-digit Abel proof freezes the packet weights at \(W_t^\flat\), apart from the linear prefix \(-rN\sum_{i<j}(pt+i)^{-1}\); the omitted kernel has main terms \(c_2r B_k/k+c_3/k^3\). For \(q=2\) the three additional terms from the first correction of \(f_e\), the \(c_4\) kernel, and the weight prefix are \(N\) times packet expressions of the form \(Q_0+ptQ_1\bmod p^2\). The slope averages to zero because \(M_1\equiv0\bmod p\). The constant coefficients \(Q_0\) are zero modulo \(p\): they use, respectively, \(\sum B_j/j^2=0\), \(H_4(p)=0\), and \(\sum B_j h_{j-1}/j=0\) and \(\mathcal H(1,3)=0\) modulo \(p\). These are the same strict harmonic identities in the [signed second-digit proof](https://github.com/blakestone-x/math/blob/feb5608b3129623c476e3d008062830c0355c02b/Franel-prime-power-rows/wolstenholme-defect.md). Thus the discarded terms vanish even with \(\bar S\ne0\). For \(q\ge3\) they vanish as in the previous fourth-digit proof.

The cube packet sum is \(H_3(p)-3ptH_4(p)\bmod p^4\). For \(q=2\), its weighted average is zero modulo \(p^4\) by \(M_1\equiv-M_0/2\bmod p^2\) and \(H_3(p)+3p H_4(p)/2\equiv0\bmod p^4\), from (3). The inverse-square Abel packet sum has the form
\[
 \sum_{j=1}^{p-1}B_{pt+j}/(pt+j)\equiv T+ptT_1+p^2t^2T_2+p^3t^3T_3\pmod{p^4},
 \qquad T=\sum_j B_j/j.
\]
This follows by Taylor expansion of the unit denominators and \(H_2(pt)\), as in the earlier proof. The scalar coefficients are independent of \(a,e,r\), \(T_1\in p\mathbb Z_p\), and \(T+3\eta/2\in p^2\mathbb Z_p\). The term \(T\) combines with the constant retained term \(3\eta r c_2/2\) times \(M_0\). Hence (5) leaves, after adding (6), the sole extra term in \(A_2/a^4\):
\[
 p^3\bar S(1-ar)r c_2\,\Lambda_p,qquad
 \Lambda_p=\frac{T+3\eta/2}{p^2}-\frac{T_1}{2p}+\frac{T_2}{6}+\frac{5\theta}{24}
 \quad\bmod p . \tag{7}
\]
At \(q\ge3\) the corresponding terms vanish by the earlier moment lemma.

What remains after these reductions is \(\eta\) times
\[
    c_2(1-3r/2)+\sum_{p\mid k,\ 1\le k<N}w_{N,k}\mathcal K_e(N/k).
\]
Reduce this kernel modulo \(p^4\). At depth \(d=q-v_p(k)\ge4\) individual terms vanish by the principal expansion. Depths \(d=2,3\) use only the linear coefficient of \(\mathcal K_e\) (higher powers have order at least four); reduce the weights to the row of length \(ap^d\) by successive deleted prefixes, which are \(1\bmod p^4\) starting with fine level \(d+1\). At depth two, packet weights are constant modulo \(p^2\), and the translated unit inverse sum is zero modulo \(p^2\) since \(H_1(p)\in p^2\) and \(H_2(p)\in p\). At depth three the weights can be frozen modulo \(p\) and the inverse sum is zero modulo \(p\). The remaining depths 0 and 1 give exactly the length-\(ap\) kernel \(V_2\) modulo \(p^4\). In this final scaling every deleted prefix begins at fine level at least two and has valuation at least \(2+2=4\), by the inverse-first and inverse-second bounds applied at a retained multiple of \(p\). The Taylor cuts just used hold at \(p\ge11\): for degree \(n\ge4\) the possible principal-kernel denominators divide a unit multiple of \((n+3)!\), and \(n-v_p((n+3)!)\ge4\).

## 2. Computing the short correction

In the length-\(ap\) kernel, macro indices \(j=pt\), \(1\le t<a\), have weights
\[
               w_{ap,pt}\equiv W_{t-1}\,[1+p^3\eta ar\,t(t-a)/2]\pmod{p^4}.
]
Indeed the deleted unit prefix logarithm is \(-ap H_1(pt)-(ap)^2 H_2(pt)/2\) to this precision, then use (3). This supplies the first term of \(J\) in (2).

For nonmacro indices \(j=pt+v\), \(1\le v<p\), write the local prefix \(\Gamma_{t,v}=\prod_{i<v}(1-ap/(pt+i))^r\). Full discarded prefixes are \(1\bmod p^3\), and may be erased when multiplying by the principal kernel, which is already in \(pR\). Let \(k_1,k_2,k_3\) be the first three Taylor coefficients of \(\mathcal K_e\) on principal arguments. The third yields zero by the inverse-cube residue sum. Taylor expansion of the two unit packets gives
\[
\begin{split}
 \sum_v\frac{\Gamma_{t,v}}{pt+v}
 &\equiv p^2\eta\left[-\tfrac12-t+\tfrac{ra}{2}
                         -\tfrac34(r^2-r)a^2\right]\pmod{p^3},\\
 \sum_v\frac{\Gamma_{t,v}}{(pt+v)^2}
 &\equiv p\eta(1-3ra/2)\pmod{p^2}.
\end{split}\tag{8}
\]
Here are the harmonic ingredients for (8). Write \(h_i(v)=\sum_{k<v}k^{-i}\) and expand the prefix as \(1-rap h_1+p^2[rat h_2+(r^2a^2h_1^2-ra^2h_2)/2]\). The mixed translation uses \(\sum(h_2/v+h_1/v^2)=0\bmod p\); \(\sum h_1/v=(H_1(p)^2-H_2(p))/2\equiv-H_2(p)/2\bmod p^2\); and \(\sum h_1^2/v\equiv\sum h_2/v=\mathcal H(2,1)\equiv-3\eta/2\bmod p\), since \(\mathcal H(1,1,1)=0\bmod p\). Also \(\mathcal H(1,2)=-\mathcal H(2,1)\bmod p\). The constant harmonic terms follow from (3). This proves (8) without using a root assumption.

By symmetry \(\sum tW_t=(a-1)S/2\). Multiplying (8) by \(ap k_1\) or \((ap)^2 k_2\) and summing the coarse weights leaves \(p^3\eta a^2\bar S(1-3ar/2)[k_2+(r-1)k_1/2]\). Expanding \(f_e,G_e\) gives \(k_2+(r-1)k_1/2=r^2(r-1)(r+1)(2r-1)(2r+1)/360\), completing (2).

The macro sum in (2) is a weight polynomial of degree at most four: use the adjacent ratio identities
\[
 W_{j-1}f_e(a/j)=\frac ja(W_{j-1}-W_j),\quad
 W_{j-1}G_e(a/j)=\frac{j^2}{2a^2}
 \left[(2j/a-1)(W_{j-1}-W_j)-r(W_{j-1}+W_j)\right].
\]
The first kernel contribution telescopes a degree-three polynomial, while the \((1-a/j)G_e\) term produces the difference of degree-five polynomials formed from \(j^2(j-a)^2(2j/a-1\mp r)\). Endpoints vanish. The leading degree-four coefficient in the resulting weighted macro contribution to \(J\) is \(r^2(5-ar)/(4a^2)\). At an alternating anchor the weights are \((-1)^j\binom{a-1}{j}\), so their sum and all moments below \(a-1\) vanish. For \(a\ge7\) this proves \(J=0\); at \(a=5\) the fourth difference multiplies this leading coefficient by \(4!\), giving the asserted exact term.

## 3. Calibrating the universal remainder and consequences

At \(a=1,r=2\) the branch is the ordinary binomial-square sum, and Vandermonde gives the exact identity \(L_q=-\binom{2p^q}{p^q}/2\). Put \(R_N=\prod_{1\le j<N,p\nmid j}(1+N/j)\). Thus \(L_2=L_1 R_{p^2}\), \(L_1=-R_p\); the harmonic logarithm (3) gives \((R_{p^2}-1)/p^6\equiv-\eta\bmod p^4\) and \(R_p\equiv1-p^3\eta\bmod p^4\). To check the former, divide the unit-product logarithm by \(N^3\); the inverse-first and inverse-second terms sum to \(-\eta\), while the inverse-third and inverse-fourth terms and the remaining tail have order at least four for \(N=p^2\). The higher exponential powers are negligible. For \(N=p\) the same argument only needs the first digit after division by \(p^3\). On this anchor \(\mathcal V(2)=1\) and \(J(2)=-1\), so \(A_2(2)=L_1(R_{p^2}-1)/p^6\equiv\eta V_2(2)\bmod p^4\) by (2). But the coefficient \(\bar S(1-ar)r c_2\) in (7) is 1 there. Therefore \(\Lambda_p=0\) for every \(p\ge11\), without division by \(\eta\). This proves (1) also at \(q=2\). Finally, the normalized-limit kernel of precision four is exactly the analogous sum on length \(ap^3\); the depth-2 and depth-3 packet cancellations above reduce it to \(V_2\bmod p^4\), without dividing by \(\eta\). This proves the separate shape assertion even when \(\eta=0\).

**The next test when the discriminant is zero.** In the setting of the [moving-double theorem](https://github.com/blakestone-x/math/blob/55fb9632179e854af7970e39cd36ca3cf88a7cea/Franel-prime-power-rows/franel-moving-double-residues.md), take \(\eta\) a unit and a genuine double leading residue with the order-one obstruction absent. Suppose the higher-row first local quadratic has discriminant zero and unique residual center \(z_0=-B/(2D)\), using its linear and quadratic coefficients \(B,D\). Set \(r_1=r_*+p z_0\) with any lift. The actual critical point of \(f_q=A_q/(a^4\eta)\) agrees with \(r_1\bmod p^2\). Its critical value therefore agrees with \(f_q(r_1)\bmod p^4\) by stationarity. The previously unknown digit
\[
                    (\mathcal V(r_1)+p^3\eta J(r_1))/p^3\bmod p
]
now decides an exact all-higher-level obstruction: if this digit is nonzero, the critical value has exact odd order three and **no** \(q\ge2\) increment has a zero in the entire disc. If it vanishes, the invariant has order at least four and the present theorem does not determine lifting. There is no statement for \(q=1\). In the alternating \(a\ge7\) stratum with a harmonic unit, (1) divided by \(p\) provides the complete reduced quadratic at a nonfixed double disc for every \(q\ge2\); if its discriminant is nonzero the earlier square test is now effective from the length-\(a\) anchor alone. No named zero-discriminant branch is asserted here, and the theorem is not an extrapolation from a prime scan.

Run `python3 -B verify_franel_fourth_digit_transfer.py` for standalone modular replays of (1), (2), the universal residual arithmetic, and the Vandermonde calibration; literal finite rows are diagnostic checks supporting the infinite coefficientwise proof.
