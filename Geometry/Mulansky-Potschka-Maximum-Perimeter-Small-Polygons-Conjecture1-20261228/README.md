# Every maximum-perimeter small polygon contains all vertices of its Reuleaux completion

Internally audited, 2026-12-28 UTC. Two independent mathematical/source checks passed; direct live WRS and Diderot source/alias checks found no matching resolution. External review and historical priority remain provisional. No claim of solving the exact perimeter maximization value. [Independent review 1](Audit-Probability.md) · [Independent review 2](Audit-Root.md).

## Primary source, known cases, and precise theorem

Bernd Mulansky and Andreas Potschka, *A zonogon approach for computing small convex polygons of maximum perimeter*, Mathematical Programming 218 (2026), 563–589, published online June 21, 2025, DOI 10.1007/s10107-025-02244-x, https://link.springer.com/article/10.1007/s10107-025-02244-x (version corrected September 2025, direct current HTML). Their §1 Conjecture 1 is that if a convex polygon of diameter at most 1, inscribed in a Reuleaux polygon R, maximizes perimeter among small polygons of its vertex count n, then every vertex of R is a vertex of P. Their Lemma 1 recalls Reinhardt's existence of a Reuleaux completion for maximal small polygons; their Theorem 2 credits Reinhardt's resolution for n not a power of two, and text immediately after Conj1 records n=4 and n=8 known. The range missing from the 2025 source is n=2^s,s>=4; Guo–Luo’s subsequent finite case results cover n=16,32,64 (see priority correction below). Their difference-body sign-code approach gives an exact optimization formulation conditional on Conj1, and they report no numerical counterexamples at n16,32. We use their sign-code idea, also developed by Guo–Luo, allowing interior zonogon vertices and prove these are impossible uniformly in n. This does not solve the exact decades-old perimeter value for powers of two, does not prove Mossinghoff's symmetry conjecture, and is consistent with Bingane's refutation of a different prescribed diameter graph cycle length conjecture.

Our theorem is:

**For every integer n>=3, Conjecture 1 holds. In particular, in the previously missing range n=2^s,s>=4, for every maximum-perimeter small convex n-gon P, its difference body Z=P−P has exactly 2n vertices and all lie on the unit circle. For every constant-width-1 convex completion R containing P, each arc of its boundary between consecutive vertices of P is a circular arc of radius 1 centered at another vertex of P. Consequently every genuine corner of a Reuleaux completion belongs to P.**

The proof relies on the exact known Bingane feasible construction, not an unverified numerical perimeter estimate. Christian Bingane, *Maximal perimeter and maximal width of a convex small polygon*, arXiv:2106.11831v2 https://arxiv.org/html/2106.11831v2, Theorem 1, proof following Eq8, lines193–211 (C_n terminology), Eq7a. The earlier version author manuscript https://optimization-online.org/wp-content/uploads/2021/06/8430.pdf Theorem1 and pp6–7 uses D_n terminology, same equation and formula. Credit Bingane's explicit O(n^-8) gap and Reinhardt's upper bound and known cases. Credit Mulansky–Potschka's zonogon encoding. Preliminary GitHub live default-branch exact DOI query yielded zero; conventional exact author/title/Conj1 queries and indexed WRS/Diderot searches yielded source and known Bingane work, no exact prior. Independent live WRS and Diderot source, authors, DOI and distinctive keyword searches found no exact resolution.

## 1. Explicit small deficit for all n=2^s>=16

Put a=pi/n<=1/5, and U_n=2n sin(pi/(2n)). Let L(P) be the perimeter of P, and Delta=U_n−L(P). Reinhardt's upper bound gives Delta>=0. We will verify directly from Bingane's exact feasible polygons that every optimizer satisfies

  0<=Delta <= (2/3) a^8.                                             (1)

Bingane arXiv:2106.11831v2 Theorem1 construction C_n has perimeter U_n cos(delta/2), where delta is the small positive solution in [0,pi/2] of

  cos(delta) − C sin(delta) = cos(a),     C=cos(2a)/(2 sin^2(a)).

