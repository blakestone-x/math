# One deep Franel profile per prime shell, and a near-linear all-depth count

For every sufficiently large \(Y\), across **all** \(Y\le p<2Y,\ 2\le a<p\), the following hold for any higher integer root \(m\ge2\) of any branch:

* At \(q\ge4\) all such roots have **the same rational number \(km/a\)**, if any exist, where \(k=a-2j\) is the odd last-tip displacement. In lowest terms this number is a lower continued-fraction convergent to \(\pi/2\).
* At \(q\ge6\) all such roots moreover have **the same ratio \(k/a\) and the same exponent \(m\)**. For each fixed prime \(p\) there is then at most **one triple \((a,q,m)\)** across all multipliers and all \(q\ge6\). Multiple branches at the same triple are not counted. The common-profile argument at \(q\ge7\) does not require any quantitative irrationality measure.

Consequently the number of exceptional parameter tuples \((a,p,q,m)\) (without the branch label) with \(a<p\le X\), \(q\ge2,\ m\ge2\), is \(O_\epsilon(X^{1+\epsilon})\); in particular so is the number of exceptional **pairs** \((a,p)\) in the unrestricted union of depths. Among multipliers \(a\le X\), only \(O(\sqrt X)\) can support any such root at any \(p>a,\ q\ge6\). Among **prime** multipliers \(a\le X\), at most \(O(\log X)\) can support one at any \(q\ge4\). These are upper bounds, not existence. Depth one is separate.

## Farey collapse of the product

Put \(\alpha=\pi/2,\ U=p^{q-1},\ t=k/a,\ x=\alpha/m,\ C(s)=-\log\cos s,\ D(s)=((1+s)\log(1+s)+(1-s)\log(1-s))/2\). The [Diophantine estimate](diophantine-sparsity.md) gives \(m^2>p,\ 0<t<x,\ m<2a\), and \(0<\lambda=m[C(x)-D(t)]<(9+\log U)/(aU)\). Define \(b(t)>0\) by \(C(b(t))=D(t)\), and let
\[
                    T(t)=\frac{\alpha\, t}{b(t)} .
\]
As \(t\to0^+\),
\[
 b(t)=t+t^5/90+O(t^7),\quad
 T(t)=\alpha(1-t^4/90+O(t^6)),\quad T'(t)=-\pi t^3/45+O(t^5).
\]
Indeed \(D(t)=t^2/2+t^4/12+t^6/30+O(t^8)\), while \(C(t)=t^2/2+t^4/12+t^6/45+O(t^8)\) by integrating the tangent expansion. These are convergent analytic series in a neighborhood of zero, and \(b(t)/t\) is analytic in \(t^2\) there by the implicit-function theorem after dividing the equation by \(t^2\), with nonzero derivative in \(b/t\) at 1. This justifies differentiating the remainders. In particular \(b(t)>t\) for small positive \(t\), uniformly applicable since \(t<\alpha/\sqrt Y\).

At a root \(x>b(t)\), and \(C(x)-C(b)\ge b(x-b)\) by \(\tan s\ge s\). Thus for \(A=km/a=mt\)
\[
 0<T(t)-A=\frac{\alpha t(x-b)}{xb}
       \le \frac{t\lambda}{b^2}\le \frac{\lambda}{t}
       <\frac{9+\log U}{kU}.                                      \tag{1}
\]
It follows that
\[
 0<\alpha-A\le (\alpha/90+o(1))t^4+(9+\log U)/U .
\]
At \(q\ge4,\ U\ge Y^3\); together with \(t<\alpha/m,\ m^2>Y\) this puts every \(A\) in the interval immediately below \(\alpha\) of length at most \((\alpha^5/90+o(1))/Y^2<1/(8Y^2)\). The constant comparison follows from \(\alpha<11/7\). Two distinct reduced rationals of denominator at most \(a<2Y\) differ by at least \(1/(4Y^2)\). Therefore all \(A\)'s in the shell coincide. For the common reduced fraction \(A=u/d\), the error is also less than \(1/(2d^2)\); Legendre's continued-fraction criterion makes it a convergent, and it is below \(\alpha\).

## Farey collapse of the last tip

