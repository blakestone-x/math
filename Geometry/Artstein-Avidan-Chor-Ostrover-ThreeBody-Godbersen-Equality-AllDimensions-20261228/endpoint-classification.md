# Complete three-body Godbersen equality at endpoint orders for arbitrary convex bodies

28 December 2026. Supersedes the polytopal-reference restriction. Source Artstein-Avidan–Chor–Ostrover arXiv2612.40030v1 Thm1.1, https://arxiv.org/html/2612.40030v1 §1, explicitly leaves equality characterization. Relies on geometric iff frozen the companion proof 9120B (generic proof adapts Fryš et al arXiv2610.06806v2 Proposition1.7 and §4.2 same-body method, mandatory attribution). This new proof via connected domains of support gap completely removes all polytopal/smoothness assumptions at j=1 or n−1. The earlier PL Minkowski summand subtraction is unnecessary. Intermediate j=2,…,n−2 remains open in this packet.

THEOREM. Let n≥2 and K,L,M arbitrary convex bodies of positive n-volume. For j=1 or j=n−1, equality in
 |K| V(L[j],−M[n−j]) ≤ binom(n,j)V(K[n−j],L[j])V(K[j],M[n−j])
holds iff K,L,M are positive homothetic copies of one n-simplex (independent translations permitted).

Proof. Reflection and interchange of L,M reduce j=n−1 to j=1. Use exact touching-cone criterion for j=1: for nonzero u,v with dim T(L,u)≤n−1 and dim T(M,v)≤1, exposed faces F_K(u) and F_K(v) intersect. A nonzero unit direction v of M with dim T(M,v)=1 is a 0-extreme direction. Let V denote all these directions. Standard surface area measure S_M is nonzero, centered ∫v dS_M(v)=0 and supported on closure of V (Fryš §2.2.2 and Schneider Thm4.5.3); these are classical, no novelty claimed.

1. Connected positive-gap domains produce vertices of L.

For v∈V put G_v=F_K(v), a nonempty proper exposed face of K, and
 Ω_v={u∈R^n : h_K(u)>h_{G_v}(u)}.
It is open by continuity, excludes0, and contains −v because K has positive width in direction v whereas all points of G_v maximize <v,x>. It is star-shaped with respect to −v: for u∈Ω_v choose x∈F_K(u), so x∉G_v and <u,x>>h_{G_v}(u). Since x∈K\G_v, also <−v,x>>h_{G_v}(−v). The set {w:<w,x>>h_{G_v}(w)} is convex (strict sublevel of convex h_{G_v}−linear), contains u and −v, and is contained in Ω_v. Therefore their whole segment lies in Ω_v. In particular Ω_v is connected.

For u∈Ω_v the exposed faces F_K(u),G_v are disjoint. Criterion therefore forces dim T(L,u)=n (every touching cone is at most n-dimensional). A full-dimensional touching cone is the entire normal cone at any support point ℓ∈F_L(u) because it is a face of that normal cone; u lies in its relative interior by definition of touching cone. Thus u lies in ordinary interior of N(L,ℓ), and h_L(w)=<w,ℓ> in an open neighborhood of u. This coefficient ℓ is unique (two linear forms agreeing on an open set coincide). The locally defined coefficients on Ω_v are locally constant and hence, by connectedness, equal to a single ℓ_v∈L. In particular
 h_L(u)=<u,ℓ_v> for every u∈Ω_v,
and F_L(u)={ℓ_v} there (a support function linear on an open neighborhood is differentiable there, its exposed face a singleton). The point ℓ_v is a vertex in the sense of a full-dimensional normal cone, but no finiteness is assumed.

2. The coefficients span L.

For any x∈K there is a v∈V with x∉G_v. Otherwise x∈F_K(v) for all v∈V and by continuity for all v∈supp S_M. Choose y∈int K and δ>0 with y+δB⊂K. For all unit v in that support, <v,x−y>=h_K(v)−<v,y>≥δ. Integrating against the nonzero centered S_M gives contradiction.

The support function h_K is Lipschitz on bounded sets, hence differentiable almost everywhere by Rademacher. At any differentiability direction u≠0 its exposed face is a singleton x∈K (subgradient of h_K at u equals F_K(u)). Choose v∈V with x∉G_v as above. Since x is the unique maximizer and G_v compact, h_{G_v}(u)<h_K(u), i.e. u∈Ω_v. Consequently h_L(u)=<u,ℓ_v> for all such directions, a dense set. Therefore the closed convex hull of {ℓ_v:v∈V} equals L: it is contained in L, and its support function agrees with h_L on a dense set and hence everywhere (bounded set support continuity). Since L full-dimensional, choose n+1 affinely independent points ℓ_0,…,ℓ_n in this set, with corresponding 0-extreme v_0,…,v_n. Distinct coefficients imply distinct corresponding directions.

3. The reference body K is already a simplex.

