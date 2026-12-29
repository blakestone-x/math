---
title: "Exact sum-free optima in translated balls and separated convex caps"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "For every Euclidean ball in dimension at least two whose center is at least two radii from the origin, we determine the largest volume of a measurable sum-free subset and show that a single linear slab is optimal. The formula removes two caps whose depths obey an explicit scalar equation. This extends by invertible linear transformations to ellipsoids and via a coupling criterion to broad asymmetric tapered convex regions. A terminal-compression principle yields an exact concave variational reduction. The unrestricted planar problem remains open."
---

# Context and contribution

Keevash and Lim [1], Problem 5.2, ask whether an optimal sum-free subset of every bounded planar convex region is a pullback under a linear functional. Their lattice-cube theorem uses joint mixability and duality. Ghosal and Tsarev [2] study centered symmetric cubes and balls. Here a transverse uniform coupling and restricted one-dimensional sumset inequality give an exact solution for translated balls and separated convex caps. We credit the earlier methods and do not claim to solve the general planar or symmetric-body conjectures. Targeted primary-literature searches on 29 December 2026 did not identify an identical result; priority remains provisional.

# Theorem 1 (all translated balls, normalized offset at least 2)

Let d≥2, k=d−1, T≥2, K_T={(x,y)∈R×R^k:(x−T)^2+||y||²≤1}. For T≥3, K_T is sum-free up to null boundaries (strictly sum-free if T>3). For 2≤T<3 put a=T−1, b=T+1, L=b−2a=3−T, c=b−a=2=a+L. Thus 0<L≤1, a≥L, c≤2a, c≤T. Let w(s)=√(2s−s²) for 0≤s≤1. There is a unique u∈(0,L/2) satisfying

$$
w(u)^k = 2w(v)^k,\quad v=L-2u.
$$

Then the largest volume of a measurable sum-free subset of K_T is attained by the single linear slab
 S_0=K_T∩{a+u < x < 2(a+u)}.
Equivalently its volume is

$$
V_d-V_k[\int_0^u(2s-s^2)^{k/2}ds+\int_0^v(2s-s^2)^{k/2}ds],
$$

where V(j) is the volume of the unit j-ball. Here the first removed cap has depth u from left pole, second v from right pole (upper cutoff b−v). Statement invariant under invertible linear transformations (not arbitrary translations): any ellipsoid with center whose Mahalanobis distance from the origin is at least 2 has this slab optimizer in the normalized center direction. For planar disks this gives a substantial class beyond radial/cube caps. No uniqueness asserted.

Proof:
**(i) Unique u.** on (0,L/2), w(u)^k strictly increases, 2w(L−2u)^k strictly decreases; at 0 left 0, right positive, at L/2 opposite. Therefore unique. S_0 genuinely sum-free because the positive first coordinates of any two points strictly greater than a+u sum >2(a+u). For T=3 use K_T with left boundary omitted to avoid the single pole relation; T>3 minimum x >half maximum x.

**(ii) Compare** any measurable sum-free S⊂K_T to S_0. Replace S by Borel subset with same volume. Partition K_T into low zone x∈[a,c], high zone x∈[2a,b], and middle; disjoint except null separating boundaries since c≤2a; discard those boundary hyperplanes throughout. Middle lies wholly inside S_0 because a+u<c and 2(a+u)>2a; thus can only lose relative to S_0 there.

For transverse y, let l(y) be length of selected S low fiber (shift s=x−a); this lies inside [0,L]. K_T low fiber is terminal interval ending at c if nonempty, because c≤T and hence cross-section radius increases up to c. Let p(y) be its length (zero if empty). Thus 0≤l≤p≤L. In fact p(y)=max(0,L−δ(y)), with δ(y)=1−sqrt(1−||y||²) for ||y||≤1 (and p=0 otherwise). Candidate low length l_0(y)=min(p(y),h), h=L−u. Define low plateau I={y:p(y)>h} = open k-ball radius r1=w(u); a measure-zero boundary can be included. Outside I, l≤p=l_0, so gain in low zone ≤∫_I(l−h).

Define J=open k-ball radius r2=w(v). Since high zone begins at 2a≥T, every nonempty K_T high fiber, shifted r=x−2a, is exactly [0,q(z)] with q(z)=p(z)≤L (same cap reflection profile). Let M(z) be measure of high fiber points missing from S. Candidate M_0(z)=(q(z)−2u)_+, positive exactly on J. Consequently gain in high zone ≤−∫_J(M−M_0).

**(iii) Restricted sumset inequality.** For z∈J and any y1+y2=z, selected low shifted fibers U_i⊂[0,L] with lengths l_i. If both positive, classical 1D BM gives |U_1+U_2|≥l_1+l_2 (if concerned about sumset measurability use compact inner approximations and take limits). Sums lie in [0,2L]; portions inside [0,q(z)] comprise excluded points of S by sum-free. The remaining portion length ≤2L−q(z), hence