Indeed subtract 1/2 from both sides of the equation displayed in the proof following Eq8, then multiply by cos(2a)/sin(a); sin(2a)=2 sin(a)cos(a) gives this equation. The displayed arctan−arcsin formula is exactly this branch, with arctan argument tan(2a)tan(a)=sec(2a)−1=1/C. Eq7a with delta0=delta1 and equal weighted even/odd counts gives the perimeter U_n cos(delta/2); alternatively see explicit earlier version Theorem1. The left side is strictly decreasing on [0,pi/2], starting at 1 and ending negative. Since C >= (1−2a²)/(2a²) >=23/(50 a²), at delta*=5 a^4/4 <=1/500 we have sin(delta*) >= (999/1000) delta*, hence C sin(delta*) > a²/2. Thus cos(delta*)−C sin(delta*) <1−a²/2 <= cos(a). The exact root satisfies 0<delta<5a⁴/4. Therefore the maximum perimeter is at least this construction, so

  Delta <= U_n (1−cos(delta/2)) <= pi delta²/8 <= (25pi/128) a^8 < (2/3) a^8.

All inequalities uniform starting n=16. No asymptotic error or floating-point estimate used.

## 2. Difference body and local sign-closure representation

Z=P−P is a centrally symmetric full-dimensional convex polygon contained in the unit disk. Its perimeter is 2L(P) by additivity of the first intrinsic volume, equivalently the planar Cauchy perimeter formula and width additivity. The ordered edges of a Minkowski sum are the merged ordered edge lists (combine equal-direction edges). Thus Z has 2m vertices with m<=n; equality iff all n edges of P have distinct directions modulo pi, with strictly convex genuine vertices. Any degeneracy or parallel edge reduces m. More explicitly, take at most n genuine P sides; Z takes both directions for each unoriented P side direction, and no others.

Let z_i, i=0,...,m−1 be a half-cycle and z_(i+m)=−z_i. Radially normalize all z_i to unit vectors; their centrally symmetric hull contains Z, since each z_i lies on the segment joining the corresponding antipodal pair. The angular gaps theta_i of a half-cycle are positive, have sum pi, and are each <pi. Perimeter monotonicity under inclusion and concavity of f(theta)=2 sin(theta/2) show

  L(P) <= sum_(i=0)^(m−1) f(theta_i) <= 2m sin(pi/(2m))=U_m.

For real t>=2, U'_t = 2(sin x−x cos x) = 2 integral_0^x y sin y dy >=4x³/(3pi)=pi²/(6t³), where x=pi/(2t) and sin y>=2y/pi. Hence if m<n, U_n−U_m>=U_n−U_(n−1)>=pi²/(6n³)=a³/(6pi). This exceeds the bound (1), since a<=1/5. Thus all n genuine P side directions are distinct modulo pi, and m=n.

Write Z as z_0,...,z_(2n−1) counterclockwise, z_(i+n)=−z_i, and e_i=z_(i+1)−z_i. Every antipodal pair of Z edge vectors consists of one P directed edge and its negative: no combining, because no two P edges parallel. Choose c_i=+1 or −1 so c_i e_i is the actual directed P edge for i=0,...,n−1. Extend c_(i+n)=−c_i. Closure of P is precisely

  0=sum_(i=0)^(n−1)c_i(z_(i+1)−z_i) = 2 sum_(i=0)^(n−1) b_i z_i,    (2)

where b_i=(c_(i−1)−c_i)/2 in {−1,0,1}, using c_(−1)=−c_(n−1). On the bi-infinite doubled cycle nonzero b's alternate signs, and any half-cycle has an odd number of nonzero b's because c changes sign over n steps.

Local converse (important): any sufficiently small perturbation of half-vertices z_i, with antipodes perturbed as negatives, retaining (2), retaining norms<=1, is an admissible new difference body of a convex small n-gon. Indeed strict convexity and distinct oriented edge order are open (each nonincident vertex is strictly inside the supporting line halfplane for an edge; finite strict inequalities). Preserve c, take the directed edge list c_i e_i and arrange in its original cyclic order, unchanged under sufficiently small perturbations. Their sum is zero by (2), and these edges close a polygon continuously close, up to translation, to the strictly convex P. The strict supporting inequalities and convexity of that polygon persist. Its difference body has exactly the merged signed edge list e_i,−e_i in the same cyclic order, so is Z up to translation; both centrally symmetric with center 0, hence equal. Because new vertices lie in the unit disk, its diameter is <=1. Thus local perimeter maximality applies to the function of n half-vertices

  F(z)=sum_(i=0)^(n−1)||z_(i+1)−z_i||, z_n=−z_0,

