# Fourth Franel defect digit and exact higher motion at the two named primes

Fix \(p\ge11,\ 1\le a<p\), and an even exponent class \(e\bmod p-1\). Use the ordinary corrected branch and normalized increments
\[
 L_q(r)=\frac{1-a p^q r}{p^q}F_{a p^q-1}(r),
 \qquad A_q(r)=\frac{L_q(r)-L_{q-1}(r)}{p^{3q}},\qquad r=e+(p-1)t.
\]
The \(F_n\) are actual ordinary binomial power sums at nonnegative integer exponents in the branch and their analytic interpolations elsewhere. Write \(R=\mathbb Z_p\langle r\rangle\), and \(\psi_e(b;r)=\omega(b)^e\exp_p(r\log_p\langle b\rangle)\). For the row of length \(N\), let \(w_{N,k}=\psi_e((-1)^{k-1}\binom{N-1}{k-1};r)\), \(1\le k\le N\). The anchor weights are \(W_j=w_{a,j+1}\), \(0\le j<a\), with sum \(S_a(r)=\sum_j W_j(r)\); \(\overline{W_j}\) and \(\overline{S_a}\) are constants, since the principal exponentials reduce to 1. Let \({\cal V}\) be the explicit [short-anchor shape](https://github.com/blakestone-x/math/blob/18a79645222f2e0ae6de2b51bb6c9e2e9bf3ba3a/Franel-prime-power-rows/ordinary-wolstenholme-roots.md) and let \(\eta=\lim_n H_2(p^n)/p^n=2L_p(3,\omega^{-2})\), with \(H_j(K)=\sum_{1\le i<K,p\nmid i}i^{-j}\) for positive multiples \(K\) of \(p\).

**Fourth-digit theorem.** Assume \(\eta\equiv0\bmod p\). Then
\[
                    A_q\equiv a^4\eta{\cal V}\pmod{p^4} \tag{1}
\]
coefficientwise for all \(q\ge3\), and also for \(q=2\) whenever \(\overline{S_a}=0\). This is a higher-step theorem, **not** a congruence at \(q=1\). The proof does not assume that \(\eta\) is nonzero.

**Actual root law at the named primes.** Take \(p=16843\) or \(2124679\), \(a=p-1,\ e=p-5\). The series \(L_q/p\) have a common simple root 0 and a unique other simple root \(\rho_q\equiv-1\bmod p\); \(\rho_0=1/(p-1)\) and \(\rho_\infty\) is the corresponding root of \(L_\infty/p\). At every \(q\ge1\),
\[
 v_p(\rho_{q+1}-\rho_q)=v_p(\rho_\infty-\rho_q)=3q+5,\qquad
 \frac{\rho_{q+1}-\rho_q}{p^{3q+5}}\equiv
 \frac{\rho_\infty-\rho_q}{p^{3q+5}}\equiv
 \begin{cases}
 6860& p=16843,\\
 1616544& p=2124679
 \end{cases}\pmod p. \tag{2}
\]
In contrast, the already established [bottom correction](https://github.com/blakestone-x/math/blob/9c50f01e53ceb90cb55554ff2760b1f26c3353aa/Franel-prime-power-rows/bottom-franel-correction.md) gives \(\rho_1-\rho_0\equiv\rho_\infty-\rho_0\equiv (2/3)p^4\bmod p^5\). Neither the order nor the digit in (2) is a bottom-step assertion.

## 1. Harmonics to fourth precision

Let \(\theta=4L_p(5,\omega^{-4})\), in the same Kubota–Leopoldt convention as the [signed second-digit note](https://github.com/blakestone-x/math/blob/feb5608b3129623c476e3d008062830c0355c02b/Franel-prime-power-rows/wolstenholme-defect.md). For \(K\) a positive multiple of \(p\), put \(s=v_p(K)\). The complete unit sums give \(H_4(K),H_6(K)\in p^s\mathbb Z_p\), by multiplication by a unit whose fourth or sixth power is not 1 modulo \(p\); the odd inverse moments are in \(p^s\mathbb Z_p\) by negation. Reflecting \(i\mapsto K-i\) in the inverse-fifth sum improves \(H_5(K)\) to \(p^{2s}\), since the first nonconstant term uses \(K H_6(K)\).

Using [the explicit formula reproduced by Knospe and Washington](https://link.springer.com/article/10.1007/s12188-021-00244-0), equation (1) there, with \(F=K,s=5,\chi=\omega^{-4}\), gives \(\theta=\sum_{j\ge0}\binom{-4}{j}B_j K^{j-1}H_{j+4}(K)\). Its nonconstant terms are divisible by \(p^{2s}\): the first two use \(H_5\in p^{2s}\) and \(K H_6\in p^{2s}\); \(B_3=0\); the fourth uses \(K^3\) and \(p\)-integral \(B_4\); subsequent ones use \(v_p(B_j)\ge-1\). In particular \(\theta\in\mathbb Z_p\) and \(H_4(K)/K\equiv\theta\bmod p^{2s}\).

We claim the following congruences modulo \(p^4\):
\[
 \frac{H_2(K)}K\equiv \eta+\theta K^2,\quad
 -\frac{H_1(K)}{K^2}\equiv \frac{\eta}{2}+\frac{\theta K^2}{4},\quad
 H_3(K)\equiv-\frac32\theta K^2,\quad
 K H_4(K)\equiv\theta K^2. \tag{3}
\]
The last follows from the previous paragraph. Reflection in \(H_3\) gives \(2H_3(K)\equiv-3K H_4(K)\bmod p^4\): the next two involve \(K^2 H_5\) and \(K^3H_6\), both of order at least four. Washington's formula at \(s=3,\chi=\omega^{-2}\) gives
\[
 \eta\equiv H_2(K)/K+H_3(K)+K H_4(K)/2\pmod{p^4}.
\]
Here \(B_3=0\); the fourth term uses \(K^3 H_6\) with \(p\)-integral \(B_4\); \(B_5=0\); higher terms use the Bernoulli denominator bound. This proves the first congruence of (3). Finally reflection gives \(2H_1/K^2=-H_2/K-H_3-KH_4-K^2H_5-K^3H_6-\cdots\), proving the second. In particular \(H_1(p)\in p^2\), \(H_3(p)\in p^2\), \(H_4(p)\in p\), and \(H_5(p)\in p^2\).

## 2. A coarse weighted moment lemma

Put \(N=ap^q\), \(M=N/p=ap^{q-1}\), with \(q\ge2\). For \(0\le t<M\), the packet end weight \(w_{N,p(t+1)}\) satisfies
\[
 w_{N,p(t+1)}\equiv w_{M,t+1}\pmod{p^4} . \tag{4}
\]
This is retained scaling: for \(K=p(t+1)<N\), delete the unit prefix product \(\prod_{i<K,p\nmid i}(1-N/i)\). Its linear term has order \(q+2v_p(K)\ge4\), its quadratic has order at least \(2q+v_p(K)\), and higher terms have order \(\ge3q\); alternatively take the logarithm. At the last endpoint the weights are exactly 1. Write \(W_t^\flat=w_{M,t+1}\).

Under the hypotheses of (1), for \(j=0,1,2,3\),
\[
             \sum_{t=0}^{M-1} W_t^\flat t^j\equiv0\pmod{p^2}. \tag{5}
\]
For \(q\ge4\), inside any block of \(t\)-length \(p^{q-2}\) the weights are constant modulo \(p^2\), since no internal jump in the coarse row has a ratio differing from 1 by less than \(p^2\). Every unweighted sum of \(t^j\) over such a block is zero modulo \(p^2\): in a complete \(p^2\)-block write the argument as \(v+ph\), and use the binomial expansion and \(\sum_{v=0}^{p-1}v^j\equiv0\bmod p\). For \(q=3\) the same argument freezes the weights on blocks of length \(p\), and
\(\sum_{v=0}^{p-1}(pt_0+v)^j\equiv\sum_v v^j\bmod p^2\) (for \(j>0\), the linear translation uses \(\sum v^{j-1}\equiv0\)). This residue is divisible by \(p\). There are \(p\) such blocks in each coarse Lucas macroblock of length \(p^2\), whose weights are constant modulo \(p\), so the total is zero modulo \(p^2\).

For \(q=2\) write \(t=pd+v\), \(0\le v<p\) in the coarse row of length \(ap\). Modulo \(p^2\) the weight is \(W_d[1-r ap\,h_v]\), where \(h_v=\sum_{i=1}^v i^{-1}\). This follows by deleting completed unit packets and expanding the local prefix; the completed unit products are \(1\bmod p^3\). The weighted sum in that block is \(W_d\) times
\(\sum_v v^j-r ap\sum_v v^j h_v\) modulo \(p^2\); the linear translation term \(jpd\sum_v v^{j-1}\) vanishes as before. The bracket is independent of \(d\) and divisible by \(p\); since \(\overline{S_a}=0\), its sum over \(d\) vanishes modulo \(p^2\). This proves (5).

## 3. Fourth-digit transfer

For \(N=ap^q\) put \(D_N=L_q/a\) and \(\Psi_q=(D_N-D_{N/p})/N^3=A_q/a^4\). We use the reflected Abel formula and notation of the [neighboring-Bernoulli theorem](https://github.com/blakestone-x/math/blob/e3793d5ee15ec15a09f83181665f79e1b7c5d6c7/Franel-prime-power-rows/bernoulli-neighbor-roots.md). In particular \(y_k=N/k\), \(B_k=\sum_{1\le i\le k,p\nmid i}i^{-2}\), and
\[
 f_e(y)=\frac{1-\psi_e(1-y;r)}y,\quad
 g_e(y)=(1+(r-1)y/2) f_e(y)-r,\quad G_e(y)=g_e(y)/y^2.
\]
The coefficients of \(y^2,y^3,y^4\) in the principal expansion of \(g_e\) are \(c_2,c_3,c_4\). The normalized Abel expression consists of the endpoint \(c_2H_2(N)/N\), the retained brackets in (6) below, and the omitted brackets discussed subsequently. The endpoint is \(\eta c_2\bmod p^4\) by (3) and \(q\ge2\).

### Retained terms

At a retained index \(p\mid k<N\) set \(s=v_p(k)\), \(d=q-s\ge0\), \(y=y_k\), and \(R_k=\prod_{1\le i<k,p\nmid i}(1-N/i)\). The bracket is
\[
 c_2\frac{H_2(k)}k f_e(y)+\frac{1-R_k^{-r}}{Nk^2}G_e(y)
 \equiv \eta\,U(y)+\theta k^2 U_4(y)\pmod{p^4}, \tag{6}
\]
where
\[
 U(y)=c_2 f_e(y)+\frac r2(1-y)G_e(y),\qquad
 U_4(y)=c_2 f_e(y)+\frac r4(1-2y+2y^2-y^3)G_e(y).
\]
Indeed expand the log-quotient \((\log R_k)/(Nk^2)\) through degree four in \(N\), then insert (3). Its first four terms give
\(\eta(1-y)/2+\theta k^2(1-2y+2y^2-y^3)/4\). The term \(j=5\) is a unit multiple of \(y^4 k^2H_5(k)\), of order at least four. For \(j=6\) use \(y^5k^3H_6(k)\), again of order at least four. For \(j\ge7\) use \((j-3)s+(j-1)d-v_p(j)\ge4\), including \(d=0\). Exponential terms beyond the linear term after dividing by \(Nk^2\) are in \(p^4 R\) since \(\log R_k\) itself has order at least \(q+2s\ge4\). These estimates hold at the unit macro-boundary arguments \(d=0\), where the exact \(\psi_e\) expression is used.

The \(\theta k^2 U_4\) correction contributes only for \(s=1\). On writing \(k=pu\) with \(p\nmid u\), its constant kernel term is \(p^2\theta U_4(0)\) times the coarse weighted sum of \(u^2\). By (4)–(5) this is zero modulo \(p^4\): extend to all \(u\) because multiples of \(p\) have \(u^2=0\bmod p^2\), and use \(t=u-1\) in (5). Only \(q=2\) can also require the linear kernel term, since for \(q\ge3\), \(v_p(y)\ge2\) here. At \(q=2\) that term is a multiple of \(p^3\sum_{u}W^\flat_{u-1} u\), which vanishes (again freely extend to \(p\mid u\)). Higher powers of \(y\) do not contribute.

For \(\eta U(y)\) it is enough to sum \(U(y)\) modulo \(p^3\) since \(\eta\in p\mathbb Z_p\). At nonboundary retained indices (\(d\ge1\)), expand \(U(y)\) through quadratic power in \(y\) as in the neighboring-Bernoulli proof. To recall the cancellations: the linear term at \(d=2\) has weights constant modulo \(p\) on macroblocks and uses the zero unit inverse sum. At \(d=1\), put \(k=p^{q-1}j\) with \(p\nmid j\); replace the weights modulo \(p^2\) by those in the row of length \(ap\). In each length-\(p\) packet, the inverse-first sum is zero modulo \(p^2\) and the linear weight correction uses \({\cal H}(1,1)\equiv0\bmod p\). The quadratic term at \(d=1\) uses the zero inverse-square unit residue. Here \({\cal H}(i_1,\ldots,i_l)\) denotes the strict multiple harmonic sum on \(1,\ldots,p-1\). Higher \(d\)'s are negligible. These terms thus contribute only \(U(0)=(3/2)r c_2\) per nonboundary retained position. At \(k=j p^q,\ 1\le j<a\), retain \(U(a/j)\) and replace weights by \(W_{j-1}\) modulo \(p^3\) by the usual deleted-product congruence. This completes the retained contribution.

### Omitted terms

After Abel summation of the normalized inverse-square term, the omitted bracket is
\[
   c_2(B_k/k) f_e(y_k)+c_3/k^3+N c_4/k^4
      \qquad(p\nmid k<N)
\]
modulo \(p^4\). Degrees \(\nu\ge5\) of \(g_e\) can be dropped because \((\nu-3)q-v_p((\nu+1)!)\ge4\) for \(p\ge11,\ q\ge2\). In the packet \(k=pt+j,\ 1\le j<p\), the weights agree with the packet end \(W_t^\flat\) modulo \(p^q\). Refined to modulo \(p^4\), the weight equals
\[
  W_t^\flat\left[1-rN\sum_{i=1}^{j-1}(pt+i)^{-1}\right].
\]
The start and end agree modulo \(p^4\), since the full inverse-first sum of the translated packet is zero modulo \(p^2\) and \(N^2\in p^4\). The linear expansion of \(f_e(y_k)-r\) suffices modulo \(p^4\), and any mixed product of this correction with the weight correction is already in \(p^4\).

We first discard corrections to the main inverse-square/cube brackets. The \(c_4\) correction is negligible at \(q\ge4\); otherwise freeze weights at the packet end and use
\(\sum_j(pt+j)^{-4}\equiv H_4(p)\bmod p^2\) (translation uses \(pH_5(p)\in p^3\)). This is independent of \(t\) and multiplied by \(\sum_t W_t^\flat\equiv0\bmod p^2\). The correction from \(f_e(y_k)-r\) is \(N\) times a scalar times \(\sum w_{N,k} B_k/k^2\), where weights can be frozen modulo \(p^2\). The packet sum of \(B_k/k^2\) at this precision is of the form \(U_0+pt U_1\): use \(H_2(pt)\equiv \eta pt\bmod p^2\) from (3), and expand the last partial unit block through its linear term. Thus its weighted aggregate is zero modulo \(p^2\) by (5). Likewise the correction from the weight prefix multiplying the leading bracket \(c_2r B_k/k+c_3/k^3\) is \(N\) times a sum. The corresponding packet expression modulo \(p^2\) is of the form \(U_2+pt U_3\), since the inverse-first local prefix, \(B_k/k\), and \(k^{-3}\) all have that form separately. Again (5) suffices. These arguments prove that we may freeze the omitted weights at \(W_t^\flat\) and \(f_e(y_k)\) at \(r\) in the main brackets modulo \(p^4\).

The cube packet sum is \(H_3(p)-3pt H_4(p)\bmod p^4\) because \(H_5(p)\in p^2\) and \(H_6(p)\in p\). Both coefficients, including the displayed \(p\), have order at least two, so the weighted sum vanishes by (5). For the square Abel packet sum put \(T=\sum_{j=1}^{p-1}B_j/j\). The translated packet has the form
\[
 \sum_{j=1}^{p-1}\frac{B_{pt+j}}{pt+j}
       \equiv T+pt\,T_1+p^2t^2\,T_2+p^3t^3\,T_3\pmod{p^4}. \tag{7}
\]
To justify the form use \(H_2(pt)\equiv \eta pt+\theta (pt)^3\bmod p^4\) from (3), and expand the last partial block and the inverse denominator through cubic order. The linear coefficient has \(T_1\in p\mathbb Z_p\) by
\[
 T_1=\eta H_1(p)-2\sum_{j=1}^{p-1}\frac{\sum_{i\le j}i^{-3}}j
                    -\sum_{j=1}^{p-1}\frac{B_j}{j^2}\equiv0\bmod p ;
\]
use \({\cal H}(3,1),{\cal H}(2,2),H_4(p)\equiv0\bmod p\), as in the signed note. The coefficients \(T_2,T_3\) are integral and independent of \(t\). Thus all nonconstant terms in (7) vanish in the aggregate modulo \(p^4\) by (5). The surviving omitted contribution is \(c_2r T B\), where \(B=\sum_t W_t^\flat\).

The constant part of the nonboundary retained terms is \((3/2)c_2 r\eta(B-1-\sum_{j=1}^{a-1}W_{j-1})\). The term proportional to \(B\) combines with the omitted contribution and vanishes modulo \(p^4\) by \(T+3\eta/2\equiv0\bmod p^2\) from the [signed second-digit theorem](https://github.com/blakestone-x/math/blob/feb5608b3129623c476e3d008062830c0355c02b/Franel-prime-power-rows/wolstenholme-defect.md) and (5). Adding the macro-boundaries and endpoint gives
\[
 \Psi_q\equiv\eta\left[c_2(1-3r/2)
         +\sum_{j=1}^{a-1}W_{j-1}\big(U(a/j)-(3/2)r c_2\big)\right]
      =\eta{\cal V}\pmod{p^4},
\]
by the explicit anchor formula. Since \(A_q=a^4\Psi_q\), this proves (1).

## 4. The two named branches

For \(a=p-1,\ e=p-5\), the exact anchor sum at \(r=0\) is zero, and \(\overline{S_a}=0\) by \(\overline{W_i}=(i+1)^e\). At both named primes \(B_{p-5}\not\equiv0\bmod p\), by [review 99's inverse-fourth arithmetic](https://github.com/blakestone-x/math/blob/9c50f01e53ceb90cb55554ff2760b1f26c3353aa/Franel-prime-power-rows/bottom-franel-correction.md), and \(\eta/p\) is a certified unit by the signed theorem. The simple-root derivative of \(L_q/p\) on the \(-1\) disc is
\[
                            d=(6/5)B_{p-5}\pmod p .
\]
Write \(r_0=1/(p-1)\). Review 93 gives \(\rho_q\equiv r_0\bmod p^3\) because the leading normalized increments vanish modulo \(p\), and gives \(a^4{\cal V}(\rho_q)\in p^2\mathbb Z_p\) since the neighboring Bernoulli number is \(B_{p-3}\equiv0\bmod p\). We only need the anchor value
\[
 Z=a^4{\cal V}(r_0)=M_a(r_0)-\tfrac12 a^3 c_2(r_0)S_a(r_0)
\]
modulo \(p^3\). Here \(M_a=\sum_{i=0}^{a-1}(i-(a-1)/2)^2 W_i\). Since \(\eta\in p\mathbb Z_p\), replacing \(\rho_q\) by \(r_0\) in \(\eta{\cal V}\) is valid modulo \(p^4\).

The following table records exact short-anchor arithmetic:
\[
\begin{array}{r|r|r|r|r|r}
p&S_a(r_0)\bmod p^3&M_a(r_0)\bmod p^3&
 Z\bmod p^3& Z/p^2\bmod p& -(\eta/p)(Z/p^2)/d\bmod p\\ \hline
16843&913880058878&1367937021478&2738427222797&9653&6860\\
2124679&3556057080431300013&6071920103165356173&7272158235989338130&1610930&1616544
\end{array}
\]
For reproducibility use \(n=i+1\), \(b_n=(-1)^{n-1}\binom{p-2}{n-1}\equiv n\bmod p\), \(\omega(n)\equiv n^{p^2}\bmod p^3\), and \(\delta_n=b_n/\omega(n)-1\bmod p^3\). As \(e=p-5\), the weight modulo \(p^3\) is \(\omega(n)^{-4}[1+r_0\delta_n+\binom{r_0}{2}\delta_n^2]\), and the centered index is \(n-p/2\). The checker cross-checks sampled anchor weights directly using an integer exponent congruent to \(e\bmod p-1\) and \(r_0\bmod p^2\).

Apply (1) to the fine level \(q+1\ge2\). We get \(A_{q+1}(\rho_q)\) of exact order 3, with normalized digit \((\eta/p)(Z/p^2)\). Thus \((L_{q+1}/p)(\rho_q)\) has exact order \(3(q+1)-1+3=3q+5\). Its divided difference to its own simple root has residue \(d\), so the displacement digit is the table's last column. Subsequent steps have strictly larger orders, giving the exact limiting order and digit in (2). The bottom step is the distinct formula from review 99, not a specialization of (1) at \(q=1\).

Run `python3 -B verify_fourth_franel_drift.py` for bounded packet/harmonic checks and exact named-prime short-anchor replays. No large literal shifted row at either named prime is required. Small-prime full-row diagnostics are explicitly only corroboration, not a claim of the fourth-digit theorem outside its hypotheses.
