# Rolling-window form and explicit two-dimensional chart
Supplementary corollary to the published single-sequence construction, not a separate paper.

Parent: Geometry/Steinerberger-SphericalDistanceEnergy-ExplicitOptimalAllPrefixSequence-20261231, immutable commit df1265753c4751300774f49de56b6957b47b1ac4, https://github.com/blakestone-x/math/tree/df1265753c4751300774f49de56b6957b47b1ac4/Geometry/Steinerberger-SphericalDistanceEnergy-ExplicitOptimalAllPrefixSequence-20261231 . All notation is as in its frozen proof, particularly Sections 2–4 and Eq. (9).

**Corollary (arbitrary consecutive blocks).** The exact same explicit sequence (x_j) on S^d, d=2 or 3, satisfies uniformly for every integer offset A≥0 and length N≥1,
  sup_{||f||_{H^s(S^d)}≤1} |N^{-1} Σ_{j=A+1}^{A+N} f(x_j) − ∫f dσ_d| ≤ C_{d,s} N^{-s/d},
for 1<s<2 if d=2 and 3/2<s≤2 if d=3. Therefore every such consecutive block has the sharp Riesz energy deficit bounds and cap discrepancy bounds of the parent theorem, with unchanged exponent and constants independent of A. At the excluded S² endpoint s=2, this proof gives O(log(2+N)/N), not the sharp O(N^{-1}) endpoint. This is neither an arbitrary-subset guarantee nor a probabilistic independence assertion.

**Proof.** The parent sequence groups exactly Q₀=4(d+1) points for each digital index n=0,1,... . Remove the unfinished portions of the at most two groups intersecting the two ends of the chosen window, leaving complete groups corresponding to an integer interval [p,q) of digital indices (possibly empty). If the two ends belong to the same group, remove it just once. There are fewer than 2Q₀ removed points, whose total unnormalized integration-error contribution is bounded by 4Q₀||f||∞, hence by C_{d,s}||f||_{H^s} by Sobolev embedding. This also handles a window with no complete group.

Let B=2^d. Partition [p,q) into inclusion-maximal aligned B-adic blocks [mB^k,(m+1)B^k), m,k≥0 integers, contained in [p,q). They are disjoint because aligned B-adic blocks at different sizes are nested or disjoint, and every integer is covered by a singleton and thus by a maximal contained block. At any fixed size B^k, every maximal block has a size-B^{k+1} parent not contained in [p,q), but intersecting it. The parent therefore straddles at least one boundary of the interval. At most two parents can do this at a fixed scale (if a boundary is exactly aligned, no parent straddles that boundary); each such parent has at most B−1 contained children, since at least one child is not contained. Thus at most 2(B−1) maximal blocks have any given size, independently of offset. Every size is ≤q−p≤N.

Every aligned block has exactly the shifted dyadic-grid property proved in the parent, including its uniform-in-shift error estimate. In particular its Q₀B^k sphere nodes have unnormalized quadrature error bounded by C B^{k(1−s/d)}||f||_{H^s} as in parent Eq. (9). Summing over the maximal blocks and using 1−s/d>0 in the stated sharp ranges gives
  total error ≤ C [1+Σ_{0≤k≤log_B N} B^{k(1−s/d)}] ||f||_{H^s}
              ≤ C' N^{1−s/d} ||f||_{H^s}.
At s=d=2 the sum instead has O(log(2+N)) terms equal to one. Divide by N. The parent Section 4 conversion to energies and discrepancy applies to any finite point list, so applies to these consecutive distinct nodes unchanged. This proves the corollary.

**Closed form for the S² equal-area chart.** This specializes the parent triangular inverse-CDF chart, using the same deterministic digital points and reflections; no modifications of the sequence are necessary. For the radial image of the face with first coordinate 1, and 0≤u,v≤1, set
  a=π(u−1/2)/3, q=2v−1,
  x=√2 sin(a)/√(1−2sin²(a)), A=1+x²,
  y=√A q/√(A+1−q²).
The chart is Φ(u,v)=(1,x,y)/√(1+x²+y²). Apply the parent's fixed orthogonal face identifications for the other five faces.

Indeed the area Jacobian of radial projection in coordinates (x,y)∈[−1,1]² is (1+x²+y²)^{-3/2}. The face area is 4π/6=2π/3 by symmetry. Integrating the Jacobian in y gives 2/[(1+x²)√(2+x²)]. The normalized marginal CDF in x is
  F_X(x)=1/2+(3/π) arcsin(x/√(2(1+x²))).
Its derivative is 3/[π(1+x²)√(2+x²)], and it takes values 0 and 1 at x=−1 and 1, respectively. Solving F_X(x)=u, using |a|≤π/6 and the sign of x, gives the displayed x formula. For fixed x, integration of the conditional y density gives
  F_{Y|x}(y)=[1+y√(A+1)/√(A+y²)]/2.
Its derivative is A√(A+1)/(2(A+y²)^{3/2}), normalized on [−1,1], and its endpoint values are 0 and 1. Solving F_{Y|x}(y)=v gives the displayed y formula with the sign of q. Both denominators remain uniformly positive even at endpoints (1−2sin²a≥1/2; A+1−q²≥A≥1), hence the formulas extend smoothly to the closed chart. The pushforward of Lebesgue on [0,1]² is normalized area on that spherical face by the ordinary conditional-CDF construction. This confirms exactly the triangular chart used in the parent, with surface Jacobian 2π/3 relative to du dv.

The implementation formula is a specialization of standard area-preserving spherical-rectangle parametrization, with Ureña–Fajardo–King, "An Area-Preserving Parametrization for Spherical Rectangles", EGSR 2013, https://www.ugr.es/~curena/publ/2013-egsr/ as direct related prior; no independent priority claim for a spherical-rectangle sampler. The rolling-window statement is an immediate extension of the published uniform shifted-grid proof; no first rolling-window theorem claim.
