# Every nontrivially truncated Euclidean ball has infinite exact volumetric Helly number

Blake Stone — mathematical research note, 31 December 2026

## Source and statement

John A. Messina and Pablo Soberón, *Isometric and affine copies of a set in volumetric Helly results*, Computational Geometry 103 (2022), 101855, DOI 10.1016/j.comgeo.2021.101855, arXiv:2010.04135v1, https://arxiv.org/pdf/2010.04135, define W_iso(K) = {c+αAK : A∈O(d), α∈R, c∈R^d} in Section 1, and define its exact Helly number for the volume in Section 2 as the ordinary witness-family Helly number of members of volume at least one. Theorem 1.0.1 proves infinite exact Helly number when some closed hemisphere of the minimum enclosing sphere has contact with K of spherical measure zero. This includes polytopes but does not cover a ball with a small cap removed. Example 3.0.3 and Problem 3.0.4 (p. 6 of the preprint) expressly ask whether the convex hull of a sphere with a circular cap removed has a finite exact volumetric Helly number. Their Section 5, Problems 5.0.1–5.0.2, separately asks the unrestricted isometric and affine classifications; these are also reiterated as Questions 5.1–5.2 in M. Naszódi, *Quantitative Helly-type problems*, Analysis Mathematica 51 (2025), 1421–1428, DOI 10.1007/s10476-025-00127-z. We solve the specific cap problem, not the two unrestricted classifications.

Fix d≥2 and a∈(-1,1), and set
  K_a = {x∈R^d : ||x||≤1, x_1≤a}.
This compact convex body is the closed convex hull of the sphere after removal of the open cap {u∈S^{d−1}:u_1>a}; this is the compact cap-truncated body considered in the cited problem (if the cap boundary is removed too, take the closure). It has positive volume. Its similarity class is unchanged by rescaling to volume one.

**Theorem.** For every d≥2, every -1<a<1 and every positive integer h, there is a finite family of closed halfspaces in R^d such that the intersection of any h or fewer halfspaces contains a set congruent to K_a, but the intersection of the entire family contains no set congruent to K_a and no similar copy of volume at least |K_a|. In particular W_iso(K_a) has infinite exact Helly number for the volume. This answers the actual Problem 3.0.4 negatively in every dimension, including arbitrarily small removed caps. The same assertion holds with any fixed positive target volume by a simultaneous scaling of the construction. No claim about affine copies of arbitrary determinant, or arbitrary non-ball bodies, is made.

## 1. Support formula and planar poses

Write s=√(1−a²)>0, δ=arccos a∈(0,π), e_1,e_2 for the first two standard basis vectors, E=span(e_1,e_2), and let u(φ)=cosφ e_1+sinφ e_2. For a unit vector n, put K(n)=B^d∩{x·n≤a}; any congruent copy of K_a is exactly z+K(n) for some translation z and unit n, since an orthogonal transformation (including a reflection) maps the defining ball to itself and its cap normal e_1 to n.

For unit u the support h_{K(n)}(u) depends on t=n·u:
  H(t)=1 if t≤a, and H(t)=a t+s√(1−t²) if t>a.              (1)
For t≤a the maximizing point u of the unconstrained unit ball is feasible. For t>a, it is infeasible. The maximum over the truncated ball must then occur on x·n=a: otherwise it would be an interior point of the halfspace constraint and a local maximum of u·x over the ball, hence its unconstrained unique maximizer u, contradiction. Decomposing x=a n+v with v⊥n, ||v||≤s yields the displayed support by Cauchy–Schwarz. This also handles t=1, when u is parallel to n. The function H is nonincreasing on [-1,1]: constant up to a; on (a,1), its derivative is a−s t/√(1−t²)<0, since t/√(1−t²) is strictly increasing on (-1,1) and equals a/s at t=a.

Let R_θ denote planar rotation through angle θ in E and identity on E^⊥. Define v_±=a e_1 ± s e_2. If n=u(θ) and 0<φ−θ<δ, formula (1) gives
  h_{K(u(θ))}(u(φ))=u(φ)·R_θ v_+.
If -δ<φ−θ<0 it gives the same expression with v_−. This follows directly because cos(φ−θ)>a in either range and the sign of sin(φ−θ) fixes which side of the transverse component occurs. In either range it is valid in all dimensions because the maximizing linear functional is in the plane E. In particular the two-dimensional support faces determine the needed support constraints.

