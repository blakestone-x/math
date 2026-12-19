# Balanced six-mark arithmetic moments below three halves

December 19, 2026 UTC. Independently internally audited. Let \(G_b\) be the homogeneous toric minimal generator count for a uniform primitive ordered six-mark set \((0,p_1,p_2,p_3,p_4,b)\). Fix \(\eta>0\), and restrict to the endpoint margin \(p_1\ge \eta b,\ p_4\le (1-\eta)b\), but allow arbitrary clustering of all active marks. For every \(0<q<3/2\), the sum of selected fiber-tree representatives with support size three on each side has uniformly bounded \(q\)-th moment through all integer \(b\); uniform over choices of tree representatives. Combined with the refinement of 3938 below, the full count has convergent restricted moments below \(7/5\) if we further impose \(p_4-p_1\ge\eta b\). No claim of sharpness at either of these exponents, nor claims at collapsed true endpoint windows.

## Alternate pivots, cap and positive direction

Choose a fixed unordered pair of complementary triples and orient them as \((A,B)\) so that \(B\) contains a pivot pair of gap \(n\ge\eta b\). If the endpoints are in one triple, choose that triple and the endpoints. Otherwise each triple contains a true endpoint and two active marks, so choose one triple and its endpoint and one active mark. These choices depend only on support labels, not the representative or lattice. The surviving coordinates consist of all three \(A\) positions and the singleton \(k\in B\). As in [3923](https://github.com/blakestone-x/math/tree/main/Additive-Sumsets/five-mark-sharp-moments-compact-arithmetic-3923) and [3938](https://github.com/blakestone-x/math/tree/main/Additive-Sumsets/six-mark-arithmetic-moments-above-one-3938), eliminating the two pivots gives the index-\(n\) congruence lattice \(L=\{z\in\mathbb Z^4:C\cdot z\equiv0\bmod n\}\) with \(C_i=p_i-p_{\mathrm{left\ pivot}}\). Primitivity of the marks gives the exact index and \(n\asymp_\eta b\). The lift operator has bounded norm.

Write \(R=\max(1,\lambda_4(n^{-1/4}L))\) up to a dyadic shell, \(X=n^{1/4}R,\ U=n/X\). The alternate chart full-lattice rounding and endpoint balancing of 3938 applies without any cardinality condition on the fixed support: its hypotheses are a bounded lift and true endpoint margins. Thus each candidate signed difference has survivor norm \(O_\eta(X)\), and the guard is \(O_\eta(R^4)\). Explicitly, in a fiber of degree \(H\gg_\eta X\), start with the midpoint of the two monomials. If a fat position is interior, subtract \(O_\eta(X)\) there to give uniform clearance to other positions, restoring both degree constraints with true endpoint corrections bounded in magnitude and chosen positive by taking the fat-position debit large compared with the clearances. If both fat positions are endpoints, subtract their nonnegative barycentric charges for filling the other coordinates. In either case rounding within \(O_\eta(X)\) in the lifted lattice preserves positivity and connects both monomials, a contradiction. The candidate guard follows by counting points using all four successive minima \(\ll X\) and their product comparable to \(n\).

Mark a shortest primitive dual direction with numerator \(a'\), exact order \(\ell=n/g\), and \(C\equiv h a'\pmod\ell\) for a unit \(h\); \(\|a'\|\asymp U/g\) by transference. Put \(M=L\cap(a')^\perp\), of covolume \(n\|a'\|/\ell\asymp U\). There are \(O_\eta(1)\) affine layers in the candidate ball, and \(\lambda_3(M)\ll X\), as in 3938: clear bounded integer dual values among four independent \(O(X)\) vectors. For any \(c\ne0\) in \(M\) with nonnegative \(A\)-coordinates, replace it by its primitive divisor in \(M\). Antichain in \(A\) gives at most one representative in each coset modulo \(\mathbb Zc\) per layer, even if the \(A\)-coordinates of \(c\) are all zero (their equality already identifies the same tree edge). The projected rank-two lattice has covolume \(\det(M)/\|c\|\) and successive minima \(O(X)\); the candidate count is \(O_\eta(1+X^2\|c\|/U)\).

## Exact average over ternary residues

Write \(a'=j a\) with primitive \(a\in\mathbb Z^4\), \(D=U/(gj)\) and \(\|a\|\asymp D\). Let \(t=|a_k|\). For \(t=0\) use \(c=g e_k\), all \(A\)-coordinates zero. For \(t>0\), projection of the saturated hyperplane \(a^\perp\cap\mathbb Z^4\) to \(A\)-coordinates is exactly
\[
 \Gamma_{a_A,t}=\{x\in\mathbb Z^3 : a_A\cdot x\equiv0\bmod t\},
 \qquad [\mathbb Z^3:\Gamma]=t .
\]
Round a large enough positive vector using three independent minimum vectors of \(\Gamma\), obtaining strictly positive \(x\) of norm \(O(\lambda_3(\Gamma))\). Lift with \(x_k=-(a_A\cdot x)/a_k\) to \(a^\perp\), and multiply by \(g\). The resulting \(c\) is in \(M\) because \(C\equiv h a'\pmod\ell\); its length is \(O(g(D/t)\lambda_3(\Gamma))\).

For each \(t\), a uniform primitive triple \(r\) modulo \(t\) satisfies
\[
 \Pr\big(\lambda_3(\Gamma_{r,t})>S t^{1/3}\big)\ll S^{-3}\quad(S\ge1).
\]
Indeed transference gives a nonzero dual vector \(v/e\) of length \(O(1/(S t^{1/3}))\) at exact order \(e\mid t\) modulo \(\mathbb Z^3\), with \(v\in\mathbb Z^3\). The number of nonzero numerator vectors in the designated ball is \(O(e^3/(S^3t))\); if the radius is below one it is zero. A possible exact-order-one vector is included by the same estimate. For a fixed numerator of that order, \(r\bmod e\) must be a unit multiple of \(v\bmod e\). Primitive triples reduce uniformly to primitive triples modulo \(e\), by CRT and prime-power lift counts. Thus the probability is at most \(\varphi(e)/J_3(e)\ll\varphi(e)/e^3\), and \(\sum_{e\mid t}\varphi(e)=t\) proves the bound. For \(q<3\) the averaged moment is \(O_q(t^{q/3})\).

The containing box of side \(O(D)\) has \(O((D/t)^3)\) lifts per residue triple because \(1\le t\ll D\). Summing the moment, including the \(O(D^3)\) zero-coordinate normals, gives for \(q<3/2\)
\[
 \sum_{\substack{a\ \mathrm{primitive}\\\|a\|\asymp D}}\|c\|^q
 \ll_q g^q\left(D^3+D^{q+3}\sum_{1\le t\ll D} t^{-2q/3}\right)
 \ll_q g^q D^{4+q/3}.
\]
There is no independence assumption about the normal angle or kernel. After summing the content with \(\sum_{j\ge1}j^{-4-q/3}<\infty\), the moment cost over all eligible numerators of a fixed exact order is \(O_q(g^q(U/g)^{4+q/3})\).

## Physical sample count and uniform tails

As in 3938, if the pivots are the true endpoints, there are \(O(bg^3)\) samples per numerator: at most \(\ell\) unit multipliers and \(O(g^4)\) lifts. Otherwise exactly one pivot is a true endpoint, and the fixed gap \(n\) determines the other pivot location. The opposite true endpoint survives and has coefficient \(\pm b\) or \(b-n\), congruent to \(\pm b\) modulo \(\ell\). Therefore at most \(\gcd(n,b)\) eligible multipliers solve the coefficient constraint, and the three free active marks have \(O_\eta(g^3)\) lifts. Since the primitive population is \(\gg b^4\), the same shell calculation as 3938 bounds the balanced count \(N\) for a fixed group by
\[
 \mathbb E[N^q;\ R\text{ shell, margin}]
 \ll_{\eta,q,\varepsilon} b^\varepsilon R^{8q/3-4}.
\]
Specifically the normalized coefficient is \((X^2/U)^q U^{4+q/3}/b^3\), the divisor weight \(g^{2q/3-1}\le1\), and the non-endpoint gaps cost only the divisor factor because \(\sum_{n\le b}\gcd(n,b)\le b\tau(b)\). An additive one uses the same bound with exponent zero and is smaller. All gaps are comparable to \(b\).

Choose a fixed small \(\delta>0\), absorb \(b^\varepsilon\) into the negative power and sum large shells \(R\ge b^\delta\). On smaller shells \(N\le \min(G_b,C_\eta b^{4\delta})\). The quantitative total-variation law of 3878 controls this capped moment against the finite Haar moment from 3929 when \(4\delta q\) is below its positive transfer exponent. Summing the finite support groups yields the asserted uniformity, with no use of independence among different groups.

## Improve the unbalanced bound as well

The large-shell estimate of 3938 at exponent \(\rho<6/5\) and its deterministic \(R^4\) cap immediately give, for any \(q\ge\rho\),
\[
 \mathbb E[N^q;\ R\text{ shell, window}]
 \ll b^\varepsilon R^{4(q-\rho)}R^{8\rho/3-4}
 = b^\varepsilon R^{4q-4-4\rho/3}.
\]
Take \(\rho<6/5\) close enough to \(6/5\), giving negative shell exponent whenever \(q<7/5\). For smaller \(q\), either the same argument with a smaller \(\rho\), or 3938 itself, applies. Same capped-TV argument for small shells. The exceptional support \(\{0,b\}\) still requires \(p_4-p_1\ge\eta b\) in this argument. Consequently the *full* count has bounded moments up to every \(q<7/5\) on the fixed window with both endpoint margins and active span. Using a slightly larger bounded moment and joint weak convergence from 3835 (window boundary has zero limiting weight mass) gives convergence of each such restricted moment to its Haar expectation. This extrapolation slightly improves 3938 without changing its arithmetic positive-direction estimate.

Run `node check.cjs` for the exact residue, lift and divisor-fiber diagnostics. The proof of the moment bound is analytical.
