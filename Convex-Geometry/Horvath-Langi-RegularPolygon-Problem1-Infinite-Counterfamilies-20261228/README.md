# Horváth–Lángi Problem 1: infinite counterfamilies for regular polygons
Internally audited theorem, 28 December 2026; two independent cold mathematical/source reviews and director reconstruction passed.

## Exact source and scope
A. G. Horváth and Z. Lángi, “On the volume of the convex hull of two convex bodies,” arXiv:1302.6164v3, https://arxiv.org/pdf/1302.6164 ; DOI 10.1007/s00605-013-0526-x. Section 3 defines the extremal constants t_m and p_m for convex m-gons by minimizing c_tr and c_0, respectively; Section 4 Problem 1 asks whether the regular m-gon achieves each (and asks the analogous question for line reflections and uniqueness). Here c_tr(K) is the maximum area ratio of the convex hull of K and a translate intersecting K, and c_0(K) uses centrally reflected copies intersecting K. The definitions require exact m vertices in our witnesses. This note disproves both universal regularity claims, for every m divisible by 4 with m≥8, and the translative regularity claim for every odd m≥7 except m=9. It does not identify the minimizing polygons or infima, does not settle m≡2 mod 4, m=9, nor address c_1. The source already treats small m=3,4,5 and those cases are not new.

## 1. Exact determinant representation
For a planar convex body K of positive area write D=K−K. A translate K+v intersects K precisely when v∈D. Its convex hull with K is K+[0,v]. Slicing along the direction v (or the planar mixed-volume formula) shows its area is
  |K|+|v| width_K(v⊥)=|K|+max_{y∈D} |det(v,y)|.
The slicing argument: in coordinates parallel to v, each nonempty convex section over a point of the orthogonal projection is a closed interval; Minkowski addition by [0,v] lengthens that interval by |v|, and integration proves the identity. The symmetry D=−D permits absolute determinant. Consequently
  c_tr(K)=1+max_{x,y∈D}|det(x,y)|/|K|.                 (1)
For a centrally symmetric K centered at the origin D=2K. Reflecting K in point z gives −K+2z=K+2z, so the families of admissible translated and point-reflected copies agree:
  c_0(K)=c_tr(K)=1+4 max_{x,y∈K}|det(x,y)|/|K|.       (2)
All determinant maxima exist by compactness, and may be taken at vertices for polygons by maximizing the bilinear determinant, with either sign, separately in each variable.

For regular circumradius-one m-gon P_m, write A_m=m sin(2π/m)/2. When m is even, maximal absolute vertex determinant equals 1 if 4|m, and cos(π/m) if m≡2 mod 4, by nearest angle to π/2. Thus
  c_tr(P_m)=c_0(P_m)=
    1+8/[m sin(2π/m)] if 4|m;
    1+4/[m sin(π/m)] if m≡2 mod 4.                    (3)
These elementary formulas follow directly from the source definitions; no priority claim for (1)–(3) in isolation is intended.

## 2. Both conjectured regularity equalities fail for every m=4k≥8
Put s=m−2≡2 mod 4 and f(x)=x sin(π/x). On x≥2, f'(x)=sin θ−θ cos θ>0 for θ=π/x>0: the latter function vanishes at zero and has derivative θ sin θ>0. Since s>m/2,
  R_s:=c_tr(P_s)−1=4/f(s)<4/f(m/2)=c_tr(P_m)−1=:R_m.
Choose two opposite vertices of the regular s-gon. Truncate each by joining the two points at fraction λ∈(0,1/2) along its incident edges, starting at the vertex. Distinct truncated ear triangles do not intersect even in interiors; the operations are antipodal. All unaffected original vertices retain their strict convex turns, and each truncated corner produces two new strict turns: the connecting chord direction is strictly interior to the wedge between incident edge directions, with nonzero lengths. Thus the resulting convex body Q_λ has exactly s+2=m vertices, is centrally symmetric and tends in Hausdorff distance to P_s. Explicitly, if E_s is the area of the triangle formed by any vertex and its two neighboring vertices, the removed total area is 2λ² E_s; choose λ>0 smaller than 1/2 so that 2λ² E_s/A_s < 1−R_s/R_m. Since Q_λ⊂P_s, its determinant maximum is no bigger than that for P_s. Therefore
  c_tr(Q_λ)−1 ≤ R_s A_s/(A_s−2λ²E_s)<R_m.
Equation (2) supplies identical strict inequality for c_0. This genuinely uses m vertices, not merely approximation by an (m−2)-gon admitted into the m-gon class. Therefore t_m<c_tr(P_m), p_m<c_0(P_m) in every stated order.

