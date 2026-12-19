# A dual-axis antichain bound for arithmetic monomial generators

December 19, 2026 UTC. Independently internally audited.

Consider the uniform primitive five-mark ensemble with integer positions \(0<p_1<p_2<p_3<b\), and set \(P=(p_1,p_2,p_3)\). Write \(L_b=\{z\in\mathbb Z^3:P\cdot z\equiv0\pmod b\}\), \(R=\max(1,\lambda_3(b^{-1/3}L_b))\) and \(X=b^{1/3}R\). On the endpoint window \(p_1/b,1-p_3/b\ge\eta>0\), the full minimal homogeneous binomial generator count satisfies
\[
 G_b\ll \eta^{-2} b^{1/3}R
\]
uniformly at every integer degree. In addition to the independently proved \(G_b\ll b\), this is a shape-sensitive pointwise bound. The estimate does not require interior gap separation.

Use selected spanning-tree representative edges and group their signed differences by oriented exact supports \((A,B)\), \(|A|\le |B|\), hence \(|A|\le2\), as in the deterministic antichain proof. On each group the positive monomials on \(A\) are an injectively encoded antichain. The active difference \(z\) determines the lifted full difference
\[
 T_Wz=(-(1-W)\cdot z,z_1,z_2,z_3,-W\cdot z)
 \quad\text{where } W=P/b.
\]
In particular the \(A\)-coordinates are first representative exponents. On the endpoint window, the height-clearing bound of [3889](../higher-mark-shrinking-endpoint-windows-3889/theorem.md) gives \(\|z\|\ll X/\eta\) for every representative edge.

