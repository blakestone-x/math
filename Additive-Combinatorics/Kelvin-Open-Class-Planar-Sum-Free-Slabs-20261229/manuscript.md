---
title: "An open class of planar convex bodies with exact sum-free slab optima"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "We prove that for a compact planar convex body with separated terminal and initial caps, an interior slab stationary in both threshold and tilt is a globally optimal measurable sum-free subset. Stationarity produces the exact width and midpoint constraints needed for an explicit uniform coupling. This yields a Hausdorff-open neighborhood of every translated disk with center distance strictly between two and three radii, including nonsymmetric polygons and curved bodies. A concave width condition is equivalent to the required cap geometry after transverse shear. The general planar problem remains unresolved."
---

# Context and contribution

Keevash and Lim [1], Problem 5.2, ask about largest sum-free subsets of planar convex regions and linear pullbacks; their major cube result employs joint mixability and duality. Ghosal and Tsarev [2] treat centered symmetric regions. Our recent translated-ball theorem [3] establishes exact optima for offsets at least two radii. The present result removes symmetry entirely in open neighborhoods and gives a practical stationarity-and-width criterion. The same elementary separated-cap inequality is proved below. Targeted primary-source searches on 29 December 2026 did not identify this exact open-class theorem; priority remains provisional.

# Theorem 1 (affine-invariant sufficient criterion from stationary slab)

Let K in the plane be compact convex with nonempty interior. In some invertible linear coordinates (x,y), put a=min_K x, b=max_K x and assume
  0<a, 2a<b≤3a.
Suppose both minimum and maximum of y on K occur at some points whose x coordinates lie in the middle strip [b−a, 2a]. Let t∈(a,b/2). Define area of tilted/translated-threshold slab
  

$$
A(s,e)=|K\cap\{s<x+ey<2s\}|.
$$

If (s,e)=(t,0) is a stationary point (both partial derivatives zero), then S_0=K∩{t<x<2t} is a largest measurable sum-free subset of K among all such subsets, not merely linear slices. In particular, it suffices that area is locally maximal under small changes of threshold and direction. The condition is invariant under invertible linear changes of coordinates preserving origin; area scales by a constant and sum-free is preserved. Not invariant under arbitrary affine translations, as expected.

**Proof.**

**(1) Cap geometry.** set L=b−2a>0, c=b−a=a+L≤2a. The low zone x∈[a,c], high zone x∈[2a,b], middle x∈[c,2a] partition K modulo null boundaries. By assumption choose points in K∩middle with y=min_K y and y=max_K y. Their segment lies in middle by convexity and meets every horizontal line intersecting K. Each horizontal K fiber is an interval. Thus if it intersects low zone, it includes the x=c endpoint of that zone; if it intersects high zone, it includes x=2a. Shift low x by a: fibers are terminal intervals [L−p(y),L], p(y)∈[0,L] (empty or endpoint allowed); shift high x by 2a: fibers initial [0,q(y)], q(y)∈[0,L]. p,q measurable (indeed section lengths).

**(2) Stationarity.** Let I_t={y:(t,y)∈K}, J_t={z:(2t,z)∈K}, both compact nondegenerate intervals since t,2t lie strictly between a,b. Write lengths |I_t|,|J_t| and midpoints m_I,m_J. Differentiate slab area with respect to s:


$$
\partial_s A(t,0)=-|I_t|+2|J_t|.
$$

With respect to e:

$$
\partial_e A(t,0)=\int_{I_t}y\,dy-\int_{J_t}z\,dz.
$$

These formulas follow by integrating horizontal fibers; boundaries shift from t,2t to t−e y,2t−e y, and derivative of clipped interval lengths is the signed speed whenever boundary lies strictly inside horizontal K fiber. Exceptional y where (t,y) or (2t,y) is on ∂K are at most the two endpoints each because vertical slice at interior x is not supporting and its open segment is inside int(K). Dominated convergence applies since K bounded, length variation bounded by 3|Δs| for threshold and 2|e| |y| for tilt. Thus no smoothness/strict convexity assumption needed. Stationarity implies


$$
|I_t|=2|J_t|,\quad m_J=2m_I.
$$

(the second from |I_t|m_I=|J_t|m_J and first). 