## 3. Odd regular polygons: wider translative obstruction
If m odd, the Minkowski sum P_m+(−P_m) is a regular 2m-gon of circumradius 2 cos(π/(2m)). Indeed −P_m has vertices rotated π/m relative to P_m (modulo 2π/m). The exposed vertices of the Minkowski sum are sums of adjacent vertices of these interlaced angle sets: the nearest vertex of each polygon to a unit support direction gives its unique maximizing vertex except finitely many edge-normal directions. Their sums have the asserted common radius, angular arguments equally spaced π/m, and each one is exposed on a nonempty angular interval. The convex hull of these exposed vertices is the Minkowski sum. As 2m≡2 mod 4, the largest absolute determinant of two such vertices equals 4 cos³(π/(2m)). Consequently
  c_tr(P_m)−1=8 cos³(π/(2m))/[m sin(2π/m)].          (4)
Let h=π/m, 0<h≤π/7 for the odd orders below. Divide (4) by 4/π:
  [c_tr(P_m)−1]/(4/π)
    = 2h cos³(h/2)/sin(2h)
    = [(h/2)/sin(h/2)] (1+sec h)/2
    ≥ 1+7h²/24.                                      (5)
For completeness, sec h≥1+h²/2 follows by differentiating cos h(1+h²/2) and using tan h≥h; x/sin x≥1+x²/6 follows on (0,π/2) from sin x≤x−x³/6+x⁵/120 and the inequality (1+x²/6)(1−x²/6+x⁴/120)≤1 on this range. The product of the two lower factors in (5) is at least 1+h²/24+h²/4.

For even s≡2 mod 4, s≥6, write h_s=π/s. Equation (3) and sin h_s≥h_s−h_s³/6 give
  [c_tr(P_s)−1]/(4/π)=h_s/sin h_s≤1+π²/(6s²−π²).
Hence P_s has smaller translative ratio than P_m whenever 24m²<7(6s²−π²). For m≡3 mod 4 and m≥7 choose s=m−1. The inequality follows at m=7 from π²<10, and its difference has derivative 36m−84>0 on this range. For m≡1 mod 4 and m≥13 choose s=m−3. The inequality follows at m=13 since 4056<7(600−10)=4130, and the difference has derivative 36m−252>0. These are exactly all odd m≥7 except m=9, and s<m in each case.

Now truncate one original vertex when s=m−1 or three distinct original vertices when s=m−3, each by the same fraction λ<1/2 of incident edges. Even adjacent original vertices can be truncated without overlap: on their common edge the two cut points remain strictly separated, and each chord lies inside its original ear triangle; more directly each ear cap is the region removed by its supporting chord, whose open halfspace excludes all other vertices and excludes all the other truncation endpoints (on a shared incident edge λ<1/2 guarantees this). Thus the intersection with these halfplanes has exactly m strict vertices and removes at most (m−s) λ² E_s area. No central symmetry is needed. A subset has difference body contained in the original difference body, so (1) gives
  c_tr(Q_λ)−1 ≤ [c_tr(P_s)−1] A_s/[A_s−(m−s)λ² E_s].
For sufficiently small positive λ this remains strictly below (4). This proves the asserted strict failure of the translative equality for those odd orders, without claiming a counterexample for their central-reflection constants.

## 4. Prior gate and limits
Direct unversioned current source PDF and arXiv versions checked. A live repository source ID search for 1302.6164 yielded no matching packet at time of investigation. Indexed exact source-author/Problem 1 searches on World Research State, Project Diderot, Hexagon, Left to Solve, plus standard author/title and regular-octagon queries, yielded no matching answer to these regular-polygon claims. This is not proof of priority; independent direct live WRS (13,646 papers) and Luminary Archive (802 papers) searches completed; no matching Problem 1 result located, priority provisional. Distinct exact work Hexagon 2611.00401 concerns the source's translative constant-volume conjecture (Petty polar projection direction), not its polygonal Problem 1, and no novelty is asserted on that result. The proposed contribution is only the exact all-m families of strict regularity failures above, not a first assertion about determinants, nor a solution of every clause of Problem 1. No numerical approximation is used.

## All three universal regularity assertions disconfirmed

[Companion covering odd central reflection and line reflection](All-Three-Clauses.md) closes the remaining third universal equality negatively and shows the printed pentagon constant is inconsistent with the claimed optimizer. Two independent cold reviews passed. The exact general minimizing polygons remain open.

## Exact corrected pentagon theorem

[Gauss-identity repair](Pentagon-Corrected-Minimum.md) proves the exact minimum 3−1/√5 and recovers the original claimed affine-regular equality shape, without the invalid printed small-constant exclusion. Two independent audits and director review passed. The optimizer attribution is prior; this is a numerical and proof correction, not another named solution.

## Lean exact regular reflection certificates

[RegularReflection module](RegularReflection-Lean/README.md) independently compiled: 20 actual analytic and determinant statements, 40 standard-only reports. Geometric ratio identification and vertex truncation, and the global corrected minimum, remain prose.
