# Exact positivity of joins of 2-regular graphs with a large independent set
Dec22 2026 candidate broad extension of G3 and 1723/1737. Let H be a nonempty finite disjoint union of simple cycles, and r>α(H). Then G=H∨I_r is positive iff every cycle length of H occurs even multiplicity. In particular C_h∨I_r nonpositive for all h≥3 and r>floor(h/2), regardless divisibility or parity of h,r. This solves the residual even-cycle cases not covered by earlier odd-port / vertex-even obstruction. Proof fully analytic, finite weighted symmetric witnesses; independent audit requested.

## Reduction
Unique maximum independent set I_r makes partition (A=V(H),I_r) signed-positive if G positive, by leading mass ε argument 1723 (or root Lemma1 1729). Thus enough exhibit negative colored test of this partition. Stable iff H component types paired (1737); sufficiency pair entire cycles of same length and fix I_r. If an odd cycle length occurs odd multiplicity, H is already nonpositive by CCHLL component parity lemma for ordinary positivity (odd cycles themselves negative by odd number of edges); set all A–I kernels1 and use H signed negative witness. Thus assume every odd cycle length paired, but even length L occurs j odd times.

## Parity filter on four host label types
Take H host A labels partitioned into four types 0,1,2,3 (each type may have many labels). I host F2³ uniform, cross sign U((type i,label),z)=(-1)^{g_i·z}, g_0,e1,g_1=e2,g_2=e3,g_3=e1+e2+e3 (notation g_0=e1). Every I vertex adjacent to all H source vertices, independently summing z produces indicator that parity set of counts of the four types is empty or all four. Product over r remains same indicator. For uniform A host labels, unnormalized remaining H signed sum with symmetric W on A is
   F(H,W) = (1/8) Σ_{D even} ∏_{cycles C_h of H} tr((D W)^h),
where D ranges over 8 diagonal sign patterns on four types with product +1 (replicated on all labels of that type). This is discrete character orthogonality on F2^4: annihilator of subgroup {0000,1111} consists of 8 even sign patterns, and average product sign equals indicator. For each cycle factor, trace expands sum of cyclic words with coefficient product of D signs on its vertices, right. Real matrices finite; divide by positive A size^|H| and ignore I uniform normalization sign. All B–B absent.

## Four-by-four orthogonal witness for a single selected even length
Fix even L≥4, θ=π/L, c=cosθ,s=sinθ. Let δ be sufficiently small positive and Rδ the real 2×2 rotation [[cosδ,−sinδ],[sinδ,cosδ]]. Define symmetric orthogonal
 W0 = [[c I_2, s Rδ],[s Rδ^T, −c I_2]].
Orthogonality follows square I using R R^T=I and cancel offdiagonal. Even sign patterns up to global minus have representatives I_4, D1=diag(−I_2,I_2), D2=diag(S,S), D3=diag(S,−S), S=diag(1,−1). As L even, global sign doesn't change trace. Their respective traces of Lth powers are
 4, 4 cos(Lθ)=−4, 4 cos(Lφ), 4 cos(Lψ),
where φ=arcsin(s sinδ), ψ=arcsin(s cosδ).
Proof: D1W0 is similar to two identical planar rotations with eigenvalues −c±i s. For D2,D3 compute squares, using S R S=R^T and represent 2×2 rotations as complex scalars. Let J=[[0,−1],[1,0]] be multiplication by i. The real 4×4 square decomposes as complex 2×2 matrix and its conjugate. D2 square is represented by
 [[c²+s²e^{-2iδ}, 2i c s sinδ],[2i c s sinδ, c²+s²e^{2iδ}]],
trace 2(1−2s²sin²δ)=2 cos(2φ), determinant1 (expand product plus 4c²s²sin²δ). D3 square represented by
 [[c²−s²e^{-2iδ}, 2cs cosδ],[−2cs cosδ,c²−s²e^{2iδ}]],
trace 2(1−2s²cos²δ)=2cos(2ψ), determinant1 (expand product plus4c²s²cos²δ). Eigenvalues e^{±2iφ}, e^{±2iψ}. The conjugate copies give real traces 4cos(Lφ) and 4cos(Lψ) of even powers. No diagonalization ambiguity (for small nonzero δ all formulas continuous; trace power follows eigenvalues even if repeated).

At δ→0, θ∈(0,π/4], φ=sδ+O(δ³), ψ=θ−(tanθ/2)δ²+O(δ⁴). Therefore cos(Lφ)=1−L²s²δ²/2+O(δ⁴), cos(Lψ)=−1+O(δ⁴). For every odd positive integer j,
  1+(−1)^j+cos(Lφ)^j+cos(Lψ)^j = −jL²s²δ²/2+O(δ⁴)<0.
This supplies single-cycle witness (j=1) and arbitrarily odd repetition.

## Scale separation for other lengths
Let D_H be finite set of distinct cycle lengths, K=max_{ℓ∈D_H}ℓ², integer t→∞. For each ℓ create t^{K−ℓ²} distinct host blocks of four labels (one each type). Let W_ℓ=W0 for ℓ=L, and neutral W_ℓ=diag(1,0,0,0) for all other lengths. Define entire host W block diagonal, each ℓ-block equal t^{2ℓ} W_ℓ, zero between blocks. Equal weights on A labels, normalization common positive factor independent of D. I cross still only type-dependent, so D signs replicated. Since D W block diagonal, for source cycle length h
 tr((D W)^h)=Σ_{ℓ∈D_H} t^{K−ℓ²+2ℓ h} tr((D_4 W_ℓ)^h).
After division by t^{K+h²}, unique surviving term ℓ=h, since h∈D_H and exponent difference −(ℓ−h)². Each factor tends to desired tr((D_4 W_h)^h). Product over finite H cycles and sum over 8 D commutes with limit. For neutral h, trace=(D_4)_{00}^h, hence all neutral even lengths contribute 1, and all neutral odd lengths occur paired so total neutral sign factor is 1. Selected L appears j odd times, trace factors give normalized limit
 (4^j/4)[1+(−1)^j+cos(Lφ)^j+cos(Lψ)^j]<0.
Choose fixed sufficiently small δ then sufficiently large integer t; negative finite real symmetric colored witness results. Restore small mass ε leading unique-max-independent reduction to obtain ordinary signed negative host. All scales finite for chosen t and ε, no uniform bound on host size required. This proves exact classification.


