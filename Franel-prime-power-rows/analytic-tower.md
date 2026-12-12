# A convergent tower of normalized Franel sums and irregular three-root classes

Let \(F_n(r)=\sum_{k=0}^n\binom nk^r\), \(p\ge5\) prime, \(1\le a<p\), and fix an even class \(r=e+(p-1)t\), \(0\le e<p-1\). For \(q\ge0\) put \(P=p^q\) and
\[
 L_q(t)=(1-arP)F_{aP-1}(r)/P .
\]
Initially these values are taken at nonnegative integer \(t\). All congruences below for the analytic continuations are coefficientwise in the ring of restricted power series \(\mathbb Z_p\langle t\rangle\).

**Tower theorem.** Each \(L_q\) extends to this ring and
\[
       L_q\equiv L_{q-1}\pmod{p^{q+2}}\qquad(q\ge1).
\]
In particular \(L_q\) converges to a restricted analytic \(L_\infty\) with \(L_\infty\equiv L_q\bmod p^{q+3}\) for every \(q\ge0\). This gives the third-order transfer \(F_{aP-1}(r)/P\equiv(1-ar)(1-arP)^{-1}F_{a-1}(r)\bmod p^3\) for \(q\ge1\). It also shows that the corrected fourth-order behavior at *every* positive level is determined by the single row \(ap-1\). No claim that the general rate is optimal.

## Proof

Within block \(jP+b\), \(0\le j<a,\ 0\le b<P\), put \(X_i=aP/(jP+i)\), \(U_b=\prod_{i=1}^{b}(1-X_i)\), \(E_i=1-jX_i/a\), and \(B_{q,j}=\binom{aP-1}{jP}\). All \(X_i\) lie in \(p\mathbb Z_p\); the \(B_{q,j}\) are units by Lucas' theorem. The binomial at \(jP+b\) is \((-1)^b B_{q,j}U_b\), so signs disappear for even exponents. Interpolate the anchor by \(B_{q,j}^e(B_{q,j}^{p-1})^t\). We may first interpolate the principal units \(U_b^z\) in a free variable \(z\) and then substitute \(z=r\).

Put \(H=P^{-1}\sum_{b=0}^{P-1}U_b^z\), \(f_z(X)=(1-(1-X)^z)/X\), and \(D_z(X)=(1-jX/a)f_z(X)-z\). Summation by parts, using \(iX_i/P=aE_i\), gives
\[
 H=U_{P-1}^z+a\sum_{i=1}^{P-1} U_{i-1}^z E_i f_z(X_i).
\]
Because \(\sum_{i=1}^{P-1}U_{i-1}^z=PH-U_{P-1}^z\), this becomes
\[
 W_{q,j}:=(1-azP)H=(1-az)U_{P-1}^z+
 a\sum_{i=1}^{P-1} U_{i-1}^zD_z(X_i). \tag{1}
\]
The right side is integral restricted analytic. The factor \(1-azP\) is an analytic unit for \(q\ge1\). At level zero use \(U_0=1,\ W_{0,j}=1-az\).

For \(s=1,\ldots,p-1\) and any integer \(h\),
\[
 \sum_s (ph+s)^{-1}\equiv0\pmod{p^2},\qquad
 \sum_s(ph+s)^{-2}\equiv0\pmod p.  \tag{2}
\]
Indeed the inverse-square sum is zero in \(\mathbb F_p\); pairing \(s,p-s\) then gives \(\sum 1/s=0\bmod p^2\), and translating by \(ph\) preserves this congruence.

Write \(D_z(X)=d_1X+d_2X^2+\cdots\); \(d_1,d_2\in\mathbb Z_p[z]\). At \(X\in p\mathbb Z_p\), discarded terms after degree two are coefficientwise divisible by \(p^3\): in \(f_z(X)\) use \(v_p(X^{k-1}/k!)\ge3\) for \(k\ge4\) and \(p\ge5\). At \(v_p(X)\ge q\ge2\), retaining only degree one gives error in \(p^{2q}\). The analogous unit-power expansions follow from \((1-X)^z=\sum_k\binom zk(-X)^k\); these series converge coefficientwise in the restricted ring.

