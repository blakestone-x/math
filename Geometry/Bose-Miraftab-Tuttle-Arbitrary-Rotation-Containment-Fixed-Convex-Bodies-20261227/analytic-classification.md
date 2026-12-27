# Exact analytic classification for arbitrary-rotation two-point containment: disks are the only positive-guarantee analytic convex shapes

Candidate companion, 27 December 2026. Independent mathematical and priority review required. Source Prosenjit Bose, Bobby Miraftab, Tyler Tuttle, *Containment Problems in Convex Sets*, arXiv:2611.08835v1 https://arxiv.org/pdf/2611.08835v1 §8 printed p21 asks the arbitrary-angle rotation extension after obtaining the triangle half-turn result. The earlier TrueTuring Dec9 exact Lean answer covers every fixed nondegenerate triangle using a shallow parabola, commit8d10128 PR41995, https://the-omega-institute.github.io/trureturing-mdbook/Problems/bose-2026-triangle-containment-arbitrary-rotation.html, and expressly leaves other bodies outside scope. Prior binary distinction: arbitrary ellipses are a much larger family; Bárány–Larman (1990) https://www.renyi.hu/~barany/cikkek/37.pdf treats pair isolation with unrestricted ellipses in the plane, not one fixed aspect ratio. The direct circle positive result is classical (Neumann-Lara–Urrutia 1988; subsequent improvements to about n/4.7 cited by the source). The contemporaneous separate companion explicitly proves every fixed noncircular ellipse isolates every pair of *any* cocircular sample by its family of two-contact enclosing circles (5827B SHA d03f0b626b0c22ad6444bd71c0fc0b547cfa5e27c02af3eb3d1b3b31b5c2ba71). This manuscript proves the general analytic classification, including possible zero-curvature points. The earlier ellipse statement stronger on arbitrary sample-circle separation is not asserted for general analytic shapes.

## Theorem

Let K be a compact full-dimensional planar convex body with real-analytic regular embedded boundary (a connected real-analytic simple closed curve with local analytic regular parametrizations). If K is not a disk, then there exists a number \(\vartheta_*>0\) depending only on K with the following property. Every finite set P of distinct points on any circular arc of angular length at most \(\vartheta_*\) on any circle of positive radius has the property that every pair p≠q is the exact intersection of P with some positive orientation-preserving similarity copy K' of K:
\[
P\cap K'=\{p,q\},\qquad p,q\in\partial K'.
\]
The witness K' can be chosen inside the entire closed disk of the sample circle, whose boundary intersects K' at exactly p,q. Thus the worst-case guaranteed count of additional points is zero for every n≥2 and every fixed nondisk analytic planar convex body. Disks retain the known positive asymptotic guarantee; hence the classification is exact within this analytic shape class. The regularity may include curvature vanishing at isolated points, not necessarily uniformly positive curvature. No full classification of arbitrary C∞ nonanalytic shapes is asserted.

The strategy is to produce an interval of small positive angular separations of two exact contacts of enclosing disks for K. Every pair with such separation can then be reached by a similarity taking the corresponding enclosing circle to the sample circle. The crucial issue is obtaining exactly two global farthest points from an appropriately perturbed center, not merely finding two critical points.

## 1. Preliminary analytic and convex facts

