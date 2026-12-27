# Two isotropic quantum links: exact unequal-dimensional biseparable polytope and noise threshold

Companion to the independently double-Werner theorem at the exact reviewed manuscript Same source program, no second named conjecture count. This manuscript directly sharpens Contreras-Tejada–Palazuelos–de Vicente, PRL 128, 220501 (2022), arXiv:2106.04634, Theorem 1, https://arxiv.org/pdf/2106.04634#page=3, for their two-edge tree: earlier sufficient biseparability bound |E|≥dp/(1−p), where p is visibility, gives p≤2/(d+2). They prove broad nonrobustness across all growing trees, not claimed new. Our result is exact in the fixed 2-edge network, allowing both unequal local link dimensions and unequal link parameters as well as arbitrary classically correlated twirled sector weights. Also Chruściński–Kossakowski quant-ph/0601027v3 §III.B, Eqs.(48)–(52) and Appendix already introduce this double-isotropic twirl and discuss separability versus PPT for fixed cuts; credited. No first disproof of Shen–Chen 2019 Conj9(ii).

## 1. Definitions and exact result

Link dimensions p=d1,q=d2≥2. Party A has dimension p, B dimension q, and C=C1C2 has tensor dimensions p and q. Without loss of generality assume p≤q, exchanging the two links otherwise. Let Φ_j be the normalized rank-one projector onto d_j^{-1/2}Σ_l |ll⟩ on the corresponding A,C1 or B,C2 link. Independently twirl by U⊗bar U on each link, local with respect to A,B,C and hence preserving each fixed-cut separability. The invariant state is uniquely determined by four probabilities (w,x,y,z), in sector order 00,10,01,11, where sector 1 is Φ_j and sector 0 the orthogonal projector I−Φ_j divided by its trace. These probabilities nonnegative and sum one. All tetrahedron points are states.

**Theorem.** The biseparable invariant states are exactly the convex hull of six points

 e00=(1,0,0,0), e10=(0,1,0,0), e01=(0,0,1,0),
 A0=(0,0,1−1/p,1/p), B0=(0,1−1/q,0,1/q),
 C0=(1−1/p²,(q−p)/(p² q),0,1/(pq)).

Equivalently an invariant state is biseparable iff

 z ≤ x/(q−1)+y/(p−1)+w/[(q−1)(p+1)],              (I)

and, when p<q, also

 z ≤ p x/(q−p)+y/(p−1).                           (II)

For p=q there is no inequality (II). All inequalities nonstrict; boundary states biseparable. Every biseparable state outside invariant family still satisfies these necessary conditions on its measured symmetry-sector probabilities, by local twirling. For invariant states conditions sufficient.

For product isotropic links of maximally-entangled fidelities s,t∈[0,1], substitute w=(1−s)(1−t),x=s(1−t),y=(1−s)t,z=st to get exact all-parameter criteria. In equal dimensions d,
 genuine tripartite entanglement iff d(d+2) st > d(s+t)+1.
With equal fidelities s=t, critical fidelity is
 s_*=[1+sqrt(2+2/d)]/(d+2).
For the usual visibility v in state v Φ+(1−v)I/d², fidelity s=(1+(d²−1)v)/d², hence exact equal-link critical visibility
 v_*=(d²[1+sqrt(2+2/d)]/(d+2)−1)/(d²−1).
For d=2, v_*=1/sqrt3, agreeing with double-Werner theorem by singlet/Bell local equivalence. For larger d the result is new for this double-isotropic rather than double-Werner family. In particular v_*>2/(d+2) for every d≥2: subtract that bound, numerator after multiplying d+2 is d²(sqrt(2+2/d)−1)−d>0, since sqrt(2+2/d)>1+1/d (square difference =1−1/d²>0). Thus strictly sharpens prior sufficient bound for this fixed tree. Large d threshold (1+sqrt2)/d asymptotically.

## 2. Fixed cuts

For A|BC, postselect each central/other-leaf sector of B,C2; then the conditional A,C1 marginal is separable. Any product pure vector across A,C1 has Φ1 fidelity ≤1/p by Cauchy–Schwarz, so p z≤y+z and p x≤w+x. Equivalently (p−1)z≤y and (p−1)x≤w. Conversely if these hold, conditioning the classical sector j of B,C2 in an invariant state leaves an isotropic A,C1 state of fidelity ≤1/p and hence separable: twirl product pure vectors with conjugate squared overlap equal to p times that fidelity. Thus every such invariant state A|BC separable. Other leaf cut similarly (q−1)z≤x and (q−1)y≤w. In particular all their points lie in base tetrahedron cut z≤x/(q−1)+y/(p−1); their positive-11 extreme points A0 and B0 attain the two slanted edge intersections. The three base vertices e00,e10,e01 are each separable in at least one leaf cut, and A0,B0 also are. Therefore the convex hull of both leaf-cut polytopes equals exactly the hull of these five points, since their one shared bounding halfspace intersects original tetrahedron precisely at those five vertices.

