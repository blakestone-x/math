# Four pair-factor types for five disjoint diameters: exact angular and metric refinements

**Scope.** Consider the N17 Erdős–Pach #132 branch in which the diameter graph consists of five disjoint edges and seven isolated points, and its ten pairs of diameter edges give exactly four retained monic pair-factor types. The [two-type](../five-disjoint-diameters-two-pair-types/README.md) and [three-type](../m5-three-factor-pentagon-split-exclusion/README.md) exclusions concern other charts. This note does not exclude the four-type branch. It proves an overall **at-most-three-parameter** bound, and reduces one entire continuous angular family to finitely many endpoint geometries without computing those points.

The factor types are named with the common squared-distance labels. Equal types have equal projective angle, squared midpoint distance, and energy
\[
 W_{ij}=(p_{ij}\cdot u_i)^2+(p_{ij}\cdot u_j)^2,\quad p_{ij}=m_j-m_i,
\]
by the exact single-pair invariant audit. Unit diameter directions are distinct modulo \(\pi\). All angles below are projective; the term orbit specifies an ordering of finitely many points, not necessarily an entire regular polygon.

## Exact angular projection

When there are two or three distinct projective distances, the [earlier census](../m5-three-pair-factor-dimension/README.md) gives only finite direction shapes. To handle four angular values, normalize the projective circumference to one and the first direction to zero. For \(0<\alpha_1<\cdots<\alpha_4\le1/2\) the other four positions are chosen from
\[
 \alpha_1,\alpha_2,\alpha_3,\alpha_4,1-\alpha_4,1-\alpha_3,1-\alpha_2,1-\alpha_1.
\]
They are distinct. For each remaining pair with directed gap \(g\), assign a shorter label \(\alpha_j\) and impose \(g=\alpha_j\) or \(g=1-\alpha_j\); all four labels must be used. This gives affine charts in the ordered simplex. Exact integer row reduction and rational vertex tests verify strict feasibility: a strict inequality has a witness in a nonempty compact polytope exactly when it has a witnessing vertex, and averaging one witness for each strict inequality yields a simultaneous witness. If both central slots are chosen one also imposes \(\alpha_4<1/2\).

There are 156 feasible cells. The 91 full-rank cells have fixed angle spectra \(\{1,2,3,4\}/8,\{1,2,3,4\}/9,\{1,2,3,4\}/10\), with respective counts 41, 45, 5. The 65 rank-three cells lie on twelve affine lines; the exact coordinate functions show two distinct continuous families, after translation of the direction origin:

* **55 cells, five-term progression:** \(\{0,t,2t,3t,4t\}\) modulo the projective circle.
* **10 cells, a three-plus-two coset:** a full order-three coset and two points of a second coset of the same order-three subgroup.

The classification check is symbolic in the free affine variable, not a numerical sample: a progression is found by trying two candidate positions as its first two terms and testing all five affine forms modulo integer constants. The second test finds three affine positions separated by \(1/3\) with the other two differing by \(\pm1/3\).

## A finite angular shape gives at most three endpoint parameters

Every factor type maps to a single angular value. For each angular cell the actual angular edge colors on \(K_5\) can be read at any exact strict witness. Indeed any color equation imposed on the cell holds on the whole affine solution space, and a different shorter label for the same edge would contradict distinct angle values. Refine these edge colors into exactly four nonempty factor types in every possible way, never merging edges of unequal angle. Quotient the resulting midpoint distance-color templates by vertex permutation and renaming the four square variables. There are 42 canonical templates total; 40 occur only at finite direction shapes and two can occur at continuous shapes.

For each template form the \(4\times4\) doubled midpoint Gram matrix \(G_{ij}=d_{0i}+d_{0j}-d_{ij}\). Every \(3\times3\) minor must vanish. If all midpoint distances are zero, the ten endpoints are cocircular, impossible in N17. Otherwise normalize any one nonzero squared midpoint value to one to study the midpoint shape. The exact rational Gröbner check over all 168 affine normalizations gives dimension zero for 100 and dimension one for 68, with none higher. For each Gröbner basis, dimension is obtained from the leading monomial ideal: the minimum number of variables meeting the support of each leading generator is its height. Zero and repeated midpoint labels have not been removed. Complete feasible midpoint distance tables determine their shape up to isometry also in these degenerate cases. At a fixed angular shape, the midpoint ratio dimension is thus at most one; adding midpoint scale and its relative rotation gives at most three endpoint parameters.

## Five-term angular progressions: the endpoints are finite