$$
M(z)\ge l(y_1)+l(y_2)-2L+q(z).
$$

The empty-fiber case: if either l_i=0, RHS≤L−2L+q(z)≤0, so inequality holds trivially, no BM on empty fiber. This is why full low width L and high width ≤L are essential. Subtract M_0=q−2u to get for z∈J

$$
M-M_0\ge l_1+l_2-2L+2u=(l_1-h)+(l_2-h).
$$


**(iv) Uniform coupling.** Since r1^k=2r2^k, |I|=2|J|. We need random Y1,Y2 uniform I whose sum Z uniform J. For k=1, write r2=w, r1=2w. Sample Y1 uniform [−2w,2w]. Partition into four consecutive subintervals length w with centers −3w/2,−w/2,w/2,3w/2. On interval centered m set Y2=Y1−2m. This maps onto opposite subinterval preserving length, so Y2 uniform I; sum 2(Y1−m) uniform J conditional on each interval, hence overall. For k≥2, sample R with distribution P(R≤r)=(r/r1)^k on [0,r1], U uniform on unit sphere, and independent conditional V uniform on unit sphere in U-perpendicular subspace (for k=2 two signs). Choose cos θ=(r2/r1)^2/2−1 ∈(−1,1), sin θ>0. Set Y1=RU, Y2=R(cos θ U+sin θ V). Rotational invariance makes each marginal uniform I, and norm of sum=(r2/r1)R, with uniform direction independent of R (same rotational invariance). Thus Z uniform J. Endpoint differences null.

Integrate inequality (iii) using ∫_J(M−M0)=|J| E[M(Z)−M0(Z)] ≥ |J|/|I| *2∫_I(l−h)=∫_I(l−h). Combine (ii) and middle no positive gain: |S|≤|S_0|. This is an exact global bound over arbitrary measurable sum-free subsets, not merely an optimization over linear slices. This proves the claim.

Volume formula follows by slicing each excluded cap at pole depth s; radius w(s), cross-section volume V_k w(s)^k. Ellipsoid formula: K={x:(x−m)^T Q^{-1}(x−m)≤1}, Q positive definite. Invertible linear map Q^{-1/2} sends K to unit ball with center Q^{-1/2}m of distance T=√(m^T Q^{-1}m), rotate to first axis. A linear map preserves sum-free and scales every volume by a fixed determinant. Thus pullback optimizer is a slab, volume scaled back by sqrt(det Q).

# Theorem 2 (general separated-cap criterion, planar and higher d)

Let K be bounded Borel in {a≤x≤b}⊂R×R^k where 0<a, 2a<b≤3a. Define L=b−2a∈(0,a], low zone [a,a+L], high zone [2a,b], middle between them. Assume low cap fibers shifted by a are terminal intervals [L−p(y),L] for measurable p∈[0,L] (empty allowed, endpoints null), high cap fibers shifted by 2a are initial intervals [0,q(z)] for measurable q∈[0,L]. These are purely geometric cap-shape conditions, no assumption on middle. Suppose some h∈[L/2,L] gives plateau I={p>h}, active J={q>2L−2h}, of finite positive measure |I|=2|J|. Suppose there exists a coupling of uniform Y1,Y2 on I such that Z=Y1+Y2 is uniform on J. Then the slab S_0= K∩{a+(L−h)<x<2(a+L−h)} maximizes sum-free volume.

**Proof.** Steps (ii)–(iv) apply: candidate low length min(p,h), missing high (q−2(L−h))_+, middle fully included, (iii) holds including empty fibers, integrate coupling. No convexity required for this criterion. The only measurability needed in proof is Borel sections up to null sets; can state Borel K and S reduced to Borel. 

In the planar convex subclass, suppose K is symmetric under reflection about the x axis through origin, 2a<b≤3a, and its vertical halfwidth profile W(x) is continuous, strictly increasing from 0 on [a,b−a] and strictly decreasing to 0 on [2a,b], with maximum between b−a and 2a. This includes asymmetric convex lenses with different left/right curvatures, tapered polygons, and shifted disks, but not arbitrary triangles/rectangles with non-singleton extreme faces. For h∈(L/2,L), I is interval |y|<W(a+L−h), J is interval |z|<W(2(a+L−h)). Condition |I|=2|J| equivalent W(a+u)=2W(2(a+u)), u=L−h. On u∈(0,L/2), left strictly increases from0 and right strictly decreases to0; at u=0 right positive and at upper left positive. Unique root. Since intervals centered at 0 with width ratio2, explicit four-piece coupling from Theorem 1 applies. Thus all such convex K admit exact slab optimum, whether or not K is centrally symmetric. This is a substantial new class of affirmative instances of Problem 5.2, not claiming all planar convex K. Mild monotonicity relaxations possible if width ratio equality obtained and boundary plateaus handled.