Choose φ_+∈(0,min(δ,π/2)) so that a cotφ_+ + s>0. For a≥0 any such angle works. For a<0, δ>π/2, so an angle sufficiently close to π/2 from below works. Write c=cotφ_+>0. Choose
  b_+ = u(φ_+)·v_+,
and for θ sufficiently close to zero define
  U(θ)= b_+/sinφ_+ − c (R_θ v_+)_1 − (R_θ v_+)_2.        (2)
In particular U(0)=0. Consider the two fixed anchoring halfspaces
  H_0={x:x_1≥−1},       H_+={x:u(φ_+)·x≤b_+}.
For every θ close enough to zero, the exact pose
  P_θ = U(θ)e_2 + K(u(θ))                                  (3)
lies in both anchors. Indeed (-e_1)·u(θ)=−cosθ≤a near zero because a>−1, so the support opposite e_1 is 1; translation in e_2 does not change it. The other anchor follows with equality from (2) and the positive-branch support formula.

For p>0 near c choose the unique φ(p)∈(-π/2,0) with cotφ(p)=−p. Then φ(c)=−φ_+. For θ close enough to zero and p close enough to c, the negative-branch support formula holds for φ(p). This can be made uniform by taking sufficiently small fixed intervals for θ and p, because both branch inequalities are strict at θ=0,p=c. For any real b write
  L_{p,b}(θ)=b/sinφ(p) + p(R_θ v_−)_1 − (R_θ v_−)_2.       (4)
The halfspace H_{p,b}={x:u(φ(p))·x≤b} contains the pose P_θ exactly when U(θ)≥L_{p,b}(θ), because its normal has negative e_2 component. Note that the translation has no e_1 component. Expanding the rotations in (2) and (4) gives
  L_{p,b}(θ)−U(θ)
      = b/sinφ(p) − b_+/sinφ_+
          + A(p)cosθ + B(p)sinθ,                           (5)
  A(p)=a(p+c)+2s,       B(p)=s(p−c).
Here (R_θ v_−)_1=a cosθ+s sinθ, (R_θ v_−)_2=a sinθ−s cosθ, and (R_θ v_+)_1=a cosθ−s sinθ, (R_θ v_+)_2=a sinθ+s cosθ, which verifies every sign in (5).

At p=c, A(c)=2(ac+s)>0 and B(c)=0. Restrict p to a sufficiently small open interval about c so that A(p)>0 and all support branches used above hold uniformly for some θ-neighborhood of 0. Then
  θ_*(p)=arctan(B(p)/A(p)),      R(p)=√(A(p)²+B(p)²)>0
are smooth, and θ_*'(c)=s/[2(ac+s)]>0. By the ordinary inverse function theorem, their peak angles θ_*(p) fill an open interval containing zero. Choose a fixed nondegenerate compact interval J=[-j_0,j_0] with j_0>0 small enough to be contained inside that image and inside the common support-branch θ-neighborhood. Reduce j_0 if necessary so that any θ,θ'∈J have |θ−θ'|<π, and all directions u(φ_+) and u(φ(p)) for p in the chosen parameter interval satisfy cos(φ−θ) > max(a,0) for θ∈J. This last condition is possible since cosφ_+>0 and cosφ_+>a at the reference point and similarly for −φ_+.

For each desired center t∈J and each width parameter ε∈(0,π), choose p with θ_*(p)=t. Since sinφ(p)≠0, we can choose the halfspace offset b so that
  b/sinφ(p)−b_+/sinφ_+ = −R(p)cos ε.
For this choice (5) becomes
  L_{p,b}(θ)−U(θ)=R(p)[cos(θ−t)−cos ε].                   (6)
On θ∈J, the pose P_θ therefore violates this halfspace exactly for |θ−t|<ε. The common upper anchor converts a family of halfspace constraints into precisely adjustable short forbidden intervals of planar cap orientations.

## 2. Exclusion also for translated and nonplanar orientations

The construction must rule out all congruent copies, not just the designated one-parameter poses. Choose an open neighborhood N of e_1 on S^{d−1} small enough that for n∈N:

(a) n·(-e_1)≤a;

(b) the orthogonal projection of n to E is nonzero, and on normalizing it we obtain u(θ) with θ∈int J.