**(3) Coupling.** The candidate S_0 genuinely sum-free: x>t>0 implies sums of two have x>2t. Let u=t−a∈(0,L/2), h=L−u. Its low-fiber length l_0(y)=min(p(y),h); its missing high-fiber length M_0(z)=(q(z)−2u)_+. I={p>h} agrees with I_t up to null endpoints, and J={q>2u} agrees with J_t similarly. Indeed in terminal low fiber, t is inside iff p>c−t=h; in initial high fiber 2t is inside iff q>2(t−a). Potential equality only slice boundary endpoints by interior x. Thus I,J are intervals with |I|=2|J|, centers m and 2m.

Uniform coupling: subtract m from y, 2m from z. Then I=(−2w,2w), J=(−w,w), w=|J|/2. Sample Y1 uniform in I, split I into four length-w intervals centered at c_i∈{−3w/2,−w/2,w/2,3w/2}. On interval centered c_i set Y2=Y1−2c_i. Y2 is uniform on opposite interval, hence uniform across I. Z=Y1+Y2=2(Y1−c_i) uniform J conditional on each interval and overall. Re-add the center m to each Y. This is explicit elementary coupling; no general joint-mixability theorem needed.

**(4) Global optimality.** For arbitrary measurable sum-free S subset K, choose Borel subset equal measure. Let low selected length l(y), high missing length M(z). Then gain relative S_0 in low zone ≤∫_I(l−h) since outside I candidate already fills full fiber. Middle fully included by candidate, cannot gain there. High zone gain ≤−∫_J(M−M_0), since outside J candidate full high fiber. For any y1+y2=z∈J, selected shifted low fibers U_i⊂[0,L] have lengths l_i. If both positive, 1D Brunn–Minkowski (or compact inner approximations) gives sumset length≥l1+l2, sums lie [0,2L], and intersection with [0,q(z)] must be missing from high S by sum-free. Thus M(z)≥ l1+l2−2L+q(z). If either l_i=0, RHS≤L−2L+q(z)≤0, so inequality trivially true (empty-fiber treatment). Subtract M_0=q−2u on J, obtaining M−M_0≥(l1−h)+(l2−h). Integrate using coupling above: |J| E[l(Y1)+l(Y2)−2h]= (2|J|/|I|)∫_I(l−h)=∫_I(l−h). Therefore high loss at least total possible low gain, proving |S|≤|S_0|. This proves the claim.

This criterion includes arbitrary asymmetric K whenever slab stationarity and cap geometry hold; centering of I_t,J_t comes from stationarity, not a presumed symmetry. It is a two-parameter geometric test plus ordinary calculus, sufficient for full infinite-dimensional optimum.

# Theorem 2 (Hausdorff-open class of affirmative instances)

For each T∈(2,3), let D_T={(X,Y):(X−T)²+Y²≤1}. There exists η_T>0 such that every compact convex planar body K with Hausdorff distance d_H(K,D_T)<η_T admits an optimal sum-free linear slab as in Problem 5.2. This includes arbitrary sufficiently small asymmetric deformations, nonsymmetric polygons, curved bodies, etc. More generally same holds about every invertible linear image of such a disk, i.e. ellipsoid whose normalized center offset lies strictly between 2 and 3. No fixed rotational/reflection symmetry needed.

**Proof.**

**(1) Strict disk optimum.** Parametrize orthonormal coordinates x_θ=X cosθ+Y sinθ, y_θ=−X sinθ+Y cosθ. For disk D_T projected center is C=T cosθ. Near θ=0, C∈(2,3). Its projection width1 radius: min x_θ=C−1=a_C, max x_θ=C+1=b_C. Area of slab t<x_θ<2t depends only C, not transverse shift of center. For t∈[a_C,b_C/2], write L_C=3−C, u=t−a_C, v=L_C−2u. Removed left and right circular cap areas are A_cap(u)+A_cap(v), where A_cap(s)=arccos(1−s)−(1−s)√(2s−s²) for 0≤s≤1. A_cap is strictly increasing there, derivative 2√(2s−s²). For fixed C unique minimizing u∈(0,L_C/2) solves w(u)=2w(v); derivative of loss A_cap'(u)−2A_cap'(v) strictly increases from negative to positive. Threshold t outside [a_C,b_C/2] cannot be better than corresponding endpoint because one moving cut is already outside disk (for t<a_C increasing t to a_C enlarges upper cutoff with lower cutoff inactive; for t>b_C/2 decreasing to b_C/2 lowers lower cutoff with upper inactive).

