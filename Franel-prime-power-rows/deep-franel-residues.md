# Quadratic discriminants and deeper odd-prime Franel residues

Work with the [cancelling-class setup](https://github.com/blakestone-x/math/blob/5ffdd2d4e7f28c256bb4df56d755ed526ac75ab1/Franel-prime-power-rows/cancelling-classes.md), \(p\ge5,\ 1\le a<p,\ P=p^q,\ r=e+(p-1)t\) with \(e\) even. Put
\[
 S(r)=\sum_{j=0}^{a-1}\binom{a-1}{j}^{\,r},\qquad
 L_q(r)=(1-arP)F_{aP-1}(r)/P
\]
on this \(p\)-adic exponent branch, with Teichmüller interpolation as in the [analytic tower](https://github.com/blakestone-x/math/blob/c779fe6e1c4b8885bbfd3237fb46c0156358fe55/Franel-prime-power-rows/analytic-tower.md). Let \(A_e,B_e\) be the cancelling coefficients from that setup. We address the previously unclassified *second* double residues and additional branches with \(A_e=B_e=0\).

## 1. An exact quadratic reduction for every level

Suppose \(S(e)\equiv0\bmod p\) and \(B_e\ne0\). Then on the entire exponent branch,
\[
 L_q/p=U_q(t)(t^2+b_qt+c_q),\qquad U_q\in\mathbb Z_p\langle t\rangle^\times .
 \tag{1}
\]
Define \(\Delta_q=b_q^2-4c_q\) and \(m_q=-b_q/2\). The exact valuation for positive integer exponents on the branch is
\[
 v_p(F_{aP-1}(r))=q+1+v_p\!\left((t-m_q)^2-\Delta_q/4\right). \tag{2}
\]
In particular \(\Delta_q=0\) gives one double root. For \(\Delta_q\ne0\), if its valuation is odd or its unit part is nonsquare, there are no roots and the last term in (2) is \(\min(2v_p(t-m_q),v_p(\Delta_q))\). Otherwise there are two distinct roots \(m_q\pm\sqrt{\Delta_q}/2\), and the corresponding two distances add to the last term in (2).

Indeed \(L_q/p\) has reduction of exact degree two by the cancelling theorem; restricted-series Weierstrass preparation gives (1) and \(U_q\) a unit. The correction \(1-arP\) and 4 are units, giving (2). In the nonsquare-unit case no cancellation is possible even at equal valuation after factoring out the common power of \(p\). Thus the square-class criterion is exact, not just a statement about a finite depth.

The coefficients \(b_q,c_q\) and \(\Delta_q\) change by zero modulo \(p^{3q+2}\) from level \(q\) to \(q+1\). This follows from the [cubic tower](https://github.com/blakestone-x/math/blob/4a4aa1a548d769ce248d79aa3d353400f0c481d7/Franel-prime-power-rows/cubic-tower.md) after dividing by \(p\). To see that monic preparation preserves this congruence, work modulo \(p^{3q+2}\), where the restricted series become polynomials over the residue ring. The ratio of the preparation units is a polynomial unit (it is a nonzero constant modulo \(p\)). Two monic quadratics that differ by such a unit multiple and are congruent as products must agree: divide the first by the second, and compare quotient 1 and the difference remainder with the other quotient and zero remainder. Monic division is unique over the residue ring. The same argument works at any modulus.

As soon as \(v_p(\Delta_q)<3q+2\), its nonzero square class, exact valuation, and number of roots are stable at every subsequent level, including the limit. If it has square class and \(v_p(\Delta_q)=2h\), the two roots can be matched at later levels with each change divisible by \(p^{3q+2-h}\): choose the matching unit square roots modulo \(p\), factor their difference by their sum, and use the center congruence. If \(\Delta_q\) vanishes to the available modulus, these tests alone do not determine its square class or establish an exact double root.

## 2. The first double-disc quadratic uses only the short anchor row

Assume the two linear residues in the cancelling theorem agree. Put \(\rho=1/a\), \(r=\rho+pz\), \(b_j=\binom{a-1}{j}\), and in \(\mathbb F_p\) write
\[
 \lambda=S'(\rho)/p,\quad \beta=S(\rho)/p^2,\quad
 A_j=b_j^e,\quad x_j=j-(a-1)/2,\quad
 \eta=p^{-1}\sum_{i=1}^{p-1}i^{-2}\pmod p .
\]
The collision condition is \(S(\rho)\equiv0\bmod p^2\), and \(\lambda=-B_e\ne0\). At every \(q\ge1\) the series \(L_q(\rho+pz)/p^3\) is integral with reduction
\[
 J(z)=-a\lambda z^2-a\beta z+\eta\sum_j A_jx_j^2. \tag{3}
\]
Here \(\beta\) can be calculated from \(S(e+(p-1)t_*)\bmod p^3\) using \(t_*\equiv(\rho-e)/(p-1)\bmod p^2\); no row of length \(ap\) is required for the quadratic. To prove (3), \(L_0=(1-ar)S(r)\) contributes the first two displayed terms by Taylor expansion. All higher terms of \(S(\rho+pz)\) are zero modulo \(p^3\) after keeping its linear term, since the logarithms of the principal units are in \(p\mathbb Z_p\). For the defect use [the stable first digit](https://github.com/blakestone-x/math/blob/4a4aa1a548d769ce248d79aa3d353400f0c481d7/Franel-prime-power-rows/cubic-defect-digit.md), remembering \(L_q=aD_{ap^q}\). At \(r=\rho\bmod p\) its centered-square coefficient in \(a\Phi\) is \(1\), the other terms multiply \(\sum_j A_j=0\bmod p\), and the \(p=5\) exceptional analytic term also has that zero factor. All later tower steps vanish modulo \(p^4\). This proves the constant term in (3). Finally \(\lambda=-B_e\) follows from \(\log\langle b_j\rangle/p\equiv-(b_j^{p-1}-1)/p\bmod p\). This also explains why the first dividing power really is \(p^3\) at every double residue, not just in individual examples.

If \(J\) has a double root \(d\bmod p\), the analytic series \(L_q(\rho+pz)/p^3\) is constant modulo \(p^2\) on \(z\equiv d\bmod p\), by Taylor expansion and the vanishing of the derivative. Hence a single literal row at \(q=1\) to modulus \(p^5\) can settle this entire *second double disc* whenever that constant divided by \(p\) is a unit. The cubic tower transfers this value to all levels, since the first omitted step is divisible by \(p^6\). Three new examples are:

| \(p,a,e\) | \(J(z)\) | double \(d\) | \(t_0\bmod p^2\) used for literal row | \(L_1(t_0)/p^4\bmod p\) |
|---|---|---:|---:|---:|
| \(31,27,2\) | \(26z^2\) | 0 | 134 | 24 |
| \(47,21,32\) | \(17z^2+4z+3\) | 22 | 1762 | 37 |
| \(227,214,4\) | \(81z^2\) | 0 | 13432 | 213 |

In each row the valuation on the whole original double residue is \(q+3\) if \(z\not\equiv d\bmod p\) and \(q+4\) if \(z\equiv d\bmod p\), for **every** \(q\ge1\). No roots lie there. The rest of the exponent branch has valuation \(q+1\) because its original degree-two reduction is nonzero. The literal evaluations use \(r=e+(p-1)t_0\), with \(r\equiv\rho+pd\bmod p^2\).

## 3. Six irregular classes not of the form \(a=p-1\)

If \(A_e=B_e=0\), the anchor quotient \(S(r)/p^2\bmod p\) is a polynomial \(Q(t)\) of degree at most two, seen by expanding each \((b_j^{p-1})^t\) to precision \(p^3\). Consequently
\[
 L_q/p^2\equiv (1-ae+at)Q(t)\pmod p\qquad(q\ge1).
\]
Whenever its roots are all simple, exact valuations are \(q+2\) plus the distance valuations to the distinct Hensel lifts, just as in the [Bernoulli-family examples](https://github.com/blakestone-x/math/blob/c779fe6e1c4b8885bbfd3237fb46c0156358fe55/Franel-prime-power-rows/analytic-tower.md). Here are six non-Bernoulli-family triples, giving the reduction \(Q\) and all simple root residues of the corrected quotient. The residues are in the \(t\)-coordinate.

| \(p,a,e\) | \(Q(t)\) | root residues |
|---|---|---|
| \(41,38,4\) | \(28t^2+9t+8\) | \(3,4,18\) |
| \(61,58,18\) | \(27t^2+40t+48\) | \(18,37,59\) |
| \(79,70,6\) | \(39t^2+59t+52\) | \(50\) |
| \(107,102,8\) | \(57t^2+80t+89\) | \(51\) |
| \(113,16,56\) | \(59t^2+80t+110\) | \(25,56,63\) |
| \(137,124,6\) | \(57t^2+13t+16\) | \(122\) |

The lifted roots at levels \(q+1,q\) in each fixed disc differ by a multiple of \(p^{3q+1}\), from the cubic tower after division by \(p^2\), since the divided difference on a simple-root disc is a unit.

The [certificate](verify_deep_franel_residues.py) reconstructs (3) from the anchor row and verifies it independently with three literal long-row values at each of the second-double examples. It also checks their \(p^5\) constants and the six irregular quadratics from literal anchor sums. These are explicit new strata, not an assertion that no exact double root or deeper singular branch can exist.