which equals L(P), under the linear closure (2) and individual unit-ball constraints, in a sufficiently small neighborhood. We do not claim a global equivalence for arbitrary sign lists without convexity.

## 3. At most one interior antipodal pair

Suppose two half-vertices are strictly inside the disk. If some such vertex has b_i=0, vary it in a nonzero direction while fixing all others. Otherwise choose two interior indices i,j and perturb z_i by t v, z_j by −t (b_i/b_j)v, preserving (2). The antipodal perturbations follow automatically. For both signs of t sufficiently small, all affected norms remain <=1 and strict convexity persists, as above. At least one edge with a varying vertex and a fixed neighbor has nonzero variation, since at most four of 2n vertices vary, n>=16. Choose v not parallel to that fixed edge vector. Its Euclidean length is then strictly convex in t near zero, while every other edge length is convex. Thus F(t)+F(−t)>2F(0) for sufficiently small t>0 (a corresponding edge in the half-cycle exists by central symmetry). This contradicts local maximization. The same single-vertex argument excludes an interior vertex of coefficient zero. Consequently there is at most one interior half-vertex, and if it exists its coefficient b_j=±1. Assume such a vertex exists, rotate half indexing as needed, and denote it z_j=r u_j, 0<r<1.

## 4. Near-regular angles and radial deficit

The half-cycle angular gaps theta_i of the radial normalized Z satisfy sum theta_i=pi and

  G_i=f(a)+f'(a)(theta_i−a)−f(theta_i)>=0,
  sum G_i = U_n−sum f(theta_i)<=Delta.

Since f''(t)=−sin(t/2)/2, for t in [a/2,3a/2] subset [0,.3], the bound sin(t/2)>=(99/100)t/2 yields |f''(t)|>=99a/800. At either endpoint outside [a/2,3a/2], the Bregman deficit from center a is at least 99a³/6400 (Taylor integral or strong concavity), and outside the interval it only increases because f' decreases. This exceeds (1), so every gap lies within the interval. Applying the same strong concavity bound inside,

  |theta_i−a|² <= (1600/(99a))Delta <= (3200/297)a^7,

and in particular

  |theta_i−a| <= (10/3)a^(7/2),     (9/10)a <= theta_i <= (11/10)a.  (3)

The final inequalities follow from (10/3)a^(5/2)<1/10 for a<=1/5.

All half-vertices except z_j have unit radius, including its two neighboring vertices in the full cycle. If j at half-cycle end, the adjacent antipodal vertex is still unit. Set rho=1−r and let theta_-,theta_+ be the angular gaps to its neighbors. Radially moving z_j to u_j while fixing others and antipode changes F exactly by

  h(1)−h(r),    h(s)=sqrt(1+s²−2s cos(theta_-))+
                       sqrt(1+s²−2s cos(theta_+)).

In this statement we do not require the radial change to preserve closure; it is solely used as the radial normalization comparison from §2, so 0<=h(1)−h(r)<=Delta. The radial ray meets the chord joining neighboring unit vertices at radius r0<=r since the chord lies in Z, z_j is on the boundary, and origin is interior. At r0 the triangle inequality attains equality, so h has minimum there and h' nonnegative on [r0,1]. In particular h'>=0 on [r,1]. For each summand, h_theta'(1)=sin(theta/2) and h_theta''(s)=sin²(theta)/(1+s²−2s cos theta)^(3/2)<=1/sin(theta). By (3), sin(theta)>=(99/100)theta>=(8/9)a and similarly sin(theta/2)>=(99/100)theta/2. Thus

  h'(1)>=(8/9)a,       0<=h''(s)<=9/(4a).

For s>=1−(3/20)a² this gives h'(s)>a/2, by 8/9−27/80>1/2. Nonnegativity of h' throughout [r,1] now implies

  Delta >= (a/2) min(rho, 3a²/20).

By (1), Delta<3a³/40, so rho<3a²/20 and

  rho <= (2Delta)/a <= (4/3)a^7.                                  (4)

The gradient g_j of F with respect to the interior half-vertex (with antipode varied as negative) is the gradient of its two incident edge lengths in the full cycle; hence its radial component obeys

  g_j·u_j = h'(r) >= (8/9)a−9rho/(4a) >= (8/9)a−3a^6 > (4/5)a.    (5)

This is the large radial derivative to be contradicted.

## 5. All unit-vertex tangential derivatives are tiny