Here write the projective directions as multiples of an angle \(\theta\) modulo \(\pi\). There are exactly four shorter values, so each gap \(j=1,\ldots,4\) in this progression has a different angle, and thus a different factor type. The squared midpoint table is Toeplitz: \(|m_i-m_j|^2\) depends only on \(|i-j|\). The ordered first four midpoints and ordered last four midpoints are congruent. Therefore a Euclidean isometry \(T\) sends \(m_i\) to \(m_{i+1}\) for \(i=0,\ldots,3\). The consecutive midpoint square is nonzero, since otherwise the five centers would coincide.

If \(T\) is a translation or a glide reflection with nonzero translation along its axis, the three step-two midpoint displacements have a common nonzero direction. The three step-two energies then involve the cosines of three distinct doubled relative phases at spacing \(2\theta\), with nonzero coefficient \(\cos(2\theta)\). In fact \(\theta\) cannot be \(0,\pi/2\) or \(\pi/4\) modulo the relevant periods, since that would duplicate a direction among the five. The cosines cannot all agree. A pure reflection gives two alternating midpoint positions; the same argument with the four step-one energies and nonzero \(\cos\theta\) excludes it. Any collinear or repeated midpoint configurations in these alternatives are covered by the same isometry analysis.

Thus \(T\) is a rotation by some \(\sigma\) about a center. In gap class \(k\), as long as its difference is nonzero, the variable cosine in \(W_{i,i+k}\) has argument
\[
 2\psi+(2i+k)(\sigma-\theta)+\pi
\]
for some \(\psi\). The four consecutive-pair energies can be equal only if \(2(\sigma-\theta)\) is zero or \(\pi\) modulo \(2\pi\): otherwise the first three phases are distinct. In the alternating case the step-one cosine must vanish, as must the step-two cosine. The step-two differences are nonzero in this alternating case (a half-turn midpoint rotation would force repeated projective directions here), and both cosine coefficients \(\cos\theta,\cos(2\theta)\) are nonzero. The two constants differ by \(\sigma-\theta=\pm\pi/2\bmod\pi\), so their simultaneous vanishing is impossible. Therefore \(\sigma=\theta\bmod\pi\), and the midpoints and a choice of unit directions co-rotate.

The endpoints are now two concentric five-point sampled orbits with step \(\sigma\). The radii are nonzero and unequal, since otherwise there are repeated endpoints or ten cocircular endpoints. Scale them to \(1,x\), \(0<x<1\). Let \(A_j=2-2\cos(j\sigma)\), \(1\le j\le4\). These are four distinct positive values by distinctness of the projective angles. The same-ring squares are \(A_j,x^2A_j\), all nondiameters; with only seven common levels these eight entries need at least one overlap \(x^2=A_a/A_b\), \(a\ne b\).

For fixed \(u=e^{\mathrm i\sigma}\), this gives finitely many \(x\). It also gives finitely many relative phases. To see the latter, for each \(j\) the two signed cross offsets occur. With \(r_j\in(0,\pi)\) the shorter circular magnitude of \(j\sigma\) and \(\delta\ge0\) the matching deviation from antipodal, the requirement that only the matching pair is diametral forces \(\delta<r_j/2\): otherwise the signed shift toward antipodal weakly improves the matched distance. The four cross values \(1+x^2+2x\cos(r_j-\delta)\) are distinct. The same-ring union has at least five values, since two unequal scaled sets of positive reals of size four cannot coincide. Thus some cross value must equal a same-ring value to fit seven nondiameters, a finite phase condition at each fixed \(u,x\).

Finally there are finitely many \(u\). If there are two distinct same-ring overlaps, two distinct ratios \(A_a/A_b\) must agree. Their twelve nontrivial oriented Laurent ratios are mutually distinct as functions, because \(A_j=-(u^j-1)^2/u^j\) and the noncommon cyclotomic exponent profiles of \(j=1,2,3,4\) are \(0,\Phi_2,\Phi_3,\Phi_2\Phi_4\); the twelve exponent differences are distinct. Thus each two-overlap equation has only finitely many \(u\).

