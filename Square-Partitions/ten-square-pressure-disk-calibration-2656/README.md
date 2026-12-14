# A pressure-disk calibration for the ten-square Cox reference (2656)

## Competitors and conclusion

Let \(\Gamma_*\) be the embedded stationary ten-cell Cox reference certified in [2544, exact commit f6fe5f…](https://github.com/blakestone-x/math/blob/f6fe5f51a93f36440f939bb8e3c7853792a5ead6/Square-Partitions/ten-square-stationary-circular-competitor-2544/README.md). Work in the unit square centered at the origin. It has the two central \(I\) cells, the side \(J\)'s, the top and bottom \(H\) caps and four \(K\) corners. All nineteen interior arcs of this reference have positive length. Write \(L_*\) for its interior-once length.

A comparison consists of nineteen corresponding oriented rectifiable paths in the closed square, with their named common endpoints and the same abstract oriented face walks and label adjacencies. A path of length zero is allowed in the lower bound. The wall tips are on their corresponding walls in weak order; the wall segments complete one total counterclockwise square traversal. Each of the ten closed labeled walks has signed Green area \(1/10\). This includes embedded partitions with the prescribed incidence and allows signed overlaps or crossings. We neither require comparison curves to be stationary or circular, nor impose triple tangent equations on them. Arc containment in the stated domains below is required pointwise.

**Theorem.** For each curved reference interface, let its pressure disk be the closed disk bounded by its supporting reference circle. For a straight reference interface the domain is the entire plane. If every comparison interface stays in the domain of its own reference interface, its interior-once length is at least \(L_*\). If in addition all comparison interfaces have positive length, equality holds only when their oriented paths and all labeled vertices agree with \(\Gamma_*\) (up to arclength reparametrization). The lower inequality includes zero lengths, but this packet does not classify equality with zero-length interfaces. It makes no comparison to arbitrary competitors outside the pressure disks and no unrestricted ten-square optimum claim.

For indexing, one quadrant's abstract counterclockwise face cycles are
\[
\begin{aligned}
 I_+&=(A_{-0},A_{+0},B_{++},D_{++},D_{-+},B_{-+}),\\
 J_+&=(A_{+0},B_{+-},S_{+-},S_{++},B_{++}),\\
 H_+&=(D_{++},T_{++},T_{-+},D_{-+}),\\
 K_{++}&=(B_{++},S_{++},W_{++},T_{++},D_{++}).
\end{aligned}
\]
Other cycles are the axis reflections with corrected orientation. \(S,T,W\) are side tips, top/bottom tips, and square corners. The internal vertices are the two \(A\)'s, four \(B\)'s and four \(D\)'s.

## Reference affine fields and exact matching of the walls

Orient each reference edge \(e\) once. Let \(p_f\) denote the reference curvature pressure in face \(f\), \(k_e=p_{\rm left}-p_{\rm right}\), \(T_e\) the oriented unit tangent and \(n_e=J_-T_e\) the right unit normal, with \(J_-\) clockwise quarter-turn. If \(x\) is on the reference edge with arclength parameter \(s\), then
\[
                     \frac{d n_e}{ds}=k_e T_e.
\]
Thus \(c_e=n_e-k_e x\) is constant along the reference edge. Reversing the edge negates \(c_e,k_e,n_e\).

At any interior reference triple, take the three edges outgoing from that vertex. Their right normals sum to zero by the \(120^\circ\) rule, and their three pressure differences sum to zero by left/right incidence. Therefore their three \(c_e\)'s sum to zero. These ten signed triple relations generate the cycle space of the connected face-dual graph. One direct proof does not require arranging the dual faces: a combination of the ten triple cycles that vanishes on every edge has zero coefficient at each \(B,D\), because each has its own distinct wall arm \(BS\) or \(DT\), incident to no second triple. The \(AB\) edges then force the two \(A\)-coefficients to be zero. The ten independent combinations are cycles by the cyclic face phase, and the cycle space dimension is \(19-10+1=10\). Consequently choose two-vectors \(a_f\) so
\[
               c_e=a_{\rm left}-a_{\rm right}.
\]
This is exact cochain integration along a dual tree, not a numerical consistency assumption. Let \(V_f(x)=a_f+p_f x\) and \(w_e=V_{\rm left}-V_{\rm right}\). Thus \(w_e=n_e\) on the reference edge, and \(\|w_e(x)\|\le1\) precisely in its pressure disk if \(k_e\ne0\). If \(k_e=0\), \(w_e\) is a constant unit vector everywhere.

At a reference wall tip, \(w_e\) is tangent to the wall because the reference interface arrives normally. The normal component of \(V_{\rm left}-V_{\rm right}\) is constant along the entire wall (the wall coordinate \(x\cdot n_{\rm wall}\) is constant), so it is zero on that wall. Thus the reference face fields of adjacent labels there have identical outward flux per unit wall length. The wall labels occur in one consecutive chain across their tips, so all their normal flux values are equal on that wall. In any comparison with the stated wall occurrence and weak order, its total wall flux is precisely the reference wall flux. This does not assume that the tip positions agree.

## Signed flux comparison

For any closed rectifiable oriented walk, the flux of \(V_f\) through its right normal in arclength is
\[
 \int_{\partial f} V_f\cdot n\,ds
   =\oint a_{f,1}\,dy-a_{f,2}\,dx+p_f(x\,dy-y\,dx)
   =2p_f A_f .
\]
The affine constant integrates to zero, and \(A_f\) is the actual signed Green area. The identity holds for self-crossing walks, and zero-length segments contribute nothing. It is not an appeal to Jordan-region divergence for a possibly nonsimple walk.

Sum this identity over the ten labeled walks. Each interior edge appears twice with opposite orientations, so its net flux is \(\int w_e\cdot n_e^{\rm cmp}\,ds\); by the pointwise disk condition and unit arclength normal this is at most its length. The wall contribution is the constant just proved. Equal areas give exactly the same total affine flux as for \(\Gamma_*\), whose interior contributions are their lengths because \(w_e=n_e^*\) along the reference arc. Subtract the common wall flux to obtain \(L\ge L_*\).

## Strictness when all comparison interfaces are positive

If \(L=L_*\), all interior support inequalities are equalities. On each positive length path,
\[
       w_e(\gamma_e(s))=n_e^{\rm cmp}(s)\quad\text{for a.e. arclength }s.
\]
By continuity of the affine field along the rectifiable path, its norm is one everywhere on the path, including both endpoints. Positivity of every path is used here to impose this on every incidence of a nominal vertex.

At a wall tip, the difference field is tangent along the entire wall, as above. At the reference point it is one of the two unit wall tangents. If \(k_e\ne0\), a second unit norm point on that wall line is at distance \(2/|k_e|\) from the first. The exact 2544 enclosure verifies \(0<|k_e|<2\) for the eight wall arms, so such a second point is outside its unit side. Each comparison tip is therefore at the reference tip.

At an interior triple \(X_*\), write \(n_i,k_i\) for three outgoing reference edge values. Their normal triad is a unit \(120^\circ\) triad, \(\sum_i n_i=0\), and \(\sum_i k_i=0\). For a different simultaneous unit point \(X_*+z\), expansion yields
\[
             2 n_i\cdot z+k_i|z|^2=0
\]
on every \(i\) with \(k_i\ne0\). The reference triples have some nonzero pressure difference. There are at least two by the zero sum, and any remaining relation follows by the two zero-sum identities. The unit \(120^\circ\) frame has \(\sum_i n_i n_i^{\mathsf T}=(3/2)I\), giving the only possible second point:
\[
       s=-\frac13\sum_i k_i n_i,\qquad
       \frac{z}{|z|^2}=s,\qquad |s|^2=\frac16\sum_i k_i^2,\qquad
       X_*+z=X_*+\frac{s}{|s|^2}.
\]
The checker establishes \(\sum k_i^2<3\) at every \(A,B\), so their alternative is farther than \(\sqrt2\) from the reference point, outside the square. At \(D_{++}\) the alternative in centered coordinates has first coordinate between \(-1.011551057\) and \(-1.011551056\), and second coordinate between \(0.842343722\) and \(0.842343723\), on the displayed outward grid. All other \(D\)'s are its axis reflections and are also checked. Hence each comparison triple coincides with its reference triple. This excludes second intersections without assuming comparison phase or competitor stationarity.

Finally, the equality on each path is the arclength ODE \(\gamma'_e=J_+ w_e(\gamma_e)\), with \(J_+\) counterclockwise quarter-turn. Its affine right-hand side is globally Lipschitz. For \(k_e=0\) it specifies the same directed line segment. For \(k_e\ne0\) it specifies the same supporting circle in the same direction. Both endpoints are now fixed. Every reference turn is certified to have magnitude less than \(\pi\), so the reference is the shortest travel in this direction between those endpoints; extra full revolutions increase this edge's length. Equality of the total length excludes all extra travel. This proves the equality classification in the positive-length subclass.

## Reproduction and scope guard

Run \(\texttt{sha256sum -c SHA256SUMS}\) and \(\texttt{python3 -IB verify.py}\), and compare with \(\texttt{replay.txt}\). The reference arithmetic is the exact public 2544 verifier, copied as \(\texttt{root2544.py}\) (SHA-256 \(5f198e176a949a0ba9e4359a5c519a042c87d7b5c987d49baef796291038ddf6\)). The checker recomputes directed root enclosures, signs, curvature bounds and alternative coordinates. The exact reference passes the disk and endpoint tests and attains equality. Field cochain exactness is proved analytically above; the small interval discrepancies checked when evaluating the field traces are only consistency diagnostics, not a substitute for that proof. No earlier Cox support, uniqueness or local stability claim is a premise. No priority or external peer-review claim is made.
