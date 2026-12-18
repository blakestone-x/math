# Exact endpoint Hessian and an L/3 rolling disk for convex fence extremizers

**Theorem.** Let K be a planar convex body locally maximizing the normalized relative isoperimetric profile at a fixed smaller share, let L be its minimizing fence length, and use the proper orthogonal one-arc minimizers furnished by [3528](https://github.com/blakestone-x/math/blob/7d11605ea1b04a04f911441451b2f61eabfec353/Square-Partitions/convex-relative-extremizer-regularity-3528/theorem.md). Then arclength curvature is at most 3/L almost everywhere, and K=M+(L/3) disk for a compact convex M. In particular every boundary point has an interior tangent disk of radius L/3. The proof below first gives an intermediate L/4 bound and then sharpens that proof to L/3, without requiring a curvature jet at the opposite contact. This is universal in the fence length and not a sharpness claim. For any fixed convex wall (not necessarily extremizing), the following Hessian controls an orthogonal area-constrained one-arc minimizer at endpoints with existing curvature jets. Any differentiable genuine minimizing family (when available) has locally increasing endpoint correspondence, without invoking global degree.

## Endpoint Hessian calculation

Orient wall arclength counterclockwise around the occupied interval, write P(u),Q(v) for the two moving endpoints, with u,v their wall arclengths, and d=|Q−P| for the chord length. Let z denote the signed half-turn of the free arc from P to Q, positive for clockwise bending. At a proper smaller orthogonal circular cap one has 0<z<pi/2, and at a straight smaller cap z=0. Minor arcs through nearby endpoints and with the old occupied area are smoothly chosen in z even near z=0. Indeed write the area as B+S, where B is the Green area of the occupied wall interval and its closing chord and
 S(d,z)=d²(z−sin z cos z)/(4 sin² z)
is the signed arc-segment area. This function extends smoothly through zero, with S_z(d,0)=d²/6; for positive z,
 S_z=d²(sin z−z cos z)/(2 sin³ z)>0.
Thus scalar IFT chooses z(u,v) on any C¹ wall. The resulting arc remains a proper crosscut near the marked pair by transverse endpoints and compact interior clearance (also for signed near-straight perturbations). Hence it is a valid fixed-area competitor.

Let beta denote the chord angle and let tau_P,tau_Q denote unit free-arc tangents when traversing P→Q, of angles beta+z and beta−z. First variation at fixed area on this fixed wall gives partial derivatives of its free length
 L_u=−tau_P·T_P, L_v=tau_Q·T_Q,
as interior flux terms vanish. Along the fixed wall there is no additional endpoint area term. At an orthogonal pair tau_P=−n_P and tau_Q=n_Q. Relative to the chord direction, the two wall tangents have angles −t and +t where t=pi/2−z. At the marked pair:
- d_v=cos t=sin z, d_u=−sin z;
- beta_v=beta_u=sin t/d=cos z/d (from cross product with the changed chord);
- B_v=(Q−P)×T_Q/2=d cos z/2, and B_u=(Q−P)×T_P/2=−d cos z/2 (differentiate Green's formula).

Using S_d=d(z−sin z cos z)/(2 sin² z), fixed area yields
 z_v=−z sin²z/[d(sin z−z cos z)], z_u=−z_v.
The expression has its continuous limit −3/d at z=0, which also follows directly from B_v and S_z(d,0). Thus, putting
 A_e=(cos z+z sin² z/(sin z−z cos z))/d,
 B_e=(cos z−z sin² z/(sin z−z cos z))/d,
the second derivative matrix of fixed-area length is
 [[A_e−kappa_P, B_e],[B_e, A_e−kappa_Q]],
where kappa denotes curvature of the wall (not the free arc). Indeed differentiating L_u and L_v gives the sum/difference angle derivatives from beta±z, and the corresponding T'_P or T'_Q term is −kappa at each end. The formulas remain correct at z=0 by their limits A_e=4/d and B_e=−2/d. Cross derivative B_e=(sin z cos z−z)/[d(sin z−z cos z)] is strictly negative, including its straight limit. Along a single varying endpoint only that endpoint's tangent derivative at the marked pair is required, with no curvature assumption at the fixed endpoint. On C^{1,1} arcs this calculation is valid at every arclength differentiability point of the tangent.

## Consequences of local length minimality

Endpoint competitors give nonnegative diagonal (at that endpoint's curvature jet) and the matrix is positive semidefinite when both curvature jets exist. Thus each kappa≤A_e and by direction (1,1),
 kappa_P+kappa_Q ≤ 2(A_e+B_e)=4 cos z/d=(4/L) z cot z.
Here d=L sin z/z at the original cut, by chord geometry. More strongly (A_e−kappa_P)(A_e−kappa_Q)≥B_e². The negative off-diagonal forces both diagonal entries to be strictly positive. On any differentiable minimizing branch, differentiating L_u=0 therefore gives v'=−(A_e−kappa_P)/B_e>0. This is increasing in wall arclength, hence in normal angle where the wall radii are positive and finite. When the wall is C² e.g., the scalar equation L_v=0 defines a C¹ local graph by the positive second-end diagonal, and all nearby minimizing pairs lie in this graph. This says nothing about existence of a minimizing partner at each first endpoint.

For the universal individual bound, put q=z cot z. For 0<z<pi/2 one has q≤1 and 1−q≥z²/3, from the product expansion of sin or standard cot partial fractions (positive higher even coefficients). Direct substitution gives L A_e=q+z²/(1−q)≤4. At z=0 use A_e=4/L. [3528](https://github.com/blakestone-x/math/blob/7d11605ea1b04a04f911441451b2f61eabfec353/Square-Partitions/convex-relative-extremizer-regularity-3528/theorem.md) gives a C¹,¹ wall and optimal endpoint contact at every exposed point of a local maximizer. The tangent is differentiable a.e. in arclength. Outside exposed points the wall lies in interiors of flat faces (curvature zero) or their at-most-countably many endpoints. Consequently the bound holds a.e. on the full wall.

Let r=L/4 and Z(s)=X(s)−r n(s), with n outward and X parametrized by wall arclength. Then Z'=(1−r kappa)T a.e., with nonnegative scalar coefficient. For any s0, the integral of Z'·n(s0) along the period starts nonpositive and then becomes nonnegative after the tangent turns by pi; the full integral is zero because Z is closed. Thus Z(s0) maximizes dot product with n(s0). The convex hull M of Z has h_M=h_K−r in every unit direction, proving K=M+r disk and the rolling statement. This is the same parallel-set argument as [3591](https://github.com/blakestone-x/math/blob/0fcd00bc227d8a3cadd7ddf4766eb5c540137cf1/Square-Partitions/positive-measure-fence-pressure-spectrum-3591/theorem.md), with a new explicit universal curvature bound from two-endpoint area-matched competitors. No unrestricted optimality/uniqueness claim.

Prior sources: [Ritoré–Vernadakis](https://arxiv.org/abs/1302.4588) convex relative profile; [Wang–Wang](https://arxiv.org/abs/2104.04954) planar orthogonal cap context; [Esposito–Ferone–Kawohl–Nitsch–Trombetti](https://arxiv.org/abs/1011.6248) separate half-area theorem, including related endpoint-angle variations. No priority claim for the classical Dido segment-area or area-constrained first/second variation.

## A covering family of contacts has singular endpoint Hessian (C² strict walls)

At any C² strictly convex local maximizer, let C' be the derived subset of its compact space of minimizing pairs, i.e. all non-isolated pairs. This is compact. Both endpoint projections together give a compact subset of the wall. Any omitted point is exposed and must be covered by the endpoint of an isolated pair by 3528. There are at most countably many isolated pairs in a compact metric space. The omitted subset of the wall would be relatively open and countable, hence empty. Thus every wall point has at least one minimizing pair in C'. At such a pair the Hessian above is positive semidefinite and singular: express nearby distinct minimizing pairs in endpoint arclength coordinates, expand the fixed-area length to second order at the marked minimum, and pass to a limit of normalized displacement vectors in the unit circle. Its quadratic form vanishes on the nonzero limit vector and hence that vector is in the kernel. Since B_e<0 and both diagonal terms are positive, the kernel direction has two nonzero components of the same sign. This argument does not assume that C' contains a full open branch. In particular one obtains a covering family of exact curvature pairings
   (A_e−kappa_P)(A_e−kappa_Q)=B_e²
at general C² strict maximizers.

For strictly convex walls all minimizing arcs are curved in the unequal-share problem (3603). By compactness, z has a positive minimum z_* over the minimizing class. Here L A_e=z cot z + z²/(1−z cot z) decreases strictly on (0,pi/2): the first term decreases and the reciprocal of the increasing positive series (1−z cot z)/z² also decreases. Consequently the rolling radius strictly exceeds L/4 in this strict class, quantitatively by L/[ L A_e(z_*) ]; the universal bound L/4 remains valid without strictness.

## Stronger universal rolling radius L/3, without a partner curvature jet

The universal L/4 bound above can be improved to L/3. There is a two-endpoint competitor that uses only a curvature jet at P. Put near-endpoint tangential graph coordinates
 P=P_0+uT_P−h_P(u)n_P, Q=Q_0+vT_Q−h_Q(v)n_Q.
Convexity and C¹,¹ give 0≤h_P=O(u²), 0≤h_Q=O(v²); at the point of curvature jet h_P(u)=kappa_P u²/2+o(u²). First define an auxiliary smooth function of the two actual Euclidean endpoints: replace the two short changed wall subarcs in the area calculation by the chords P→P_0 and Q_0→Q, keeping the old reference wall arc. If B_0 is the original wall-chord area, the auxiliary wall-chord area is
 B_fake=B_0+ (P×P_0+Q_0×Q+Q×P−Q_0×P_0)/2,
using signed Green area. The actual B differs by O(|u|³+|v|³): each changed wall graph and its chord differ in normal height by O(u²) or O(v²) over width |u| or |v|. This statement handles either signed displacement by oriented integration, regardless of whether the fake wall path retraces. Correcting the auxiliary area back to the true prescribed area changes z by O(|u|³+|v|³), and length likewise, by the continuous positive S_z and smooth length formula.

Let F(P,Q) be the smooth auxiliary length obtained from B_fake+S=a and length d z/sin z. Its tangential first derivatives vanish at the original orthogonal endpoints, and its tangent-plane Hessian is [[A_e,B_e],[B_e,A_e]] as in the preceding calculation with two straight tangent walls. This can also be verified algebraically: when P−P_0=uT_P and Q−Q_0=vT_Q, the P and Q derivatives of B_fake are (Q−P)×T_P/2 and (Q−P)×T_Q/2, respectively, giving the same fixed-area tangent formulas. The first derivative of F with respect to each outward-normal displacement is +1: the endpoint first-variation identity gives −tau_P·n_P=1 and tau_Q·n_Q=1. Direct algebra if desired: d changes at rate cos z at either outward move, B_fake at rate −d sin z/2; implicit differentiation uses the quotient ell_z/S_z=2 sin z/d (where ell=d z/sin z), and yields derivative
 z cot z+sin²z−[(z−sin z cos z)/sin²z] sin z cos z = 1.
This holds at z=0 by continuity.

Consequently the true admissible competitor length is
 L − h_P(u) − h_Q(v) + (A_e u²+2B_e uv+A_e v²)/2 + o(u²+v²),
since cross Taylor terms involving normal variables are of higher order. Drop the nonpositive −h_Q(v) and set v=−B_e u/A_e. The minimizing property forces
 kappa_P ≤ A_e−B_e²/A_e
without needing any curvature jet at Q. Put q=z cot z and p=z²/(1−q). The exact normalized right side is
 L(A_e−B_e²/A_e)= 4 q p/(q+p) ≤ 3,
because 0<q≤1, 0<p≤3 and the harmonic expression is increasing in both arguments. At z=0 use the continuous limits q=1,p=3. Thus every exposed-wall point with a curvature jet satisfies kappa≤3/L. The same a.e. argument and support-offset construction give K=M+D_{L/3} for every local convex extremizer under 3528. For curved caps strict inequality holds in the pointwise bound (q<1), and for a strictly convex wall a uniform improvement follows from z_* > 0 by compactness and monotonicity of q,p. No sharpness assertion is intended.
