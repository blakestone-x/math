# Equality in the planar symmetric Lp Rogers–Shephard inequality

Source: Fradelizi–Manui–Meyer–Ndiaye, arXiv:2607.03582v1, §4, Corollary 29 (p.38) and Conjecture 5 (p.39); also Google DeepMind Formal Conjectures issue 4816 and module Arxiv/2607.03582/LpRogersShephard. The established bound is
|K ⊕_p (−K)| ≤ (2 + 2 Γ(1+1/q)^2 / Γ(1+2/q)) |K|,
for a planar convex body K symmetric about some center and containing 0, 1<p<∞ and q=p/(p−1). Firey addition is the body having support (h_K^p+h_{−K}^p)^(1/p). Corollary 29 already shows any parallelogram with a vertex at 0 attains equality. Conjecture 5 asks whether these are the only equality cases. We prove yes. The proof below uses the known inequality and sharp example, not a new proof of the inequality itself.

## 1. Common optimizers in constant-volume shadow systems

Let K_t, −δ≤t≤δ, be convex compact planar bodies with interior, each containing 0, with identical vertical projection I=[a,b]. Write the horizontal section at y∈I as [l_t(y), r_t(y)]. Assume l_t(y),r_t(y) are affine in t for every y. For N_t=K_t⊕_p(−K_t), we have the exact representation
N_t = { α u − β v : u,v∈K_t, α,β≥0, α^q+β^q≤1 }.
Indeed the displayed compact set is convex: in a convex combination of two such elements, use the convex combination of coefficient pairs, feasible by convexity of the ℓ_q unit ball, and independently the corresponding weighted convex means of u and v (choose arbitrarily if a coefficient is zero). Its support function is the ℓ_p norm of (h_K, h_{−K}) by Hölder and nonnegativity. Thus the representation is exact.

The vertical projection of N_t is the fixed interval J obtained by all α y1−β y2 with y1,y2∈I and α,β≥0, α^q+β^q≤1. Since the K_t have interior, J is nondegenerate. The right endpoint R_t(Y) of the horizontal slice at Y∈J is the maximum of
α r_t(y1) − β l_t(y2)
over the same compact feasible tuples (α,β,y1,y2) with α y1−β y2=Y, independent of t. Similarly the left endpoint L_t(Y) is the minimum of α l_t(y1)−β r_t(y2). Attainment follows compactness of K_t, or upper/lower semicontinuity of r_t,l_t. In particular R_t(Y) is convex and L_t(Y) concave in t. Therefore |N_t|=∫_J(R_t−L_t) dY is convex.

Suppose |N_0|=(|N_{−δ}|+|N_δ|)/2. For interior Y∈J, both R_t(Y),L_t(Y) are continuous in Y (concavity/convexity in Y, finite). The two nonnegative midpoint defects
(R_{−δ}+R_δ)/2−R_0 and L_0−(L_{−δ}+L_δ)/2
integrate to zero, hence vanish at every interior Y. For each such Y, every tuple attaining R_0(Y) also attains R_{−δ}(Y) and R_δ(Y), since its objective is affine in t and each endpoint of its objective is at most the corresponding R endpoint. In fact it attains R_t(Y) for all t between, by convexity and its own affine interpolation.

Suppose a fixed tuple has α,β>0 and y1,y2∈(a,b), and maximizes R_0(Y). Then Y∈int J: vary y1 slightly with the same α,β,y2 to obtain both larger and smaller feasible Y. For every t, the point specified by that tuple maximizes a nonvertical functional (x,y)↦x+s_t y on N_t, because R_t as a finite concave function of Y has a supporting slope at any interior Y. More precisely s_t is minus a supergradient of R_t there. Hence, since α,β>0, its individual endpoints (r_t(y1), y1)∈K_t and (−l_t(y2),−y2)∈−K_t maximize x+s_t y in their respective bodies. Moreover (α,β) maximizes α h_{K_t}(1,s_t)+β h_{−K_t}(1,s_t) in the nonnegative ℓ_q ball. This follows because any improvement of either point or coefficients would strictly improve support on N_t. For h_{K_t},h_{−K_t}≥0, not both zero since K_t full-dimensional, Hölder's unique maximizing coefficients are strictly positive iff both support values are positive; their ratio satisfies
h_{K_t}(1,s_t)/h_{−K_t}(1,s_t) = (α/β)^{q−1}.
If r_t differentiable at y1, its support condition further implies s_t=−r_t'(y1). These facts hold for every t.

## 2. Equality requires 0 extreme in K

Suppose K attains equality in the known bound. For any family as above with |K_t|=|K|, the known bound gives |N_t|≤|N_0|, and convexity gives equality at t=±δ and throughout. Thus the common optimizer lemma applies.

