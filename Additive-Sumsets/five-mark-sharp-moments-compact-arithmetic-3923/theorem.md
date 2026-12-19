# Sharp finite-degree five-mark moments on compact weight windows

December 19, 2026 UTC. Independently internally audited.

Consider primitive \(0<p_1<p_2<p_3<b\), normalized interior weights \(W=(p_1,p_2,p_3)/b\), and let \(G_b\) be the number of minimal homogeneous binomial generators. Fix \(\eta>0\), and write
\[
\mathcal K_\eta=\{w_1\ge\eta,\quad 1-w_3\ge\eta,\quad w_3-w_1\ge\eta\}.
\]
Then for every \(0<q<2\),
\[
 \mathbb E[G_b^q\,{\bf1}_{W\in\mathcal K_\eta}]
 \longrightarrow
 \mathbb E[G^q\,{\bf1}_{W\in\mathcal K_\eta}]
\]
through all integer degrees, with the Haar-and-weight model \(G\) of [3835]. In particular compact windows separated by all successive gaps satisfy this assertion, but interior marks may be arbitrarily close in the stated larger class. At \(q\ge2\) the restricted moments tend to infinity whenever \(\mathcal K_\eta\) has positive Lebesgue measure: the fixed-weight Haar law has infinite moment at and above two by [3906](../five-mark-sharp-haar-moments-3906/theorem.md). Thus the compact-window threshold is exactly two. No assertion is made about the untruncated full-weight arithmetic moments near two.

## Support antichains in alternate pivot coordinates

Use the disconnected fiber graph, spanning tree and selected edge representatives as in [3896](../higher-mark-multiple-endpoint-cluster-bounds-3896/theorem.md). Group signed differences by oriented disjoint supports \((A,B)\), with \(|A|\le|B|\). First representatives of a fixed group form a strict antichain under componentwise order: if \(x<x'\) then \(x'-x+y\), with \(y\) the opposing first-edge representative, connects the second pair via shared variables in both supports, while equality identifies a unique fiber and component pair, hence the same tree edge. In particular, groups with singleton \(A\) contribute at most one. Below \(|A|=2\).

For each such \(A\), choose two distinct weight positions \(i,j\) in its complementary three positions, with gap \(n=p_j-p_i>0\). If \(A\) comprises two active positions, choose the two true endpoints so \(n=b\). If \(A\) contains exactly one true endpoint, choose the other true endpoint and (say) the smaller-index remaining active mark; then \(\eta b\le n\le b\). If \(A\) is the two true endpoints, choose \(p_1,p_3\), and again \(\eta b\le n\le b\) on \(\mathcal K_\eta\). All choices can be fixed by support type, independently of fiber and lattice geometry.

Project the full relation vectors onto the three surviving exponent coordinates, which include both coordinates in \(A\). Eliminating pivots in the two degree constraints gives the index-\(n\) integer congruence lattice \(L=\{z\in\mathbb Z^3:C\cdot z\equiv0\pmod n\}\) with coefficients \(C_r=p_r-p_i\) at each surviving position. The lift adds two rational linear functions, with coefficients \(O_\eta(1)\); the bijection onto integral full relation vectors follows from the congruence and the two equations. The congruence kernel is primitive of index \(n\), since a divisor of all \(C_r,n\) divides every difference of two full marks, and hence all five positions (0 is a position). Put \(R=\max(1,\lambda_3(n^{-1/3}L))\), \(X=n^{1/3}R\), and \(U\asymp n/X\) with constants accounting for dyadic shells and transference.

The candidate differences in any group lie in an \(O_\eta(X)\) projected ball. In fact full lift rounding has coordinate error \(O_\eta(X)\) by the lift norm. Use the true endpoint balancing argument of [3889](../higher-mark-shrinking-endpoint-windows-3889/theorem.md) at an interior fat coordinate: all interior marks are separated from true endpoints by \(\eta\), so giving positive clearance to other coordinates consumes \(O_\eta(X)\) from this one fat coordinate plus supplemented masses at true endpoints. If fat coordinates are the two true endpoints, two-pivot correction between them costs \(O_\eta(X)\). Either produces a strictly positive monomial if height exceeds \(C_\eta X\), contradicting disconnection. This argument uses full-lattice rounding transformed by the bounded lift; its validity does not require the original endpoint-elimination coordinates. The usual successive-minimum point guard in this normalized ball gives \(O_\eta(R^3)\) candidate differences.