This is possible by a>−1 and continuity of projection and angle near e_1. Write the projection as r u(θ), 0<r≤1. For every unit normal u=u(φ) in E used in the upper or lower constraints, u·u(θ)>max(a,0), as arranged above. Hence n·u=r u(θ)·u≤u(θ)·u, and the nonincreasing support formula (1) gives
  h_{K(n)}(u)≥h_{K(u(θ))}(u).                              (7)
Thus out-of-plane tilt cannot relax any of these support constraints. Translation components in E^⊥ have no effect on them.

Suppose a congruent copy z+K(n), n∈N, lies in both anchors. By (a) and (1), its support in −e_1 equals 1−z_1, so H_0 implies z_1≥0. By (7) and the upper anchor,
  cosφ_+ z_1 + sinφ_+ z_2 + u(φ_+)·R_θ v_+ ≤ b_+,
and because cosφ_+>0 and sinφ_+>0 this implies
  z_2 ≤ U(θ)−c z_1 ≤ U(θ).                                 (8)
If the copy also lies in H_{p,b}, then by (7) and the negative branch
  cosφ(p) z_1 + sinφ(p) z_2 + u(φ(p))·R_θ v_− ≤ b.
Divide by sinφ(p)<0, reverse the inequality, and rearrange:
  z_2 ≥ L_{p,b}(θ)+p z_1 ≥ L_{p,b}(θ).                     (9)
Therefore every congruent copy with cap normal in N and contained in these three halfspaces must satisfy L_{p,b}(θ)≤U(θ). The forbidden interval from (6) is a necessary exclusion for all such copies, not only for planar rotations or the selected translations. The perpendicular dimensions impose no hidden restrictions because all the normals in these particular halfspaces lie in E.

## 3. Localizing all candidate cap normals by a fixed compact background

There is η>0 such that every congruent copy z+K(n) contained in K_a+η B^d has n∈N. Suppose otherwise. Then for η_j↓0 there are copies z_j+K(n_j) contained in K_a+η_j B^d with n_j∉N. Write these copies as z_j+A_j K_a for A_j∈O(d), n_j=A_j e_1. The family of translations is bounded: fix x_*∈K_a, then z_j+A_j x_* is in the bounded set K_a+B^d for large j and A_j x_* is bounded. O(d) is compact, thus along a subsequence z_j→z and A_j→A. The cap normals satisfy n=Ae_1∉N since the complement of N is closed. Hausdorff convergence of these compact bodies implies z+A K_a⊂K_a. Both have the same positive volume. A proper inclusion of full-dimensional compact convex bodies has strictly unequal volume: if a point of the larger body lies outside the smaller closed set, a small convex combination toward an interior point of the larger body is still outside the smaller set and has an open neighborhood inside the larger body. Therefore z+A K_a=K_a.

For completeness the cap normal is geometrically unique under equality of sets. The boundary of K_a consists of the spherical patch and its flat disk facet {x·e_1=a, ||x||≤1}. This facet is the unique maximal face of dimension d−1: the unit ball is strictly convex, so any nontrivial line segment in the boundary lies in the cutting hyperplane. Indeed a strict combination of distinct points in the ball is strictly inside the ball; if it is still on the boundary of K_a it must meet the cut plane, forcing both original points there. The facet has nonempty relative interior because a∈(-1,1), and its outward unit normal is e_1 rather than -e_1. Any orthogonal isometry carrying K_a to itself must carry that unique facet and its outward normal to itself; thus Ae_1=e_1. Contradiction to n∉N. This proves the localization lemma, including d=2.

The exact poses P_θ of (3) converge uniformly in Hausdorff distance to K_a as θ→0, since R_θ→I and U(θ)→0. Pick a fixed closed interval I=[-i_0,i_0]⊂int J, i_0>0, small enough that every P_θ, θ∈I, is contained in K_a+(η/3)B^d. We may use their convex hull as a compact background C, since K_a+(η/3)B^d is convex. To obtain a halfspace-only construction we instead choose a compact polytope Q containing K_a+(η/3)B^d and contained in K_a+η B^d. The elementary outer polytope approximation theorem for compact convex bodies supplies Q; one direct construction takes finitely many support halfspaces of K_a+(η/3)B^d with normals forming a sufficiently fine spherical net. For nets tending to the whole sphere, intersections are uniformly bounded after including the coordinate directions and converge in Hausdorff distance to that body: every bounded sequence of points satisfying increasingly dense support tests has only limit points satisfying all support tests, hence in the body. Taking a finite sufficiently fine net gives the desired inclusion. This uses only separation and compactness.