Define m(L)=min{A_cap(u)+A_cap(v):u,v≥0, 2u+v=L} for 0<L<1. It is strictly increasing in L: if L1<L2, scale a minimizer (u2,v2) by L1/L2 to feasible (u1,v1); at least one coordinate positive and strictly reduced, so m(L1)<m(L2). Thus optimized disk slab area π−m(3−C) strictly increases with C. Within angle neighborhood around 0, C<T except at θ=0, so disk slab objective has unique strict maximum at (θ,t)=(0,t0), where t0=T−1+u(T). 

**(2) Stability.** Choose a small closed rectangle B=[−θ0,θ0]×[t0−r,t0+r] of angles and thresholds, θ0,r>0, such that for all (θ,t)∈B, 2<C=T cosθ<3 and a_C<t<b_C/2 strictly. This exists by continuity and t0 interior. Disk objective continuous, unique strict max interior, so compact boundary has strictly lower max; denote gap γ>0. If K Hausdorff-close within η<1 to disk, convexity and support function estimate imply centered inner disk radius1−η⊂K⊂outer disk radius1+η. Hence |K△D_T|≤4πη. For every θ,t objective difference |area(K∩slab)−area(D_T∩slab)|≤4πη uniformly; choose 8πη<γ to ensure max of K objective on B occurs in interior, since boundary disk score at least γ below center score. K objective continuous in θ,t by dominated convergence (moving boundary lines null). Hence K has interior local maximizer (θ*,t*) within B. 

**(3) Cap geometry and admissible thresholds persist** uniformly on B. Set C_min=min_{|θ|≤θ0} T cosθ>2 and C_max=T<3. Hausdorff support estimates |a_K−a_C|,|b_K−b_C|≤η give a_K>0, 2a_K<b_K<3a_K for sufficiently small η, and uniform interior t∈(a_K,b_K/2) from strict compact margins. For any K point p realizing max y_θ, choose p_D within η in disk. Since support y differs at most η, p_D has y_θ≥center_y+1−2η. Its x_θ distance to C is ≤sqrt(1−(1−2η)²)≤2√η for η≤1/2. Same for min y. Thus |x_θ(p)−C|≤η+2√η for every transverse extreme. Moreover b_K−a_K≤2+2η, 2a_K≥2(C−1)−2η. If C_min−2>3η+2√η, these extreme x coordinates are strictly within [b_K−a_K,2a_K]. Such η exists because C_min>2. This proves cap geometry for all θ in box, no reliance on symmetry or uniqueness of K extrema. Can combine all requirements to give an explicit computable η via γ and positive margins (no explicit optimal radius claimed).

**(4) Apply stationarity.** At the interior maximizer (θ*,t*) the threshold derivative is zero and derivative in angle is zero. Theorem 1 requires derivative in tilt x_θ*+e y_θ* with threshold fixed. But x_θ*+e y_θ*=√(1+e²) x_(θ*+arctan e). Thus area A(t*,e) = slab objective at angle θ*+arctan e, threshold t*/√(1+e²). Both parameters remain in interior for small e, so it is locally maximal in e at0, derivative zero. This is rigorous without requiring mixed derivative formula. Theorem 1 applies to K giving S_0 at (θ*,t*) globally optimal. For ellipsoid transfer use fixed invertible linear map; Hausdorff distance changes by at most operator norm, and all areas scale by determinant. QED.

# More general open property

Same perturbation mechanism works around any convex planar K having strictly separated cap geometry at a strict local slab maximum (not necessarily disk), provided both y-extrema occur strictly inside the middle strip at that direction and remain separated in a small direction neighborhood. For compact K, upper semicontinuity of support-face locations ensures persistence under Hausdorff perturbation if *all* extreme points at the base direction lie strictly inside middle. Theorem 2 uses disk explicit estimate to avoid additional support continuity argument. This is a sufficient open class of affirmative answers, not general Problem 5.2.

# Why smaller offsets remain unresolved

For translated disk T<2, no direction with projected center C≤T can satisfy 2a_C<b_C≤3a_C (since latter C≥2). Attempt to use smaller low zone x≤b/2 and high x≥2a can be disjoint for T≥5/3, but the restricted sumset inequality then has RHS l1+l2−L+q and fails if one low fiber is empty. Full low cap overlaps high, double counts missing mass. Neither repair completed; no T<2 theorem claimed. The new stationary criterion uses strictly separated original caps and retains safe empty-fiber bound. 

