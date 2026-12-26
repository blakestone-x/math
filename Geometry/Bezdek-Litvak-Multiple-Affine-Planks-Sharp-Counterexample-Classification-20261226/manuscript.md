# The multiple affine plank problem: explicit finite disproofs for every multiplicity, sharp dimension-free bound, and constructive all-body classification

Internally audited mathematical proof and prior-aware review, 26 December 2026. K. Bezdek and A. Litvak, *Packing convex bodies by cylinders*, Discrete & Computational Geometry 55 (2016), 725–738, DOI 10.1007/s00454-016-9760-z, arXiv:1507.05115v2, https://arxiv.org/pdf/1507.05115v2, Remark 3.2, printed p.3, asks whether the sum of relative widths of planks in an r-fold covering of an origin-symmetric convex body is always at least r, and explicitly highlights r=2. The source defines r-fold as every point contained in at least r sets. We disprove the statement for every r>=2, including r=2 by three closed planks in a three-dimensional octahedron. The sharp universal lower bound over all dimensions is actually 1 for each multiplicity, by Ball's existing single-cover theorem. We also give a constructive finite-plank classification of the bodies that satisfy the original inequality at every multiplicity. This last classification is closely connected to Gardner's 1988 characterization of relative-width measures, and classical fractional plank covering literature is explicitly credited; neither the measure characterization nor the Euclidean fractional optimum is claimed new. Priority of the specific finite counterexamples is provisional; no claim of first proof.

## 1. Definitions and statements

A convex body is compact, convex, and full-dimensional in R^d. For nonzero linear functional u, denote m_u=min_{x∈K}u·x, M_u=max_{x∈K}u·x, width w_u=M_u−m_u>0. For any closed interval [a,b], the plank P={x:a≤u·x≤b} has relative width (b−a)/w_u. This is equal to the Euclidean plank width divided by the width of K in the same orthogonal direction, irrespective of normalization of u. A finite indexed family of planks is r-fold if each point of K lies in at least r members. We may assume members distinct: wherever rounding below gives repeated copies, a tiny enlargement of each copy to a different interval preserves the covering and all strict counterexample inequalities.

**Theorem A.** For every integer r≥2 and every d≥r+1, there exist d distinct planks forming an r-fold cover of the unit ℓ¹-ball in R^d with total relative width exactly d/(d−r+1)<r. In particular r=2 fails for a three-dimensional octahedron with three planks of relative width 1/2 each. For fixed r≥1, the infimum of total relative width over all finite r-fold coverings of all centrally symmetric convex bodies in all finite dimensions is exactly 1.

**Theorem B.** Already in the plane, an eight-member family of distinct closed planks covers an origin-symmetric square at least three times and has total relative width 8/3<3. Hence in the plane the assertion fails at every integer r≥3. The planar r=2 restriction is not settled here. The source's highlighted r=2 question has no such planar restriction and is fully answered by Theorem A.

**Theorem C.** For an arbitrary full-dimensional convex body K, the following are equivalent:
(i) for every positive integer r and every finite r-fold plank cover of K the sum of relative widths is at least r;
(ii) K is an ellipsoid of dimension d≤3 (including intervals in dimension one).
The necessity proof explicitly constructs finite integer-multiplicity covers failing the inequality whenever (ii) fails, without relying on infinite-dimensional linear programming. Moreover a failing body has failing covers at every sufficiently large integer multiplicity. The characterization of all-direction relative-width measures itself is classical; the statement here concerns actual finite closed planks and includes a concrete elementary certificate. We do not claim that the original one-fold affine plank conjecture for nonsymmetric bodies has been resolved.

## 2. Three-plank octahedron counterexample and dimension-free sharpness

Let K={x∈R^d: Σ_i |x_i|≤1}. Its width perpendicular to the ith coordinate is 2. For d≥r+1 put a=1/(d−r+1) and use the d distinct planks
P_i={x∈R^d: −a≤x_i≤a}, i=1,...,d.
If a point of K were excluded from at least d−r+1 planks, at least that many coordinates would have absolute value strictly greater than a (closed planks). Their sum would be strictly greater than (d−r+1)a=1, impossible. Thus every point belongs to at least r planks. Each plank has width 2a, relative width a. Total is da=d/(d−r+1). The inequality da<r is equivalent, for r>1, to d>r, exactly the stipulated range. At d=3,r=2, these are the x,y,z strips around coordinate hyperplanes of half-width 1/2, so each point is in at least two and their total relative width is 3/2, strictly less than 2. This uses only closed planks, no multiplicity convention or boundaries of measure zero.