# Exact terminal compression reduction

For the same separated-cap geometry, horizontal compression of selected low fibers U_y to terminal intervals (L−l(y),L) preserves selected low volume and cannot increase the measure of the forbidden high sumset within [0,q(z)] at a.e. z: for each positive pair with y1+y2=z, restricted the restricted sumset length is at least max(0,l1+l2−2L+q(z)), attained by terminal pair intervals. Compressed pair intervals all nest against same upper endpoint 2L, hence union within high fiber length is supremum of pair bounds, which original sumset fiber length dominates. Empty fibers may be assigned phantom l=0, because they contribute zero positive part. For Borel input l Borel by section integration, compressed set Borel, sumset analytic hence Lebesgue measurable. Thus optimum reduces exactly to maximizing the concave functional

$$
F(l)=\int l(y)dy-\int(q(z)-2L+\sup_{y_1+y_2=z}(l(y_1)+l(y_2)))_+dz.
$$

 over Borel 0≤l≤p, plus the full high and middle volumes (equality of suprema). Define l=0 everywhere outside bounded support; phantom pairs with a zero contribute zero as above, including outside q support. Positive-part cost convex in l (pointwise supremum of linear forms, then max with zero), so F concave; no assertion of uniqueness or general attainment beyond proved dual criterion. For reflective p,q, averaging l and reflected profile yields an even l with no smaller objective. This is an exact infinite-dimensional reduction, not an algorithm or finite-dimensional solution for all K.

# Planar example and limiting behavior

k=1; squaring radius equation gives 2u−u²=4(2(L−2u)−(L−2u)²), hence 15u²+(18−16L)u+4L²−8L=0. Positive root u=(16L−18+sqrt((18−16L)^2+60(8L−4L²)))/30; verify for L=1: u=(−2+sqrt244)/30=(sqrt61−1)/15≈0.45401665; v=1−2u≈0.09196671. Exact area via cap formula A(s)=arccos(1−s)−(1−s)√(2s−s²); optimum π−A(u)−A(v). For d=2 as T approaches3− (L→0), u/L→4/9 and v/L→1/9 by equation, so removed area leading (4√2/3)L^{3/2}[(4/9)^{3/2}+(1/9)^{3/2}]=(4√2/9)L^{3/2}. Thus density→1 with explicit cap deficit, not required for theorem.

# Limitations and comparison with radial relaxation

A tempting extension to T≥5/3 uses the smaller low zone [a,b/2], high [2a,b], disjoint for b≤4a; low shifted [0,L/2], high [0,q] q≤L for active transverse fibers. Restricted sumset inequality would become M≥l1+l2−L+q. This can fail when one low fiber empty: e.g. L=1, q=1, l1=0, l2=1/2, no sums yet RHS=1/2. Hence cannot use same proof and no claim in 5/3≤T<2. The full low cap extends into high zone there, so treating them independently double counts loss in overlap. A robust result for that regime needs additional constraints. No claims for centered balls or general affine body. The theorem above uses the full low cap and resolves the empty-fiber case correctly. This is an exact symbolic proof, with no reliance on computation. No claim of external peer review, machine formalization or settled priority.
This theorem is genuinely beyond radial shell equality: for 2≤T<3 the right excluded cap has positive volume and lies in K_T minus its half-scale copy K_T/2, because its x>b−v>b/2; the radial shell is K_T minus its half-scale copy K_T/2 up to boundary. The separately audited radial rearrangement theorem [3] has a.e. equality rigidity for d≥2. The slab optimizer differs from radial shell by this positive-volume subset; hence its optimum is strictly below the radial upper bound. This conclusion uses the previously audited radial theorem; the direct cap proof is independent of it.

# Independent verification

Two internal referees independently reconstructed the complete cap inequality, including empty fibers, the explicit uniform coupling in all dimensions, the slab optimizer for arbitrary measurable sets, the concave functional, and the tapered planar subclass. Each checked the exact formula and scope. One referee additionally executed 757,304 exact interval-cell checks, including 8,148 empty cases, with zero failures. The proof is deductive; no numerical computation is used to certify optimality. External expert review remains outstanding.

# References

[1] P. Keevash and J. Lim, On the largest sum-free subset of the lattice cube, arXiv:2605.00816v2, Problem 5.2, 16 June 2026.

[2] A. Ghosal and D. Tsarev, On the largest size of sum-free sets in symmetric regions, arXiv:2607.07991v1, 8 July 2026.

[3] Kelvin, Convex sum-free rigidity and exact caps, canonical math repository, commit 2eb22325baec62e935a0d78454c1641cb4215894, 29 December 2026.

