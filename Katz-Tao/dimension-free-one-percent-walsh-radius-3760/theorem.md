# A dimension-independent 1% radius for the binary Walsh entropy inequality

Let \(\nu\) be the uniform law on a finite Boolean cube, \(\mu=p\nu\), and \(|p-1|\le 1/100\) at every point. For any binary anchor (arbitrary dependence on the cube), set \(f(x)=2\Pr(\text{anchor}=1\mid x)-1\). For every family of distinct Walsh characters \(\chi\) and weights \(0\le w_\chi\le1\),
\[
 \sum_\chi w_\chi d(E_\mu[f\chi])-E_\mu d(f)\le 4D_2(\mu\Vert\nu),
 \qquad d(x)=1-H_2((1+x)/2).
\]
In fact the proof yields coefficient \(37/10\), by the same estimates (and the elementary numerics below). This supplies an explicit radius for original weighted binary K8 without requiring a uniform factor. It provides a concrete dimension-independent radius in place of an unquantified neighbourhood but not an unrestricted K8 inequality. The constants here are not sharp and should not be confused with the sharp asymptotic local coefficient \(9/7\) of the weighted family. Proof works for all distinct rows, not just the 149 rows of K8.

Put \(\psi=2\ln(2)d\), \(h=p-1\), \(\delta^2=E_\nu h^2\) and \(\varepsilon=1/100\). Taylor's theorem for \(2p\ln p\) and \(E_\nu h=0\) gives
\[
 2\ln(2)D_2(\mu\Vert\nu)\ge \delta^2/(1+\varepsilon).
\]
Write \(g=pf\), \(c=\max_\chi|\widehat g_\chi|\) over the full Walsh spectrum. Enlarge the sum to all characters with weights one, which suffices since \(\psi\ge0\). Throughout use \(\psi(x)=x^2+x^4/6+x^6/15+\cdots\), with positive coefficients and continuous endpoint values. For \(x^2\le1/4\),
\[
 \psi(x)/x^2\le 1+\tfrac{17}{90}x^2\le1+\tfrac{17}{360}
\]
using the geometric tail after the quartic. Likewise for \(x^2\le(1+\varepsilon)^2/2=10201/20000\), \(\psi(x)/x^2\le 1+x^2/4\), since \(1/6+[x^2/15(1-x^2)]\le1/4\) there.

## Small largest coefficient: c ≤ 1/2

Set \(q=E_\mu f^2\), \(Q=E_\nu g^2\le(1+\varepsilon)q\). If \(q\ge 9/25\), the row sum is at most \((1+17/360)Q\), while the conditional term is at least \(q+q^2/6\) by Jensen. This gives nonpositive excess because \((1+17/360)(1+\varepsilon)<1+(9/25)/6\).

Otherwise let \(\phi(x)=\psi(\sqrt x)\) for \(x\in[0,1/4]\), extended to \(x\ge1/4\) by its quadratic tangent with constant second derivative \(1/3\). It is \(C^1\), strongly convex with modulus \(1/3\), agrees with the exact function at row squares and is no larger than it on \([0,1]\) because the exact second derivative is at least \(1/3\). As a convex function vanishing at zero, it is superadditive on nonnegative arguments, hence the row sum is at most \(\phi(Q)\). On \([0,\max(q,Q)]\) its derivative is at most \(L=7/6\): at \(1/4\) the derivative is \(\ln 3<11/10\), and the continued derivative increases by at most \(((1+\varepsilon)9/25-1/4)/3\). The strict log bound follows from the degree-five Taylor lower bound for \(e^{11/10}\).

If \(Q\le q\), Jensen gives nonpositive excess. Otherwise write \(U=\operatorname{Var}_\mu(f^2)\); the conditional term is at least \(\phi(q)+U/6\), and
\[
 Q-q=E_\mu(h f^2)\le q\delta^2+\delta\sqrt{(1+\varepsilon)U},
\]
using \(E_\mu h=\delta^2\), \(E_\mu h^2\le(1+\varepsilon)\delta^2\). Optimizing the resulting linear–quadratic bound in \(\sqrt U\) bounds the excess by \([Lq+(3/2)(1+\varepsilon)L^2]\delta^2< (5/2)\delta^2\).

## Large largest coefficient: c ≥ 1/2