Choose a primitive shortest dual vector of \(n^{-1/3}L\), with exact-order representation \(n^{1/3} a'/\ell\), \(\ell\mid n,\ g=n/\ell\), \(C\equiv h a'\pmod\ell\) for a unit multiplier \(h\) and \(\|a'\|\asymp U/g\). Set \(M=L\cap a'^\perp\). The plane determinant is \(\det M=n\|a'\|/\ell\asymp U\), and only \(O_\eta(1)\) affine layers meet the ball, by the integrality of \(a'\cdot z/\ell\) and spacing comparable to \(X\). For any nonzero \(c\in M\) with nonnegative \(A\)-coordinates (both zero are allowed), divide by its content in \(M\) to primitive. Differences of the group in a fixed layer contain at most one member per coset of \(\mathbb Z c\), since their \(A\)-coordinates would otherwise be comparable. The count for the group is therefore \(O_\eta(1+X\|c\|/U)\).

## Average of a positive direction over integer dual numerators

Write \(a'=s a''\) with \(a''\) primitive in \(\mathbb Z^3\). Put \(D=U/(gs)\), comparable to the size of \(a''\); only \(D\gg1\) up to constants matters. Let \(k\) denote the survivor not in \(A\), and \(t=|a''_k|\). If \(t=0\), use \(c=g e_k\) (zero \(A\)-coordinates). Otherwise the integer plane projects onto the index-\(t\) two-coordinate congruence lattice \(\{(x,y):a''_i x+a''_j y\equiv0\pmod t\}\), of index \(t\) by primitivity. (Here subscripts \(i,j\) in this sentence refer to the two \(A\)-coordinates.) Round a suitably large positive target in two independent successive-minimum vectors to obtain a positive pair of length \(O(\lambda_2)\), where \(\lambda_2\) is the last minimum of this planar congruence lattice. Lift into \(a''^\perp\), costing at most \(O(D/t)\) in norm, and multiply by \(g\) to make it a relation modulo \(n\). Thus \(\|c\|\ll g(D/t)\lambda_2\).

For primitive residue pairs modulo \(t\), one has \(\mathbb E\lambda_2^q\ll_q t^{q/2}\) for \(0<q<2\): transference reduces the normalized tail to the count of short dual numerators at each exact order \(e\mid t\); there are \(O(e^2/(r^2 t))\) candidates for normalized dual norm \(O(1/r)\), each supported on a fraction at most \(\varphi(e)/J_2(e)\) of primitive residue pairs. Here \(J_2(e)\gg e^2\), reduction of primitive pairs to a divisor modulus is uniform by CRT, and \(\sum_{e\mid t}\varphi(e)=t\). Small candidate boxes with no nonzero integer numerator contribute zero and order-one cases obey the same bound when present. The normalized tail is \(O(r^{-2})\), giving the moment statement. In the containing box of size \(D\), the two coefficients besides the \(k\)-th have at most \(O((D/t)^2)\) lifts per residue pair, since \(t\ll D\). Hence summing over primitive \(a''\) and both signs of \(a''_k\),
\[
 \sum_{\|a''\|\ll D}\|c\|^q
 \ll_q g^q\left[D^{q+2}\sum_{1\le t\ll D}t^{-q/2}+D^2\right]
 \ll_q g^q D^{3+q/2}.
\]
The sum here bounds normals comparable to \(D\), and constructing \(c\) for additional primitives in the containing box only enlarges it.

## Mark counting and summation

If the eliminated pivots are both true endpoints, then \(n=b\) and there are \(O(bg^2)\) original triples per numerator and exact order: at most \(\ell\) multipliers and \(g^3\) lifts. Divide by the \(\gg b^3\) total primitive ordered triples. For each other support type fix the gap \(n\) first. There are two remaining independent integer choices within intervals of length \(O(b)\). If one pivot is a true endpoint then its active partner is fixed by the gap and the surviving true endpoint coefficient is congruent to \(\pm b\) modulo every divisor of \(n\). If both pivots are interior then the survivor coefficients at \(0,b\) differ by \(b\); independent free choices may be the lower pivot and the third active mark, or equivalently, via an integer unimodular triangular change, the coefficients at \(0\) and at that third mark. In both cases the two free coefficients have \(O_\eta(g^2)\) lifts per residue pair mod \(\ell\), since \(b/\ell\ll_\eta g\). The fixed congruence relation between coefficients, with right-hand side \(\pm b\), forces \(h\) to solve one congruence \(h F(a')\equiv\pm b\pmod\ell\), where \(F\) is the relevant coefficient or difference. This has at most \(\gcd(\ell,b)\le\gcd(n,b)\) solutions: a nonempty solution set has at most \(\gcd(F(a'),\ell)\) elements, and that gcd divides \(b\). Thus the physical sample count per numerator and gap is \(O_\eta(\gcd(n,b)g^2)\). It is valid to drop the strict weight ordering, endpoint window or primitive conditions when imposing this upper count; each true physical sample still uses the actual primitive projected lattice.