For any r-fold covering with r≥1 it is in particular a one-fold cover, so Ball's theorem (*The plank problem for symmetric bodies*, Invent. Math. 104 (1991), 535–543) supplies the lower bound 1 on total relative width for symmetric K. For every fixed r≥2 the above d/(d−r+1) tends to 1 as d→∞. For r=1 a single plank containing a full projection interval realizes cost 1. Hence best dimension-independent lower bound is exactly 1, not r or any quantity growing with r. No claim of optimality for fixed dimension or fixed body follows from this global infimum.

## 3. An eight-plank planar counterexample

Let K=[−1,1]². The coordinate projections x,y and diagonal functionals u=(x+y)/2, v=(x−y)/2 all have range [−1,1], so interval length/2 is relative width. Use these eight closed planks:
 x∈[−1,−2/3], x∈[2/3,1],
 y∈[−1,−2/3], y∈[2/3,1],
 |u|≤2/3, |v|≤2/3,
 |u|≤1/3, |v|≤1/3.
The four outer coordinate strips contribute 4·(1/6)=2/3. The four diagonal planks contribute 2(2/3+1/3)=2. Total 8/3.

For every x,y, put A=|x|, B=|y|. The unordered values {|u|,|v|} equal {(A+B)/2, |A−B|/2}. If A,B<2/3, both large diagonal planks contain the point, and the smaller diagonal absolute value is at most 1/3, so one small diagonal plank does too. If A≥2/3 and B≥2/3, two coordinate planks contain the point and the smaller diagonal absolute value is at most 1/2≤2/3, giving a third. Exactly one of A,B is at least 2/3: one coordinate plank contains the point. If both diagonal absolute values are ≤2/3, the two large diagonal planks supply the other two. If the larger diagonal absolute value is >2/3, the smaller is at most 1−(A+B)/2<1/3 because their sum is max(A,B)≤1; the large and small planks for that same diagonal supply two. All cases include boundary equality, so covering multiplicity is at least three.

For any r≥3 add r−3 distinct full-width planks, each containing K, taking different directions if necessary. Cost becomes r−1/3<r. Thus even fixed two-dimensional symmetric body fails for all r≥3. No planar double-cover counterexample asserted.

## 4. Rounding lemma: continuous fractional certificate to actual finite planks

Let `t_i(x)=(2u_i·x−M_{u_i}−m_{u_i})/(M_{u_i}−m_{u_i})` be a normalized linear-affine coordinate, taking values in [−1,1] on K and attaining both endpoints. Suppose finitely many nonnegative continuous functions g_i:[−1,1]→[0,∞) satisfy
 Σ_i g_i(t_i(x)) ≥ C >0 for every x∈K,
and
 W := Σ_i (1/2)∫_{−1}^1 g_i(t)dt < C.
Then for every sufficiently large integer r, there exist finite r-fold plank covers of K of total relative width <r.

Proof. Partition [−1,1] into finitely many equal closed intervals J_j with disjoint interiors. By uniform continuity of the finitely many g_i, their upper Riemann sum W_M=Σ_i Σ_j |J_j| sup_{J_j}g_i/2 tends to W. Fix partition M with W_M<C. On interval J_j for coordinate i take n_ij=ceil(r sup_{J_j}g_i/C) copies of the closed plank t_i(x)∈J_j. For any x, choose one interval containing t_i(x) for each i. The number of planks containing x is at least Σ_i ceil(r g_i(t_i(x))/C)≥r; multiple endpoints only help. Relative-width sum is
 Σ_i Σ_j n_ij |J_j|/2 ≤ r W_M/C + k,
where k=#functions, since interval relative widths sum to one for each i. For r>k/(1−W_M/C) this is strictly less than r. All positive integer r larger than this fixed bound work. If family interpreted as distinct rather than indexed copies, enlarge every copy by different sufficiently small amounts in the same direction, avoiding collisions with finitely many other planks. This preserves multiplicity everywhere, changes each width continuously, and keeps strict total width deficit. This proves the lemma.

This standard finite rounding idea is entirely explicit and avoids assumptions about duality in infinite hypergraphs. It also explains why a fractional obstruction is a genuine obstruction to the finite problem for sufficiently large multiplicity, but cannot alone settle a prescribed small r such as 2.

