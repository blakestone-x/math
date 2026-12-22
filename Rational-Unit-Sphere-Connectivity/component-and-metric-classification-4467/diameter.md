# Diameter results for rational unit-sphere graphs in dimensions five and at least six

**Theorems (independently internally audited).** For q rational in (0,4), c=1−q/2, ρ=1−c²:
(A) In dimension5, the connected cases v2(q)≤1 have infinite graph diameter. In the disconnected cases v2(q)≥2, every component has uniformly finite diameter, bounded only by q (same diameter across components by vertex transitivity).
(B) In every dimension n≥6, the exact diameter is
 let θ=arccos c ∈(0,π), ω=min(θ,π−θ).
 if θ≤π/2, diam=ceil(π/θ);
 if θ>π/2, diam=max(3, ceil((π/ω+1)/2)).
These extend prior connectivity classifications. Independent cold reconstruction passed all boundary and diameter cases.

## A. Dimension five

For any neighbor z=(c,v) of e, N(v)=ρ in four-square norm. If k is minimum 2-adic coordinate valuation of nonzero v, scale by 2^(-k) to primitive integral four-vector. Its square sum has valuation 0,1 or2 according to number of odd coordinates (odd count gives0, two odds gives1, four odds gives2). Thus v2(ρ)=2k+δ with δ≤2, bounding k≥(v2ρ−2)/2. Set integer L=max(0,−v2(c),−floor((v2ρ−2)/2)) (ignore −v2(c)=−∞ when c=0). All coordinates of z and u=e−z have v2≥−L. Reflection R_z=I−2 u u^T/q maps e to z, orthogonal rational, matrix entries val≥−M, M=max(0,2L+v2q−1). Given any path e=x0,...,x_r, inductively choose orthogonal g_i mapping e→x_i. Then z=g_i^-1 x_(i+1) is neighbor e, and g_(i+1)=g_i R_z, so starting g0=I, matrix entries valuations ≥−i M. Thus v2(primitive denominator of x_r)≤rM. Primary Yang–Lei–Dai constructs vertices x_k=(1,a1,a2,a3,a4)/2^k with integer a's squaring to4^k−1, hence unbounded 2-denominator. For connected q (v2q≤1, previous theorem) this forces infinite diameter. No claim for n4 from this bound, its denominators bounded at 2.

For disconnected q, use independently derived and audited [exact component proof](dimension-five-membership.md). Put ε=c mod4∈{±1}, m=v2(c−ε)≥2. C(e) slices t≡1 mod2^m if ε=1, t≡±1 otherwise. For interior allowed t with j=v2(t−sign_t)>m, one scalar transition reaches j=m (the calculation in 1202). From exact-m slices, choose successive s with exact m and appropriate sign ε sign_t and |s|<η|t|, η=(1+|c|)/2<1, by the dyadic/real approximation and D positivity. Choose δ=√ρ/3, and N=ceil(log δ/log η)+1 so N contractions bring any |t|≤1 below δ. For |t|,|s|<δ, D=ρ−t²−s²+2cts≥ρ−4δ²>0. Fix tiny rational anchor of each required sign with exact m; the two anchors are adjacent if ε=−1. From e take one step to c, then at most N contractions plus one anchor edge. From any allowed t take at most one initial reduction (or if −e allowed, one step to −c), N contractions, anchor edge. Thus any allowed vertex lies within 2N+5 steps of e through anchors (one extra connecting edge if signs differ). Stabilizer transitivity lifts scalar paths to each actual endpoint. Orthogonal vertex transitivity means any pair in same comp maps first to e, so every component diameter≤2N+5, uniform q. This proves sharp finite/infinite dichotomy (not exact numerical finite diameter).

## B. Exact diameter n≥6

Let angular distance α=arccos<x,y> ∈[0,π]. Each graph step has angular length θ. The primary Yang–Lei–Dai Lemma7.1 shows any α<2ω is realizable by a two-step rational walk (strictly positive perpendicular vector norm). This is also true at α=2ω: if c≠0, t=<x,y>=2c²−1>-1, the candidate z0=c(x+y)/(1+t) has unit norm and rational coordinates, adjacent to both. If c=0, boundary α=π antipodes share a rational unit perpendicular (orthogonal isometry over Q maps x to e). If x=y, any neighbor gives a 2-step walk. Conversely two-step α≤2ω by real geometry: if θ≤π/2 angular triangle, else replacing common neighbor by its antipode gives two ω steps. Thus **exact two-step angular criterion** inclusive.

