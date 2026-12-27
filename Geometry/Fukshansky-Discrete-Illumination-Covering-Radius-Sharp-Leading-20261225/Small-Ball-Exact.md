# Small-ball lattice illumination: rectangular exact limiting constant and cubic exact finite-radius regime

Independent internal mathematical and source audits passed; external priority provisional. Companion to existing Dec25 public geometry result, not a new named solution. Fukshansky, On lattice illumination of smooth convex bodies, Arch. Math.125 (2025)133–143 DOI10.1007/s00013-025-02128-8, current arXiv2501.10570v2. The first preprint v1 omitted an additive rounding contribution in Eq(10), but current v2 has corrected floor-dependent bound. No contemporary theorem correction claimed. Existing repository Geometry/Fukshansky-Discrete-Illumination-Covering-Radius-Sharp-Leading-20261225/manuscript.md already proves stronger covering-radius bounds, sharp large-ball leading coefficient, elementary rounding, fixed/free location scope and successive minima lower; all credited. It explicitly does not establish sharp additive term and does not treat the exact small-ball phase below. Targeted current searches on small-ball lattice illumination and minimal Euclidean ball containing n+1 affinely independent lattice points found neighboring geometry-of-numbers/Delaunay literature but no exact formulas located. Not a first-priority claim.

## 1. Setup and statements

For a full-rank lattice Λ in Euclidean R^n and radius R>0, let D_Λ(R) be the infimum of source illumination distance d(S,B_R(c)) over all centers c and n+1 lattice light sources S illuminating the closed ball. The source allows translating the body relative to the lattice. Smooth illumination equivalently requires B_R(c)⊂int conv S (source half-space criterion and Dec25 manuscript). Hence S is the vertex set of a nondegenerate simplex and d(S,B_R(c))=R+max_{v∈S}|v−c|.

Let r_*(Λ) denote the least radius of any closed ball containing n+1 affinely independent lattice points, with center unconstrained. Then:

(A) For every full-rank lattice, lim_{R↓0}D_Λ(R)=r_*(Λ). The defining minimum for r_* is attained; strict illumination infima need not be attained.

(B) For rectangular Λ=diag(l_1,...,l_n)Z^n with l_i>0,
 
  r_*² = min_{t≥0} [ t + Σ_i ((l_i²−t)_+/(2l_i))² ].

For n=1,2 the minimizer t=0, giving r_*²=Σ l_i²/4. For n≥3 it is the unique t>0 satisfying Σ_i (1−t/l_i²)_+=2. Ties among lengths allowed; the formula remains valid even where one or more center coordinates are zero.

(C) For cubic Λ=Z^n, n≥2, the exact infimum for all sufficiently small positive R is

  D_Z^n(R)=R+sqrt(1−1/n+R²).

One explicit sufficient range is 0<R<1/(100 n²). All near-optimal simplexes in this regime can be reduced to a translate and signed coordinate permutation of the standard axis simplex when their largest vertex distance is at most sqrt(1−1/n+R²). The strict illumination infimum is not attained in that regime. For n=1, D_Z(R)=R+1/2 for 0<R<1/2 (attained). Scaling gives all homothetic cubic lattices. In particular r_*(Z^n)=sqrt(1−1/n) for n≥2, not the generally much larger covering radius √n/2.

## 2. General tiny-ball identity

Every illuminating simplex supplies n+1 affinely independent points in a ball of radius d−R, so D_Λ(R)≥R+r_*. Fix any finite admissible radius C by choosing an arbitrary lattice basis simplex. Translate one vertex to zero; if a simplex fits in a ball of radius≤C, all remaining vertices lie within 2C of zero. Lattice local finiteness makes this a finite list, so the least minimal-enclosing-ball radius over all such simplexes is attained. For any fixed finite vertex set, center minimization of max distances is attained by coercivity, and a minimizing center lies in its convex hull: orthogonal projection onto the convex hull decreases distance to each vertex (strictly if outside). Choose such a center c0 for an optimal simplex S. Any sequence of interior points c_j→c0 has max_i|v_i−c_j|→r_*. Each c_j has positive distance to all simplex facets; for all sufficiently small R its ball lies strictly inside. Thus limsup_{R↓0}D_Λ(R)≤max_i|v_i−c_j|, then j→∞ gives (A). This argument handles centers on facets, edges, or vertices.

## 3. Exact rectangular limit

By lattice translations and coordinate reflections, any prospective enclosing center can be represented by a=(a_i) with 0≤a_i≤l_i/2. Each coordinate must vary across the n+1 affinely independent lattice vertices; otherwise their affine hull lies in a coordinate hyperplane. Thus for each i at least one vertex has nonzero i-th coordinate, whose distance in that coordinate is≥l_i−a_i; all other coordinate distances are at least a_j. If r encloses all vertices,

  r²≥Σ_j a_j² + max_i(l_i²−2l_i a_i).

