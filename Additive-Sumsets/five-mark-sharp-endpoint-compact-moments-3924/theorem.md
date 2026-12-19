# Sharp five-mark toric generator moments with arbitrary interior clustering

December 19, 2026 UTC. Independently internally audited.

For uniformly sampled primitive \(0<p_1<p_2<p_3<b\), set \(W=(p_1,p_2,p_3)/b\) and let \(G_b\) count the minimal homogeneous binomial generators. Fix \(0<\eta<1/2\) and write \(K_\eta=\{w_1\ge\eta,\ 1-w_3\ge\eta\}\). Then for all \(0<q<2\) the restricted moments \(\mathbb E[G_b^q{\bf1}_{W\in K_\eta}]\) converge through all integer degrees to the corresponding Haar-and-weight moments. For \(q\ge2\) they tend to infinity. The three interior marks may approach each other at arbitrary rates. The margin \(\eta\) remains fixed.

For support pairs other than the two true endpoints, use [3923](../five-mark-sharp-moments-compact-arithmetic-3923/theorem.md): their alternate pivots always have gap \(\gg_\eta b\) without an active-span condition. Only the remaining support \(A=\{0,b\}\) needs a new estimate. We use the original modulus \(b\), with no lower bound on the interior span beyond distinctness. The joint limit and quantitative total variation are inherited from the earlier series, which builds on the [effective equidistribution theorem of El-Baz, Huang, and Lee](https://ems.press/journals/jems/articles/5573286).

Use the support antichain and plane coset bound of the companion proofs. In a dyadic original lattice shape shell write \(X=b^{1/3}R\), \(U\asymp b/X\); pick shortest dual of exact order \(\ell=b/g\) with numerator \(a'\), \(\|a'\|\asymp U/g\), and \(P=(p_1,p_2,p_3)\equiv h a'\pmod\ell\), \(h\) unit. A nonzero plane relation \(c\in L_b\cap a'^\perp\) with weakly same-sign endpoint coordinates (both zero allowed) bounds the chosen group by \(O_\eta(1+X\|c\|/U)\). On span dyadic width \(s\) (actual span between \(s/2\) and \(s\), with bounded bins included), write \(\delta=s/b\ll1\), \(D_0=\|\operatorname{proj}_{a'^\perp}{\bf1}\|\).

## Wide angle

If \(D_0\ge C_\eta\delta\), the projection of \({\bf1}\) into the plane defines a fixed aperture cone on which \(P/b\) and \({\bf1}-P/b\) both pair positively: each is its corresponding coefficient \(\ge\eta\) times \({\bf1}\), plus a discrepancy \(O(\delta)\). Choose \(c=g\) times a vector in that cone of length \(O(\lambda_2(a''^\perp\cap\mathbb Z^3))\), by rounding, where \(a'=j a''\) with primitive \(a''\). Among integer primitive normals of norm comparable to \(H\), the total of these last minima to power \(q<2\) is \(O_q(H^{3+q/2})\). To verify it, count shortest directions \(v\) of length at most \(L\le\sqrt H\) and normals perpendicular to them. There are \(O(H^2L^2+HL^3)\ll H^2L^2\) such pairs by the lattice plane count at determinant \(\|v\|\) (primitive \(v\)); use Minkowski \(\lambda_2\ll H/\lambda_1\) and dyadic summation. For \(\lambda_1>\sqrt H\) the same conclusion is pointwise. Numerators \(a'\) at order \(\ell\) support at most \(O(bg^2)\) original triples each, and summing \(\sum j^{-3-q/2}<\infty\) gives shell \(q\)-moment \(O_{\eta,q,\varepsilon}(b^\varepsilon R^{3q/2-3})\) exactly as in the companion active–active proof.

## Narrow angle: common rectangle and exact zero

Suppose \(D_0<C_\eta\delta\). In the arithmetic lattice
\(\Gamma_h=\{(x,y)\in\mathbb Z^2:y\equiv hx\pmod\ell\}\), take \(T_i=(a'_i-a'_3,p_i-p_3)\) for \(i=1,2\), and \(r=(a'_3,p_3)\). The first two points lie in a rectangle of widths \(O_\eta(\delta U/g)\) and \(O(s)\), since the transverse component of \(a'\) to \({\bf1}\) is \(O_\eta(\delta U/g)\). The box-to-covolume ratio is \(O_\eta(U\delta^2)\). The point \(r\) lies in the full rectangle of widths \(O(U/g),O(b)\).

If \(\det(T_1,T_2)=0\), the tangent \(c=g(a'\times{\bf1})\) kills both endpoint coordinates, provided it is nonzero. Otherwise \(c=(a'\times P)/\ell\) works (it is integral by congruences, nonzero by distinct marks, and exactly orthogonal to \({\bf1},P\)). Both have length \(O_\eta(\delta U)\). To price this case, reflect both \(T_i\) to positive ordinates. If their common ray is nonvertical, write its primitive lattice generator \((x_0,y_0)\) with \(x_0\ne0,y_0>0\). The product of the two numbers of point choices is at most \(O_\eta((\delta U/g)s/(|x_0|y_0))\). For such a generator there are at most \(f=\gcd(x_0,\ell)\) unit multipliers, with \(f\mid y_0\). Summing by \(f\) and the two harmonic series gives \(O_{\eta,\varepsilon}(b^\varepsilon\delta^2 U b/g)\) pairs and multiplier choices. For each \(h\), the full rectangle has \(O(U)\) possibilities for \(r\) by \(O(U/g)\) numerator choices each with \(O(g)\) lifts. Thus raw probability is \(O_{\eta,\varepsilon}(b^\varepsilon\delta^2 U^2/(g b^2))\). A vertical ray gives at most \(O(\ell (s/\ell)^2)\) pairs and multipliers, and with \(r\) factor \(U\) gives raw probability \(O(\delta^2 g U/b^2)\le O(\delta^2 U^2/b^2)\), since \(g\ll U\) for a nonzero numerator. A horizontal ray cannot have positive ordinates. Using the coset bound and \(1+X\delta\ll 1+X\), the non-additive part of the shell is at most
\[
 O_{\eta,q,\varepsilon}(b^\varepsilon\delta^{q+2}X^q U^2/b^2)
 \ll_{\eta,q,\varepsilon} b^\varepsilon R^{3q/2-3}
\]
because \(q<2\), \(U\) is bounded below, and \(X^q U^{3-q/2}/b^2\asymp R^{3q/2-3}\). The additive \(1\) is covered by the ordinary shape probability \(O(R^{-3})\).

## Narrow angle, nonzero determinant: endpoint congruence lattice

Write \(N=\mathbb ZT_1+\mathbb ZT_2\subset\Gamma_h\), \(Q=\Gamma_h/N\) and \(t=|Q|\). Put \(B=C_\eta U\delta^2\) with the fixed large constant covering all boxes; then \(1\le t\le B\). The pair of endpoint data \((S,B')\in\mathbb Z^2\), \(S=\sum z_i,\ B'=P\cdot z/b\), lifts to a unique integral vector on \(a'^\perp\cap L_b\) precisely when
\[
 r S - z_0 B'=0\text{ in }Q,\qquad z_0=(0,b).
\]
Indeed \(rS+T_1z_1+T_2z_2=(0,bB')\) and then \(z_3=S-z_1-z_2\). The endpoint coordinates of the lift are \((-(S-B'),-B')\). Write \(K(r)\) for this index-\(\le t\) lattice in \(\mathbb Z^2\). Round a target strictly inside \(0<B'<S\) to find a nonzero vector of \(K(r)\) in the endpoint same-sign cone, of length \(O(\lambda_2(K(r)))\). Cramer's rule on the two columns \(T_1,T_2\), whose determinant has absolute value \(t\ell\), gives
\[
 \|c\|\ll_\eta (\delta U/t)\lambda_2(K(r)).
\]
Indeed the \(x\) entries of \(T_i\) are \(O_\eta(\delta U/g)\), their \(y\) entries \(O(s)\), and the right-hand side is bounded coordinatewise by \(O((U/g)\|(S,B')\|)\) and \(O(b\|(S,B')\|)\). The third coordinate \(S-z_1-z_2\) obeys the same bound since \(t\ll\delta^2 U\).

Let \(D=[Q:\langle z_0\rangle]\). If \(d=\gcd(a'_1-a'_3,a'_2-a'_3)>0\), then \(D\le gd\). To see this, the class of \((0,\ell)\) has quotient of order \(d\): the map sending \((x,y)\in\Gamma_h\) to its first coordinate identifies its quotient by \((0,\ell)\) with \(\mathbb Z\), and the two generators have first-coordinate gcd \(d\). Replacing the cyclic generator by its \(g\)-fold multiple increases the index by at most \(g\). Here \(d>0\) follows from nonzero determinant.

For uniform \(r\in Q\), the following elementary primitive-free direction bound holds:
\[
 \mathbb P[\lambda_2(K(r))>L]\ll t/L^2+D/L\quad(L\ge1),
 \qquad \mathbb E\lambda_2(K(r))^q\ll_q t^{q/2}+D t^{q-1}\quad(1<q<2).
\]
To prove the tail, by transference a large last minimum forces a short nonzero dual modulo \(\mathbb Z^2\) (for bounded \(L\) the displayed probability bound may simply exceed one). The dual characters modulo \(\mathbb Z^2\) are represented by pairs \((\chi(r),-\chi(z_0))\) for \(\chi\in\widehat Q\); a character on the image of \(\mathbb Z^2\) extends to the finite group \(Q\). For a fixed \(\chi\) of order \(e\), its evaluation on uniform \(r\) is uniform on \(e\)-th roots of unity written additively. A nonzero first coordinate of size \(O(1/L)\) has probability \(O(1/L)\), independently of \(e\). There are \(O(t/L+D)\) characters with small second coordinate (including zero), since restriction to \(\langle z_0\rangle\) has fibers of size \(D\). If the first coordinate is zero and the second small but nonzero, there are \(O(t/L)\) such candidate characters, and each has order \(e\gg L\), so probability of its first coordinate zero is \(1/e=O(1/L)\). These two cases give the stated tail; pairs with both coordinates zero are never counted. The lattice contains \(t\mathbb Z^2\), so its last minimum is at most \(t\); integrate the bound only for \(L\ge\sqrt t\) and bound smaller \(L\) trivially. This proves the moment inequality.

Each residue of \(r\) modulo \(N\) has \(O_\eta(U/t)\) physical lifts in the full rectangular box: use fundamental parallelogram cells generated by \(T_1,T_2\), contained in a bounded dilate of their narrow box, and enlarge the full rectangle by those cells. The area-to-determinant ratio is \(O_\eta((U/g)b/(t\ell))\). Consequently the sum of \(\|c\|^q\) per \(h,T_1,T_2\), over possible \(r\), is
\[
 O_{\eta,q}\!\left(U(\delta U)^q(t^{-q/2}+D/t)\right).
\]

## Determinant pair sums in the narrow rectangle

For pairs \(T_1,T_2\) of lattice points in the narrow rectangle with \(t=|\det(T_1,T_2)|/\ell\ne0\),
\[
 \sum t^{-\sigma}\ll_{\eta,\sigma} B^{2-\sigma}\quad(0<\sigma<1),
 \qquad \sum d/t\ll_\eta B\log^2(2B).
\]
For the first bound, rescale the rectangle to bounded aspect ratio, then take a reduced basis of the scaled lattice. Since the box contains two independent vectors, both successive minima in that norm are bounded above by a dimensional constant. Basis coefficient bounds for points in the box are \(O(m),O(n)\) with \(m\ge n\ge1\) and \(mn\ll_\eta B\): take \(m,n\) comparable to the reciprocals of the two basis lengths, rounded up to at least one; reduced basis angle is bounded below and its product of lengths is comparable to the scaled covolume. The index \(t\) is the absolute determinant of the two coefficient rows. Fix the short-width row \(Y=(y_1,y_2)\ne(0,0)\) with \(H=\max(|y_1|,|y_2|)\), \(e=\gcd(y_1,y_2)\). For each nonzero determinant \(k\) obtained by varying the long-width row \(X=(x_1,x_2)\), \(e\mid k\), \(|k|\ll mH\), and there are at most \(O(me/H)\) representations (the solutions form an affine progression with max-coordinate step \(H/e\), and \(H\ll m\)). Thus at \(0<\sigma<1\) the sum for this row is \(O_\sigma(m^{2-\sigma}H^{-\sigma})\), and at \(\sigma=1\) it is \(O(m H^{-1}\log(2mH))\). Summing over rows gives \(O_\sigma((mn)^{2-\sigma})\) and \(O(mn\log(2mn))\) respectively.

For the second claimed bound expand \(d=\sum_{f\mid d}\varphi(f)\). The lattice \(\Gamma_h\) restricted to first coordinate divisible by \(f\) is of index \(f\) in \(\Gamma_h\), since its first-coordinate projection is all of \(\mathbb Z\). Its rectangle volume ratio is \(O(B/f)\), and normalized determinants inside are \(t/f\). If it contains no independent pair then it contributes zero; otherwise the preceding \(\sigma=1\) argument bounds \(\sum_{f\mid d} t^{-1}\) with \(f\) fixed by \(O((B/f^2)\log(2B))\), summed over these pairs. Finally \(f\le t\le B\), because it divides their determinant in lattice coordinates. Sum over \(f\) with \(\varphi(f)\le f\), proving the claim (all sums can be interpreted with bounded integer cutoffs if constants in \(B\) change).

## Summation and restricted moment convergence

Use the two determinant bounds with \(\sigma=q/2\) and \(D\le gd\). Sum the positive-direction estimates over at most \(\ell\) multipliers and divide by \(\gg b^3\) primitive ordered triples. The resulting contribution to the direction \(q\)-moment per exact order and norm/span bin is bounded by
\[
 O_{\eta,q}\!\left(\frac{\ell U(\delta U)^q}{b^3}
 \big[B^{2-q/2}+gB\log^2(2B)\big]\right)
 \ll_{\eta,q} \frac{\delta^4 U^{3+q/2}}{b^2}\log^2(2B),
\]
because \(\ell=b/g\), \(B=C_\eta U\delta^2\ge1\) and \(B^{q/2-1}\le1\). Multiplying by \((X/U)^q\) for the antichain coset count and including the additive one gives \(O_{\eta,q,\varepsilon}(b^\varepsilon R^{3q/2-3})\) after divisor and dyadic span losses. Together the wide, narrow zero, and narrow nonzero estimates cover all active span widths in the endpoint compact window.

Finish as in the companion compact theorem: for \(R\ge b^\epsilon\), absorb the divisor loss and sum the decaying dyadic \(R\) powers; on \(R<b^\epsilon\), use the endpoint guard \(G_b\ll_\eta R^3\) and quantitative total variation to compare the capped generator count to the full sharp finite Haar moment, for sufficiently small fixed \(\epsilon\). These bounds apply to each support group before adding them, even when different groups use different projected lattices. Uniform integrability at \(q<2\) follows by first using an exponent strictly larger but below two. Joint bounded truncation gives restricted convergence, with the endpoint-window boundary of Haar probability zero. Restricted divergence at \(q\ge2\) on positive-measure windows follows from the fixed-weight sharp Haar threshold and truncated convergence, with no arithmetic upper estimate needed. No statement is made about endpoint weights tending to 0 or 1.


## Reproduction and audit

Run `node check.cjs`. The illustrative integer checker replays 7,290 quotient charts, 1,232,010 quotient congruences, 406,894 physical lifts and 10,530 index-dividing determinant checks. An independent cold audit also replayed 45,360 charts and 680,400 lift identities. These computations supplement, not replace, the analytic moment and truncation arguments. This is not a claim of external peer review or a priority claim.
