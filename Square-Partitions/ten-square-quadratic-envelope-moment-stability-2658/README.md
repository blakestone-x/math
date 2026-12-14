# An exact quadratic lower envelope for the Cox ten-square reference (2658)

## The objective and theorem

Let \((\Omega_f^*)_{f=0}^9\) be the ten labeled cells of the **embedded** unit-square partition certified in [2544, exact commit f6fe5f…](https://github.com/blakestone-x/math/blob/f6fe5f51a93f36440f939bb8e3c7853792a5ead6/Square-Partitions/ten-square-stationary-circular-competitor-2544/README.md). That result supplies the embedded reference geometry, chamber labeling and exact areas \(1/10\). We use the square centered at the origin. The reference chambers really partition the square: here one uses the embedded case certified by 2544, not an arbitrary formal signed root or an overlap convention. The distinction matters for the measurable comparison.

From that exact reference construct \(a_f\in\mathbb R^2\), \(p_f\in\mathbb R\), \(b_f\in\mathbb R\) as below, and put
\[
          \psi_f(x)=\tfrac12p_f|x|^2+a_f\cdot x+b_f .
\]
**Theorem.** In the interior of each reference chamber \(\Omega_f^*\), \(\psi_f\) is the unique smallest potential. It is also a minimum on that chamber's closure. For any measurable labeled partition \((\Omega_f)\) of the square into ten sets of area \(1/10\), the explicitly defined moment functional
\[
     \mathcal M(\Omega)=
        \sum_f\left(\frac{p_f}{2}\int_{\Omega_f}|x|^2\,dx+
                         a_f\cdot\int_{\Omega_f}x\,dx\right)
\]
has its unique minimum, up to null sets, at the reference. If \(\eta\) is the area on which the labels differ from \(\Omega^*\), then
\[
               \mathcal M(\Omega)-\mathcal M(\Omega^*)\ \ge\ \frac{\eta^2}{1700}.
\]
The power two cannot be improved to any smaller power with a positive uniform coefficient. These are statements for the displayed **weighted moment functional**, not for perimeter. The weights \(p_f\) may have either sign; this is not an unweighted moment or transport-distance assertion.

## Exact construction from reference arcs

One gauge sets \(p_{I_+}=0,\ a_{I_+}=0,\ b_{I_+}=0\). The \(p_f\)'s are the curvature pressures of the 2544 reference. On an oriented reference arc \(e\), let \(k_e=p_{\rm left}-p_{\rm right}\), let \(T\) be its unit tangent and \(n=J_- T\) its right unit normal. With \(J_-\) the clockwise quarter-turn, \(d n/ds=k_e T\), so \(c_e=n-k_e x\) is constant. The three \(c_e\)'s directed out of a triple sum to zero: the normals sum to zero by the \(120^\circ\) reference geometry, and the pressure differences telescope. This accounts for every dual period. Specifically, the dual graph of ten labels and nineteen interior edges is connected; its ten triple cycles are linearly independent because each \(B,D\) has a separate wall arm in no other triple cycle, after which the \(AB\) edges force the \(A\)-coefficients to vanish. Ten is its cycle-space dimension. Thus integrate \(c_e=a_{\rm left}-a_{\rm right}\) exactly along the dual graph.

On the same reference arc
\[
          d_e=-c_e\cdot x-\tfrac12 k_e|x|^2
\]
is constant since its derivative along the tangent equals \(-n\cdot T=0\). The outgoing \(d_e\)'s telescope at every triple by the same cycle argument, so integrate \(d_e=b_{\rm left}-b_{\rm right}\). This proves \(\psi_{\rm left}=\psi_{\rm right}\) identically along a shared reference arc. At a reference wall tip the incident potentials' gradient difference is \(n\), tangential to the wall. Its normal component on that entire wall is constant since the difference field is \(c_e+k_e x\). Adjacent wall labels therefore have equal normal gradient components on that wall, and the equality extends along the chain of labels touching it. These are exact consequences of the common potentials and certified geometry; small circuit residual intervals in the code are only consistency diagnostics.

Any common quadratic added to the ten potentials leaves the lower envelope labels and the integrated assignment comparison unchanged. In the stated equal-area class, the individual \(b_f\)'s also drop out of the functional because \(\sum_f\int_{\Omega_f}b_f=\sum_f b_f/10\) is partition-independent. They need not be discarded when selecting the pointwise minimizing label.

## Boundary checks and the complete interior argument

For a reference face \(f\) and any different label \(g\), set \(P=\psi_g-\psi_f\). On a shared reference interface it is identically zero by construction. On every other boundary arc or wall interval of \(f\), the checker proves \(P>0\) in the open interval and \(P\ge0\) at both endpoints. At a common triple or wall tip, every incident face has exactly the same potential by the pairwise incidence relations just proved, so these endpoint ties are exact. At such a tied end it suffices to certify the strictly signed inward derivative on the first parameter interval, moving away from the tie. Intervals not attached to an exact tie are certified by strict positive value. The checker covers every boundary side/label pair, including corner endpoints and nonadjacent labels. It uses the exact wall segment or the reference circular segment parametrized by constant speed; reversed occurrences reverse the start tangent and signed turn. Every bound is outward on the exact 2544 reference parameter box.

For the interior conclusion consider the minimum of \(P\) on the compact closure of the actual embedded chamber. If this minimum were negative, its boundary check would force an interior local minimum. If \(p_g-p_f<0\), \(P\) is a strictly concave quadratic and cannot have an interior local minimum (any interior point lies in an open ball). If \(p_g=p_f\), it is a nonconstant affine function: the coefficient norm is certified positive for each same-type distinct pair. Equal pressure within a type is exact by the two reflections; all cross-type differences have a certified strict sign. If \(p_g-p_f>0\), the unique possible interior critical point is \(- (a_g-a_f)/(p_g-p_f)\). It is either strictly outside the square, which the checker encloses, or the two labels have a common incident wall and this critical point is exactly on its supporting line. The latter follows from equality of their normal gradient components along that wall and the positive invertible scalar Hessian. In neither convex case can an interior chamber point be that critical point. This proves nonnegativity on the closure and strict positivity inside, since an interior value of zero would again be a local minimum. The argument does not presume chamber convexity.

Any two distinct potentials have a tie locus of area zero: their difference is either nonconstant affine or a radial quadratic with nonzero quadratic coefficient, so its zero set is a line, a circle, a point or empty. In particular all reference interiors have the unique prescribed winning label, and the boundaries do not change the measurable assignment.

## Global weighted-moment minimization and stability

For any measurable label assignment, use the corresponding value \(\psi_{f(x)}(x)\). Pointwise it is no smaller than the reference's lower-envelope value. Integrating proves the global comparison for potentials. Its equality is a.e. agreement of labels, by strictness away from the tie sets. In the equal-area class the constants \(b_f\) cancel, giving exactly the asserted result for \(\mathcal M\).

Let the gap at points with a unique winning reference label be its distance in potential value to the best other label, and define it arbitrarily on the null tie set. For any \(t\ge0\), points whose gap is at most \(t\) belong, up to those ties, to the union of the unordered pair bands \(|\psi_g-\psi_f|\le t\). For unequal pressures, completion of the square confines such a band to an annulus whose interval in squared radius has length at most \(4t/|p_g-p_f|\), even if its inner radius truncates at zero. Its planar area is at most \(4\pi t/|p_g-p_f|\). For equal pressures, the band is a strip of width \(2t/|a_g-a_f|\); its intersection with the square has area at most this width times \(\sqrt2\), by slicing perpendicular to the strip normal. The checker sums these 36 quadratic and nine affine constants using outward bounds and proves the sum is below \(850\) (outward rational upper bound \(846609911/10^6\)). Therefore the small-gap layer has area at most \(850t\).

On the disagreement set of area \(\eta\), the integrated potential excess is at least the integrated gap. The layer-cake identity bounds that below by
\[
             \int_0^{\eta/850}(\eta-850t)\,dt
                  =\frac{\eta^2}{1700}.
\]
This comparison applies to all measurable labeled equal-area competitors, without interface or connectedness assumptions.

For exponent sharpness, choose a closed subsegment of positive length \(s\) strictly inside the straight reference \(AA\) interface, away from both junctions. By the embedding, sufficiently thin open rectangular strips on its two sides belong to the two distinct \(I\) chambers. Their potentials have equal quadratic weights, coincide on the line, and differ by the signed unit normal coordinate since the gradient difference on \(AA\) is a unit normal. Swap the labels of the two strips of equal width \(h\). The areas stay equal, \(\eta=2sh\), and the exact moment increase is \(sh^2=\eta^2/(4s)\). Letting \(h\) tend to zero disproves every proposed lower power with a positive uniform coefficient. No optimal numerical stability constant is claimed.

## Exact replay

The only mathematical source for the reference embedding and root is the pinned public 2544; \(\texttt{root2544.py}\) is its exact verifier leaf, SHA-256 \(5f198e176a949a0ba9e4359a5c519a042c87d7b5c987d49baef796291038ddf6\). Run \(\texttt{sha256sum -c SHA256SUMS}\), then \(\texttt{python3 -IB verify.py}\) with the leaves together and compare with \(\texttt{replay.txt}\). The reference boundary audit has 412 face-occurrence/other-label comparisons, 340 strict-value boxes, 76 endpoint derivative boxes, and maximum subdivision depth one. The least strict value floor is \(5840432615/10^{12}\). Exact algebra, directed interval arithmetic and the compact-cell critical-point proof are used, not sampling or a numerical classification. No perimeter inference, outside-disk comparison, external review or priority claim is made.
