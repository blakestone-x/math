# Residue-scaled adaptive reduction at dyadic exponent 18, smallest prime 19

**Theorem.** If \(n=262144\cdot19^bq^cr^d\), with \(19<q<r\) distinct odd primes and \(b,c,d\ge1\), belongs to [OEIS A245212](https://oeis.org/A245212), then \(b\le130\) and \((b,q)\) is one of 21,922 exactly generated supports in 123 first-exponent rows. The adaptive reduction itself enumerates no \(c,d,r\). The companion exact replay closes the remaining supports.

## Initial scope and earlier adaptive envelope

The [linear-log theorem](resonant-linear-bound.md) gives \(19^b<2^{3325}\). Exact powering checks \(19^{782}<2^{3325}<19^{783}\), so \(1\le b\le782\). Use \(B=b+1,\ C=c+1,\ D=d+1,\ X=19^b,\ Y=q^c,\ Z=r^d,\ p=19,\ w=p-1,\ t=2^{19}\). The [resonance lemma](resonant-p-a.md), since \(B\le783<t/2\), gives \(D_0=4\) and \(q\le324B\). Put \(P=H(2^{18}p^b),\ S=\sigma(2^{18}p^b),\ M=2U(2^{18}p^b),\ \Delta=M-P,\ M_1=P+S\). From the limiting box upper bound the sharper exact condition is
\[
 (4P+S)q^2>4M(q-1)^2 .
\]
The checker verifies \(\Delta>0,\,S<4\Delta\) in each row, computes this cap by binary search, and checks that \(\Delta q=M\) never holds at an admitted prime. The first available \(q\) is 23.

First apply the [earlier bit envelope](v2-sixteen-p17-adaptive.md) identically, substituting \(G=18t+1=9437185<2^{24}\), \(J=t-1=524287<2^{19}\), \(w,p<2^5\), \(p^2<2^9\), and minimum prime 23. It excludes 628 rows in full and then 20,814 supports from the other 154 rows. Those 154 rows are \(1,\ldots,150,152,154,170,175\); 57,191 supports remain, with maximum \(b=170\). The checker counts the previous and the new reductions separately.

## Keep the branch bounds separate

For each remaining \(q\), put \(\gamma=Pq/[M(q-1)]\), \(\nu=S/M\). We use upper envelopes \(C\le F,\ D\le E,\ CD\le T\), plus an upper bound \(R\) for \(r\) where one is already known. The logarithm below always has base \(q\), and is rounded upward when indicated.

* If \(\gamma>1\), the identity forces \(C<\gamma/[(q-1)(\gamma-1)]\) because \(h_r(d)>1\) and \(h_q(c)=L_q-S_q/(q-1)\). Take its floor as \(F\); the standard mutual divisibility from [the uniform lemma](uniform-last-two.md) gives \(E=F+1+\lceil\log_q(2M_1(F+2))\rceil\). Take \(T=FE\).
* If \(\gamma<1\), set \(\delta=1-\gamma\) and take \(R=1+\lfloor j\gamma/\delta\rfloor\), with \(j=1\) if \(\nu q\le2\gamma\) and \(j=2\) otherwise. Indeed the normalized value is at most
\[
 \gamma L_r + S_q L_r(\nu/D-\gamma/q),
\]
by dropping the loss from the last \(h_r\), and using \(S_r<L_r/D\). Thus for \(j=1\) the value is at most \(\gamma L_r\) and there is no branch \(r>R\).
* For \(q<r\le R\), the [uniform lemma](uniform-last-two.md) with
\[
 K=3+\ell(2M_1(q+R+1))+\ell(R),\quad
 k=\min\{i\ge1:q^i>M_1R^2[(K+1)(i+1)+2R+1]\}
\]
gives \(\min(c,d)<k\). It still applies if \(r\mid2U(2^{18}p^b)\): then \(r\mid B\) and \(P/S>B\ge r\), so both lower linear residual coefficients in its nonvanishing step are positive and the same contradiction proves nonvanishing. The mutual prime-ray divisibilities now give
\[
 F=1+\lceil\log_q(2M_1(q+k+1)R^{k-1})\rceil,\quad
 E=k+\lceil\log_q(2M_1(R+k+1))\rceil,\quad
 T=k\max(F,E).
\]
The displayed bounds also bound \(C\) when \(c<k\) and \(D\) when \(d<k\), since each is at least \(k\).
* For a possible late branch \(r>R\) with \(j=2\), \(\gamma L_r<\gamma+\delta/2<1\). Hence the normalization just displayed forces \(D<\nu q/\gamma\), and the lost gap \(\delta/2\) compared to \(\nu S_qS_r\) gives \(CD<4\nu L_q/\delta\). Take \(T=\lfloor4\nu L_q/\delta\rfloor,\ F=\lfloor T/2\rfloor,\ E=\min(\lfloor T/2\rfloor,\lfloor\nu q/\gamma\rfloor)\). Here \(R\) is a lower separator, not an upper bound; recover an upper bound as needed below.

## Exact residue-scaled freeze, with known or unknown upper \(r\)

Let \(h=p^2B,\ s=wp,\ A_0=GT+Jw\). A frozen local \(u\)-factor for \(H\), after multiplication by \((u-1)^2/u^e\), is \(u((u-1)(e+1)-1)\), with discarded \(1/u^e\); the corresponding sigma factor is \((u-1)u\), with discarded \(-(u-1)/u^e\). Both frozen or exact scaled factors are bounded by \(u^2(e+1)\) and \(u^2\), respectively; for \(p\) use \(h,s\). Unscaled factors satisfy \(H(u^e)\le2(e+1)u^e,\ \sigma(u^e)<2u^e\).

For every freeze that includes \(p\), the frozen identity is an integer multiple of \(p\): both local frozen factors contain \(p\), as does the target \(pt\). The [resonant nonvanishing proof](resonant-linear-bound.md) says this integer cannot be zero at a solution. Thus the discarded total need only be less than \(p\), not less than 1. Write \(\tau(v)=1+\lfloor3v/p\rfloor\), so any tail with coefficient bounded by \(v\) and denominator greater than \(\tau(v)\) costs less than \(p/3\).

For a provisional ceiling \(r\le R_*\), telescoping the exact products into frozen ones gives the following separate absolute numerator bounds. The first two rows assume \(Y\le y\).

| Frozen factors | Numerator over \(X\) | Numerator over \(Y\) | Numerator over \(Z\) |
|---|---:|---:|---:|
| \(p\) | \(4 A_0 YZ\) | none | none |
| \(p,r\) | \(2 A_0 yR_*^2\) | none | \((2GhF+2JsR_*)y\) |
| \(p,q\) | \(2 A_0 q^2Z\) | \((2GhE+2Jsq)Z\) | none |
| \(p,q,r\) | \(A_0q^2R_*^2\) | \(GhR_*^2E+JsqR_*^2\) | \(Ghq^2F+Jsq^2r\) |

For example, in the second row the sigma term for the \(r\)-change is bounded by \(Js(r-1)\sigma(q^c)\), giving \(2JsR_*y\). The \(H\) term is \(GhH(q^c)\), giving \(2GhFy\). Each entry follows this same termwise product bound; mixed inverse terms are included by using the exact bounds during telescoping.

When \(Y\le y\), use the first row if \(Z\le z=\tau((2GhF+2JsR_*)y)\), and the second otherwise. Provide both respective \(X\)-error tests \(3(4A_0 y z)<pX\) and \(3(2A_0yR_*^2)<pX\). To cover the whole \(Y\)-domain with the same ceiling, choose
\[
 z_*=\min\!\left(
 \tau(Ghq^2F+Jsq^2R_*),\
 \max\!\left(1+\left\lfloor\frac{6Ghq^2F}{p}\right\rfloor,
 1+\left\lfloor\left(\frac{6Jsq^2}{p}\right)^2\right\rfloor,R_*\right)\right).
\]
For \(Z>z_*\), the \(Z\)-error in the fourth row is less than \(p/3\). For the second ceiling in the minimum this uses \(Z>R_*\ge r\), so \(d\ge2\) and \(r/Z\le1/\sqrt Z\), with each of its two terms below \(p/6\). Then put
\[
 y_*=\max\!\left\{\tau((2GhE+2Jsq)z_*),\ \tau(GhR_*^2E+JsqR_*^2)\right\}.
\]
For \(Y>y_*\), freeze \(p,q\) if \(Z\le z_*\), otherwise freeze all three. The table bounds the \(Y\)-error by \(p/3\); test \(3(2 A_0 q^2 z_*)<pX\) and \(3A_0q^2 R_*^2<pX\) to control the \(X\)-error. For \(Y\le y_*\) use the first two rows. If the branch already has \(r\le R\), take \(R_*=R\), not a generic recovered bound.

If there is no given upper bound on \(r\), use the [nonzero frozen last gap](resonant-linear-bound.md). Its inequality is \((r-1)g<N\); each frozen \(g_*\) is a nonzero integer multiple of \(p\). Put
\[
 y_g=1+\left\lfloor \frac{4(GhE+Jsq)}p\right\rfloor.
\]
For \(Y\le y_g\), freeze just \(p\) in the gap; the error is at most \(2A_0y_g/X\). For \(Y>y_g\), freeze \(p,q\); by telescoping the error is at most \(A_0q^2/X+(GhE+Jsq)/Y\). If both \(X\) terms are less than \(p/4\), the frozen gap has \(|g-g_*|<p/2\), and \(g>p/2\). The corresponding \(N\) bounds are \((2GhT+2Js)y_g\) and \(q^2(GhT+Js)\); hence use ceilings
\[
 1+\left\lfloor \frac{2(2GhT+2Js)y_g}{p}\right\rfloor,\qquad
 1+\left\lfloor \frac{2q^2(GhT+Js)}{p}\right\rfloor.
\]
Use the first two table rows under the first ceiling. Under the second ceiling \(Y>y_g\), so if \(y_g\ge y_*\) no additional small-\(Y\) test is needed. All decisions are integer comparisons.

## Assertion

[The checker](verify_v2_eighteen_p19_adaptive.js) removes 35,269 further supports outright and leaves 21,922. The survivors comprise 7,844 positive branches, 5,945 bounded-negative-only supports, 4,399 late-negative-only supports, and 3,734 supports needing both negative branches. These counts are disjoint. Maximum \(b=130\), in 123 first-exponent rows. Run with Node.js 18+ and no arguments.
