# Exact intersection-property dichotomy for all finite-dimensional ℓ_p norms
December 28, 2026, three independent mathematical audits passed. Source Adams–Bogatyi–Frick et al. arXiv:2607.18447v1 §4 Problem4.6: classify all finite-dimensional normed spaces satisfying the intersection property. This packet completely resolves the classical ℓ_p family, with explicit two-unit-ball witnesses for both open non-Euclidean exponent ranges. For dimensions d<=2 every p in [1,∞] qualifies (Ilyukhin arXiv:2606.27583v1, planar convex cone property and Theorem3.5, credited). For d>=3 precisely p=2 and p=∞ qualify (positive cases source Lemmas4.1–4.2, credited). p=1 in dimension3 already source octahedron counterexample; higher dimensions also follow our polyhedral classification. The distinct scoped result is all 1<p<2 and 2<p<∞, every d>=3. Arbitrary normed spaces remain open.

Recall property: for any fixed rho>0, all sufficiently large t must have every finite intersection P of open balls radii <=rho such that P outside the closed ball tB is empty or contractible. We take rho=1 and disprove with two open unit balls for every sufficiently large t. Write points as (x,y,z,w) in R^d, w∈R^{d-3}, W=sum |w_j|^p (zero in dimension3). All t considered large enough that z>0 throughout the intersections; centers' z coordinates differ from t by bounded amounts. The plane x=y will separate two exterior witnesses. The reflection swapping x with y preserves each of the two small balls and the large ball.

## Case 1<p<2
Choose positive constants a,b with 2a^p+b^p=1. For any sufficiently large t and δ>0 to be chosen small, take centers C±=(±a,±a,t-b-δ,0). Set P=B_p(C+,1) intersect B_p(C−,1). All P has z in (t-b-δ-1,t-b-δ+1). Let (s,s,z,w)∈P on the separating plane. One of the ball constraints gives
 2(a+|s|)^p+|z-(t-b-δ)|^p+W<1.
Set H=2[(a+|s|)^p−a^p]+W >=2|s|^p+W, using (a+u)^p >= a^p+u^p for positive p>1. Then H<b^p and
 z<t-b-δ+(b^p-H)^{1/p} <=t-δ-H/(p b^{p-1}).
The latter is the tangent upper bound of the concave function v↦v^{1/p} at b^p.
For 0<δ<1 and all sufficiently large t, both z and t-δ lie above t-b-2. By the mean value theorem
 z^p <= (t-δ)^p − (t-b-2)^{p-1}H/b^{p-1}.
Since the multiplicative factor exceeds one for t sufficiently large, z^p+2|s|^p+W<t^p. Hence the plane has no exterior point.

Now choose M>(p−1)a^{p−2}/b^{p−1}. For u>0 small set δ=u² and
 X=(u,−u,t-(M+1)u²,0).
In either small ball, the p-th power of distance is
 (a+u)^p+(a−u)^p+(b-Mu²)^p
 =1+[p(p−1)a^{p−2}−p b^{p−1}M]u²+o(u²)<1
for sufficiently small u (positive bases near a,b). Meanwhile
 ||X||_p^p−t^p=2u^p−p t^{p−1}(M+1)u²+o(u²)>0
for sufficiently small u at each fixed t, since p<2. Thus X and its swapped reflection are exterior members of P on opposite sides of x=y. Their separation proves noncontractibility.

## Case 2<p<∞
Put r=2^{-1/p}, choose k>(p−1)/(2r), and a∈(0,(p−1)/(2k)). Let M>2/p. For large t put Z=(t^p−2a^p)^{1/p}>0. For δ>0 to be chosen, take centers
 C1=(a,a,Z−1−δ,0), C2=(a−r,a−r,Z,0)
of two open unit balls. P is their intersection. All P has z between Z−2−δ and Z−δ by the first ball. If (s,s,z,w)∈P, the second constraint implies 2|s−a+r|^p<1, hence s<a. The first constraint gives
 z<Z−1−δ+(1−2|s−a|^p−W)^{1/p}
 <=Z−δ−(2|s−a|^p+W)/p.
Again use the concave tangent upper bound, now at 1. Taking 0<δ<1 and sufficiently large t, both z and Z−δ exceed Z−3. The mean value theorem gives
 z^p <=(Z−δ)^p − (Z−3)^{p−1}(2|s−a|^p+W).
For s<a, either |s|<=a or s<−a; in the latter case |s|<|s−a| since a>0. Thus 2|s|^p−2a^p<=2|s−a|^p. Taking t large enough that (Z−3)^{p−1}>=1 yields
 z^p+2|s|^p+W <= Z^p+2a^p=t^p.
So this plane has no exterior point.

Now choose u>0 sufficiently small at each fixed t, set δ=u^p and
 X=(a-ku²+u,a-ku²−u,Z-(M+1)u^p,0).
In ball C1 its distance p-power is
 |-ku²+u|^p+|-ku²−u|^p+|1−Mu^p|^p=1+(2−pM)u^p+o(u^p)<1.
In ball C2 it is
 (r-ku²+u)^p+(r-ku²−u)^p+(M+1)^p u^{p²}
 =1+[p(p−1)r^{p−2}−2pk r^{p−1}]u²+o(u²)<1
by our choice of k, since p²>2. Yet its large-ball norm satisfies
 ||X||_p^p−t^p
 =[p(p−1)a^{p−2}−2pk a^{p−1}]u²+o(u²)>0,
where Z-coordinate loss is O_t(u^p)=o(u²), and x,y bases positive for sufficiently small u. The leading coefficient is positive by our choice of a. Again X and its swapped reflection lie on opposite sides of x=y in P outside tB, disconnected.

## Endpoints and dimensions
d=1 intervals obvious; d=2 all p by Ilyukhin. d>=3 p=2,∞ source. p=1 can use the companion classification since cross-polytope has nonsimple vertices in d>=3 (2^{d-1}>d facets incident to each vertex); source explicitly already d=3 octahedron. The same fixed-radius witnesses work because all extra coordinates are included in W; no unjustified assumption that failure in a subspace implies failure in ambient space. The open balls and strict exterior inequalities are maintained at tiny positive u, with δ allowed to depend on t and u as the property quantifies over all ball centers. No numerical approximations or hardware results.

## Prior gate
Direct source-ID registry checks from prior lane found no WRS/LTS/Diderot/Hexagon/Luminary equivalent. Conventional indexed topical queries intersection property + norms + Adams + ell p; exact title + lp; intersection property + p + Ilyukhin returned only original source, unrelated papers and bibliographic pages. Ilyukhin explicitly only planes and cylindrical products; source itself has the positive p cases and d3 p=1. No direct topical registry duplicate known; direct topical WRS, LTS, Diderot, Hexagon, Luminary and Physics Commons gates found no exact theorem; historical priority provisional. This complements the exact polyhedral classification and the smooth strong-convex/strong-smooth sufficient class: the latter does not include any non-Euclidean ℓ_p of dimensions≥3, consistent with this exact failure theorem.