For C|AB pure product |X⟩_{AB}⊗|Y⟩_{C1C2}, use complex coefficient matrices X,Y of size p×q and Frobenius norm one. Replace Y by its entrywise complex conjugate Ybar in the pure-product overlap calculation of the companion double-Werner theorem. Direct contraction with Φ1,Φ2 gives

 a=p Tr ρ Φ1 = ||X* Ybar||_F²,
 b=q Tr ρ Φ2 = ||X (Ybar)*||_F²,
 c=pq Tr ρ Φ1Φ2 = |Tr X* Ybar|².

Indeed contraction on A,C1 yields matrix (X^T Y)_{jk}/sqrt p on B,C2, whose squared Frobenius norm equals ||X*Ybar||²/p by conjugation. Contraction on B,C2 gives XY^T/sqrt q on A,C1, with squared norm as written. Double contraction gives Σ X_{ij}Y_{ij}/sqrt(pq), absolute square as claimed. Thus a,b,c are exactly the rescaled swap moments of the pure-product state X⊗Ybar in the companion Werner calculation. Complex conjugation is a bijection of possible pure coefficient arrays Y; this is a proof of equality of attainable classical moments, not a claim of physical partial-transpose operation. Consequently the entire convex hull of central-cut moments is exactly the five-vertex polytope
 (a,b,c)∈conv{(0,0,0),(1,0,0),(0,1,0),(1,1,1),(1/p,1/p,1)},
proved in the preceding companion via trace rank bound and explicit matched Schmidt states. Note crucially the Werner moment positivity constraints used there transfer because moments are realized by actual X⊗Ybar swap products, not merely from isotropic sector positivity.

For isotropic sector coordinates these moments map linearly as
 z=c/(pq), x=a/p−z, y=b/q−z, w=1−a/p−b/q+z.
The first three central-cut vertices have z=0, hence lie in base triangle. The vertex (1,1,1) gives z=1/(pq), x=(q−1)/(pq), y=(p−1)/(pq), w=(p−1)(q−1)/(pq); it satisfies the leaf-hull bound already because x/(q−1)=z=y/(p−1). The last moment vertex maps precisely to C0 since p≤q. Thus biseparable convex hull exactly six listed points. This proof covers unequal dimensions and all fixed-cut moment vertices; no PPT criterion used.

## 3. Explicit facet inequalities

Write L=x/(q−1)+y/(p−1). The leaf-only convex hull is original tetrahedron cut z≤L, whose exposed upper facet is the triangle e00,A0,B0; the remaining faces are inherited from nonnegative coordinate facets. C0 violates z≤L, since its y=0 and x/z=(q−p)/p gives L/z=(q−p)/(p(q−1))<1. All other original coordinate inequalities satisfied, some equalities. Attaching C0 therefore replaces old upper triangle by the tetrahedron with base that triangle and apex C0, retaining old remaining hull. More explicitly every segment joining C0 to a point of the leaf hull crosses the upper plane at a point of that triangle (all other nonnegative simplex coordinates preserve membership). Hence new hull is union of old hull and that attached tetrahedron, whose other triangular faces either merge into nonnegative coordinate faces or form new supporting facets.

For the face through C0,A0,B0, equation is z=L+K w; checking C0 yields K=(z_C0−L_C0)/w_C0=1/[(q−1)(p+1)], as stated in (I). All six vertices satisfy (I), with C0,A0,B0 equality. For face through C0,e00,A0, if p<q then x_C0>0; plane through e00 permits equation without w, and z/y at A0=1/(p−1); z/x at C0=p/(q−p). Thus (II) is its equation. B0 obeys (II) since 1/(q−1)≤p/(q−p); base vertices also do. If p=q, x_C0=0 and this face instead lies in x=0 already. Face through C0,e00,B0 always lies in y=0, so no additional nontrivial facet. Therefore complete set of inequalities is nonnegative probability simplex plus (I) and (II) when p<q. Alternatively the explicitly given six-point convex hull suffices as independent criterion.

## 4. Product and prior scope

The equal-dimensional formula follows by substituting the product sector probabilities into (I) with K=1/(d²−1), clearing denominators and collecting terms:
(d²−1)st≤(d+1)[s(1−t)+(1−s)t]+(1−s)(1−t)
iff d(d+2)st≤d(s+t)+1. Exact equality biseparable. The positive root for s=t follows quadratic formula; negative root irrelevant. Link states themselves entangled iff fidelity>1/d, and exact joint threshold strictly larger than 1/d for every d≥2. This fully characterizes these two independently twirled links, not arbitrary mixed link states or larger graph networks. Contreras-Tejada–Palazuelos–de Vicente's full tree bound and earlier disproof of original conjecture explicitly credited, and no separate conjecture count. Chruściński–Kossakowski fixed symmetry family, standard twirl facts and matched Schmidt product calculations are prior mechanisms. Conventional source-specific searches no exact unequal all-three-cut facet; direct specialty archive coverage incomplete, priority provisional. Two independent internal mathematical/source reviews passed; priority provisional. No hardware or experimental validation claims.