The maximum is t≥0. For fixed upper bound t on these terms, each a_i≥(l_i²−t)_+/(2l_i), which is feasible and minimizes Σ a_i². Therefore r_*² is at least the proposed scalar minimum. Conversely consider S={0,l_i e_i:i≤n} and center a_i=(l_i²−t)_+/(2l_i). Distances squared are Σ a_i² at zero and Σ a_i²+min(l_i²,t) at vertex i. For t≤max l_i², some vertex achieves Σa_i²+t. The scalar objective is increasing beyond max l_i², so an optimizer is in that interval. This proves equality without requiring center interior. Its derivative for all t≥0 (right derivative at 0) is 1−(1/2)Σ_i(1−t/l_i²)_+, continuous even at ties. For n≤2 nonnegative throughout and strictly positive for t>0, unique min t=0. For n≥3 derivative strictly increases until reaching 1, crosses 0 exactly once; stated equation follows. The corresponding center belongs to the closed axis simplex since Σ a_i/l_i=1 for n≥2 and 1/2 for n=1, with some coordinates possibly zero, consistent with the limiting interior argument. This proves (B).

## 4. Cubic finite small-radius correction

Fix n≥2 and write r0²=1−1/n. Axis simplex S0={0,e_i}. For R<1/(n+√n), consider center c=t1 where t=(1−√n R)/n. Every coordinate t>R, and distance to opposite sum facet is R. Approach this center with interior centers t'<t, t'→t and t'>R, so the radius R ball is strictly contained. Farthest vertex radius at limit is sqrt(1−2t+nt²)=sqrt(r0²+R²) (at e_i; distance to 0 is smaller or equal). Hence the infimum upper bound.

It remains to rule out alternative lattice simplexes with farthest vertex distance r no larger than this bound. Translate and reflect coordinates as in §3 so the center a lies in [0,1/2]^n. Put m=min_i a_i. From the previous lower bound,

  r²≥1−2m+Σ a_i²
     =r0²+n(m−1/n)²+Σ(a_i²−m²).

Since r²≤r0²+R², each nonnegative remainder ≤R². Thus |m−1/n|≤R/√n. For R<1/(100n²) we have m>1/(2n); also 0≤a_i−m≤R²/(a_i+m)≤nR². Therefore |a_i−1/n|≤R/√n+nR²<2R, and ||a−a0||≤2√n R, where a0=(1/n)1.

For n≥3 any lattice point other than 0 or the e_i has either at least two coordinates equal to 1 with no other nonzero coordinates, or a coordinate outside {0,1}. Compared to the base squared distance ||a0||²=1/n, adding an integer coordinate j≠0 changes squared distance by j²−2j/n, always positive. In the first case squared distance at least 2−3/n; in the second case at least 1+3/n (minimum j=−1, since j=2 gives ≥4−4/n). Thus disallowed distance squared exceeds r0² by at least min(1−2/n,4/n)≥1/n. For n=2, the allowed set includes all four vertices of the unit square; disallowed squared distance≥5/2, while r0²=1/2. In both cases there is a gap from the allowed ball: for n≥3 the smallest disallowed distance is at least sqrt(r0²+1/n)=1, whose difference from r0 is 1−sqrt(1−1/n)≥1/(2n). For n=2 the gap is even larger. By triangle inequality, at center a, disallowed distances are at least r0+1/(2n)−2√nR, which is strictly greater than sqrt(r0²+R²)≤r0+R²/(2r0) for the explicit small range. Hence every candidate vertex is in the allowed finite set. With n+1 distinct affinely independent points, for n≥3 this forces S0; for n=2 any three of four square corners are congruent to S0 by lattice reflection/translation. Reorienting in n=2 may change center coordinates, but the following lower bound does not need coordinates in [0,1/2].

For an illuminating axis simplex, the ball center c satisfies c_i>R and Σ c_i<1−√n R, exactly by distances to facets. Let μ=Σ c_i/n and m'=min c_i. The farthest squared distance to e_i is 1−2m'+Σ c_i²≥1−2μ+nμ². Since μ<(1−√nR)/n<1/n, the latter strictly exceeds its value at the upper boundary (1−√nR)/n, which equals r0²+R². This contradicts radius≤the proposed bound for any strict illumination, showing both lower bound and nonattainment. The upper approximation yields the exact infimum. n=1 uses two distinct integer points separation≥1 and center midpoint for R<1/2, exact attained. This proves (C).

All claims concern smooth Euclidean balls and exactly minimal-cardinality n+1 illuminators, free translation, not fixed center and not all large R. Current source v2, existing Dec25 result and generic geometry prior are expressly credited. 
