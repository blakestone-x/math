# Explicit near-equatorial exclusion in the five-mark critical determinant problem

Private candidate, December 19 2026 UTC. The one-parameter body K_s, 0≤s≤1/2, is as in batches 3827 and 3852 in blakestone-x/math. The coordinates (U,V,Y)=(X+Z,X−Z,Y) multiply volumes by two. Write Δ for admissible lattice covolume in (X,Y,Z). Suppose a lattice has basis contacts b1,b2,b3 and b1+b2 or b1−b2 is another contact. Put e=max(|Y1|,|Y2|) and h=|Y3|; assume e≤1/40. Define h*=min(2/3,3/(5−2s)) as in 3852. Then
\[ \Delta\ge \tfrac12\big((1−2e)(h_*−16e)−4e\big). \]
In particular e≤1/530 gives Δ≥7/25+16/530². This is genuinely non-equatorial, but leaves all separated orientations and global optimality open. Only the three basis contacts and one pair contact are used, not the other test vectors in a Minkowski template.

## Flattening the almost-equatorial projected triple

Negate the second vector if needed, making their difference the third designated contact, and negate the third vector so h≥0. In (U,V,Y) the gauge has formula
\[N_s=\max(|Y|,\, |U|+|Y|/2,\, |V|+|Y|/2,\,(|U+V|+(1+s)|Y|)/2,\, (|U−V|+(2−s)|Y|)/2).\]
It is bounded above by max(|U|,|V|)+|Y|, and at height y every body point has max(|U|,|V|)≤1−|y|/2. Therefore the projections P1,P2 and P1−P2 all lie in the square; each Pi has square norm at least 1−e and the difference has square norm at least 1−2e. Choose an edge of the square within distance e of each Pi (coordinate distance). Opposite parallel edges cannot occur since the difference would have a coordinate ≥2−2e>1.

If both edges coincide, choose square-coordinate signs and order to write Pi=(u_i,a_i) with u_i≥1−e, a1≥a2. Necessarily 1−2e≤a1−a2≤1 since the difference's first coordinate has magnitude at most e. Flatten to P_i'=(1,a_i') with a1'≥a1, a2'≤a2 and a1'−a2'=1, within the square. This is possible since total capacity (1−a1)+(a2+1) is at least the needed increase δ=1−(a1−a2). The total absolute change in second coordinates is δ≤2e. The sum over i of the projected square-norm changes is at most 3e: each first-coordinate change is at most e, and if the two second-coordinate changes exceed e simultaneously this contradicts their total ≤2e; their maxima with e sum to at most 3e. Each projected change is at most 2e individually.

If edges are adjacent, temporarily sign/permute coordinates so the projections are (u,a),(b,v) with u,v≥1−e. The square difference implies a,b≥−e. At least one of a,b is at most 2e, since otherwise |u−b| and |a−v| would both be less than 1−2e (wrong-sign differences have magnitude at most e). Set that small coordinate to zero and clamp the other to [0,1]; set u,v to one. The new projected vectors have area magnitude one and one signed axial unit. Their projected square-norm changes sum to at most 3e and each is at most 2e. Undo these temporary signs/permutations; they were used only for geometry of the square and need not preserve the rest of the 3D body. The same-edge pair has area magnitude one and its difference is a signed axial unit.

Write b_i'=(P_i',0), i=1,2. The gauge inequality N_s≤square norm + |Y| now gives
\[ \max_i N_s(b_i'−b_i)≤3e,\quad \sum_i N_s(b_i'−b_i)≤5e. \]

## Bounds on projected area and third height

The original projected area d=|det(P1,P2)| is at most one. Indeed each row (a,b) of the projected pair lies in the hexagon |a|,|b|,|a−b|≤1. Its vertices ±(1,0), ±(0,1), ±(1,1) have pairwise determinants of magnitude at most one. Bilinearity and convex combinations give the claim. For adjacent edges, d≥(1−e)^2−2e≥1−4e: the product of the other two coords is at most 2e if both nonnegative, at most e² if both negative, and otherwise ≤0. For coincident edges, d≥1−3e. To see this, the determinant with the chosen sign is v a−u b for a≥b and u,v∈[1−e,1]. It can fall below a−b by at most e max(a−b,1): if a≥0≥b, each term contributes at most e times the corresponding magnitude, while if a,b have the same sign at most one term is unfavorable and contributes ≤e. Since a−b≤1, the lower bound follows.