If 0 is interior, choose an arbitrary horizontal axis and take K_t=K+(t,0) for sufficiently small δ>0 so that all K_t contain 0. If 0 is a nonextreme boundary point, a supporting line at 0 intersects K in a segment with 0 in its relative interior: any segment in K on which 0 lies strictly between the ends must lie in that line. Take the supporting line horizontal and use the same small translation along that line. In either case, the K_t preserve area and central symmetry. In the boundary case translate coordinates only by a linear change so that the supporting line is y=0, K above it, and l_0(0)<0<r_0(0).

Choose y in the interior of the common vertical projection at which r_0 is differentiable (finite concave functions are locally Lipschitz and differentiable almost everywhere), set s=−r_0'(y), and let the center of K have vertical coordinate C. The support point (r_0(y),y) for u=(1,s) has reflected opposite support point (l_0(2C−y),2C−y). Both y and 2C−y are interior. The support values h_K(u), h_{−K}(u) are positive: automatic for interior origin; in the boundary case evaluate at the two opposite-sign x endpoints of the edge y=0. Select positive Hölder optimizers α,β for these values. Their associated right-endpoint tuple is a support point of N_0 and thus a maximizer for its horizontal slice. Section 1 implies that for all t the tuple stays optimal and s_t=−r_t'(y)=s because r_t=r_0+t. But h_{K_t}(1,s)=h_K(1,s)+t and h_{−K_t}(1,s)=h_{−K}(1,s)−t. Their ratio strictly increases with t, a contradiction. Consequently 0 is extreme.

## 3. Coordinates for an extreme origin

If 0 is exposed, choose a supporting line meeting K only at 0, take it as y=0 with K above, and keep the origin fixed under the linear coordinate change. If 0 is extreme but not exposed, there is a supporting line whose intersection with K is a nontrivial segment containing 0 at an endpoint; otherwise this supporting line would expose 0. Again take it as y=0, orient x so that 0 is the right endpoint, and keep K above. In the nonexposed case there cannot be another nonparallel supporting line at 0: adding their inward nonparallel support normals gives a supporting functional whose maximizers lie in the singleton intersection, exposing 0. Thus the horizontal line is its only supporting line. The same holds at its centrally reflected point.

Write the center as (d,C) with C>0, T=2C, vertical projection [0,T], and right boundary r(y), a finite continuous concave function on the closed interval. Continuity at endpoints follows compactness (upper semicontinuity) and concavity: the values along the line segment from an endpoint to any fixed interior point give a lower bound approaching the endpoint value. The left boundary is l(y)=2d−r(T−y) by central symmetry. We have r(0)=0. In the exposed case r(T)=2d. In the nonexposed case r(T)>2d: reflection of the bottom edge [l(0),0] onto y=T gives [2d,2d−l(0)] with l(0)<0.

Let W(y)=C r(y)−d y. In the exposed case W is concave, zero at both endpoints, and strictly positive at every interior y. Otherwise equality to zero at an interior y forces concavity and endpoint zero to imply W identically zero, so r is the chord, and l=r by reflection, contradicting full dimension. In the nonexposed case W(0)=0, W(T)>0, so concavity already gives strict positivity on the interior. This W is the denominator in the rigidity argument below, and is distinct from the left endpoint L_t in Section 1.

The distribution −r'' on (0,T) is a nonnegative locally finite Borel measure μ; its support is the closed set relative to (0,T) of locations where r is not locally affine. On an interval disjoint from its support r is affine. If 0 is exposed and μ has at most one support point, r is piecewise affine with at most one interior breakpoint and the left boundary is its reflection. Since K has full dimension, μ is nonzero; the boundary then consists of four line segments, with opposite vertices paired by central symmetry: K is a parallelogram with 0 as a vertex. If 0 is extreme nonexposed, μ must have at least two distinct support points. Otherwise r is affine on some interval (0,c), c>0, so its right derivative at 0 is finite, say k. Concavity gives r(y)≤ky on all [0,T]; the line x−ky=0 would support K at 0 and be nonhorizontal, a contradiction. Thus in every nonparallelogram candidate we can suppose μ has two distinct support points.

## 4. A nontrivial area-preserving symmetric shadow

Choose disjoint compact intervals J1,J2⊂(0,T) each of positive finite μ measure, using the two support points. For s∈(0,T) put
g(y,s)=min(y,s)(T−max(y,s))/T.
As function of y this continuous piecewise-linear tent vanishes at 0 and T, is positive at interior y, and has distributional second derivative −δ_s (left slope (T−s)/T, right slope −s/T). Define η_i(y)=∫_{J_i} g(y,s) μ(ds). These are Lipschitz functions, zero at endpoints, positive in the interior, and −η_i''=μ|_{J_i}, by Fubini with finite measures. Set
η=η_1−c η_2, c=(∫_0^T η_1)/(∫_0^T η_2)>0.
Then η has endpoints zero, integral zero, and is not identically zero because its distributional second derivative uses nonzero measures with disjoint supports.