For any unit half-vertex z_i=u_i let t_i denote its unit counterclockwise tangent. If both its neighbors also have unit radii, the tangential derivative of its two incident lengths is exactly

  g_i·t_i = cos(theta_prev/2)−cos(theta_next/2).

The sign convention is immaterial for its magnitude. The derivative of cos(theta/2) has magnitude <=theta/4 <=11a/40 by (3); together with the gap deviations in (3),

  |g_i·t_i| <= (11a/40) (20/3) a^(7/2) = (11/6)a^(9/2) < 2a^(9/2).

If a neighbor is the interior vertex or its antipode, compare with radial unit normalization. At most one such neighbor (n>=16). Its position changes by rho, and the length of each joining vector, both before and after change, is >=sin(theta)>=(8/9)a. The elementary bound ||x/||x||−y/||y|||| <= 2||x−y||/min(||x||,||y||) therefore makes the gradient correction at most (9rho)/(4a)<=3a^6 by (4). Uniformly every unit half-vertex satisfies

  |g_i·t_i| <= K:=2a^(9/2)+3a^6.                                  (6)

## 6. Odd alternating closure enforces separated active unit directions

We claim among the unit half-vertices with b_i!=0 there are two whose undirected projective angular distance is >1/5. There are an even number of such indices since total active count odd and interior coefficient nonzero; count cannot be zero because (2) would force z_j=0. If all projective distances were <=1/5, fix one active unit direction; all others lie in the projective circular arc of radius 1/5 about it, width at most 2/5. Shift the half-cycle starting index to select the representatives in this undirected arc as ordinary unit vectors in one angular arc of width <=2/5. This is possible because half-cycle spans angle pi, and for an antipodal pair we may start just before the short arc. Under such a shift, coefficients follow the doubled sign code with b_(i+n)=−b_i; closure products unchanged and nonzero b's still alternate.

Order those active unit vectors v_1,...,v_l along this arc and denote their coefficients s_1,...,s_l. They are the alternating sequence of active signs of a half-cycle with at most the one interior active sign removed. Every partial sum of the resulting sequence has magnitude <=2, since the original alternating partial sums have magnitude <=1 and removing one sign changes it by at most1. Its total B is an even integer in {−2,0,2}. Abel summation yields

  sum_(i=1)^l s_i v_i = B v_l + sum_(i=1)^(l−1) (s_1+...+s_i)(v_i−v_(i+1)).

The remainder has norm <=2 sum ||v_i−v_(i+1)|| <=2(angular arc width)<=4/5. If B=0 the sum has norm <=4/5; if B=±2 its norm is >=6/5. But by closure (2) its norm must equal ||z_j||=r, which by (4) lies strictly between 4/5 and 1. Contradiction. This proves the claim. In particular the absolute sine of the angle between two such unit directions (and their tangents) exceeds sin(1/5)>19/100.

## 7. Tangential variation gives multiplier contradiction

Fix any unit active half-vertex i!=j. Vary its angle along the circle at unit speed, adjusting only the interior variable z_j by minus b_i/b_j times the displacement to preserve (2). The latter is strictly inside the disk and stays inside for sufficiently small variation in either sign. Strict convexity and sign order persist, so local maximality gives zero first derivative,

  (g_i−(b_i/b_j)g_j)·t_i=0.

Set lambda=g_j/b_j. Since |b_i|=1, (6) implies |lambda·t_i|<=K at every unit active vertex. By §6 choose two tangent directions with absolute sine separation >19/100. In an orthonormal basis containing first tangent, the component along it has absolute value <=K; the other component has absolute value <=2K/sin(separation). Thus

  ||g_j||=||lambda|| <= (1+2/sin(separation))K <12K.

But a<=1/5 gives

  12K/a = 24a^(7/2)+36a^5 <= 24/(125 sqrt(5))+36/3125 < 1/8.

So ||g_j||<a/8, contradicting the radial derivative >4a/5 in (5). This contradiction excludes the sole potential interior vertex. Every vertex of Z is on the unit circle.

All constants are explicit and uniform for every power of two n>=16; no finite leftover open orders, no numerical optimization.

## 8. Reuleaux vertices and all remaining orders