All distinct positive \(t=k/a\) have separation at least \(1/(4Y^2)\) and are at least \(1/(2Y)\). Since \(-T'(t)\gg t^3\), two different tips have \(T\)-values differing by \(\gg Y^{-5}\). At \(q\ge7\), (1) demands all those \(T\)-values be within \(O((\log Y)/Y^6)\) of the same \(A\); hence the tip, and \(m=A/t\), are unique. This part uses no approximation bound on \(\pi\).

To include \(q=6\), use the [published bound \(\mu(\pi)<7.104\)](https://msp.org/moscow/2020/9-4/moscow-v9-n4-p06-s.pdf). As in [the earlier sparsity proof](diophantine-sparsity.md), \(\lvert\alpha-u/d\rvert\gg d^{-7.104}\), so \(d\gg Y^{2/7.104}\). Suppose distinct \(m_H>m_L\) occurred at this same \(A\), and write \(g_i=\gcd(u,m_i)\). Since \(\gcd(u,d)=1\), the reduced denominator of \(t_i=u/(d m_i)\) is \(d m_i/g_i\le a_i<2Y\). Thus \(g_i\ge d m_i/(2Y)\). As \({\rm lcm}(g_H,g_L)\mid u\) and \(\gcd(g_H,g_L)\mid(m_H-m_L)\),
\[
 m_H-m_L\ge g_Hg_L/u\gg d\,m_Hm_L/Y^2
\]
using \(u/d=A\asymp1\). Along the interval between the two tips one has \(-T'(t)\gg m_H^{-3}\), and their separation is \(A(m_H-m_L)/(m_Hm_L)\). It follows that
\[
       |T(t_H)-T(t_L)|\gg\frac{d}{Y^2m_H^3}\gg d/Y^5
\]
because \(m_H<2a_H<4Y\). On the other hand \(U\ge Y^5\) and (1) give \(O((\log Y)/Y^5)\), a contradiction. Thus all deep competitors in the prime shell share \(A,t,m\). This does not assume that any candidate attains a zero.

## Collapse across multipliers and depths at a fixed prime

Let \(n_0\) be the reduced denominator of the common \(t\); then \(n_0\mid a\) and \(n_0\ge1/t>m/\alpha\gg\sqrt Y\). With \(y=a p^{q-1}\), the sharp resonance of [the pair-count proof](pair-sparsity.md) becomes
\[
     \lambda y-\tfrac12\log(y/m)=C_0+O(Y^{-1/2})
\]
uniformly at every such root: \((ap)^{-1/2}+(\log p)/p=O(Y^{-1/2})\). This use does **not** claim an \(O(1/p)\) error when \(a\) is small. For any two admissible \(y\)'s, the entire log-interval between them has derivative of its left side with respect to \(\log y\) at least \(c\log Y\): at its lower admissible endpoint the derivative is \(\lambda y-1/2=C_0+\tfrac12\log(y/m)-1/2+O(Y^{-1/2})\), \(y/m>Y^5/2\), and the derivative increases thereafter. The ratio of the two \(y\)'s is consequently \(1+O(1/(\sqrt Y\log Y))\).

Fix \(p\). If two such depths differed, the \(y\) at the greater depth divided by the other would be at least \(p n_0/(2Y)\gg\sqrt Y\), impossible. At the same depth, the ratio of the \(y\)'s is the ratio of the \(a\)'s, so their absolute difference is \(O(\sqrt Y/\log Y)<n_0\), forcing equal multipliers since they are both multiples of \(n_0\). This proves the one-triple-per-prime assertion at \(q\ge6\).

The finitely many depths \(q=2,3,4,5\) each contribute \(O_\epsilon(X^{1+\epsilon})\) tuples without branch labels by the profile-counting proof of the fixed-depth pair theorem (it counts each \((a,k,m,p)\), not only each pair). The deeper union contributes at most one per sufficiently large prime. Bounded primes contribute finitely by the [explicit depth theorem](uniform-polynomial-depth.md). This proves the near-linear bound for the unrestricted union.

At \(q\ge6\), for each dyadic shell \(Y\) the number of possible \(a\le X\) is at most \(\min(X,2Y)/n_0=O(\min(X,Y)/\sqrt Y)\). The sum over \(Y\le X\), and separately over \(Y>X\), is \(O(\sqrt X)\) by geometric summation. At \(q\ge4\), a prime \(a\) must equal the reduced denominator of \(A\), since otherwise \(A\) would be an integer, contrary to its closeness to \(\alpha\). Hence there is at most one candidate prime multiplier per dyadic shell; \(p<m^2<4a^2\) leaves only \(O(\log X)\) shells at \(a\le X\). This proves the final two bounds. The [rational corollary](density-rational-corollaries.md) transfers the pair and multiplier counts to failures of the standard rational classification, up to finitely many denominator parameters. It does not count branch multiplicity.

[Exact arithmetic regression for slope separation](verify-deep-shell.cjs) / [output](deep-shell.out).