The third projection has square norm at most 1−h/2, so expand the 3D determinant by its Y-row:
\[
 2\Delta\le h+4e,\qquad
 2\Delta\ge h(1−4e)−4e(1−h/2)=h(1−2e)−4e .
\]
Minkowski volume bound (3827) gives Δ≥1/4, hence h≥1/2−4e≥2/5 under the hypothesis.

## Finite-coefficient first-layer point

If h≥h* there is nothing to prove about h. Otherwise apply the 3852 width-one argument at height h* to the horizontal coset P3+Z P1'+Z P2'. Because the flattened pair has area one and a signed axial unit, its horizontal lattice has basis (1,0),(α,1) after swapping actual U,V if necessary. Swap preserves the sections; individual sign flips are not needed for this step. The positive and negative V=±1/2 rows at h* have closed horizontal intervals of length one; any intermediate row contains a length-one interval by convexity. Reduce the coset by the second generator to |V|≤1/2, then by the first to lie in this interval. So the resulting point with projected coordinates Q has gauge ≤1 at height h*, and its nonaxial coordinate has magnitude ≤1/2 while its axial coordinate has magnitude ≤1−h*/2≤7/10.

The changes from P3 to Q have nonaxial magnitude ≤1/2+4/5=1.3 and axial magnitude ≤7/10+4/5=1.5 since h≥2/5. For an adjacent-edge flattened pair, in suitable square signs/order the axial vector is (1,0) and the other (a,1), |a|≤1. Thus its nonaxial coefficient is an integer of magnitude ≤1, and the axial coefficient has magnitude ≤2 from the difference estimates. For a same-edge pair write its flattened columns as (1,a),(1,a−1), 0≤a≤1, with axial direction second. The nonaxial difference n1+n2 is an integer of magnitude ≤1. Solving for n1,n2 using the axial difference shows each has magnitude ≤2 (bound 1.5+1<3). If n1+n2=0 then n1 and n2 each have magnitude ≤1, and otherwise the sum being ±1 forces |n1|+|n2|≤3. These coefficient calculations are valid in the temporary square signs/order because only coordinate magnitudes are used. Consequently always max_i |n_i|≤2 and |n1|+|n2|≤3. Returning from flat to original columns changes the gauge by no more than 8e (sum of the two displacement bounds ≤5e, largest ≤3e).

At fixed horizontal point each affine function in the max defining the gauge has slope at least 1/2 in h for h≥0. Thus (Q,h) has gauge ≤1−(h*−h)/2, and b3+n1 b1+n2 b2 has gauge at most that plus 8e. It is nonzero because the columns are a basis and its third coefficient is 1. Admissibility gives h≥h*−16e, and substitution in the determinant bounds proves the claimed result. For the particular threshold, h*≥3/5, so the lower bound is ≥7/25+16/530² when e≤1/530 (its worst case is the endpoint since the quadratic 3/5−(106/5)e+32e² decreases here). 

## Sharper sign-compatible version

In the notation after normalizing to a difference contact, put \(m=\max(e,|Y_1-Y_2|)\); thus \(e\le m\le2e\). The proof yields the stronger bound
\[
 \Delta\ge\tfrac12\big((1-m)(h_*-8e-4m)-4e\big).
\]
Indeed the difference's projected norm is at least \(1-|Y_1-Y_2|\), so the coincident-edge vertical correction has total amplitude at most \(|Y_1-Y_2|\); each horizontal change is bounded by \(e\). Hence the two square-norm changes have sum at most \(e+m\) and each is at most \(m\). For adjacent edges one coordinate to be zeroed lies in \([-e,|Y_1-Y_2|]\), so its change is at most \(m\), and the other vector's projected change is at most \(e\). The sum and maximum gauge changes are now at most \(3e+m\) and \(e+m\). With the same coefficient bounds the resulting shift costs at most \(4e+2m\), so \(h\ge h_*-8e-4m\). The original projected determinant is at least \(1-2e-m\) (adjacent edges: product of the other two coordinates is ≤m; coincident edges: \(1-|Y_1-Y_2|-e\) already suffices). The expanded 3D determinant is therefore at least \(h(1-m)-4e\). This proves the sharpened inequality.

