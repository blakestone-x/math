# Exact coset Helly number of every connected abelian Lie group R^a × T^b

Independently internally audited companion to the full LCA finiteness classification. Two cold mathematical/source audits passed. This closes the mixed numerical gap there, but does not assert an exact formula for R^a times an arbitrary non-Lie compact group.

## 1. Statement and prior

For finite families of cosets of closed subgroups of G=R^a×T^b, T=R/Z, the exact Helly number in the Domokos–Szabó convention is
 κ(G)=2a+b+1
for all integers a,b≥0, trivial group conventional κ=1.

Luis Montejano's OWR2024 Problem2 concerns existence of coset Helly theorems for arbitrary topological groups. Domokos–Szabó 2011 arXiv0911.0404 Thm7.3 already proves compact Lie finiteness and Prop7.5 κ(R)=3 with the exact 1D Z/√2Z example used below; Cor2.3 finite abelian case exact, Lem2.4 extension product, all credited. Our exact LCA classification companion
 [Parent proof](../Proof.md)
18337B SHAb4f7133c7198cc579faa0624169093df5d442eb97b8cff8ebedceb9fca6de5ec proves exact pure Euclidean and compact formulas, and only mixed bounds. Pure compact torus exact follows also from prior Dufresne–Jeffries sparse free lattice relations plus character consistency. The present genuinely distinct step is a prime-sensitive coordinate-pivot rank estimate for mixed real/circle congruences, refining product/general Lie bounds to the exact additive expression. Standard Pontryagin duality, closed subgroup classification of R^a and Z^b, linear algebra and f.g. abelian structure are prior. Previous direct title searches found Domokos–Szabó and Domokos diagonalizable prior, no exact mixed formula. Priority provisional. No infinite-family assertion for a>0 (fails as previously shown), and no full nonabelian Lie classification.

## 2. Finite reduction to scalar circle congruences

A continuous character of G has form
 χ(x,y)=u·x+v·y mod1, u∈R^a, v∈Z^b,
where y∈T^b. By Pontryagin duality, every closed subgroup H is intersection of kernels of characters in its annihilator H^⊥, a closed subgroup of R^a×Z^b. Each coset x0+H is specified by the corresponding character values at x0.

Crucially a finite list of characters suffices for each H in this finite-dimensional ambient group. To see this, project H^⊥ to Z^b, a finitely generated subgroup; choose finitely many lifts of its generators in H^⊥. The projection kernel is a closed subgroup of R^a, hence V⊕Λ, a vector space plus discrete lattice of finite rank. Include finitely many lattice generators and, for each vector-space basis w_j, both w_j and √2 w_j as characters in the kernel. Their integer span is dense in the real line Rw_j by irrationality (additive subgroup Z+√2Z dense in R), so these finitely many vectors topologically generate V⊕Λ. Along with the chosen lifts they generate a dense subgroup of H^⊥. For fixed x∈G evaluation of characters χ↦χ(x) is continuous on R^a×Z^b. Thus satisfying those finitely many character values forces all values in H^⊥. This reduction does not presume every infinite discrete character subgroup is finitely generated, and is specific to R^a×T^b.

Given finite inconsistent family of original cosets, flatten finitely many specifying character equations, each retaining parent coset label. Take inclusion-minimal inconsistent subsystem of scalar congruences. If every such minimal scalar system has at most 2a+b+1 equations, its parent cosets give the same upper Helly bound. Empty constraints are irrelevant; a single impossible scalar equation counts size1, automatically within bound.

## 3. Prime-pivot lemma for scalar congruences

Let m≥2 be size of an inclusion-minimal inconsistent scalar system
 L x + K y ≡ t mod Z^m,
with x∈R^a, y∈T^b, real m×a L, integer m×b K, t∈R^m a chosen lift. The integer K makes the congruence independent of choice of real lift of y. Define W⊂R^m as real column span of (L,K), with d=dim_R W. Feasibility is exactly t∈W+Z^m, since y lift ranges freely over R^b. Here t'=[t] in additive quotient group R^m/(W+Z^m) is nonzero. This quotient is only an abstract group; W+Z^m need not be closed and nothing relies on quotient topology.

By minimality, for every i deleting equation i gives a solution. Lift its y to R^b; the vector of residuals is integer except at i, so there exists β_i∈R with
 [β_i e_i]=t' 
in the abstract quotient. Each β_i is nonintegral since t' nonzero.

Form the f.g. free abelian subgroup
 Γ= ⊕_{i=1}^m (Z+β_i Z) e_i ⊂ R^m,
which contains Z^m. Put Λ=W∩Γ and Λ_0=W∩Z^m. Both are f.g. free abelian, as subgroups of Γ. Write s=rank_Z Λ_0. Since Λ_0 consists of integer vectors in real subspace, it is a saturated/primitive sublattice of Z^m (if qv∈Λ_0 for q positive integer and v∈Z^m, then v∈W and in Λ_0), and rank s=dim_R span(Λ_0)≤d. We have
 d≤a+rank_R K,   s≥rank_R K
because each integer column of K lies in Λ_0 and rational rank equals real rank for integer columns. Consequently 2d−s≤2a+rank K≤2a+b.