For \(q=1\), (2) gives \(\sum X_i\equiv\sum X_i^2\equiv0\bmod p^3\). Consequently \(\sum_{h<i}X_hX_i=((\sum X_i)^2-\sum X_i^2)/2\equiv0\) over all pairs and \(U_{P-1}\equiv1\bmod p^3\). In (1) the sum reduces modulo \(p^3\) to \(d_1\sum_iX_i+d_2\sum_iX_i^2-zd_1\sum_{h<i}X_hX_i=0\). Thus \(W_{1,j}\equiv W_{0,j}\bmod p^3\).

For \(q\ge2\), the retained indices \(i=ph\) have exactly the \(X_h\) of level \(q-1\). Between consecutive retained positions, including the two end intervals, the new indices come in packets \(ph+s,\ 1\le s<p\). In each packet all new \(X_i\) have valuation \(q\) and by (2) their sum lies in \(p^{q+2}\). Their product of \(1-X_i\) is therefore \(1\bmod p^{q+2}\), since \(2q\ge q+2\). At retained positions the fine and coarse prefix products, and their \(z\)-powers, agree modulo \(p^{q+2}\). Within a new packet freeze the weight \(U_{i-1}^z\) at its value at the packet's start: the error is in \(p^q\), multiplied by \(D_z(X_i)\in p^q\). The packet sum in (1) is now a constant times \(d_1\sum X_i\), modulo \(p^{q+2}\), and vanishes. The endpoint products agree as well. Thus \(W_{q,j}\equiv W_{q-1,j}\bmod p^{q+2}\).

For the anchors the ratio \(B_{q,j}/B_{q-1,j}\) is
\(\prod_{1\le i\le jP,\ p\nmid i}(1+(a-j)P/i)\): apply the product formula to \(\binom{aP}{jP}\) and cancel common multiples of \(p\) and the common factor \((a-j)/a\). Equation (2) packet by packet gives ratio \(1\bmod p^{q+2}\) for \(q\ge2\); when \(q=1\), the vanishing inverse-square sum also kills the quadratic elementary symmetric term, giving \(1\bmod p^3\). Consequently the interpolated anchor changes by zero modulo \(p^{q+2}\). Summing the products of the interpolated anchors with \(W_{q,j}(r)\) proves the theorem. Completeness of the restricted ring gives the stated limit.

## Irregular three-root theorem

