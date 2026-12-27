# Planar nonsymmetric rank-one Lyapunov design can require five active matrices

Candidate sharpness companion to the corresponding frozen proof No new named open-problem count. Parent theorem bounds planar arbitrary real support by six and symmetric support by three. Here any universal planar nonsymmetric bound is at least five, even for rational matrices. No assertion that five is sufficient.

Let i=0,1,2,3,4; θ_i=iπ/5, u_i=(cos θ_i,sin θ_i), v_i=R_δ u_i, where 0<δ<π/2 satisfies sin²δ=3/8. Put A_i=u_i v_i^T. All A_i are nonzero rank one. The exact iid formula of Altschuler–Parrilo arXiv:1905.07531 Theorem2.1 gives λ(p)=p^T M p, with symmetric M_ij=1/2 log|(v_i·u_j)(v_j·u_i)|. The product identity is

(v_i·u_j)(v_j·u_i)=cos(θ_i−θ_j+δ)cos(θ_i−θ_j−δ)=cos²(θ_i−θ_j)−sin²δ.

On the diagonal it equals 5/8. Off diagonal, the squared cosine takes exactly (3+√5)/8 and (3−√5)/8, according to cyclic gap ±1 or ±2, giving signed products ±√5/8. No overlap vanishes. Therefore M has constant diagonal a=1/2 log(5/8) and off-diagonal b=1/2 log(√5/8), with a−b=1/4 log 5>0. Hence

λ(p)=b+(a−b)Σ_i p_i²,

and Cauchy–Schwarz or strict convexity yields the unique global minimizer p_i=1/5, all five entries needed. Minimum b+(a−b)/5. This also shows the parent symmetric bound D=3 cannot extend to arbitrary directed products; some off-diagonal pair products are negative.

Rational inputs: approximate each vector u_i,v_i by rational coordinates. The resulting matrices remain rank one and rational, all overlaps remain nonzero. On the sum-zero tangent space the original Hessian is 2(a−b)I, hence strict positive definiteness persists under sufficiently small perturbation. More directly compactness gives strict gap from the boundary: any boundary p has Σp_i²≥1/4 versus 1/5 for the uniform p, so objective gap ≥(a−b)/20. Uniform entrywise perturbation less than half that gap preserves strictly smaller interior test value than all boundary values. Thus every minimizing distribution of the perturbed rational matrix family uses all five entries; in fact the tangent Hessian stability makes it unique. Density of rational vectors suffices, no reliance on rational trigonometric values.

Source: Altschuler–Parrilo DOI10.1137/19M1264072 Theorem2.1 is credited for quadratic formula. This is a direct construction sharpening the parent support lower bound, not a claim of first publication or independent external validation. Earlier symmetric equiangular-line lower bounds in parent are different; this construction uses unequal left/right factors and both signs of pair products.