## 5. Classification: direct certificates for every body except low-dimensional ellipsoids

In this section C>0 in the rounding lemma is not necessarily an integer; rounding rescales by r/C. All underlying identities are exact.

### 5.1 Nonsymmetric bodies

For arbitrary K, midpoint of the projection interval in direction u is c(u)=(M_u+m_u)/2. The function c(u) is continuous and real-homogeneous, and it is additive if and only if c(u)=u·z for a vector z. In that case h_{K−z}(u)=h_{K−z}(−u) for all u, so K is centrally symmetric about z by uniqueness of a compact convex body from its support function. Conversely central symmetry gives this midpoint formula.

If K is not centrally symmetric, choose u,v with c(u+v)−c(u)−c(v)≠0 by failure of additivity. None of u,v,u+v is zero, since c is odd. The three functions of actual projection coordinates +s_(u+v), −s_u, −s_v sum identically zero on K, but their sum of uniform mean values is precisely nonzero midpoint difference. Multiply all three by −1 if necessary to make this sum negative. Express each as a continuous affine function F_i(t_i) of the normalized coordinate, and add a constant a_i≥−min F_i to make g_i=F_i+a_i nonnegative. The sum over x is the constant C=Σ a_i; increase all a_i by one if necessary to guarantee C>0. Uniform integral sum equals C plus the strictly negative mean difference, hence W<C. Rounding lemma proves failure at all large r.

### 5.2 Symmetric nonellipsoids

Translate the symmetry center to zero; relative widths and covering multiplicity are affine invariant. Let h(u)=max_{x∈K}u·x, a norm on the dual because K is symmetric full-dimensional. A symmetric convex body is an ellipsoid iff h(u)^2 is a positive-definite quadratic form, by support functions of ellipsoids. By the Jordan–von Neumann parallelogram characterization, this is equivalent to the identity
 h(u+v)^2+h(u−v)^2=2h(u)^2+2h(v)^2 for all u,v.
For completeness, the characterization follows by polarizing Q(u)=h(u)^2 as B(u,v)=[Q(u+v)−Q(u−v)]/4. The parallelogram identity implies the additive midpoint relation B(u+w,v)+B(u−w,v)=2B(u,v), with B(0,v)=0 and B(2u,v)=2B(u,v), hence additivity and real linearity by continuity; symmetry gives a bilinear form, and B(u,u)=Q(u)>0 for nonzero u.

If K is not an ellipsoid, take u,v violating the displayed identity; u,v,u+v,u−v are nonzero (otherwise it is automatically equality). Set directions w_1=u+v,w_2=u−v,w_3=u,w_4=v with coefficients a_1=a_2=1,a_3=a_4=−2. For all x∈K,
 Σ_i a_i (w_i·x)^2=0
by expansion of squares. But the sum of uniform projection means of these square functions is
 D=(1/3)Σ_i a_i h(w_i)^2≠0,
since on [−h,h] the uniform expectation of s² is h²/3. Flip all coefficients if needed to have D<0. In normalized variables t_i=w_i·x/h(w_i), take F_i(t)=a_i h(w_i)^2 t² and add nonnegative constants b_i making g_i nonnegative, choosing C=Σ b_i>0. Then Σ g_i(t_i(x))=C, whereas W=C+D<C. Rounding produces actual closed planks with cost <r at every sufficiently large r. This is a direct certificate using at most four directions, with no appeal to Gardner's measure classification as a black box.

### 5.3 Ellipsoids in dimension at least four

By affine invariance reduce to K=B_d. Use the d normalized coordinate functions t_i=x_i and g_i(t)=1−t². Then for every point in the ball
 Σ_i g_i(x_i)=d−||x||²≥d−1=C,
while W=d·(2/3)=2d/3<d−1 for d≥4. Rounding shows every sufficiently large r has a genuine finite counterexample. This elementary certificate is weaker quantitatively than the known optimal fractional constant of Akopyan–Karasev–Petrov, and is used only as a self-contained classification proof.

### 5.4 Ellipsoids in dimensions one, two and three

For B_3 take uniform surface-area probability measure on S²⊂B_3. Its projection onto every unit direction is uniform on [−1,1], because surface area of each horizontal spherical zone is 2π times its height. For B_2 and B_1 take its pushforward under projection onto the first two or one coordinates. Orthogonal projection supports measure in the corresponding ball; any unit direction inside that subspace has the same uniform one-dimensional marginal. Under nonsingular affine transformation this yields a probability measure μ on any ellipsoid of dimension d≤3, uniform on all normalized projection intervals.

