# A245212 at \(v_2=36\): exact preflight for the ordinary-positive pair \((71,73)\)

**Scope.** This reduces the single support-pair family \(n=2^{36}71^b73^c r^d\), \(r>73\) prime and \(b,c,d\ge1\), to explicit disjoint finite exponent windows with a unique last-base ceiling per exponent pair. The arithmetic-only script sums those windows; it recovers **no** last-base candidate and tests no terminal equality. This is not an exclusion theorem for \((71,73)\). The fixed \(p=71\) supports and every other pair were untouched.

## Disjoint thin prefix split

Set \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). For each odd prime power let \(h_v(e)=H(v^e)/U(v^e)\), \(s_v(e)=\sigma(v^e)/U(v^e)\), \(L_v=v/(v-1)\), so \(h_v=L_v-s_v/(v-1)\) strictly increases and \(h_v>1\). The native mixed sign \((G/t)L_{71}L_{73}>37\) follows from the positive numerator \(G\cdot71\cdot73-A t\cdot70\cdot72\). The first doubled symmetric \(E\) with \((G/t)h_{71}(E)h_{73}(E)>37\) is 64. A tighter exact test proves \((G/t)h_{71}(48)h_{73}(48)>37\); therefore \(b,c\ge48\) is impossible even before considering sigma. This gives the disjoint prefix split:
 
1. \(1\le b<48\), free \(c\ge1\);
2. \(1\le c<48\), free \(b\ge48\).

There are 94 fixed prefix calls, rather than two overlapping \(E=64\) orientations. As an additional arithmetic check, each positive-integer pair of caps summing to 95 fails the H-product condition. By monotonicity no smaller total cap can pass this particular criterion; the sum 96 is optimal for it. None of these constant cap tests is a candidate equality.

In a fixed prefix let \(u\) be the frozen base with exponent \(e\le47\), \(v\) the other lower base with exponent \(f\), and \(H=G H(u^e),\ S=J\sigma(u^e),\ W=A t U(u^e),\ M=H+S\). For both free factors use \(C=f+1,\ D=d+1\), and \(\gamma=H L_v\). The normalized identity is \(W=H h_v(f)h_r(d)+S s_v(f)s_r(d)\). The mixed gaps \(\gamma-W\) are nonzero in every prefix by exact signed comparison. Since \(r\ge79>u,A,e+1\), no last prime can divide \(W=A t(e+1)u^e\). There is thus **no exceptional fixed-support call** in either branch.