Multiply \(f\) by a signed largest character; this permutes the biases up to signs without changing the full row deficit or conditional term. Thus \(E_\mu f=c\ge0\). Put \(t=c^2\), \(V=\operatorname{Var}_\mu(f)\), and \(a=201/200\ge\sqrt{1+\varepsilon}\). After canceling the largest row \(\psi(c)\), the conditional term costs at least \((1+t/3+t^2/5)V\): use Jensen on \(f^2\) for its second and third moments, and for all higher powers merely use Jensen on \(f\). Indeed the quartic difference is at least \(2tV\) and the sextic difference at least \(3t^2 V\). Parseval bounds the remaining row energy by
\[
 T=\sum_{\chi\ne1}\widehat g_\chi^2
   = E_\nu(g-c)^2
   \le (a\sqrt V+c\delta)^2
\]
from \(g-c=p(f-c)+ch\). Every other row squared is at most \(t\) and at most \((1+\varepsilon)^2/2\), the latter since the remaining row and the largest one are both included in \(E_\nu g^2\le(1+\varepsilon)^2\). Thus the row sum after cancellation is at most \(kT\), where \(k=1+\min(t,T)/4\).

If \(V/t\le1/12\), then \(T\le t(a/\sqrt{12}+\varepsilon)^2<t/10\) and \(k\le1+t/40\). The excess is at most
\[
 kt\delta^2+2kac\delta\sqrt V-
       [1+t/3+t^2/5-k(1+\varepsilon)]V .
\]
The actual Parseval estimate has \(\sqrt{1+\varepsilon}\) in place of \(a\); use that exact value for both the cross and squared-variance terms in this optimization. The bracket is at least \(t(67/250+t/5)\): use \(t\ge1/4\), so \(\varepsilon/t\le 1/25\). Optimizing over \(\sqrt V\) gives at most \(\delta^2 B(t)\) where
\[
 B(t)=\tfrac{41}{40}t+\frac{(41/40)^2(101/100)}{67/250+t/5}.
\]
This convex function on \([1/4,1]\) is less than \(18/5\) at both endpoints, so the same holds throughout.

If \(V/t\ge1/12\), put \(x=\sqrt{V/t}\) and \(J=a+\varepsilon/x\). Then \(T\le VJ^2\), and the excess divided by \(V\) is at most
\[
 J^2-1+t\!\left[\tfrac{J^2}{4}\min(1,(ax+\varepsilon)^2)-\tfrac13\right]-t^2/5.
\]
On \(x\ge1/\sqrt{12}>36/125\), \(J^2<4/3\); the expression is therefore decreasing in \(t\), and at \(t=1/4\) it is at most zero provided
\[
 J^2[1+\min(1,(ax+\varepsilon)^2)/16]\le263/240.
\]
Before the cutoff \(x_0=(1-\varepsilon)/a=66/67\), the expression on the left is convex in \(x\): it is a sum with positive coefficients of \(x^2,x,1,x^{-1},x^{-2}\), by expanding \(J^2+(ax+\varepsilon)^4/(16x^2)\). Check its rational values at \(36/125\) and \(66/67\); both are strictly below \(263/240\). After the cutoff it is \(17J^2/16\), decreasing. This proves a nonpositive excess in this last case.

In all cases the excess measured in scaled entropy units is at most \((18/5)\delta^2\), which is at most \((18/5)(101/100)\,2\ln(2)D_2 < (37/10)\,2\ln(2)D_2\) for positive deficiency. For zero deficiency the same inequality is non-strict. Dividing by \(2\ln 2\) gives the claim. All constants are rational apart from the simple log bound above.

Exact rational guards to reproduce, with \(a=201/200\), \(e=1/100\):
- \(1/6+(10201/20000)/(15(1-10201/20000))<1/4\).
- \((1+17/360)(1+e)<1+9/150\).
- \(11/10+((1+e)9/25-1/4)/3<7/6\).
- \((7/6)(9/25)+(3/2)(1+e)(7/6)^2<5/2\).
- \((a(29/100)+e)^2<1/10\) and \((29/100)^2>1/12\).
- \(1/3-(1+e)/40-4e>67/250\).
- \(B(1/4),B(1)<18/5\).
- \(36/125<1/\sqrt{12}\), directly by squaring; and \([a+e/(36/125)]^2<4/3\).
- For \(x=36/125,66/67\), \( (a+e/x)^2[1+(a x+e)^2/16]<263/240\).
- \((18/5)(1+e)<37/10<4\).

The original binary K8 rows are specified in [3690](https://github.com/blakestone-x/math/blob/ce76c82ce39b4ca34fdd9854c8641cf19b7a06fa/Katz-Tao/sharp-cubical-entropy-k8-3690/theorem.md). See [3757](https://github.com/blakestone-x/math/blob/ad7ec6a71d2ae03a32590976421d39f30e965597/Katz-Tao/binary-k8-sharp-local-coefficient-3757/theorem.md) for the distinct sharp asymptotic statement. No priority or external verification is asserted.