For each plank P, μ(P) is at most its relative width (exact if its interval is contained in the projection range). Endpoints have zero marginal mass. In any finite r-fold cover Σ_i 1_{P_i}(x)≥r for every x∈K, integration gives Σ_i relative_width(P_i) ≥ Σ_i μ(P_i)≥r. This works for every integer r. It is the classical Moese/Tarski sphere measure mechanism. Consequently Theorem C follows from the four cases, and the necessity proof's rounding ensures failure for all large r in every other body.

## 6. Prior-aware context and precise claims

- Primary target Bezdek–Litvak arXiv1507.05115v2 Remark3.2 and published journal metadata checked. Their Theorem3.1 gives lower bound r/binom(d,k) for k-codimensional cylinder coverings, and sharp r for k=1 ellipsoid cylinders; for planks k=d−1 this general result does not imply r except in low-dimensional special cases. The present explicit ℓ¹ counterexamples do not contradict their theorem. The source itself notes Falconer's earlier positive multiple-cover result for bodies of width twice inradius in dimensions two/three; the octahedron's relative coordinate widths are not those normalized by minimum Euclidean width, so no contradiction. Full-dimensional octahedral minimum width is 2/√3, whereas each displayed plank absolute width is 1.
- Keith Ball, The plank problem for symmetric bodies (1991), gives the exact one-cover lower bound 1, credited entirely. The sharp dimension-free multiple-cover infimum here follows immediately by combining it with explicit finite countercovers on growing crosspolytopes.
- R. J. Gardner, *Relative width measures and the plank problem*, Pacific J. Math.135 (1988), 299–312, established the all-direction relative-width-measure framework and characterized possible measures in essentially the low-dimensional ellipsoid/segment cases. G. Ambrus, *Appendix: Plank Problems*, https://users.renyi.hu/~ambrus/appendix.pdf, p.9, summarizes that theorem and the classical canonical measures. We make no novelty claim for that characterization, canonical measures, or the geometric consequence of uniform projection. Section5 exhibits direct elementary continuous certificates requiring ≤4 directions in symmetric nonellipsoid case, then rounds to actual finite planks. 
- R. Aharoni, R. Holzman, M. Krivelevich and R. Meshulam, *Fractional Planks*, Discrete Comput Geom 27 (2002), 585–602, DOI10.1007/s00454-001-0088-x, treat fractional covers by functions of coordinate projections, related to measure matching and LP duality. Their results include small fractional covering numbers for simplex examples. No novelty claimed for fractional planks, LP duality, or integer rounding in general.
- A. Akopyan, R. Karasev and F. Petrov, *Bang's problem and symplectic invariants*, arXiv:1404.0871, §8.1 (current version; Theorem 8.1), J. Symplectic Geom.17(6) (2019), 1579–1611, DOI10.4310/JSG.2019.V17.N6.A1, already gave exact fractional Euclidean ball width constant via spherical projection density, sharp random central plank construction. In the relative-width normalization their coefficient is Γ((d−1)/2)Γ(1/2)/(2Γ(d/2)) for d≥3, strictly smaller than 1 in d≥4. We do not claim this asymptotic constant or its method new. Their result already indicates failure of a multiple-cover coefficient r for large r in high-dimensional Euclidean balls. Their work treats the finite multiple-cover formulation and already indicates failure for large multiplicities. The explicit finite r=2 in dimension3 for a nonellipsoid, every fixed r sharp dimension-free infimum, and planar square certificate are separate direct statements from that fractional Euclidean result.
- Conventional searches 26 Dec 2026 for exact problem, title, r-fold/multiple relative widths and double plank covering, crosspolytope and octahedron counterexamples, and indexed WRS/aiXiv results surfaced source, related prior above, no exact finite r=2 crosspolytope solution visible in returned material. Exact internal GitHub search 1507.05115 empty. A direct WRS archive-level check is pending via designated prior lane; only conventional indexed search completed here. Priority remains provisional. No assertion that this is the first disproof, nor that the broad fractional question was untouched before.
- We answer the actual source universal r≥2 and highlighted unrestricted r=2; no planar r=2 resolution, fixed-dimension optimality, arbitrary nonsymmetric single-cover theorem, or all-packing/cylinder questions asserted. The body classification explicitly quantifies over every r and is not a claim about every specific r on each excluded body.
