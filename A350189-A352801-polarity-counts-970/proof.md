# Symmetric extremizers near projective-plane orders, and their full-order labeled counts

Let M(n) be the maximum number of ones in an n-square symmetric binary matrix with no all-one 2-square submatrix (distinct rows/columns, not necessarily consecutive). Let z(n) drop the symmetry assumption; Alekseyev proposes M(n)=z(n) for all n in [A350189](https://oeis.org/A350189) and [A352801](https://oeis.org/A352801). The latter sequence counts labeled symmetric optimizers. We do not resolve the general conjecture.

**Theorem.** For every prime power q, set N=q²+q+1. For h=0,1,2,3 we have M(N−h)=z(N−h)=(N−2h)(q+1)+s_h. For h=4,5,6,7 with N−h≥1 the same expression is a lower bound on M(N−h). Here

    s=(0,1,3,6,9,12,16,20+[q even]).

For each h≤7 these bonuses are the best achievable by deleting h matching point/line labels in the polarity construction below. This optimality of the deletion method does not assert global optimality.

**Proof.** In PG(2,q) use the polarity of the nondegenerate symmetric form B(X,Y)=X1Y1−X2Y2+X3Y3. Set A_uv=1 exactly when B(u,v)=0 for projective points u,v. Each row has q+1 entries, each pair of distinct row supports meets once (independent linear forms in dimension 3), and A is symmetric. Deleting rows and columns on a common h-set D leaves weight (N−2h)(q+1)+weight(A restricted to D×D).

Let a,b,c be the three coordinate points, u=(1,1,0), v=(0,1,1), w=(1,1,1), x=(1,0,−1). Use the sets empty, {u}, {u,c}, {a,b,c}, then successively adjoin u,v,w,x to the coordinate triangle. Its three edges contribute 6. Each of u,v contributes one incident edge and a loop. The point w is orthogonal to u,v alone among its predecessors, and is not absolute. Finally x is orthogonal only to b,w among its predecessors, and B(x,x)=2. This proves all weights in both characteristics. The unrestricted maxima for h≤6 are 0,1,3,6,9,12,16, and z(7)=21; see [A072567](https://oeis.org/A072567) and Dybizbański–Dzido–Radziszowski below (h≤3 by direct inspection, h=4,...,7 using q=2). If seven rows and seven columns in a projective plane induce weight 21, their submatrix must itself be the incidence matrix of a Fano plane by the equality argument below. Such a subplane cannot occur in PG(2,q) of odd characteristic: normalize a quadrangle to the coordinate points and (1,1,1); its three diagonal points (1,1,0),(1,0,1),(0,1,1) are collinear in the Fano plane but their determinant is −2. This proves local optimality. For N−h with h≤3 the constructed weight coincides with the unrestricted upper bound of Dybizbański, Dzido and Radziszowski, [Theorem 4](https://www.cs.rit.edu/~spr/PUBL/zr14.pdf); the sandwich proves equality. Their theorem is about unrestricted matrices, not a new upper bound here. Compare Kay's [deletion principle, Theorem 1.10](https://andrewkay.name/maths/Efficient_algorithms_for_the_Zarankiewicz_problem.pdf) for unrestricted minors; our point/line deletions are tied by one polarity, not chosen independently. The undeleted Singer case is also the subject of [Left to Solve's existing formal sublemma](https://github.com/lefttosolve2/open-math-agents/commit/2a15734a303e36fe370e27e9da29bb897ddf8ab4).

**Enumeration of all labeled extremizers at six orders.** At N=q²+q+1 a matrix of weight N(q+1) must be a projective-plane incidence matrix. Indeed if the row degrees are d_i then Σ binom(d_i,2)≤binom(N,2) by the forbidden rectangle. Convexity and average q+1 give the reverse inequality with equality only if all degrees equal q+1, so every pair of columns occurs together exactly once. Transpose for the dual assertions. These identities give a projective plane (q≥2); four points in general position exist by taking a triangle and a point outside its three sides, of which there are (q−1)². A symmetric matrix additionally identifies each indexed point with the identically indexed line and vice versa; this is an incidence-reversing involution, a polarity. Conversely any polarity on a plane and any labeling of the points gives this matrix, with columns labeled by polar images.

For any fixed isomorphism class of plane P its contribution to A352801(N) is N! times the number of its polarities divided by the order of its point-collineation group. Indeed that group acts freely on pairs of polarities and point labelings; its orbits are exactly the matrices just described. Equivalently, a selected polarity's automorphism group is the simultaneous row/column relabeling stabilizer. Count no duality factor.

For q=2,3,4,5,7,8 the only plane is the Desarguesian PG(2,q), by the classical small-order uniqueness results; [Hall–Swift–Walker](https://doi.org/10.2307/2001919) proves the order-eight case and credits Pierce/Hall for seven. The collineation group is PΓL(3,q), of order f q³(q³−1)(q²−1), where q=p^f (fundamental theorem of projective geometry). The same theorem applied after a standard duality gives every polarity as a nondegenerate sesquilinear form, up to scalar. Involutivity requires the field automorphism σ to square to the identity and the matrix to be proportional to its σ-transpose. For σ=id this forces symmetry: the scalar squares to 1, and in odd characteristic the skew alternative is singular in dimension 3. Among these six orders, the only other σ is squaring on F4, where rescaling makes the matrix Hermitian: if its conjugate transpose equals c times itself, multiply by the scalar t with t/bar(t)=c (the map t↦t/bar(t)=1/t is surjective on F4*). Two Hermitian representatives differ by a fixed-field scalar, here only 1. The verifier enumerates every symmetric and required Hermitian matrix by its three diagonal and three strict upper-triangle entries, filters by determinant, and divides by the number of allowable nonzero scalars. It does not use classical group order formulas for the polarity stabilizers.

|q|N|orthogonal polarities|unitary polarities|A352801(N)|
|---:|---:|---:|---:|---:|
|2|7|28|0|7!/6 = 840|
|3|13|234|0|13!/24 = 259459200|
|4|21|1008|280|21!/120 + 21!/432 = 544023921272832000|
|5|31|3100|0|31!/120|
|7|57|16758|0|57!/336|
|8|73|32704|0|73!/1512|

The first two checks agree with the published table, which stops at n=14. The next four are isolated indices beyond it, not a consecutive extension. No conclusion that every plane is Desarguesian at other orders is used. The general conjecture remains open.

For q=4, the three lower bounds from h=4,5,6 are also sharp by the exact unrestricted values in Table 1 of Dybizbański–Dzido–Radziszowski, giving symmetric optima at n=17,16,15 respectively. No analogous global claim is made for arbitrary q at these offsets.

Run python3 check.py to enumerate the finite-field form counts and check the deletion weights, including characteristic two.
