# All-angle far-pivot bound for five-mark arithmetic endpoint clusters

December 19, 2026. Independently internally audited. This removes the angle assumption of 3950, but retains its fixed, well-separated complementary pivot and every chart convention there. In particular, the designated base pivot is the opposing fat index \(j_0\). This is a bound on the candidate contributions using these charts; it does not treat charts without an allowed far pivot, nor assert unrestricted arithmetic moment convergence.

Use 3950 notation \((d_1,d_2,d_3)=(d_1,d_2,1)\), \(D=\operatorname{diag}(d_1,d_2,d_3)\), and \(S=(d_1d_2)^{-1/3}D\). Use a shortest dual witness of content \(j\), with \(\boldsymbol a'\! =j\boldsymbol a\) and \(\boldsymbol a\) primitive, and put \(B=(U/(gj))(d_1d_2)^{-1/3}\); the primitive coefficient box has widths \(B d_l\), \(l=1,2,3\), up to fixed constants. The plane \(D(\boldsymbol a^\perp)\) has determinant comparable to \(V=B d_1d_2\) in the shortest-dual annulus. The two protected positions in the smaller support are \(i,j_1\), with \(d_i\le d_{j_1}\). Let \(k\) be the unprotected position. Denote \(A=B d_i\), \(C=B d_{j_1}\), \(T=B d_k\). Thus \(ACT=B^2 V\). Lower-case letters \(m,e\) will refer to a secondary modulus and its divisor, not to the original modulus \(n\). Cases with zero **near** numerator entries (indices 1 or 2) are exactly the zero slices of 3950, which already need no aperture. Below assume those entries are nonzero; in particular \(B d_1,B d_2\gg1\).

## The planar count

First consider \(m=|a_k|>0\) and \(a_i,a_{j_1}\ne0\). In weighted coordinates \((d_i x,d_{j_1}y)\), let
\[
 K=\{(d_i x,d_{j_1}y): x,y\in\mathbb Z,\ a_i x+a_{j_1}y=0\bmod m\}.
\]
Its determinant is \(m d_i d_{j_1}\) by primitivity. Any nonzero pair in its positive quadrant lifts to a direction with weakly positive protected coordinates in the primitive integer plane, with \(D\)-length \(O((T/m)\|(d_i x,d_{j_1}y)\|)\): the eliminated coordinate costs
\[
 (d_k/m)(|a_i x|+|a_{j_1}y|)\ll (T/m)\|(d_i x,d_{j_1}y)\|.
\]
Rounding from well inside the quadrant in two independent vectors of length at most \(\lambda_2(K)\) gives a nonzero positive pair. Write \(s_*=(T/m)\lambda_2(K)\), \(s_0=T\sqrt{d_i d_{j_1}/m}\). If \(s_*\ll s_0\), charge the lift directly. Otherwise choose a shortest dual vector of \(K\). In unweighted coordinates write it with numerators \(u,v\) and exact order \(e\mid m\); then \((a_i,a_{j_1})\equiv h(u,v)\pmod e\) for a unit \(h\). The coordinate bounds are
\[
 |u|\ll e d_i T/(m s_*),\qquad |v|\ll e d_{j_1}T/(m s_*).
\]
This uses the planar identity \(\lambda_1(K^*)=\lambda_1(K)/\det K\) (the dual is a determinant-rescaled quarter-turn) and \(\lambda_1(K)\lambda_2(K)\asymp\det K\). The numerator-quotient description follows from the integral dual of the congruence lattice; order one allows an integral dual vector.

If \(u=0\), then \(e\mid a_i\). Since \(v\ne0\), \(e\gg m s_*/(d_{j_1}T)\). The axis pair \(x=m/\gcd(a_i,m),y=0\) lifts with \(D\)-length \(O(Td_i/e)=O(s_0^2/s_*)=O(s_0)\). The case \(v=0\) uses the other axis. Thus only two nonzero dual numerators need the next count.

For a threshold \(s\gtrsim s_0\), set \(P=e d_iT/(ms)\), \(Q=e d_{j_1}T/(ms)\), with a large fixed prefactor to contain the numerators when \(s_*\ge s\). The pairs are in nested symmetric rectangles of the rank-two arithmetic lattice \(\Gamma_h=\{(x,y):y=h x\bmod e\}\), the smaller with widths \(P,O(A)\), the larger with \(Q,O(C)\). Count the first rectangle over all units \(h\) with both its coordinates nonzero: there are \(O(P A)\) choices incl. \(h\). Indeed \(f=\gcd(x,e)\) allows at most \(f\) multipliers for each nonzero ordinate, which must be a multiple of \(f\); the product is \(O(A)\) per nonzero numerator \(x\). This argument applies also if \(e=1\). When the outer rectangle has rank two, its count for each \(h\) is \(O(QC/e)\) by the box lattice bound. If instead \(d_k<1\) and a protected width is the longest, then \(C=B\gtrsim m\), hence \(C\gtrsim e\); \(O(Q(1+C/e))=O(QC/e)\) holds without needing any rank condition. Constants can absorb differences of dyadic box conventions.

Classify using the rectangles at \(s_*\), not the later tail threshold. A rank-two rectangle retains rank two as it is enlarged from \(s_*\) to \(s\). Therefore for the candidates charged here, summing over \(e\mid m\) gives
\[
 \#\{(a_i,a_{j_1}):s_*\ge s,\ \text{class charged here}\}
 \ll b^{o(1)} AC\,\frac{d_i d_{j_1}T^2}{m s^2}.
\]
Indeed \(PA\cdot QC/e\) contributes a factor linear in \(e\), and \(\sum_{e\mid m}e\le m\tau(m)\). Use the trivial \(O(AC)\) bound below \(s_0\) (if either box is too small for nonzero integer coefficients it has no such candidates), integrate for \(1<q<2\), and sum over \(m\ll T\). This is
\[
 O_q\!\bigl(b^{o(1)} AC\, (d_i d_{j_1})^{q/2}T^q
       \sum_{m\ll T}m^{-q/2}\bigr)
   =O_q(b^{o(1)} ACT\, V^{q/2}),
\]
because \(d_i d_{j_1}T=Bd_i d_{j_1}d_k=V\). The directions of length \(O(s_0)\) from the low case or the axes obey the same bound.

## Rank one when the unprotected position is longest

It remains to cover an outer rank-one rectangle at the high cutoff, in the case the unprotected position \(k\) has the longest scale (take \(k=3\)). Both protected entries lie in the two short positions and are nonzero. The two congruence pairs are collinear, so \(u a_{j_1}-v a_i=0\). Writing \(a_i,a_{j_1}\) in increasing protected index order, the vector
\[
 c_0=(a_{j_1},-a_i,0)/\gcd(a_i,a_{j_1})
\]
(with its zero at \(k\) if labels are permuted) is primitive in the integer plane and independent of which collinear dual was chosen. Let \(L=\|D c_0\|\). Its weighted planar part is perpendicular to the chosen shortest dual and is primitive in \(K\), since it is primitive already in the ambient weighted \(\mathbb Z^2\). The planar dual quarter-turn identity therefore gives \(\lambda_1(K)=L\), hence \(\lambda_2(K)\ll m d_i d_{j_1}/L\). The positive lift, with no angular-margin assumption, has \(D\)-length \(O(V/L)\). Independently \(L\ll V\), by the coefficient boxes and division by a gcd.

If \(c_0\) can be oriented with weakly same-sign protected coordinates, the direct direction \(g c_0\) is available. Otherwise those coordinates are mixed. In either case a weak-sign direction \(O(\min(L,V/L))=O(\sqrt V)\) is obtained in the first situation, using the positive lift instead if appropriate (quote lengths before multiplying by \(g\)). In the mixed case the actual weight congruence gives \(C_i c_{0,i}+C_{j_1} c_{0,j_1}=0\bmod\ell\), with the \(C\)'s here denoting physical survivor coefficients. If this is an exact zero, the base-opposite circuit of 3950 caps one protected coordinate at \(|c_{0,i}|\) or \(|c_{0,j_1}|\); the same line-coset bound holds using \(c_0\) rather than \(g c_0\). Also \(L\) can be taken to be \(O(\sqrt V)\) for this charged high/short-dual rank-one case: \(s_*\asymp V/L\) and \(s_*\gtrsim s_0\) imply \(L\ll\sqrt{m d_i d_{j_1}}\le O(\sqrt V)\). The same argument applies if one regards the low case as already charged by its positive lift.

If the physical carry is nonzero, \(|C_i|\ll b d_i\), \(|C_{j_1}|\ll b d_{j_1}\), and \(\ell\asymp_\eta b/g\) imply \(gL\gg1\). Both protected coordinates being nonzero also gives \(L\gg\max(d_i,d_{j_1})\). Put \(L_0=\max(d_i,d_{j_1},1/g)\), up to harmless constants. The near-ray count of 3950 applies: at \(D\)-size \(l\) there are \(O(l^2/(d_i d_{j_1}))\) possible primitive near vectors, \(O(V/l)\) multiples for the two normal entries perpendicular to each, and \(O(B)\) choices for the third normal entry. Thus the count up to \(l\) is \(O(ACT\,l/V)\); the weighted sum of the \(q\)-powers of the lifted positive direction is at most
\[
 O_q(ACT\, V^{q-1} L_0^{1-q}).
\]
This is the same carry excess relative to \(ACT\,V^{q/2}\) as in 3950. After the \(D\)-to-\(S\) and \(g\) conversion, the raw factor \(g^{q/2-1}\), the excess \(V^{q/2-1} L_0^{1-q}\), and the two physical coefficient savings \(\ll L_0^2\) combine to \(O_q((gV)^{q/2-1}L_0^{3-q})=O_q(1)\). The savings use 3950's actual short lifts or its fixed-endpoint short moduli census, with no new physical assumptions.

## Far numerator zero

With both near numerator entries nonzero but \(a_3=0\), if position 3 is protected, use either \(e_3\) of \(D\)-length 1, or the near primitive tangent of length \(O(V)\) oriented to have its one nonzero protected coordinate positive. These give \(O(\sqrt V)\), before multiplication by \(g\). If position 3 is unprotected, \(e_3\) is allowed (both protected coordinates zero); when \(V\ge1\) this suffices directly. When \(V<1\), use the near primitive tangent of length \(O(V)\) in the weak-sign or exact-physical-zero cases as above; in the carry case the allowed \(e_3\) length is \(O(V/L)\) because \(L\ll V\). Apply exactly the same carry census (with just one choice of the far numerator allowed), and count the zero slices of near entries by 3950.

## Conclusion

All calculations recover the 3950 direction \(q\)-cost or its same carry excess, without any lower bound on the normalized unprotected dual coefficient. The original physical mark census, additive-one term, radius guard and low-shape total-variation argument therefore give the same restricted \(q<2\) uniform integrability in all angular sectors on the stated far-pivot charts. This does not remove the far-pivot assumption, nor does it turn a candidate-dependent truncation into a full joint moment limit. In particular all-four-near endpoint cases where the far true endpoint belongs to the smaller support need a different chart.

## Reproduction and scope

Run `node check.cjs` for exact finite checks of the weighted planar congruence, primitive tangent, exact dual order and physical congruence identity. The count/summation arguments themselves are analytical and were reconstructed separately. The fixed well-separated complementary pivot is essential to the theorem as stated; no full arithmetic cutoff or sector probability limit is claimed.