Use all defining facet halfspaces of Q, together with the two anchors H_0 and H_+, as the fixed background constraints. Every P_θ with θ∈I belongs to all background constraints, and any congruent copy in the intersection of all background constraints has cap normal n∈N by Q⊂K_a+ηB^d. In particular its planar projected orientation θ belongs to int J. The localization uses the unique original scale and does not rely on any assumption of uniqueness of a feasible pose in Q itself.

## 4. Arbitrarily many independent forbidden orientation intervals

Fix a proposed Helly number h≥1 and choose ε>0 so small that ε<π and 2hε<|I|=2i_0. The open intervals (t−ε,t+ε), t∈J, cover the compact interval J. Choose a finite subcover with centers t_1,...,t_M. For each center use (6) to choose parameters p_i,b_i and the associated lower halfspace H_{p_i,b_i}. Form one finite family consisting of the halfspaces defining Q, both anchors and these M lower halfspaces.

Consider any subfamily of at most h members. At most h of its lower halfspaces are selected, and their corresponding forbidden intervals have total length at most 2hε<|I|. Hence some θ∈I belongs to none of these selected open intervals. The congruent pose P_θ from (3) lies in every background halfspace, including any not selected. It meets each of the selected lower halfspaces because (6) is nonpositive there, equivalent to feasibility of P_θ by (4). Thus every subfamily of at most h members contains a congruent copy.

On the other hand, a congruent copy in the full intersection must have n∈N by the compact background, and hence projected orientation θ∈J. At least one forbidden interval contains θ by the finite covering of J. For this lower halfspace equation (6) gives L_{p_i,b_i}(θ)>U(θ), contradicting simultaneous (8) and (9). No congruent copy lies in the full intersection.

Finally a larger similar copy cannot lie there either: a homothetic contraction of such a copy into itself about any of its interior points produces a congruent copy. In formulas, a similar copy is z+λAK_a with λ>1 and A orthogonal (a negative scaling is absorbed into A); choose any point p in it and apply the homothety x↦p+(x−p)/λ. Convexity keeps the resulting congruent copy inside the larger copy. Thus feasibility of volume ≥|K_a| would imply feasibility of a congruent copy, which has just been ruled out. Rescale all bodies and halfspaces simultaneously so the target volume is one as in the source definition. Since h was arbitrary, the exact volumetric Helly number is infinite. The theorem is proved.

## 5. Attribution and scope

Theorem 1.0.1 in Messina–Soberón covers certain strongly truncated cases (for example the contact set lies in a hemisphere) by an enclosing-sphere probabilistic rotation argument. Their example with cap measure approaching a hemisphere provides growing finite lower bounds, and Problem 3.0.4 explicitly asks the exact finiteness question. The above argument instead uses the two support branches from the two endpoints of a planar circular cap chord, a shared upper constraint and freely shifted lower support constraints yielding intervals of excluded orientation. The compact localization prevents unmodeled translations and nonplanar rotations. In particular the argument applies even when a is arbitrarily close to 1, when the contact set covers nearly all the sphere; this is precisely the regime not handled by their hemisphere hypothesis. The source's exact affine and arbitrary-shape classification problems remain outside our claim. The case a=1 is the ball and is not covered; a=-1 has zero volume.

Source gate: direct current journal abstract and full preprint arXiv:2010.04135 Sections 1–3 and 5 consulted. Naszódi's 2025 survey Questions 5.1–5.2 explicitly restates the broader questions and credits Messina–Soberón. Targeted searches using the exact Problem 3.0.4 identifier, truncated/cap ball exact Helly, authors, and source ID found the source and its citations but no matching finite-halfspace construction. Own main exact source ID search returned zero before this work, and raw WRS and AIRR indices returned no records matching the source ID or the exact affine/isometric-copy Helly terms. Independent prior screen and mathematical cold audit requested before publication. Classical support functions, outer polyhedral approximation and finite compact interval covering are standard, and are not novelty claims.