When the two heights have the same sign after normalizing the designated pair to a difference (zero allowed), \(m=e\), and \(e\le1/415\) forces \(\Delta\ge7/25+6/415^2\). This compares normalized contact signs, not just the original column signs when the initial pair contact was a sum.

## Contact tetrahedra and a rebase-invariant exclusion

In the difference template the six contact pairs are the six edges of the tetrahedron with vertices \(0,b_1,b_2,b_3\). If any three of the four vertex heights lie in an interval of length \(1/415\), choose their lowest vertex as origin. The two edges from there to the other two selected vertices, and the third edge to the fourth vertex, are still a lattice basis: rebasing a simplex at one of its vertices is unimodular. The first two edges have compatible heights in \([0,1/415]\), and their difference is another contact. The compatible-sign strip then excludes determinant ≤\(7/25\). Rebasing at the middle vertex can improve the bound via \(m\) equal to the height diameter and \(e\) equal to the larger adjacent gap. In particular near-equal *nonzero* heights of all three original basis vectors are excluded, not just original vectors with small height.

For the sum template, the same test is available whenever the full sum is also a contact. Indeed \((b_1,-b_2,b_1+b_3)\) is a unimodular basis of contacts whose three pair differences are \(b_1+b_2,-b_3,-(b_1+b_2+b_3)\). Thus its tetrahedron is a difference template and the rebase-invariant criterion applies.

## Exact finite replay and interpretation

The standalone Node checker uses rational arithmetic. It tests 5,733 projected triples, 120,393 determinant/cover fixtures and 45,441 strict interior witnesses, including 9,477 in the 1/530 strip and 7,371 in the compatible-sign 1/415 strip (both with putative Δ≤7/25). Fixtures with interior witnesses are deliberately not admissible. The finite computation does not replace the geometric proof.




## Optional sharpened compatible-sign strip (after initial audit)

One can improve \(h\ge h_*-8e-4m\) to \(h\ge h_*-4e-6m\). The coefficient estimates in the main argument in fact show that if some \(|n_i|=2\), the other coefficient is zero or opposite in sign. For the same-edge case this is immediate from \(n_1+n_2\in\{-1,0,1\}\). For the adjacent case, the nonaxial coefficient has magnitude at most one, and after the temporary square coordinates the axial difference is \(n_{\rm ax}+a n_{\rm nonax}\), \(0\le a\le1\). Its magnitude is at most 1.5, excluding a same-sign coefficient pair when \(|n_{\rm ax}|=2\). Thus the actual vertical change \(|n_1Y_1+n_2Y_2|\) is at most \(e+m\): if the coefficients have magnitude at most one use \(2e\); otherwise compatible height signs give at most \(2e\), and opposite height signs at most \(2e+\min(|Y_1|,|Y_2|)=e+m\) (or at most \(2e\) if only one coefficient is nonzero). The horizontal change in square norm is at most \((e+m)+m=e+2m\) using the projected perturbation bounds. Their sum bounds \(N_s\) of the actual perturbation by \(2e+3m\), as claimed. This gives
\[
 \Delta\ge\tfrac12\big((1-m)(h_*-4e-6m)-4e\big).
\]
For compatible heights, \(m=e\), so \(e\le1/365\) gives \(\Delta\ge7/25+5/365^2\). The arbitrary-sign strip \(1/530\) is unchanged by this improvement. In the contact tetrahedron corollary one can therefore replace \(1/415\) by \(1/365\). This adds no assumptions; the preceding weaker bound has its own independent proof and regression.

Run `node check-near-equatorial.cjs` for the exact replay. The strip and the refined coefficient estimate passed an independent cold audit. This is a restriction on the possible remaining contact orientations, not a proof of the full critical determinant.