Choose a shortest nonzero dual vector of the normalized lattice, written \(b^{1/3}a'/\ell\) with \(a'\in\mathbb Z^3\), \(\ell\mid b\) its exact rational order, \(g=b/\ell\), \(\gcd(a'_1,a'_2,a'_3,\ell)=1\). The exact-order representation of [3887](../higher-mark-arithmetic-moment-convergence-on-compact-weights-3887/theorem.md) has \(P\equiv h a'\pmod\ell\) for a unit \(h\). The order-one case has integral unscaled dual and may be interpreted with vacuous congruences. Transference gives \(\|a'\|/\ell\asymp X^{-1}\) (where \(R\) has been truncated below at one, the two sizes still agree up to constants by the fixed-dimensional covolume-one minima bound). The chosen dual is primitive in the dual lattice; a nontrivial multiple of another dual vector would be longer. Therefore \(z\mapsto a'\cdot z/\ell\) on \(L_b\) is onto \(\mathbb Z\). In the plane \(V=a'^\perp\) put \(M=L_b\cap V\). Layer spacing is \(\ell/\|a'\|\asymp X\), so \(\det M=b\|a'\|/\ell\asymp b/X\), and the candidate differences occupy \(O(\eta^{-1})\) layers.

For a group with a two-position smaller support \(A\), find a nonzero \(c\in M\), of length \(O(b/X)\), with one of its lifted \(A\)-coordinates zero:
- If \(A\) contains active coordinate \(i\) and \(a'\times e_i\ne0\), take \(c=g(a'\times e_i)\). Its \(i\)-coordinate is zero, it is orthogonal to \(a'\), and the exact-order congruence modulo \(\ell\) multiplied by \(g\) makes it a relation modulo \(b\).
- If \(a'\parallel e_i\), take \(c=g e_j\) for any active \(j\ne i\). This lies in the same kernel, and \(\|c\|=g\le g\|a'\|\asymp b/X\).
- If \(A=\{0,b\}\), take a nonzero one of \(a'\times P/\ell\), \(a'\times(b{\bf1}-P)/\ell\). The integer numerators are coordinatewise divisible by \(\ell\) via the congruence. A vector of the first type is exactly orthogonal to \(P\); one of the second type satisfies \(P\cdot c=b{\bf1}\cdot c\). Thus either is in \(M\) and kills the corresponding lifted endpoint coordinate. They cannot both vanish: \(P\) is nonconstant, so \(P\) and \(b{\bf1}-P\) are not collinear. Their lengths are \(O(b\|a'\|/\ell)\).

Divide \(c\) to be primitive in \(M\) and choose its sign so its other \(A\)-coordinate is nonnegative (both may be zero). Two chosen differences in the same coset of \(\mathbb Zc\) then have comparable positive \(A\) exponent vectors, so at most one can occur, including when the two \(A\) vectors are equal. The spacing between cosets in a layer, in the direction perpendicular to \(c\) inside \(V\), is \(\det M/\|c\|\). The candidate radius \(O(X/\eta)\) shows that at most \(O(1+(X/\eta)\|c\|/\det M)=O(X/\eta)\) cosets occur per layer. Multiply by \(O(\eta^{-1})\) layers and sum the bounded number of support types. Singleton groups contribute at most one each. This proves the bound.

## Companion consequence: active–active support groups

If the two positions in the smaller support are both active, their grouped total count \(G_b^{\mathrm{aa}}\) satisfies
\[
 \sup_b\mathbb E\!\left[(G_b^{\mathrm{aa}})^q;\ p_1/b,\ 1-p_3/b\ge\eta\right]<\infty
 \qquad(0\le q<2)
\]
for fixed \(\eta>0\), and these grouped counts to power \(q\) are uniformly integrable on that compact window. This is a support-sector theorem, not a bound for the total arithmetic count through order two.

Fix \(A=\{i,j\}\) active, with remaining active index \(k\). It suffices to show bounded moments for \(1<q<2\) by comparison. In a dyadic shape shell let \(U=b^{2/3}/R\), up to fixed dimensional factors. For the exact order \(\ell=b/g\), \(a'\) has norm comparable to \(V=U/g\) and \(V\) is bounded below. Write \(a'=s a''\) with \(a''\) primitive over the integers and \(s\ge1\). Its plane normal is now \(a''\), of size comparable to \(D=V/s\), with \(D\) bounded below. A primitive shortest dual has the original order representation and the selected plane determinant is still \(\asymp U\); normal simplification is only used to construct plane directions. Put \(t=|a''_k|\). For \(t\ge1\), projecting the integer plane onto \((i,j)\) gives the index-\(t\) congruence kernel
\[
 K_t=\{(x,y)\in\mathbb Z^2:a''_i x+a''_j y\equiv0\pmod t\}.
\]
Its index is \(t\) by primitivity. Take a vector of \(K_t\) with both coordinates positive and length \(O(\lambda_2(K_t))\) by rounding the coefficients of a sufficiently large positive target in two independent successive-minimum vectors. Lift to the integer plane using \(z_k=-(a''_i x+a''_j y)/a''_k\), and multiply by \(g\) to ensure the degree-\(b\) kernel congruence. The result has positive \(A\)-coordinates and length \(O(g(D/t)\lambda_2(K_t))\), since \(t\ll D\). For \(t=0\), use \(c=g e_k\); its \(A\)-coordinates are both zero.

Over all primitive pairs of residues modulo \(t\), the normalized last minimum of \(K_t\) has tail \(O(r^{-2})\) for \(r\ge1\). Here is an elementary exact-order verification. By transference, a last minimum \(>r\sqrt t\) forces a nonzero shortest dual of length \(O(1/(r\sqrt t))\), represented by an integer numerator modulo an exact order \(e\mid t\). The order-one possibilities can be ignored for large \(t\) or bounded ranges, and any nonzero numerator forces \(e/(r\sqrt t)\gg1\). There are \(O((e/(r\sqrt t))^2)\) such numerators; each primitive numerator occurs for at most a fraction \(\varphi(e)/J_2(e)\) of the original primitive residue pairs, by the unit orbit and uniform reduction on primitive pairs, where \(J_2(e)=e^2\prod_{p\mid e}(1-p^{-2})\gg e^2\). Uniform reduction follows either by CRT or by counting the same number of primitive lifts over each primitive class. Sum the bound \(O(\varphi(e)/(r^2 t))\) over \(e\mid t\), using \(\sum_{e\mid t}\varphi(e)=t\). Thus \(\mathbb E\lambda_2(K_t)^q\ll_q t^{q/2}\) for \(q<2\). When \((a''_i,a''_j)\) range over the containing square of side \(O(D)\), each residue occurs \(O((D/t)^2)\) times. Summing over both signs of \(a''_k\), all \(1\le t\ll D\), and \(t=0\), the total of \(\|c\|^q\) over the primitive normals \(a''\) of size \(D\) is consequently at most
\[
 O_q\left(g^q D^{q+2}\sum_{t\le C D} t^{-q/2}+g^q D^2\right)
 =O_q\left(g^q D^{3+q/2}\right).
\]
All constants cover bounded \(D\). For fixed \(a'\), admissible primitive \(P\) number \(O(bg^2)\) (choose at most \(\ell\) multipliers and \(g^3\) lifts); counting supersets of allowed marks only helps an upper bound. Primitive ordered \(P\) number \(\gg b^3\), by Jordan totient and omitting collisions. For selected numerators in the shell, coset spacing gives \(G_A\ll \eta^{-2}(1+X\|c\|/U)\). Summing the preceding numerator estimate over \(s\), and using \(\sum_s s^{-3-q/2}<\infty\), the shell \(q\)-moment is therefore
\[
 \ll_q \eta^{-2q} R^{3q/2-3}\sum_{g\mid b} g^{q/2-1}.
\]
The additive \(1\) is absorbed by \(R^{3q/2}\), and selection of a shortest dual is removed by counting all candidate exact-order witnesses in the bounding box. Indeed the raw count has factor \(b^{-2}g^2\) per numerator, and \(X/\sqrt U\asymp R^{3/2}\).

On shells \(R\ge b^\delta\), take fixed small \(\delta>0\), absorb the divisor sum by \(b^\varepsilon\) with \(\varepsilon<\delta(3-3q/2)\), and sum dyadically; this part vanishes by a power of \(b\). On \(R<b^\delta\) use the standard compact count guard \(G_b\ll_\eta R^3\) and domination by the whole capped generator count \(\min(G_b,C_\eta b^{3\delta})\). The quantitative total variation of [3889](../higher-mark-shrinking-endpoint-windows-3889/theorem.md) and [3906's sharp Haar integrability](../five-mark-sharp-haar-moments-3906/theorem.md) bound the expectation of that capped count to power \(q\) uniformly, by choosing \(3\delta q\) below the total variation exponent. To get uniform integrability for a given \(q<2\), apply the bound at any strictly larger \(q'<2\). There are only three active–active smaller support pairs, and a bounded number of opposite support choices. No claim is made for a support pair involving an endpoint, the noncompact weight window, or convergence of the complete moments.