For δ small with δ max(1,c)<1, r_t=r+tη is concave for |t|≤δ because −r_t''=μ+t μ|_{J1}−tc μ|_{J2}≥0. It is continuous and has the same endpoints as r. Put l_t(y)=2d−r_t(T−y). These are convex, and l_t≤r_t: concavity places r_t above its chord and l_t below its reflected chord. In the exposed case the chords agree. Full dimension is retained since −r_t'' is bounded below by a positive multiple of μ, so r_t is not its chord; for nonexposed case the right chord is strictly above the reflected left chord everywhere because the horizontal supporting edge has positive length. The horizontal sections thus define convex compact bodies K_t with interior, identical vertical projection, and central symmetry about (d,C). They contain 0, since bottom endpoints are unchanged. Their areas are equal because
∫_0^T(r_t−l_t)dy=2∫_0^T r_t(y)dy−2dT
and ∫η=0. All hypotheses of Section 1 hold.

## 5. Strictness from the fixed Firey coefficient ratio

Suppose original K attains equality. By Sections 1 and 2, every slice tuple maximizing at t=0 stays maximizing for all t∈[−δ,δ].

Let y∈(0,T) be a differentiability point of both r and η; this holds almost everywhere. Set s=−r'(y), H=r(y)+s y=h_K(1,s), D=d+Cs, H−2D=h_{−K}(1,s), where the last identity follows from central symmetry. Assume both H and H−2D are strictly positive. Select their unique positive Hölder optimizing coefficients α,β. The associated maximizing tuple has right point y1=y and opposing point y2=T−y. At slice Y=α y−β(T−y) this tuple is a maximizer; it is interior Y as both y1,y2 are interior. By Section 1 it still maximizes for all t, with s_t=−r_t'(y)=s−tη'(y). Its two support values are consequently
H_t=H+t(η(y)−yη'(y)),
H_t−2D_t=H−2D+t(η(y)−yη'(y)+2Cη'(y)),
D_t=D−t Cη'(y).
Their ratio must be constant in t at (α/β)^{q−1}. Cross multiplication of the affine functions gives
D(η−yη') + C H η'=0,
equivalently D η + (Cr−dy)η'=0.
Since W'=C r'−d=−D and W>0 on (0,T), this is
(η/W)'=0
at almost every point where both support values positive and r,η differentiable.

In the nonexposed case H,H−2D are positive at every such y: a zero value would make a support line with horizontal coefficient 1 or −1 pass through 0, impossible since its only supporting line is horizontal. Thus η/W is locally absolutely continuous and has derivative zero almost everywhere on (0,T). It is constant there. Because W>0 and ∫η=0, the constant is zero, contradicting η nontrivial.

In the exposed case let a=inf supp μ and b= sup supp μ (in [0,T]); a<b by the choice of two support points. For every y∈(a,b) where r is differentiable we have H>0 and H−2D>0. To see this, H=0 would mean the supporting tangent line to the concave graph at y also passes through (0,r(0))=(0,0); then concavity and maximal support force r affine on [0,y]. This contradicts the existence of curvature at some point strictly below y in (0,T). Likewise H−2D=0 means the tangent line passes through (T,r(T))=(T,2d), forcing r affine on [y,T], contradicting curvature strictly above y. Thus η/W is locally absolutely continuous with derivative zero a.e. on (a,b), and η=κ W there for some constant κ. If a>0 then r is affine on [0,a] (using continuity at endpoints), and η also affine there because its distributional second derivative is supported in supp μ. Both η and W vanish at 0 and agree up to κ at a by continuity, so η=κ W on [0,a]. If a=0 there is no exterior interval. The same argument at b<T uses endpoint T, where both functions are zero, and gives η=κ W on [b,T]; if b=T no exterior interval. In all cases η=κ W on (0,T). Its integral is zero and W strictly positive, hence κ=0, again contradiction.

Thus a nonparallelogram equality candidate cannot exist. Combining with the known attainment for parallelograms having a vertex at 0 completes Conjecture 5 for every finite 1<p<∞ and every centrally symmetric planar convex body containing 0; no assertion for p=1, p=∞, higher dimensions, or nonsymmetric bodies. The argument uses only elementary one-dimensional convexity and the known sharp bound; the shadow-system inequality and examples are credited to the four source authors. The new equality mechanism is rigidity from a frozen Hölder-optimal slice tuple under symmetric, area-preserving curvature perturbation.
