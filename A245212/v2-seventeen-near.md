# Dyadic exponent seventeen: eight heavy positive-limit pairs

**Theorem.** Let \((p,q)\) be one of
\[
 (19,283),(19,293),(19,307),(19,311),(19,313),(19,317),(23,79),(31,41).
\]
Then \(131072p^bq^cr^d\) is not in [OEIS A245212](https://oeis.org/A245212) for prime \(r>q,\ b\ge110,\ c\ge85,\ d\ge1\). This supplies 1,544 thin-prefix rows in the complementary replay (109+84 for each pair), rather than the much broader doubled-exponent scopes.

Use \(A=18,t=262144,G=4456449,J=262143,w=p-1,z=q-1\) and the [usual fixed-pair tail notation](v2-fourteen-near.md). Put \(P=(G/t)L_pL_q\). At every listed pair,
\[
 P(1-1/(4200w)-1/(1200z))>18.
\]
Thus a solution has \(B=b+1\le4200\) or \(C=c+1\le1200\). Orient the two bases \(u,v\) so the fixed exponent factor \(B_0=e+1\le4200\), while \(B_0\ge86\) in the heavy region. The exact mixed \(\gamma=(G/t)h_u(e)L_v\) exceeds the monotone \(\gamma_*=P(1-1/((u-1)B_0))\) by less than \(2^{-40}\). The exact rational neighboring gaps are:

| \(p,q\) | \(u\) | lower neighboring \(B_0\) | lower gap | upper gap |
|---|---:|---:|---:|---:|
| 19,283 | 19 | 123 | \(17173571/327338164224\) | \(4332991/329999450112\) |
| 19,283 | 283 | 7 | \(303927731/291854352384\) | \(33008407/333547831296\) |
| 19,293 | 19 | 169 | \(7934809/465706156032\) | \(8329253/468461813760\) |
| 19,293 | 293 | 10 | \(118169007/447028920320\) | \(145670221/491731812352\) |
| 19,307 | 19 | 323 | \(296873/49092231168\) | \(193175/55037657088\) |
| 19,307 | 307 | 19 | \(296873/49092231168\) | \(146076967/981844623360\) |
| 19,311 | 19 | 428 | \(3709813/1252125573120\) | \(3117749/1255051100160\) |
| 19,311 | 311 | 24 | \(103847389/1209217843200\) | \(13738401/1259601920000\) |
| 19,313 | 19 | 509 | \(3179909/1498700316672\) | \(2599153/1501644718080\) |
| 19,313 | 313 | 29 | \(39780635/1480052441088\) | \(60389773/1531088732160\) |
| 19,317 | 19 | 809 | \(3566545/2412559466496\) | \(115517/2415541616640\) |
| 19,317 | 317 | 46 | \(8885079/2408251916288\) | \(55755565/2460605218816\) |
| 23,79 | 23 | 1394 | \(56715/353735016448\) | \(399473/1533951344640\) |
| 23,79 | 79 | 393 | \(656371/1532151988224\) | \(1631291/1536050593792\) |
| 31,41 | 31 | 102 | \(5014771/106954752000\) | \(1106159/108003328000\) |
| 31,41 | 41 | 77 | \(2802453/322961408000\) | \(7227089/109051904000\) |

Thus a positive exact gap \(\gamma-18\) exceeds \(2^{-25}\) and a negative one \(18-\gamma\) exceeds \(2^{-23}\). Also \(17<\gamma<19,\ \nu<2/86,\ M=H(131072u^e)+\sigma(131072u^e)<2^{37900}\). If \(\gamma>18\), the other known-base exponent factor is smaller than \(\gamma/((v-1)(\gamma-18))<2^{26}\); the [mutual divisibility bound](uniform-last-two.md) gives \(D=d+1<2^{27}\). If \(\gamma<18\), \(\nu v<2\gamma\) gives \(r<2^{28}\). The uniform last-two bound works with \(k=10000\): its auxiliary \(K<2^{16}\), right side \(<2^{38000}\) and \(v^{10000}>2^{40000}\). If \(r\mid2U(131072u^e)\), then \(r\mid B_0\); the \(H/\sigma\) ratio of the fixed cofactor exceeds \(B_0\ge r\), giving positivity of both residual linear coefficients and hence nonvanishing. Mutual divisibility now bounds both free exponent factors below \(2^{17}\). In all cases \(B,C,D<2^{27},\ BC<2^{40}\).

Clear the lower two local denominators in the [last-prime gap](v2-fourteen-near.md). The coefficients of \(X^{-1},Y^{-1},(XY)^{-1}\) in the gap correction are negative, by \(G/J>17\), \(B\ge111,\ C\ge86,\ w\le30,\ z\le316\). The gap and numerator discrepancies are below \(1/2\) since \(P_p<2^{37},P_q<2^{44},X>2^{440},Y>2^{425}\). The exact positive gap therefore exceeds \(1/2\), and \(r<2^{120}\) follows from \(H_*<2^{90}, S_*<2^{46}, N<2^{118}\).

If \(d\ge2,\ Z\ge2^{100}\), freeze all three tails. The \(p\)- and \(q\)-error numerators are at most \(2^{334}+2^{281}\) and \(2^{327}+2^{277}\); the \(r\)-error is \(\le(2^{90}+2^{46}r)/Z\le2^{-10}+2^{-4}\). These follow by telescoping with \(p^2<2^{10}, q^2<2^{17},r<2^{120}\). The total discrepancy below 1 contradicts oddness of the fully frozen integer.

Otherwise \(Z<2^{120}\). Retain \(r\) and freeze only \(p,q\). Both single correction coefficients \(GP_q H(r^d)-Jwzq\,\sigma(r^d)\) and \(GP_p H(r^d)-Jwzp\,\sigma(r^d)\) are positive, as is the mixed coefficient. Thus the doubly frozen integer is nonzero at a solution. But \(H(r^d)\le2D Z<2^{148}\), so the lower two error numerators are below \(2^{216},2^{209}\), easily dominated by \(X,Y\). This yields the final contradiction. \(\square\)
