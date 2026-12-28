# Exact nondegeneracy of the whole-profile Gaussian limit

Companion to the [whole-profile Gaussian theorem](README.md). Two independent mathematical/source audits passed. Zixuan He WRS-P006607-v1 Theorem 4 contains the earlier all-level first-order law and finite-dimensional Gaussian theorem; this gives the exact nondegeneracy of the whole-profile limit. No first original width-profile solution claimed.

## Claim

For the fixed positively weighted Banach norm ℓ¹_η with η≥0 sufficiently small as in the parent whole-profile theorem, let G be the centered Gaussian width limit. Every continuous real linear functional on ℓ¹_η is represented by weights t_j with |t_j|≤C exp(η√j). Then

 Var(Σ_j t_j G_j)=0 iff t_j=0 for every j≥1.

In particular G_0=0 is the sole linear degeneracy; every finite subvector of distinct positive integer coordinates has strictly positive definite covariance. The limiting drawn-length variance Var(Σ_j G_j) is strictly positive, as is the limit of Var(L_n^draw)/n. The same conclusion applies to any nontrivial polynomially weighted drawn-width statistic other than the deterministic level-zero direction. For the joint integer/open-band result, every open-band Gaussian coordinate equals 2G_{j+1}-G_j, so additional dependencies from this linear relation are expected.

## Proof

All covariances converge after division by n for continuous linear functionals, as follows from the parent finite-dimensional covariance convergence and uniform bound Var(A_n(j))/n≤C exp(-c√j). Indeed, Minkowski in L² gives the same tail estimate as (20) for every sequence t_j bounded by C exp(η√j). It tends uniformly to zero for η<c/2, and root correction J_n is negligible in L²/√n by parent (15) with r=2, exponential parameter 2η, δ<1, reducing η if needed. Thus it suffices to bound Var(Σ_j t_j W_n(j))/n away from zero. For finite n all these sums are finite because the maximum integer height is finite. If t_j=0 for j≥1 the statistic is t_0 n for n≥2, hence deterministic.

Suppose instead some t_j, j≥1, is nonzero. Define F(h)=Σ_{j=0}^{h-1} t_j for any integer h≥1, and F(0)=0. There exist integers a≥b+2 with b≥0 and

 δ=F(a+2)-F(b+1) ≠0.                                     (1)

Indeed if this difference vanished for all such pairs, then for any u,v≥1 one could choose integer z≥max(u,v)+3 and apply the assumed equalities F(z)=F(u)=F(v), so F constant on positive integers. This contradicts a nonzero t_j at j≥1 because t_j=F(j+1)-F(j).

Consider three fixed full binary comb trees A, B, C of respective heights a,b,0 (C is a leaf; B may also be a leaf). The two ordered local rotation configurations

 T^+=((A,B),C),    T^-=(A,(B,C))

have the same number of leaves and the same internal contributions from A,B,C. In T^+ the two new internal vertex heights are a+1 and a+2. In T^- the inner vertex has height b+1; the outer height is 1+max(a,b+1)=a+1, because a≥b+2. Thus the difference in the total additive F-height functional over their internal vertices is exactly (1). Their heights are respectively a+2 and a+1.

Attach the same additional comb D of height a+2 as a sibling to T^+ or T^-, obtaining two fixed finite ordered trees U^+=(T^+,D) and U^-=(T^-,D). Both have the same leaf count M and root height a+3. Both have positive probabilities p_+,p_->0 under the original size-M critical beta-splitting model because each legitimate split size has strictly positive probability at every finite clade and independent recursion. Adding the identical D and the equal new root height leaves their internal F-height functional difference δ unchanged. Since their root heights are equal, replacing one block by the other changes no ancestor's height or global root height in any ambient tree.

For any tree T with n leaves, identity (1) of the parent note gives

 S(T):=Σ_{j≥0}t_j W_T(j)= F(B_root(T))+Σ_{v internal}F(B_v).

Consequently replacing a clade of size M shaped U^- by U^+ changes S by exactly δ, regardless of the rest of the tree. Both positive and negative t_j are allowed; this identity, unlike a monotonicity-only argument, proves the exact fixed difference.

Expose the random tree from its root down to the first vertices with at most M leaves. Conditional on this upper tree and the terminal clade sizes, their shapes are independent and each has the ordinary recursive law for its size. The number of size-M terminal clades is exactly N_n(M), because any size-M vertex has no ancestor of size≤M (sizes strictly decrease along each path) and so appears on this stopping frontier. For each size-M terminal block i, let g_i(U_i)=E[S(T_n)|upper tree,U_i] minus E[S(T_n)|upper tree]. The conditional law of U_i is fixed, independent of all other terminal shapes, and g_i(U^+)-g_i(U^-)=δ by the exact replacement identity. By the independent-copy formula for variance,

 E[g_i²|upper tree]≥p_+ p_- δ².

The variables g_i of distinct terminal blocks are conditionally centered and orthogonal. They are the first-order conditional projections of S-E[S|upper tree] onto independent block coordinates, so

 Var(S|upper tree)≥ Σ_{i:size M} E[g_i²|upper tree]
                 ≥ p_+ p_- δ² N_n(M).

For clarity, the projection inequality follows by expanding the squared norm of S-E[S|upper tree]-Σ_i g_i: cross terms vanish by conditional independence and E[(S-E[S|upper])g_i|upper]=E[g_i²|upper]. The finite-n statistic is square integrable because all widths vanish at heights≥n and at each smaller fixed level weights and widths are finite.

Taking expectations and using conditional variance plus the exact tag count formula (parent (7)) yields

 Var(S(T_n))/n ≥ p_+ p_- δ² a(n,M)/M
                  → p_+ p_- δ² a(M)/M >0.

The parent theorem established variance convergence in every weighted continuous direction via L² tails. This gives strictly positive limiting Gaussian variance and proves the stated exact nullspace.

For drawn length t_j=1 for all j, one can instead directly use size-4 balanced and comb blocks and monotonicity of ancestor heights (probabilities 3/11 and 8/11, internal-height sums 4 and 6), obtaining a simple explicit positive lower bound, but the masked-rotation proof above already gives nondegeneracy in every nonconstant direction.

## Scope

This is a distinct supplement to the parent full norm CLT and the exact prior finite-dimensional width theorem. No first-OP15 claim, no quantitative lower bound uniform over all normalized infinite weight sequences, no claim about density, no determinant or spectral statement beyond the covariance kernel. The proof uses finite fixed trees and the exact model; no external priority assertion beyond the prior already cited. 


[Geometry audit](Audit-Geometry.md) · [Prior audit](Audit-Prior.md).
