# Endpoint-spaced thin prefixes for three negative-limit pairs at dyadic exponent twenty

**Theorem.** In OEIS [A245212](https://oeis.org/A245212), the equation at \(n=1048576p^bq^cr^d\), with \(p<q<r\) distinct odd primes and positive exponents, cannot hold for any listed pair with both \(b\ge b_*,c\ge c_*\).

| \(p,q\) | Largest possible \(r\) as an integer | \(b_*,c_*\) |
|---|---:|---:|
| 23,233 | 26,813 | 100,57 |
| 23,239 | 6,873 | 96,55 |
| 23,241 | 5,544 | 96,54 |

This reduces the three ranges to 452 thin prefixes before recovering any last prime or exponent. It sharpens the [general negative-limit thin-prefix method](negative-limit-thin-prefix.md) by using the exact endpoint spacing of the mixed limiting curve, accounting for the exponent factor in the tail correction, and spending a smaller last-exponent bound when its power is retained.

## Exact separation from the limiting curve

Let \(A=21,t=2097152,G=41943041,J=2097151,\ \alpha=G/t,\beta=J/t\), with \(L_s=s/(s-1)\). At each listed pair let \(\gamma_\infty=\alpha L_pL_q=g/h<A\), and \(J_0=Ah-g>0\). The ordered vertex sign forces \(\gamma_\infty L_r>A\), i.e. \(J_0r<Ah\); set
\[
 R=\left\lfloor\frac{Ah-1}{J_0}\right\rfloor,\qquad
 \epsilon=\gamma_\infty L_R-A=\frac{Ah-J_0R}{h(R-1)}>0 .
\]
For all such \(r\), the top \(T_\infty=\gamma_\infty L_r\) is therefore at least \(A+\epsilon\), and at most \(K=\lceil\gamma_\infty L_{q+2}\rceil\), since \(r\ge q+2\). If all exponent factors \(E_s=e_s+1\) exceed \(U_0=\lceil3K/\epsilon\rceil\), then the total loss in the \(h\)-product versus \(T_\infty\) is at most \(K\sum E_s^{-1}<\epsilon\). This makes the \(h\)-product exceed \(A\), impossible at a solution. So some exponent factor \(E\le U_0\), on base \(u\); denote the other two bases by \(v,s\).

Write \(T=\alpha h_u(e)L_vL_s\), \(X_u=u^e\). The frozen mixed top \(T_*\), omitting its single \(X_u^{-1}\) term, has odd numerator
\[
 Guvs((u-1)E-1)
\]
over the even denominator \(t(u-1)^2(v-1)(s-1)E\le D_{\rm base} E\), with \(D_{\rm base}=t(p-1)(q-1)(R-1)^2\). It cannot equal \(A\). The exact difference is \(T-T_*=T_\infty/[u(u-1)E X_u]\). In particular, if
\[
 X_u\ge Q_0=1+\left\lceil\frac{2K D_{\rm base}}{p(p-1)}\right\rceil,
\]
then \(|T-T_*|<1/(2D_{\rm base}E)\), so \(|T-A|>1/(2D_{\rm base}U_0)\). If instead \(X_u<Q_0\), the exact denominator of \(T\) is \(t E X_u(v-1)(s-1)\), at most
\[
 D_{\rm small}= t(1+\lceil\log_p Q_0\rceil)Q_0(q-1)(R-1).
\]
Thus whenever \(T\ne A\), its absolute gap is at least \(1/D_*\) for \(D_*=\max(2D_{\rm base}U_0,D_{\rm small})\).

In that case, the combined deviation of the two remaining factors from \(T\) is at most \(K(E_v^{-1}+E_s^{-1})+4/(E_vE_s)\). Hence they cannot both exceed \(U_1=(2K+4)D_*+8R\). If \(T=A\), the necessary \(h\)-loss from the \(v\)-factor alone is at least \(A/(2(v-1)E_v)\), while sigma contributes at most \(4/(E_v E_s)\). This gives \(E_s\le8R\le U_1\). In either case we have a second bounded exponent factor. As in the [general negative-limit proof](negative-limit-thin-prefix.md), the prime-ray divisor gives a bound on the last remaining exponent factor. For completeness, with \(m\) the cofactor containing the two bounded factors and \(s'\) the remaining prime, the bracket \((s'-1)\sigma(m)-H(m)\) cannot vanish: this would force \(2U(m)=s'\sigma(m)\), hence \(s'\mid E_0E_1\) as \(s'>A\). But \(H(m)/\sigma(m)>E_i\ge s'\) for that exponent factor, a contradiction. Taking binary bit lengths in the divisor bound gives all three exponent factors at most
\[
 U=\ell(G+J)+\ell(U_0)+\ell(U_1)+(U_0+U_1+1)\ell(R)+2 .
\]

## Sharpened threshold with the last power retained

Let \(w=p-1,z=q-1\), and put \(a_p=p^2U,\ a_q=q^2U,\ s_p=wp,\ s_q=zq\). These bound the exact or frozen normalized \(H,\sigma\) factors at the two lower bases, as in the [two-tail comparison](v2-eighteen-near.md). Write \(X=p^b,Y=q^c,Z=r^d\). Put
\[
 Z_0=1+8(Ga_pa_q+Js_ps_q R),\qquad D_T=1+\lceil\log_{q+2} Z_0\rceil.
\]
If \(Z>Z_0\), freeze all three factors. The last-tail error is below \(1/8\) by the definition of \(Z_0\). The respective \(X,Y\) errors are at most
\[
 \frac{(G a_q U+Jw s_q) R^2}{X},\qquad
 \frac{(G a_p U+Jz s_p) R^2}{Y}.
\]
The completely frozen integer is odd.

If \(Z\le Z_0\), retain \(r\). Then \(D=d+1\le D_T\) from \(r\ge q+2\), regardless of the much larger universal \(U\). The \(X,Y\) errors are bounded by
\[
 \frac{2(G a_q D_T+Jw s_q) Z_0}{X},\qquad
 \frac{2(G a_p D_T+Jz s_p) Z_0}{Y}.
\]
At \(B=b+1,\ C=c+1\) satisfying \(G(wB-1)>Jwz\) and \(G(zC-1)>Jwz\), both pure lower-tail correction coefficients and the mixed coefficient are positive. Hence the frozen identity with \(r\) retained cannot vanish at a solution.

The [standalone checker](verify_v2_twenty_negative.js) chooses \(b_*,c_*\) so that these sign conditions hold and each of the \(X,Y\) errors is below \(1/8\) in both regimes. The upper bounds on their numerators are the displayed quantities; the exact cutoffs use \(1+8\) times the greater numerator in the two regimes. The total error is less than 1 against a nonzero integer. For the three pairs, \(U_0\) is 17,465,127,105; 394,791,157; and 131,820,983 respectively. The bit lengths of \(U\) are 117,111,110 and the sharper \(D_T\) values are 38,36,36. The separate exact replay uses the upper \(R\) and the uniform last-two bound on the remaining thin prefixes; it does not scan the possible \(r\)'s.
