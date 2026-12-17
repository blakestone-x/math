# A width criterion for the planar convex-body isoperimetric conjecture

Let K be a compact planar convex body with nonempty interior and let D_R be the disk of the same area. For 0<a<|K| put b=min(a,|K|-a). If K is contained in a strip of width W≤R/(48π), then
`I_{D_R}(a)-I_K(a) ≥ min{b/(48π W), (sqrt(8/π)-sqrt(8/sqrt(15)))sqrt(b)} > 0.`
Thus every planar convex body satisfies the all-share disk comparison after a sufficiently large determinant-one linear elongation in any prescribed direction, without a boundary regularity assumption. This is a uniform thin-strip result, not a proof for arbitrary K.

## 1. Choose a single supporting point and a family of admissible fences

By an isometry suppose |y|≤W/2 on K. A point p∈K maximizing x+y²/W exists and lies on the boundary (otherwise move in the positive x direction). Write n=(1,2p_y/W) and ν=-n/|n|. For q∈K expansion of the maximality inequality gives
`n·(p-q)≥(q_y-p_y)²/W.`
In particular K lies in the inward support half-plane through p. Define α(r) as the Lebesgue measure of the angles of unit vectors u for which p+ru belongs to int K. Convexity and p∈K imply α is nonincreasing: a point on the open segment from p to any interior q remains interior. Polar integration gives area A(r)=∫₀^r s α(s) ds; A is continuous, A(0)=0 and eventually A(r)=|K|. Thus for every b∈(0,|K|/2] there is r>0 with A(r)=b. The relative perimeter of int K∩B_r(p) in int K is r α(r): tested locally in int K this set equals B_r(p), whose reduced boundary is its circle. Monotonicity gives P²≤2α(r)b and α(r)≤π gives r≥√(2b/π).

## 2. Small and large fence radii

For 0<r≤4W put δ=r/(16W)≤1/4. Each of the two angular intervals of length δ from the tangent line into the inward half-circle is excluded. Indeed an inward unit vector u in either interval is at Euclidean distance ≤δ from a corresponding unit tangent, whose y coordinate has absolute value 1/|n|≥1/√2, so |u_y|≥1/√2−1/4>1/3. But the support inequality for q=p+ru would imply u·ν≥r u_y²/(W |n|)>r/(9√2 W)>δ, whereas u·ν≤sinδ≤δ, contradiction. Thus α(r)≤π-r/(8W), and upon bounding the sum of square roots by 2√(2πb) one obtains
`√(2πb)-P ≥ (r b/(4W))/(2√(2πb)) ≥ b/(8πW).`
If r≥4W, the strip constraint implies |u_y|≤W/r≤1/4. Thus α(r)≤4 arcsin(1/4)≤4/√15 (integrate the increasing derivative of arcsin). This gives P²≤8 b/√15.

## 3. Two disk lower bounds

First, I_{D_R}(b)^2≥ (8/π)b for b≤πR²/2, the standard sharp secant bound from the concavity of I_{D_1}² and I_{D_1}(π/2)=2; see Berry et al. [2, Lemma 3.1]. In the large-radius case this gives the claimed positive gap because π<√15 (e.g., π<22/7).

Second, I_{D_R}(b)≥√(2πb)−5b/R on the same range. Scale to R=1. The classical orthogonal disk arc formulas [1, p. 4 of PDF] give
`a(s)=arctan(s)−s+(π/2−arctan(s))s²,   I_{D_1}(a(s))=s(π−2arctan(s)),`
where 0<s<∞; the limit s→∞ is the bisecting diameter. The derivative a'(s)=2s[arctan(1/s)−s/(1+s²)]>0, using arctan z = ∫₀^z (1+t²)⁻¹dt>z/(1+z²). For 0<s≤1, a(s)≤(π/2)s² and a(s)≥(π/4−1/3)s²> (2/5)s², by arctan s≥s−s³/3 and π>3. Also arctan s≤s. Hence I(a(s))≥πs−2s²≥√(2πa(s))−5a(s). If s≥1, a(s)≥a(1)=π/2−1>1/2, so √(2πa(s))<4a(s) by π<4 and the lower bound holds from nonnegativity alone. The midpoint follows as well. Scaling back proves the bound. In the small-radius case it supplies
`I_{D_R}(b)-P≥ b[1/(8πW)−5/R]≥ b/(48π W),`
since W≤R/(48π). Complementation completes the proof. The affine corollary follows from constancy of area and W(t)≤W(1)/t under (x,y)↦(tx,y/t), after rotating the prescribed elongation direction into the x-axis.

## References and scope

[1] Ben Andrews and Paul Bryan, “A comparison theorem for the isoperimetric profile under curve-shortening flow,” https://maths-people.anu.edu.au/~andrews/CSF_IP.pdf, equations for unit-disk profile early in §2. Their flow theorem is a lower comparison; it does not give upper profile monotonicity for arbitrary shapes.

[2] John Berry et al., “The convex body isoperimetric conjecture in the plane,” https://scholar.rose-hulman.edu/rhumj/vol18/iss2/2/. Lemma 3.1 sharp secant bound; Proposition 5.1 uses vertex-centered sectors for small a at a fixed corner; §6 proposes the stronger general Steiner monotonicity (not needed here). Regular polygons and endpoint results here remain credited.

[3] Bo-Hshiung Wang and Ye-Kai Wang, https://arxiv.org/abs/2104.04954, prove smooth two-axis-symmetric four-vertex domains and smooth perturbations. Esposito–Ferone–Kawohl–Nitsch–Trombetti https://arxiv.org/abs/1011.6248 prove global half share. Neither supplies this same narrow-strip full-share statement. Targeted searches Dec 17, 2026 for affine elongation, narrow strips, and non-symmetric convex-body isoperimetric conjecture did not surface an earlier identical result. No priority claim.
