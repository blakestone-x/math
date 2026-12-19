# Regular rank-two cusps have limiting moments above two

This is a restricted shell estimate, not a completion beyond two. It applies on a compact separated mark window, in a fixed chart of 3880. Put d>=5. In a dyadic shell R take a lattice admitting two independent dual vectors of lengths <=C/R, with shortest dual >=c/R, λ_d(L)<=CR, and with annihilator lattice L_0 of the chosen dual plane D of covering radius Q<=C R^-2/(d-2). One may count all admissible marked pairs; no measurable choice of a preferred pair is needed. For a sign partition into two supports of size >=2, choose one outside support K of size k<=floor((d+2)/2)<=d-2, possible for all d>=5. Let U be its full span of coordinate rows and \(\delta=\inf_{x\in D,\|x\|=1}\|P_{U^\perp}x\|\). Equivalently this is the smallest sine of the two-subspace principal angle, equal to the least singular value of \(P_{D^\perp}|_U\). This equality holds since the maximal cosines of the angle are equal for adjoint projections.

For δ>0, the map B from V=D^perp to the K outside coordinates has smallest singular value >=c_W δ, by compact support row conditioning. Its pseudoinverse makes a point z* of norm O_W(Q/δ) in V with all these coordinates >=(1+max_l||f_l||)Q. The nearest L_0 point retains strictly positive coordinates on K and norm O_W(Q/δ). Therefore any contributing generator difference v has on the other support some coordinate \(i\) with \(|v_i|\le C_W (Q/\delta)\|f_i|_V\|\), by adding that L_0 point to that endpoint. This means its lattice point in its layer lies in a strip with intrinsic width O_W(Q/δ), since the gradient cancels. Vanishing gradient is a null angular event and would only make the inward criterion stronger. With padding Q the width order is unchanged.

Candidates have length O(R) by the midpoint argument of 3880, since λ_d(L)<=CR. The two chosen dual vectors have bounded integer evaluation on this ball, hence O(1) layers. For each layer, L_0 covolume is the covolume of the primitive planar dual sublattice \(L^*\cap D\), at least c'/R² by the λ_1(L*) lower bound and planar Minkowski. Voronoi comparison with an O(R)-radius (d−2)-ball yields shell count
\[
 G_{\mathrm{chart,sign}}\ll_W R^d\min(1,R^{-d/(d-2)}\delta^{-1}).
\]
Multiplicity of choosing a pair is immaterial for upper estimates; use a mark on two ordered independent dual vectors. Rogers rank-two mean gives marked count O(R^-2d) for vectors of length <=C/R. The event implies the existence of an ordered independent short dual pair whose plane makes the small principal angle forced by the pointwise count. In the Rogers integral, drop the conditioning on the annihilator shape and all other eligibility requirements after obtaining this implication. The remaining Lebesgue measure for pairs in the two short balls is rotation invariant; this avoids assuming any independence between the shape and the directions. A δ-net on the unit circle of the rotated dual plane has O(1/δ) points; each independently of others is marginally uniform under common rotation, so
\[
 \Pr(\inf_{\|x\|=1,x\in D}\|P_{U^\perp}x\|\le\delta)\ll_W \delta^{d-k-1}.
\]
No independence is claimed: bound the projected uniform sphere coordinates for an individual net point near zero and union. The deterministic rotation net can be fixed for each initial plane. Therefore shell mass with count ≥N is
\[
 O_W\left(R^{-2d}\min\{1,(R^{d-d/(d-2)}/N)^{d-k-1}\}\right),\qquad R\gg N^{1/d}.
\]
Set \(\beta=d-k-1\ge1\). Summing dyadically yields for this rank-two compact-shape sector tail O(N^-p log(2N)) where
\[
 p=\min\{2+\beta/(d-2),\, 2(d-2)/(d-3)\}>2.
\]
This gives an explicit power gain for genuine regular rank-two cusps, making them an unlikely mechanism for divergent second moment. It does not treat poorly conditioned normalized annihilator lattices, noncompact weights, rank-one cusp sectors, or the entire law. Next test is to combine intermediate scales of the second shortest dual with angle and nested-width estimates. A separate cold audit checked the covolume factorization, rank and principal-angle identity, Rogers unfolding without conditional independence, and both endpoints in the dyadic sum. The restricted estimate complements the [unrestricted moments below two](../all-fixed-mark-haar-moments-below-two-3987/theorem.md) and is not an improvement of the unrestricted cutoff.