For a fixed dyadic \(R\)-shell and \(n\asymp_\eta b\), the bound \(1+X\|c\|/U\) can be charged for every chosen shortest primitive dual. Overcount by all candidate numerators and use the preceding positive-direction estimate, summing \(\sum_s s^{-3-q/2}<\infty\); treat the additive one by the same formula with exponent zero. In the original true-endpoint pivot case, this gives
\[
 \mathbb E[G_A^q;\ \mathcal K_\eta,\text{shell}]
 \ll_{\eta,q} R^{3q/2-3}\!\sum_{g\mid b}g^{q/2-1}
\]
(for \(1<q<2\), which suffices for the desired bounds). Indeed the normalization per numerator is \(O(g^2/b^2)\), the number of numerators uses \((U/g)^3\), their positive direction averages use \(g^q(U/g)^{q/2}\), and the coset factor contributes \((X/U)^q\). In the gap-dependent pivot case the corresponding bound at fixed \(n\) is
\[
 O_{\eta,q}\!\left(\frac{\gcd(n,b)}{b}\,
 R^{3q/2-3}\sum_{g\mid n}g^{q/2-1}\right)
\]
by the same exponents, using \(n\asymp_\eta b\). Sum over gaps with \(\sum_{n\le b}\gcd(n,b)\le b\tau(b)\). Both cases now give shell moment \(O_{\eta,q,\varepsilon}(b^\varepsilon R^{3q/2-3})\), for arbitrarily small fixed \(\varepsilon>0\).

For each support group, take fixed small \(\delta>0\), and sum shells \(R\ge b^\delta\) with \(\varepsilon<\delta(3-3q/2)\); this part tends to zero. On \(R<b^\delta\) the group count is at most \(\min(G_b,C_\eta b^{3\delta})\) by the projected candidate guard. By the quantitative total variation behind [3889](../higher-mark-shrinking-endpoint-windows-3889/theorem.md) for the full generator law and the finite Haar \(q\)-moment of [3906](../five-mark-sharp-haar-moments-3906/theorem.md), its \(q\)-moment is uniformly bounded, by choosing \(3\delta q\) smaller than the total variation exponent. The projected lattice and \(R\) may differ by group; the foregoing bound is applied before adding the finitely many groups. This proves the uniform restricted \(q\)-moment bound for \(q<2\). Uniform integrability of any order below two follows by using a slightly larger \(q<2\). The joint weak limit of generator counts and normalized weights, together with the zero weight-boundary measure of \(\mathcal K_\eta\), gives convergence of the restricted moments by bounded truncation and this uniform integrability. For \(q\ge2\), use the same truncated convergence only, then monotone convergence to the infinite Haar moment on every positive-measure window. Nothing is implied when \(\eta\) shrinks without further estimates.

The companion checker exercises exact pivot reconstruction, primitive-index equivalence, the multiplier-coefficient constraint, and positive-coordinate plane lifts. It does not certify the asymptotic estimates.


## A very small active span

For the exceptional smaller support \(A=\{0,b\}\) let \(s=p_3-p_1\). At a chosen positive endpoint representative \(x=(x_0,x_b)\) with height \(H\), the opposing support uses only active marks, so
\[
0\le (b-p_1)x_b-p_1x_0\le sH.
\]
Within a fixed support-pair antichain, ordering by \(x_b\) strictly increases \(x_b\) and strictly decreases \(x_0\); the displayed linear form increases by at least \(b\) at each step. Consequently the number in the group is at most \(1+(s/b)H_{\max}\), where \(H_{\max}\le b\) by the [sorted-pair degree bound](../generator-support-antichain-bound-3915/theorem.md). Because the probability of \(s\le S\) is \(O((S/b)^2)\), the \(q\)-moment of all these support-pair contributions restricted to \(s\le S\) is \(O_q((S+1)^q(S/b)^2)\) for \(S\ge1\). In particular this contribution vanishes for \(S\le b^{2/(q+2)-\varepsilon}\). The untruncated range between this tiny strip and the fixed compact span still needs a separate uniform estimate.

Run `node check.cjs` for the exact pivot identities, 2,110,080 lifts, fixed unit constraints, positive planar directions, and 387,030 narrow-span comparisons. These supplement the analytic proof.