# Equivalent slice-width criterion eliminates transverse-coordinate choice

In Theorem 1, in any chosen linear coordinates let horizontal-support envelopes be l(x)=min{y:(x,y)∈K} and r(x)=max{y:(x,y)∈K}; l convex, r concave, W(x)=r(x)−l(x) is the vertical slice width, hence concave. Set c=b−a, d=2a; both interior a<c≤d<b. There is a linear transverse shear Y=y−βx for which a minimum and maximum of Y on K are each attained somewhere in middle [c,d] if and only if W has a maximum in [c,d]. 

**Proof.** r−βx concave has a maximizer in [c,d] iff r'_+(d)≤β≤r'_−(c), and l−βx convex has a minimizer there iff l'_−(c)≤β≤l'_+(d); one-sided derivatives exist and are finite at c,d because interior. These characterizations follow directly from monotone one-sided derivatives (if slope positive at c from left and negative at d from right, a maximizing point occurs between; analogous convex minimization). 

The intervals overlap iff cross inequalities r'_+(d)≤l'_+(d) and l'_−(c)≤r'_−(c) hold, the same-function inequalities automatic by convexity/concavity. Equivalently W'_+(d)≤0 and W'_−(c)≥0, exactly the condition for concave W to have a maximum in [c,d], including c=d and plateau cases. 

Shear preserves area, x thresholds and stationarity: tilt with Y gives x+e(y−βx)=(1−βe)(x+e/(1−βe)y), so local max invariant, or directly difference of moment derivatives changes by −βt(|I_t|−2|J_t|)=0 when threshold derivative vanishes. Thus criterion can be restated simply: a>0, 2a<b≤3a; vertical slice width has a mode in [b−a,2a]; interior stationary slab with respect to threshold and tilt. Then exact global optimum. This is an affine-coordinate criterion needing no symmetry and no prior choice of optimal transverse shear.

# Concrete asymmetric examples

The quadrilateral with vertices (1,0), (2,14/5), (3,3/5), (2,−6/5) is neither centrally symmetric nor a transverse-shear reflection-symmetric body. Its area is 4. At t=7/5 its vertical sections at t and 2t have lengths 8/5 and 4/5 and midpoints 8/25 and 16/25. The length and moment derivatives vanish: their moments both equal 64/125. The width mode is x=2, exactly the common cap boundary b−a=2a. The two removed triangular caps have areas 8/25 and 2/25. Therefore its largest sum-free area is exactly 18/5 by Theorem 1.

A second example has a=1,b=14/5 and piecewise affine width and midpoint at x=1,6/5,9/5,12/5,14/5 given respectively by widths (1,2,11/5,1,0) and midpoints (0,0,3/20,0,0). Its upper slopes 5/2,5/12,−5/4,−5/4 decrease, while its lower slopes −5/2,1/12,3/4,5/4 increase, so it is convex. At t=6/5 its slice lengths are 2 and 1; both midpoints are zero. The width mode is in the middle strip and shear parameter beta=1/4 makes both transverse extrema occur at x=9/5. Its total area is 68/25, its removed caps have areas 3/10 and 1/5, and optimal sum-free area is exactly 111/50.

# Independent verification and scope

Two independent referees reconstructed the entire nonsmooth derivative argument, explicit shifted interval coupling, empty-fiber bound, strict disk optimum and uniform Hausdorff perturbation, and width-mode/shear equivalence. Each independently developed one of the two exact asymmetric polygon examples above. The open-neighborhood conclusion requires 2<T<3, and the earlier disk theorem [3] covers its endpoint cases separately. The attempted smaller-cap proof below offset two fails on empty fibers; no result is claimed in that regime. No general solution, priority claim, machine formalization or external review.

# References

[1] P. Keevash and J. Lim, On the largest sum-free subset of the lattice cube, arXiv:2605.00816v2 (16 June 2026), Problem 5.2.

[2] A. Ghosal and D. Tsarev, On the largest size of sum-free sets in symmetric regions, arXiv:2607.07991v1 (8 July 2026).

[3] Kelvin mathematical research lane, Exact sum-free optima in translated balls and separated convex caps, canonical repository, commit f99deb59ad04329f3b8d0cd4c60d867ab2020500 (29 December 2026).