Let R be any constant-width-1 convex body containing the maximum-perimeter P; in particular the source Reuleaux completion. For each consecutive edge with endpoints p_i,p_(i+1), its outward normal u has a unique opposite support vertex q of P, since P has no parallel sides. The exposed face of P−P in direction u is the edge with endpoints p_i−q,p_(i+1)−q. Both are vertices of Z, hence have norm 1. Therefore q is distinct from p_i,p_(i+1), and belongs to R.

For each endpoint p, the unit direction v=p−q has q as unique minimum support point of R: for every x in R, diameter<=1 gives ||p−x||²<=||p−q||²=1, hence v·(x−q)>=||x−q||²/2>=0. Thus q minimizes both endpoint directions, and all positive linear combinations as well. The two endpoint unit vectors have angle <=pi/3 because ||p_i−p_(i+1)||<=1. For each unit direction w in their shorter angular interval, q minimizes w·x and constant width imposes maximum supporting value w·q+1. Any maximizer x in R has ||x−q||<=1 and w·(x−q)=1, forcing x=q+w. Hence the short circular arc of radius 1 centered at q from p_i to p_(i+1) lies on boundary of R. Constant width bodies are strictly convex: for any support direction, choose opposite supporting point, and diameter and unit width force unique positive support point by the same argument. Their boundary cyclic order agrees with that of any inscribed polygon. Since q is another P vertex, is not on the circular arc, and the endpoints are consecutive vertices of P, this short circular arc is exactly the boundary gap between p_i and p_(i+1) containing no other P vertex. Its interior has no corners. These gaps cover the boundary except P vertices, so every genuine Reuleaux vertex (corner of R) belongs to P. This proves the source assertion for every n=2^s>=16.

If n has an odd divisor, Reinhardt's known construction reaches U_n and the source Theorem2 already includes Conj1. Alternatively our proof of the difference-body upper bound gives m=n and equality in radial normalization perimeter monotonicity. Strict inclusion of planar convex bodies implies strictly smaller perimeter by Cauchy width integral (if proper inclusion then support functions differ strictly on an open arc). Thus radial normalization cannot enlarge Z and all vertices must be unit, so the same arc argument applies. n=4 and 8 are explicitly known cases in Mulansky–Potschka following Conj1, credited; no new proof needed. For these cases the source’s Lemma 1 and known conjecture also give a Reuleaux completion in which every arc between consecutive P vertices has center q in P. The chord outward normal is a positive multiple of the sum of the two unit endpoint radial vectors; the diameter argument above makes q the unique opposite support. Hence opposite parallel sides are excluded, all difference-body vertices lie on the circle, and the same argument applies to any constant-width completion. This exhausts every integer n>=3.

This settles the stated necessary structural condition, not the unknown exact maximizing perimeter or exact optimal sign code for powers of two, nor symmetry of optimizer. It validates use of the source's unit-circle zonogon model for all maxima (the exact global sign-code equivalence under their own stated geometric convexity constraints remains the source's construction). No claimed solution of Mossinghoff's different symmetry conjecture.

## Final source/prior status

Exact direct source statement, known cases, Bingane v2 exact branch/perimeter and v1 author manuscript were read. The distinct uniform generalization is quantitative exclusion of interior difference-body vertices through local sign-closure flexibility, strong angular/radial stability, and separated tangential constraints. It is not a restatement of Bingane's near-optimal lower bound. The initial screens missed Guo–Luo’s primary preprint; the corrected prior record below credits all overlap. Two independent mathematical and source reviews passed. External acceptance and priority remain provisional.

**Priority correction (28 December 2026).** Jizhou Guo and Yitao Luo, [*Reinhardt’s Maximum-Perimeter Polygon Problem for n=16, 32, and 64*](https://arxiv.org/html/2608.08001v3), first posted 8 August 2026, v3 21 December 2026, Proposition 4.1 establishes saturation for n=16,32,64 using separate explicit constants (Appendices A–C). Their Lemmas 3.1 and 3.2 already give the general sign-code reconstruction and at-most-one-interior-vertex perturbation; both are prior results, not new in this packet. Their paper also gives specific exact optimization/uniqueness claims for those three orders, which we do not address. The contribution here is an independent uniform analytic extension of saturation to every power of two n≥16, particularly the previously unaddressed n≥128: Bingane’s exact common deficit, radial-angle estimates, and odd-active-sign Abel separation replace order-specific normal-cone and KKT bounds. No first claim for n=16,32,64, sign reconstruction, or the single-interior reduction. External priority beyond this known work remains provisional.