Take \(a=p-1\), \(0<e<p-1\) even. Write \(T(t)=F_{p-2}(e+(p-1)t)\) using the same interpolation. If \(T\in p^2\mathbb Z_p\langle t\rangle\), its quotient modulo \(p\) is a polynomial \(Q\) of degree at most two: the term with \(\binom tk\) contains \((b^{p-1}-1)^k\) for a unit anchor \(b\), so all terms \(k\ge3\) lie in \(p^3\). Integrality of \(T/p^2\) can itself be certified by testing \(t=0,1\), since \(T\bmod p^2\) is affine. In the tables below the condition is also implied by the Bernoulli irregularity criterion of the [previous batch](https://github.com/blakestone-x/math/blob/4b559540d3ab39c286a81c670f90f2ac847af621/Franel-prime-power-rows/bernoulli-and-double-residues.md).

In the equivalent coordinate \(r\in\mathbb Z_p\), suppose \(Q\) has precisely two distinct simple roots \(0,s\bmod p\) and \(s\ne-1\). The tower theorem gives \(L_q/p^2\equiv(1+r)Q\bmod p\) for all \(q\ge1\), so there are three simple roots in the residues \(0,-1,s\). The root in the first disc is exactly zero: at \(r=0\) the blocks equal one and the anchor weights are the Teichmüller \(e\)-th powers of their residues. These residues before raising to \(e\) are \(\binom{p-2}{j}\equiv(-1)^j(j+1)\pmod p\); as \(e\) is even their powers sum to zero exactly by the sum over the group of \((p-1)\)-st roots of unity. If \(\rho_q,\sigma_q\) denote the other two roots, then for every positive exponent in the indicated class
\[
 v_p(F_{(p-1)p^q-1}(r))
   =q+2+v_p(r)+v_p(r-\rho_q)+v_p(r-\sigma_q),
 \quad \rho_q\equiv-1,\ \sigma_q\equiv s\bmod p.
\]
Indeed on each of the three root discs the divided difference of \(L_q/p^2\) with its simple root is a unit; on other discs the series is a unit. The roots of \(L_\infty/p^2\) in the same discs differ from the corresponding level-\(q\) roots by multiples of \(p^{q+1}\), since the series coincide to that precision and each root is simple.

Here are nine concrete such classes. The middle triple gives \(T(0),T(1),T(2)\), each **after division by** \(p^2\) and reduction modulo \(p\), in the \(t\)-coordinate. It certifies the quadratic by interpolation. The last column is in the \(r\)-coordinate, not \(t\).

| \(p\) | \(e\) | three reduced values | \(s\) |
|---:|---:|---|---:|
|37|32|24, 5, 20|14|
|59|44|42, 53, 37|25|
|67|58|23, 1, 53|13|
|101|68|68, 21, 1|38|
|103|24|78, 25, 95|52|
|131|22|1, 79, 18|89|
|149|130|131, 29, 11|65|
|157|62|141, 104, 83|138|
|157|110|6, 8, 78|99|

## Three double-residue resolutions for every \(q\)

For the following three branches put \(G_q(t)=F_{ap^q-1}(e+(p-1)t)/p^{q+1}\), \(t=c+pu\). At \(q=1\), \(J_1(u)=G_1(c+pu)/p^2\) is integral with the quadratic reduction in the table. For clarity: \(G_1\) is integral by the third-order transfer because the anchor sum is zero modulo \(p\). Its reduced quadratic has a double root at \(c\) (check the two linear factors in the cited previous batch). Thus on substitution the linear coefficient is in \(p^2\); the integral Taylor coefficients of degree \(i\ge2\) acquire \(p^i\). The remaining constant is checked modulo \(p^2\). The quadratic reduction is therefore determined by literal values at \(u=0,1,2\).

Now \(L_q\equiv L_1\bmod p^4\) for all \(q\ge1\). After substitution and division by \(p^3\), this identifies the reductions of \(J_q=G_q(c+pu)/p^2\) and \(J_1\): both correction factors \(1-ar p^q\) and \(1-ar p\) are 1 modulo \(p\). Hence these conclusions hold at every level:

| \(p,a,e,c\) | \(J_q(u)\bmod p\) | outcome on this disc |
|---|---|---|
|7, 5, 2, 6| \(u^2+u+4\) | valuation of \(F\) exactly \(q+3\) |
|11, 7, 2, 5| \(10u^2+3u+3\) | valuation exactly \(q+3\) |
|13, 9, 2, 12| \(5u^2+u+7\) | two simple roots \(u\equiv1,4\bmod13\) |

In the third case the valuation is \(q+3\) off those two residue discs, and increases by the valuation of the distance to the unique lifted root in either disc. This upgrades the previous finite \(q=1,2,3\) examples; it does not classify *all* repeated or irregular branches.

[Independent literal row checker](verify_analytic_tower.js): 384 tower comparisons, 961 irregular-anchor residues, all 37 full-row residues at the first irregular prime, and 31 base-level double-disc tests. No Lean or independent external refereeing. Relevant earlier work includes [Shen–Cai](https://doi.org/10.7169/facm/1694) on fixed-exponent binomial sums and [Lengyel](https://www.mathstat.dal.ca/FQ/Papers1/55-5/Lengyel.pdf) on related alternating sums at unshifted rows. No priority claim is made.