The natural map Γ/Z^m → R^m/(W+Z^m) has image precisely the nontrivial cyclic subgroup generated by t', since each generator β_i e_i goes to t'. Its kernel is
 Q=(Γ∩(W+Z^m))/Z^m = (Λ+Z^m)/Z^m ≅Λ/Λ_0,
where equality uses Z^m⊂Γ. We will show m−1≤2d−s using ranks on Q.

Case 1: t' has infinite additive order. No β_i can be rational because a rational β_i e_i has torsion class modulo Z^m. Thus Γ/Z^m≅Z^m abstractly, generated by the m irrational coordinate generators, and Q as kernel of surjection to infinite cyclic has torsion-free rank m−1. Choose any d coordinates whose projection is injective on W (a full-rank row minor of a basis matrix). Then Λ injects into the direct product of d groups of rank at most two (each Z+β_i Z), giving rank Λ≤2d. Therefore m−1=rank Q=rankΛ−s≤2d−s.

Case 2: t' has finite order N≥2. Choose a prime p dividing N. Each coordinate summand of Γ/Z^m is infinite cyclic if β_i irrational, otherwise cyclic of order the positive denominator of β_i in lowest terms. In the rational case that order is a multiple of N because its generator maps to t'. Thus every summand contributes exactly one dimension modulo p:
 dim_Fp ((Γ/Z^m)/p(Γ/Z^m))=m.
The surjection to cyclic group generated by t' and its kernel Q give right-exact mod-p sequence, so
 dim_Fp Q/pQ ≥ m−1.                                    (A)
Indeed the image of Q/pQ is kernel of the surjection from dimension m onto dimension1, no injectivity assumed.

Choose s coordinate indices I_0 such that coordinate projection on these detects Λ_0/pΛ_0 inside (Z/p)^m. This is possible: a basis matrix of the primitive lattice Λ_0 has column rank s modulo p because Λ_0∩pZ^m=pΛ_0, so choose full-rank s×s row minor. Its determinant not divisible by p, hence nonzero over R as well. These s coordinate functionals restricted to W are linearly independent (their restrictions on span_R Λ_0 already are). Extend them by d−s further coordinate functionals to a basis of W^*, since all coordinate restrictions span W^*. Denote the final index set I. Projection on I is injective on W. Let k count those i∈I for which β_i is rational. On rational coordinate the group Z+β_i Z has rank1, otherwise rank2. Thus Λ injects into a free abelian group of rank 2d−k, yielding
 rank Λ≤2d−k.                                         (B)

Next bound dimension of the p-torsion subgroup Q[p] of Λ/Λ_0. A class in Q[p] is represented by w∈Λ with p w∈Λ_0⊂Z^m, so w∈p^-1 Z^m coordinatewise rational. Its residues modulo Z on coordinates I_0 give a well-defined linear map
 Q[p] → (p^-1 Z/Z)^{I_0}.
This map is injective: if w coordinates on I_0 integral, then p w∈Λ_0 has I_0 coordinates zero mod p. By the choice of I_0 this forces pw∈pΛ_0, hence w∈Λ_0 and class zero. Furthermore, whenever β_i irrational, (Z+β_i Z)∩ℚ=Z, so rational w_i∈Γ_i must be integer and gives zero residue. Therefore only rational β_i coordinates among I_0 can contribute, and their number is ≤k. We conclude
 dim_Fp Q[p] ≤ k.                                     (C)

By f.g. abelian structure dim_Fp Q/pQ=rank Q+dim_Fp Q[p], and rank Q=rankΛ−s. Combining (A)–(C),
 m−1≤rankΛ−s+dim Q[p]≤(2d−k)−s+k=2d−s≤2a+b.
This proves the claimed minimal scalar row bound in all cases. Note that saturation of Λ_0 in ambient integer lattice and prime-specific row pivots are essential; using arbitrary coordinate projection to bound torsion would not be justified.

By §2, κ(G)≤2a+b+1.

## 4. Matching coset lower family

If a≥1, take coordinates x_i∈R and y_j∈T. Impose the following 2a+b+1 closed cosets:
 x_i∈Z and x_i∈√2 Z for each i;
 y_j=0 for each j;
 Σ_i x_i/(√2−1)+Σ_j y_j = 1/(√2−1) mod1.
All but last force zero, which fails last since its target nonintegral. Remove last and zero is witness. Remove either lattice condition at i and choose x_i respectively √2 or 1, all other coordinates zero; their last character values agree mod1 since (√2−1)/(√2−1)=1. Remove a torus coordinate condition and choose y_j equal to target 1/(√2−1) mod1, others zero. Hence minimally inconsistent. This is coordinate extension of prior Domokos–Szabó Prop7.5 lower for R.

If a=0,b≥1, choose torus equations y_j=0 for j=1,...,b and Σ y_j=1/2 mod1; same deletion witnesses give b+1. If a=b=0 conventional κ=1. Thus exact upper matched.

## 5. Scope

This is exact finite-family Helly formula for every connected abelian Lie group, strengthening the mixed bounds in the LCA companion and agreeing with pure endpoints. It does not assert the mixed formula for R^a×K with arbitrary infinite-dimensional or non-Lie compact K, because finitely many specifying characters may fail to capture its closed cosets in the noncompact product. The general LCA finiteness criterion from the preceding companion remains valid. All arguments elementary apart from classical Pontryagin subgroup duality; no external acceptance or first-priority claim.