If there is exactly one overlap, the ring union already has seven values, so both signed step-one cross values \(C_+,C_-\) must be chosen from those ring levels. Write \(r=x\cos\delta,s=x\sin\delta\), with a possible swap of the two signs. Their sum and difference determine \(r,s\) as rational functions of \(u\):
\[
 C_++C_-=2(1+x^2)+4r\cos\sigma,\qquad
 C_+-C_-=4s\sin\sigma,\qquad x^2=A_a/A_b.
\]
The two trigonometric denominators are nonzero because all five projective positions are distinct. The rational equation \(r^2+s^2=x^2\) is nonidentical for every choice of ring assignments. Evaluate its limit along real \(\sigma\to0\): \(x^2\to(a/b)^2\ne1\), each selected ring value is \(O(\sigma^2)\), \(r\to-(1+x^2)/2\), and \(s\to0\). The residual limit is \((1-x^2)^2/4>0\). Thus again only finitely many \(u\) are possible. This proves finiteness of the entire AP endpoint part. Its angles on the unit circle, normalized coordinates, and any completion points are algebraic: the surviving (u)'s solve nonzero Laurent equations, the radius ratios and phase coordinates satisfy the displayed algebraic equations, and completion at fixed endpoints uses circle intersections or linear equations. No metric solution count is asserted.

## Three-plus-two cosets: orbit form and a third parameter at most

Write the projective directions in the full coset as \(A_i\) with angles \(i\pi/3\), \(i=0,1,2\), and in the other coset as \(B_j\) with angles \(\tau+j\pi/3\), \(j=0,1\). The within-coset angle is \(\pi/3\), so its midpoint square is common to the three \(A\)-pairs and the single \(B\)-pair. For each \(i\), the two cross pairs \((A_i,B_0)\) and \((A_{i+1},B_1)\) (cyclic indexes in the first coset) are in the same factor type.

The common within-coset midpoint square cannot vanish. Otherwise each coset collapses to a single midpoint; if these two midpoints were the same, the forbidden cocircular case results. For their nonzero constant difference of argument \(\psi\), equality of the energies in the paired cross incidences requires
\[
 \cos(\tau-i\pi/3)
 \big[\cos(2\psi-\tau-i\pi/3)-\cos(2\psi-\tau-i\pi/3-2\pi/3)\big]=0.
\]
At most one coefficient vanishes. Each remaining implication forces \(2\psi-\tau-i\pi/3-\pi/3\) to be a multiple of \(\pi\), and two different \(i\)'s cannot satisfy this.

Thus the first three midpoints form an equilateral triangle. Their within-coset energies force the step of the equilateral orientation to be \(-2\pi/3\), the representative co-rotating with the projective direction step \(\pi/3\): with the other orientation the three doubled phase arguments are distinct. Let \(R>0\) be the midpoint triangle radius. The three squared-distance equalities between \(B_0\) and \(A_i\) and between \(B_1\) and \(A_{i+1}\) force the second \(B\)-midpoint to be the rotation of the first through the same \(-2\pi/3\), by uniqueness from three noncollinear anchors. Their mutual distance equals the equilateral side length, so the \(B\)-midpoints also have radius \(R\) about the same center. This describes the common-circle midpoint shape, including both orientations of the coset ordering.

For each of the two cosets, let \(\psi\) measure the angle between a chosen midpoint radius and its unit diameter direction. The endpoints belonging to that coset supply four squared nondiameters:
\[
 3R^2+3/4\pm3R\cos\psi,\qquad
 3R^2+1/4\pm\sqrt3\,R\sin\psi.
\]
The first two are within the two corresponding endpoint orbits. The second two are the two nonmatching cross pairs of orbit steps \(+1,-1\); both occur even in the two-member coset. These formulas follow by writing the two initial endpoints \(R e^{\mathrm i\psi}\pm1/2\) and rotating them through \(-2\pi/3\). With phases \(\psi_A,\psi_B\), the eight functions are pairwise nonidentical in the continuous variables. Seven available nondiameter labels therefore force the vanishing of at least one nonzero real analytic difference. The exact orbit model has parameters \((R,\psi_A,\psi_B,\tau)\). A collision between different constant offsets determines \(R\) from the phases, while a collision with equal offsets forces a nonidentical analytic relation between the phases. Thus each collision locus has dimension at most three. No claim is made that these hypersurfaces are empty.

All three parts give a total dimension bound of three up to similarity. Fixed-endpoint finite completion makes the bound apply also to any full N17 configurations in this four-type branch. Run the companion exact Python/SymPy 1.14 verification for the angular projection, ratio profile check, and midpoint Gram chart counts.

**Further results:** the [progression family is excluded](../m5-four-factor-ap-exclusion/README.md), and the [continuous three-plus-two family has dimension at most two](../m5-four-factor-ap-exclusion/coset-two-parameter.md).