Also \(W>H\) at any possible solution and \(C D>S/(W-H)\) since \(s_v(f)>1/C,\ s_r(d)>1/D\). The [exact valuation-product sieve](https://github.com/blakestone-x/math/blob/f503bbf3ba09553a738000ac2dcc6dd1dbb25c63/A245212/v2-twentyfour-parity.md) raises this starting bound to \(F_2\). The script computes the first product \(F_2\ge\max(4,1+\lfloor S/(W-H)\rfloor)\) with a factor pair passing its relaxed 2-adic test. In each prefix column it uses \(D\ge\max(2,\lceil F_2/C\rceil)\). These are tests on a small necessary lower product bound, not comparisons at a putative last prime.

## Negative prefix gap

When \(\gamma<W\), every frozen prefix satisfies the exact low-sigma test \(Sv\le2\gamma\). Indeed \(h_v=L_v(1-s_v/v)\) and \(h_r<L_r,\ s_r<L_r/2\), whence
\[
 Hh_vh_r+Ss_vs_r
 < \gamma L_r + s_v L_r(S/2-\gamma/v) \le \gamma L_r.
\]
Thus necessarily \(r\le R=1+\lfloor\gamma/(W-\gamma)\rfloor\); there is **no late branch**. The ordering supplies \(r\ge79\). Invoke the [uniform last-two-exponent theorem](https://github.com/blakestone-x/math/blob/f503bbf3ba09553a738000ac2dcc6dd1dbb25c63/A245212/uniform-last-two.md) with \(r\nmid W\), replacing \(r\) by \(R\) in its increasing upper envelope. Write \(\ell\) for bit length and let
\[
 K=3+\ell(2M(v+R+1))+\ell(R),\qquad
 k=\min\{i\ge1:v^i>MR^2((K+1)(i+1)+2R+1)\}.
\]
Then \(\min(f,d)<k\). The uniform mutual divisibilities \(r^d\le2M(r+f+1)v^f\), \(v^f\le2M(v+d+1)r^d\) imply a common \(f\) cap
\(\lceil\log_v(2M(v+k+1)R^{k-1})\rceil\), and for \(f<k\) a \(D\) cap \(k+\lceil\log_v(2M(R+k+1))\rceil\). For \(f\ge k\) use \(D\le k\). The computed \(f\) cap is at least \(k-1\) and \(D\) cap at least \(k\). This covers both sides of \(\min(f,d)<k\) without overlap in a column and without sieving possible last primes.

## Positive prefix gap and strict upper tail

When \(\gamma>W\), \(Hh_v<W\) requires \(C<\gamma/[(v-1)(\gamma-W)]\), giving the conservative \(f\) cap \(F=\lfloor\gamma/[(v-1)(\gamma-W)]\rfloor-1\). In particular the raw \(F\) for the \(u=73,e=23\) row is 127,870; **no power at this symbolic exponent is formed**. The first mutual divisibility and \(r>v\) imply
\[
 d\le f+1+\lceil\log_v(2M(f+1))\rceil
\]
since \(r+f+1\le r(f+1)\). Thus initial caps \(C_+=F+1,\ D_+=F+2+\lceil\log_v(2M(F+1))\rceil\) are valid.

All positive rows verify \(H>Sw\), where \(w=v-1\). The earlier [positive-tail cut](https://github.com/blakestone-x/math/blob/f503bbf3ba09553a738000ac2dcc6dd1dbb25c63/A245212/v2-eighteen-other.md) now applies with these fresh caps. For clarity, let \(X=v^f,\ Y=r^d\). In the scaling by \(w^2/X\), the exact H, sigma and target data after the second factor are
\[
 P=P_0+H/X,\quad Q=Q_0-Sw/X,\quad W_0=W C w^2,\qquad
 P_0=Hv(w C-1),\quad Q_0=Svw.
\]
Set \(g=D(W_0-P)-Q\) and \(N=(D-1)P+Q\). At a solution \(g>0\) and \(r=\lceil N/g\rceil\): before or after scaling, divide the last local equation by \(r^d\) to express \(g\) as \(\sum_{j=1}^d (H_{\rm pre}(D-j)+S_{\rm pre})r^{-j}\), with leading coefficient \(N\); the positive coefficients decrease. In particular \(N/r\le g<N/(r-1)\).

The frozen gap \(g_0\) is positive since \(g-g_0=(Sw-DH)/X<0\); as an integer \(g_0\ge1\). Put
\[
 E_+=D_+H+Sw,\quad N_+=(D_+-1)Hvw C_+ + S v w,\quad
 R_+=2(N_++1)+1,\quad Z_*=8(Hv^2 C_++Swv R_+).
\]
For \(X>2E_+\), the two gap/numerator errors are below \(1/2\), so \(g>1/2\), \(N<N_++1\) and \(r<R_+\). Suppose also \(X>8E_+R_+^2\) and \(X>8E_+Z_*\). If \(Y\ge Z_*\), the doubly frozen integer coefficient \(I\) is nonzero by the uniform last-two theorem. Dividing the cleared equation by \(XY\) bounds its first correction by \(E_+R_+^2/X\) and its second by \((Hv^2 C_++SwvR_+)/Y\): in the coefficient of \(Y\) plus the constant divided by \(Y\), use \(r(r-1)D\le r^2D\) and \((r-1)(r+1)<r^2\). Both corrections sum to less than 1, a contradiction. If \(Y<Z_*\), retain the exact last factor and freeze only \(v\); the correction numerator \(H H(r^d)-Sw\,\sigma(r^d)>0\), so the frozen integer could not be zero at a solution. But that correction divided by \(X\) is at most \(2 E_+ Z_*/X<1\), also a contradiction. Hence
\[
 X\le\max(2E_+,\,8E_+R_+^2,\,8E_+Z_*).
\]
The checker finds the greatest \(f\) allowed by this last inequality without ever forming \(v^F\). The largest shortened cap is 121. In the especially close \(u=73,e=23\) row it reduces 127,870 to **110**. The script stops at and counts bounded \(f\)-columns, using their exact \(d\) caps above; it does not loop over exponents \(d\).

The same positive-gap ceiling gives a finite **bit bound**, even though no uniform numeric sieve on \(r\) is requested. Before scaling, \(g\) is a positive integer, so \(r\le N\). The local bounds \(\sigma(v^f)<2v^f,\ H(v^f)\le(f+1)\sigma(v^f)\) imply \(r\le 2v^f[H d(f+1)+S]\). This gives a safe prospective bit size for \(r\) and \(r^d\) over an entire column without recovering a single last base. In the negative branch \(R\) directly bounds \(r\). Thus all infinite quantifiers over exponents/last primes have a finite exact reduction, but the resulting terminal checks have not been executed.

## Bounds-only receipt

| Fixed base \(u\) | Gap sign | Prefixes / nonempty | Columns | Prospective slots | Largest \(f/d\) | Largest numeric \(R\) | Last base / power bits |
|---:|:---|:---|---:|---:|:---|---:|:---|
| 71 | negative | 23 / 23 | 1549 | 56,233 | 130 / 72 | 60855 | 16 / 1,152 |
| 71 | positive | 24 / 24 | 1917 | 168,037 | 119 / 158 | — | 1074 / 169,692 |
| 73 | negative | 22 / 15 | 504 | 15,829 | 123 / 37 | 39898 | 16 / 592 |
| 73 | positive | 25 / 25 | 819 | 93,502 | 121 / 161 | — | 1089 / 175,329 |
| **Total** | | **94 / 87** | **4,789** | **333,601** | **130 / 161** | **60,855 on negative branch** | **1,089 / 175,329** |

Every nonempty slot stands for at most one **possible** last prime, not an existing prime or solution. The seven empty prefixes are the second orientation \(u=73\), \(e=1,\ldots,7\), due to the raised \(f\ge48\) owner floor. No last prime, corresponding last-power exponentiation, or last-base congruence is evaluated by this source. The greatest actual preflight power exponent, including logarithmic threshold operations, is 176. A later authorized replay could split by these disjoint numerical rows and should predeclare its own runtime/bit gates; the arithmetic-only timings are not a forecast of its exact terminal runtime.

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_p71_q73_preflight.js

The source accepts no selector and asserts the complete summary and ordered row hash. Its internal wall/RSS guards are 44 seconds/150 MiB, with strictly \(<20{,}000\) exponents in actual power construction and guarded logarithmic cutoff loops. The final asserted preflight ran in 0.110 s at 41,984 KiB peak RSS.

- Source SHA-256 with final newline: 9cdf76bded8e97a8f2ccfbf08d8010a563bdde30de1a7e6295e87ba09ca42b9d.
- Ordered 94 prefix arithmetic row digest: 2c5bde2c022b02a341526ba430b8bd93eef875e5ada7e6944ce1c2f01c6a1983.
- Canonical one-line receipt (18,576 bytes with final newline, omitting RSS and milliseconds): SHA-256 1000943453fb835e90d68a4c89e36c5a1abebd6cb1b74ffa97b379c7bee3dcc2.