Strict convexity of K follows from its analytic regular boundary. If a nontrivial line segment lay on the boundary, a linear functional defining its supporting line would be constant on an open boundary arc; by the analytic identity theorem on the connected curve it would be constant on all of ∂K, contradicting full dimension. Thus every supporting line meets K in a single point. Its curvature is nonnegative when oriented counterclockwise (standard local graph characterization for convex smooth curves). At every point a tangent-based rigid coordinate system makes the boundary locally the graph \(y=f(x)\) of a real-analytic convex function, with the body locally above that graph. This follows from the inverse function theorem on the analytic regular curve with nonvertical tangent, and the fact that the tangent line globally supports the convex body. We can take \(f(0)=f'(0)=0\) by translation/rotation and \(f(x)>0\) for small nonzero x by strict support uniqueness. In these coordinates inward is positive y, and the curvature at the base point is f''(0).

We separate two cases: curvature positive everywhere, and curvature zero at some point.

## 2. Positive curvature: a uniquely tangent outer osculating disk

Parameterize the boundary by its outward unit normal \(u(\theta)=(\cos\theta,\sin\theta)\). Strict positivity of curvature and compactness make the Gauss map a smooth analytic diffeomorphism of the oriented circle: each direction has its unique supporting point, and differentiation with respect to arclength gives nonzero angular derivative. For the support function h(θ) (the maximum of \(\langle x,u(\theta)\rangle\) on K), the supporting point is \(h u+h' u'\); thus the radius of curvature is \(\rho=h+h''>0\). These identities follow by differentiating \(h=\langle x(\theta),u(\theta)\rangle\) and using \(\langle x',u\rangle=0\). The function ρ is real analytic and 2π-periodic. If ρ were constant R, the equation h''+h=R would imply \(h=R+A\cos\theta+B\sin\theta\), the support function of a translated disk. Since K is not a disk, ρ is not constant.

Take θ_0 maximizing ρ, and write R=ρ(θ_0)>0, p_0=x(θ_0), \(O_0=p_0-Ru(\theta_0)\). Let D_0 be the closed disk centered at O_0 of radius R, tangent to K at p_0 with the same outward normal. The difference of support functions \(w=h_{D_0}-h_K\) satisfies
\[
w(\theta_0)=w'(\theta_0)=0,\quad w''+w=R-\rho\ge0 .
\]
For \(0<\varphi\le\pi\) the variation-of-constants formula gives
\[
w(\theta_0+\varphi)=\int_0^\varphi\sin(\varphi-s)\,[R-\rho(\theta_0+s)]\,ds>0.
\]
The strict inequality holds because the sine is positive on the open integration interval and the analytic nonnegative function R−ρ is not identically zero on any open arc. The same formula for the negative direction gives \(w(\theta_0-\varphi)>0\). Thus support comparison proves \(K\subset D_0\), with equality of support only in the one normal direction θ_0. If another boundary point q of K lay on ∂D_0, the outward normal of the disk at q would have equal support values (since q is a common point), so it would have to be θ_0, whose disk contact is uniquely p_0. Consequently \(K\cap\partial D_0=\{p_0\}\), explaining why this disk is a unique-touch reference (not an assumed global osculating-circle property).

Take tangent coordinates of §1 at p_0 so p_0=(0,0), O_0=(0,R), and f''(0)=1/R. On the local lower graph define
\[
F_0(x)=x^2+f(x)^2-2R f(x).
\]
This is squared distance to O_0 minus R². Unique global contact implies \(F_0(x)<0\) for small nonzero x; it is analytic and \(F_0(0)=F'_0(0)=F''_0(0)=0\), the last equality by f''(0)=1/R. Therefore its first nonzero Taylor term is an even power with negative coefficient:
\[
F_0(x)=-A x^{2k}+O(x^{2k+1}),\quad A>0,\ k\ge2.
\tag{2.1}
\]
It cannot be identically zero locally by uniqueness. This finite-order analytic nondegeneracy is crucial.

## 3. Positive curvature: perturb the disk center and obtain exactly two farthest points

For small t>0 and a bounded auxiliary real b, introduce center
\[
O_{t,b}=(t^{2k-1}b,\ R-t^{2k-2}).
\]
Squared distance to that center minus its squared distance to the origin, on the local graph, is
\[
F_{t,b}(x)=F_0(x)+2t^{2k-2}f(x)-2t^{2k-1}b x.
\]
Set x=tz, divide by t^{2k}:
\[
G(t,b,z)=t^{-2k}F_0(tz)+2t^{-2}f(tz)-2 b z .
\tag{3.1}
\]
The Taylor expansions (2.1) and \(f(x)=x^2/(2R)+O(x^3)\) extend G analytically through t=0 near each finite z, giving
\[
G(0,b,z)=-A z^{2k}+z^2/R-2bz.
\tag{3.2}
\]
At b=0 this even polynomial has exactly two global maximizing points ±z_0, where \(z_0>0\) is the solution of \(k A z_0^{2k-2}=1/R\). Its only other critical point is zero, a strict minimum, and at the nonzero maxima its second derivative is \(2/R-2k(2k-1)A z_0^{2k-2}<0\). The maximum value is positive. By analytic IFT on \(\partial_zG=0\), for (t,b) near (0,0) there are unique analytic critical branches \(z_+(t,b)\), \(z_-(t,b)\) near ±z_0, respectively, remaining strict local maxima. Their difference in objective values
\[
H(t,b)=G(t,b,z_+(t,b))-G(t,b,z_-(t,b))
\]
is analytic, with H(0,0)=0 and
\[
\partial_b H(0,0)=-2z_0-2z_0=-4z_0\ne0,
\]
since the z derivatives vanish at the critical points. Hence a second analytic IFT gives b=b(t), b(0)=0, so H(t,b(t))=0. This is an exact equality of the two critical objective values.

We verify that these are globally the only farthest points of K from O_{t,b(t)}. First, squared distance minus the squared distance to the origin converges uniformly on the compact K to squared distance from O_0 minus R². The latter is strictly negative everywhere except p_0, by the unique-touch disk result. Thus for t small every maximizer lies in any fixed chosen small neighborhood of p_0 (the value at p_0 is zero). Within such a neighborhood the body is locally above the analytic lower graph, and the derivative of squared distance with respect to y is \(2(y-R+t^{2k-2})<0\). More formally choose a tangent rectangle where that derivative is negative and the local graph description applies; shrink the neighborhood of maximizers inside it, so replacing a point by the lower graph point at the same x stays in the rectangle and K. Therefore any maximizing point lies on y=f(x).

Shrink the graph interval so \(F_0(x)\le -(A/2)x^{2k}\) and \(0\le f(x)\le Cx^2\). For any x in this interval, writing z=x/t gives
\[
G(t,b(t),z)\le -(A/2) z^{2k}+2C z^2+2|b(t)|\,|z|.
\tag{3.3}
\]
Because z degree 2k≥4 and b(t) bounded, this upper bound is negative for |z| sufficiently large, uniformly in t; but the constructed local maxima have positive values for t small. Hence all global maximizing graph coordinates z belong to a fixed compact interval. On it G(t,b(t),·) converges uniformly to (3.2) at b=0, as follows directly from the Taylor bounds with compact z. The limiting polynomial has exactly two maximizers. All global maximizers therefore lie near ±z_0 for t small, and in these neighborhoods uniqueness of the analytic critical branch holds. Each maximizing point is interior to the graph interval, so is critical. The two branches have equal values by design; at least one is global by existence of a compact maximum, hence both are global and there are no others.

Let \(Z_\pm(t)=(t z_\pm(t,b(t)),\,f(tz_\pm(t,b(t))))\) and \(O_t=O_{t,b(t)}\). The disk centered at O_t with radius \(\max_{x\in K}|x-O_t|\) contains K and its circle meets K in exactly these two distinct graph points. Its radius tends to R by continuity of center and compact supremum.

## 4. Zero curvature: a large enclosing disk splits near the flat point

If curvature vanishes somewhere, work in tangent coordinates of §1 at any such base point, so the supporting line y=0 touches K only at (0,0), K lies in y≥0, and the local analytic graph f has f(0)=f'(0)=f''(0)=0. Since f(x)>0 at small nonzero x, analyticity gives
\[
f(x)=A x^{2k}+O(x^{2k+1}),\quad A>0,\ k\ge2.
\tag{4.1}
\]
Set for t>0
\[
O_{t,b}=(t b,\ t^{-(2k-2)}).
\]
Relative squared distance (subtract the squared distance to the origin) on the graph is
\[
F_{t,b}(x)=x^2+f(x)^2-2t^{-(2k-2)}f(x)-2tb x.
\]
With x=tz and division by t² the rescaled function is
\[
G(t,b,z)=z^2+t^{-2}f(tz)^2-2t^{-2k}f(tz)-2bz,
\]
which extends analytically through t=0 by (4.1), with
\[
G(0,b,z)=z^2-2A z^{2k}-2bz .
\]
At b=0 it has exactly two nondegenerate symmetric global maxima ±z_0, positive in value, and a strict minimum at zero. Indeed their equation is \(2kA z_0^{2k-2}=1\), giving negative second derivative there. The identical double IFT proof in §3 applies: unique analytic local maxima branches z_±(t,b), and b(t) with b(0)=0 equalizing their values since the b derivative difference is −4z_0.

For global control, every point of K outside a fixed small neighborhood of the origin has y≥c_0>0 by compactness and the uniqueness of the contact of the support line. Its relative squared distance
\[
x^2+y^2-2t^{-(2k-2)}y-2t b(t)x
\]
is therefore strictly negative for t small, uniformly there. The origin has value zero. All global maximizing points are in the local graph rectangle; since the derivative of squared distance in y is \(2(y-t^{-(2k-2)})<0\), they are on the graph as before. Shrink the graph interval so \(f(x)\ge(A/2)x^{2k}\), and \(x^2+f(x)^2\le Cx^2\). Then the rescaled objective at x=tz satisfies
\[
G(t,b(t),z)\le C z^2-A z^{2k}+2|b(t)|\,|z|.
\]
This bounds all global maximizing z in a fixed compact interval, since constructed local maxima positive. Uniform convergence to the double-max polynomial on that interval and uniqueness of the analytic critical branches force exactly the two equal maxima, by the same argument as §3. Thus the centered enclosing disk again has exactly two distinct contacts \(Z_\pm(t)\) tending to the origin. Its radius tends to infinity: the origin belongs to K and its distance from O_{t,b(t)} tends to infinity. No assertion about finite radius outer osculating circles at flat points is needed.

## 5. From two exact contacts to every pair on a small sample arc

In both cases choose a sufficiently small common t_1>0 so each t∈(0,t_1] gives exactly two global farthest points, varying analytically in t locally (the second case center has its displayed singularity, but continuous for positive t). Let \(\vartheta(t)\in(0,\pi]\) denote their minor central angular separation viewed from O_t. It is continuous for t>0, because the centers/contacts vary continuously and neither centered contact vector is zero (the radius of a disk containing full-dimensional K is positive). It is strictly positive since distinct farthest points are on one circle. It tends to zero as t↓0: in §3 the radius tends to R>0 and both contacts coalesce; in §4 the radius tends to infinity while contact distance tends to zero. Equivalently the chord identity \(|Z_+(t)-Z_-(t)|=2R_t\sin(\vartheta(t)/2)\) proves both limits. Extend the angle continuously at t=0 by zero. By the intermediate value theorem its image includes the entire interval \([0,\vartheta(t_1)]\). Set \(\vartheta_*=\min(\vartheta(t_1),\pi/2)>0\). No monotonicity of the angle or branch beyond t_1 is assumed.

For any circular sample arc of angular length ≤ϑ_* and any two distinct sample points p,q, their minor separation is in (0,ϑ_*]. Choose a positive t attaining it. A positive orientation-preserving similarity sends the constructed enclosing circle to the sample circle, and by choosing its rotation maps the unordered exact contact pair to {p,q} (equal minor separation makes this possible, reversing the labeling if required). The whole similarity image of K is inside the corresponding sample disk. Its intersection with that disk's boundary is exactly {p,q}, so no other sample point belongs even to the closed copy, and both selected points are boundary points. This proves the asserted general nondisk zero guarantee. For every n≥2 a small arc contains n distinct sample points in strictly convex position. A rotation of a disk about its own center does nothing, so all direct similarities of a disk are exactly its positive homothets; the classical positive containment guarantee in the source holds unchanged. Therefore disks are exactly the analytic shapes with a positive worst-case asymptotic extra-point fraction.

## 6. Prior and limitations

This theorem uses an analytic double-maxima bifurcation of the farthest-distance function at a maximum radius-of-curvature point, or at a flat point with a large enclosing disk. The support ODE is a classical identity; existence and exact completeness of the two global maximum branches, with a continuous nontrivial contact-angle interval, are the new proof mechanism here. No claim of novelty for osculating circles, supporting disk comparison, or the implicit-function theorem. The fixed ellipse elementary companion covers *all* separations on a circle, whereas the classification above needs only a small arc. The independent rotation-only construction of a smooth near-disk body with infinite VC dimension uses nonanalytic contact coding and is logically different; arbitrary similarities here include varying center and scale, and no infinite VC claim is made for analytic shapes.

Current focused source and shape searches returned BMT's actual paper, circle containment prior, TrueTuring's exact triangle result, and Bárány–Larman's unrestricted ellipsoid work; no exact analytic classification was identified in these provisional searches. More targeted prior on farthest-point medial axes and contact bifurcations must be checked independently before any first-priority claim, especially since variants of the local two-contact mechanism may be classical. The theorem is candidate pending independent review. No arbitrary C∞ nonanalytic classification, no claim for uniformly positive-curvature rotation-only analytic bodies, and no public edits.