For each i choose u_i∈Ω_{v_i} where h_K differentiable; possible since Ω_{v_i} open nonempty. Write F_K(u_i)={x_i}. Then x_i∉G_{v_i}. For j≠i, suppose x_i∉G_{v_j}. Uniqueness of the maximizer implies h_K(u_i)>h_{G_{v_j}}(u_i), so u_i∈Ω_{v_j} as well. But the singleton exposed face F_L(u_i) would be both {ℓ_i} and {ℓ_j}, contradiction. Hence x_i∈G_{v_j} for every j≠i.
Set H_i=h_K(v_i), c_i=H_i−<v_i,x_i>>0. Thus
 <v_i,x_j>=H_i−c_i 1_{i=j}.
The points x_0,…,x_n are affinely independent: if ∑ a_j x_j=0 and ∑ a_j=0, dot with v_i gives −c_i a_i=0 for each i. Let P be their simplex. Certainly P⊂K, while K is contained in the n+1 halfspaces <v_i,z>≤H_i. Any z∈R^n has unique barycentric coordinates λ_i with ∑λ_i=1 relative to x_i. Then H_i−<v_i,z>=c_i λ_i, so all those halfspaces together equal {λ_i≥0} = P. Hence K=P. Moreover G_{v_i} is exactly the facet opposite x_i.

4. L is a positive homothetic copy of K.

For each i and u in the interior of the K vertex normal cone at x_i, F_K(u)={x_i} is disjoint from G_{v_i}. Thus u∈Ω_{v_i}, and h_L(u)=<u,ℓ_i>. Continuity extends that identity to the closed vertex cone. Since all vertex cones cover R^n and each ℓ_i∈L, L=conv{ℓ_i}; these are affinely independent by construction. For any i≠j, the adjacent closed normal cones of x_i and x_j intersect in the cone of normals exposing their common edge, spanning (x_i−x_j)^⊥ (standard simplex fact: choose arbitrary tied maximal values at i,j and strictly smaller at others modulo a common additive constant, possible by affine independence). The identities on the two cones give <u,ℓ_i−ℓ_j>=0 on this intersection, so ℓ_i−ℓ_j=a_{ij}(x_i−x_j). Coefficient a_{ij}>0: vectors are nonzero and evaluating at u in interior of x_i normal cone gives <u,ℓ_i−ℓ_j>>0 because ℓ_i is unique maximizer of L, and <u,x_i−x_j>>0. Parallel corresponding edges of two simplices imply positive homothety directly: write ℓ_i−ℓ_0=a_i(x_i−x_0) for i≥1, and for distinct i,j compare with ℓ_i−ℓ_j=a_{ij}(x_i−x_j); independent x_i−x_0,x_j−x_0 force a_i=a_j=a_{ij}. Since n≥2 all multipliers equal, so L=aK+b.

5. M is the same simplex up to positive homothety.

Substitute L=aK+translation in original j=1 equality and cancel positive factors |K| and a. We obtain V(K,−M[n−1])=n V(K,M[n−1]), equivalently V(−K,M[n−1])=n V(K,M[n−1]). Translate K to its centroid, writing vertices w_i with ∑w_i=0. Then −w_i=∑_{j≠i}w_j lies in the relative interior of the corresponding opposite facet of nK (its facet centroid), hence −K⊂nK. For any nonzero direction v with h_{−K}(v)=n h_K(v), a maximizing vertex −w_i belongs to a support face of nK. It is in relative interior of that facet, so v must be its outward normal. Conversely all facet normals give equality. Equality of mixed volumes gives
 ∫[n h_K(v)−h_{−K}(v)]dS_M(v)=0,
with integrand continuous nonnegative, hence S_M supported on the n+1 outward facet unit normals of K. These normals have rank n and a unique linear dependence up to scale, with all positive coefficients from S_K. The nonzero nonnegative atomic weights of S_M solve the same centering equation ∫v dS_M=0, so they are positive proportional to S_K's. Minkowski uniqueness of surface area measure yields M positive homothetic to K up to translation. Conversely positive homothetic simplices attain the equality by endpoint Godbersen (or direct reflected support equality on facet normals) and multilinearity.

This completes arbitrary-convex-body endpoint equality j=1 and n−1, in all dimensions. No reliance on existence of a Minkowski summand of an arbitrary K, polyhedral approximation of equality, or unproved support conjectures. The support-connected-domain argument is source-specific new candidate; touching-cone criterion directly adapted from Fryš same-body proof, classical centering/differentiability/Minkowski uniqueness explicitly credited. All bodies positive volume mandatory; no zero-volume classification and no nonendpoint j≥2≤n−2 claim. Separate planar proof is independently audited; this endpoint theorem also covers n=2. Prior gate exact source/three-body equality favorable; two cold audits completed and direct source/novelty screen found no equivalent result. Priority provisional; not external peer review.