### Even lengths
A 2k-step walk implies α≤2kω by pair grouping and triangle inequality. If α<2kω, subdivide shortest real great-circle arc into k segments of angle α/k<2ω (antipodes choose any arc), approximate intermediate points rationally in unit sphere closely enough to preserve strict inequalities, and realize each segment as two steps. If α=2kω<π, take exact geodesic intermediate points
 z_j=[sin((k−j)β)x+sin(jβ)y]/sin(kβ), β=2ω.
Their coefficients rational because each sin(rβ)/sin(kβ) is ratio of Chebyshev U polynomials at rational cosβ=2c²−1, and denominator nonzero. Consecutive angle β so two-step. If α=π=2kω, then β=π/k and cosβ rational. Since for rational multiple of π, 2cosβ is algebraic integer (sum of roots of unity), if rational it is integer, giving β possibilities with k integer: k=1 (β=π, c=0), k=2 (β=π/2, c²=1/2 impossible rational c), k=3 (β=π/3, c²=3/4 impossible rational c); k≥4 gives cosβ strictly between1/2 and1. Thus only c=0 boundary already handled. This proves 2k-step iff α≤2kω (with α≤π implicit).

### Odd lengths
For 2k+1 steps (k≥1), triangle inequality on even prefix to last neighbor z of y gives |α−θ|≤2kω. Conversely if strict inequality, real neighbor sphere of y has a point z at distance |α−θ| from x (on great-circle line; endpoints x=y or x=−y likewise). Rational points are dense in that neighbor sphere: its perpendicular coordinates have normρ with rational point, obtained by rational orthogonal map sending y to e and four-square solution; rational parametrization of this ordinary real sphere from a rational point gives real density. Pick rational neighbor z preserving strict bound, then even criterion.

For equality |α−θ|=2kω:
- if θ≤π/2, necessarily α=θ+2kθ=(2k+1)θ. For α<π, choose z between x and y at angle2kθ from x, θ from y. Its sine/interpolation ratios rational by Chebyshev polynomials at cosθ=c. If α=π, θ=π/(2k+1), rational cos and root-of-unity argument force k=1, θ=π/3,c=1/2. Pick rational neighbor u of x; walk x,u,u−x,−x gives three unit vertices with required dot1/2.
- if θ>π/2, necessarily α=θ−2kω=π−(2k+1)ω (upper equality exceeds π). For α>0, choose z=(sinθ x−sin(2kω)y)/sinα on the same great circle beyond x away from y, angle2kω from x and θ from y. Coefficients rational by ratios of integer sine multiples of ω, cosω=−c rational and sinα=sin((2k+1)ω). If α=0, ω=π/(2k+1) similarly forces k=1, ω=π/3,θ=2π/3,c=−1/2. Pick rational neighbor u of x; triangle x,u,−x−u,x has required dot−1/2, gives three-step closed walk.
Thus exact odd-walk criterion α satisfying |α−θ|≤2kω. One-step separately iff α=θ; zero-step iff α=0. Walks not necessarily simple, but existence gives graph distance ≤length.

### Diameter
For θ≤π/2, ω=θ. Every walk with r steps has angular separation≤rθ; antipodes force distance≥ceil(π/θ)≥2. If N=ceil(π/θ) even, even criterion covers all α; if N odd≥3, odd criterion covers [0,π] because (N−1)θ≥θ and Nθ≥π. Hence exact.

For θ>π/2, ω=π−θ. Two steps cannot reach antipodes (2ω<π), one step not π, so diameter≥3. For N≥3 the reachable angles with at most N steps form union:
 [0,min(π,eω)] and [max(0,π−oω),π],
where e,o are largest even and largest odd integers≤N respectively. Indeed even criteria nested; odd≥3 interval [π−oω,π] nested and includes θ; one-step no extra. Cover all [0,π] iff eω+oω≥π, i.e. (2N−1)ω≥π. If strict failure, open angular gap contains rational unit-vector pair angles by sphere density. Thus exact diameter is smallest N≥3 satisfying this, formula stated.

Prior source Yang–Lei–Dai arXiv:2612.34316v1 Lemma7.1 strict common-neighbor guarantee and Theorem7.3 connectivity for n≥6; exact diameter formula above is new result based on elementary boundary analysis and rational geodesic interpolation; novelty provisional. Independent cold reconstruction passed, external review pending.
