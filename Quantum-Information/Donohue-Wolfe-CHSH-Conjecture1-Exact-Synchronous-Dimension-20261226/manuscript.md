# Donohue–Wolfe Conjecture 1 in the CHSH scenario: exact dimension of the synchronous slice

Research manuscript, 2026-12-26. Independent internal mathematical audits passed. Priority remains provisional.

## Source and precise scope

J. M. Donohue and E. Wolfe, *Identifying Nonconvexity in the Sets of Limited-Dimension Quantum Correlations*, arXiv:1506.01119, §II Conjecture 1 (PDF printed p.3), https://arxiv.org/pdf/1506.01119 . Its L_k means the boxes realizable with a shared classical random variable of at most k values (with local stochastic responses), and Q_d means the boxes obtained with a fixed shared bipartite quantum state and arbitrary local POVMs on local dimension d, with no extra freely shared random variable. The conjecture is that L_k is not a subset of Q_d whenever d<k≤k*, the classical Carathéodory number of the particular scenario. The authors give k*=4 for the (2-2-2) CHSH scenario, Appendix B; Proposition 2 establishes Q_2 nonconvexity. Their general Conjecture 1 is not addressed in all scenarios here. We prove the entire CHSH specialization, including the d=3 obstruction, and in fact characterize the complete synchronous slice by minimum quantum dimension.

## Theorem

Write x,y∈{0,1}, a,b∈{+,-}. A box is synchronous when p(a,b|x,x)=0 for a≠b. Every synchronous finite-dimensional quantum box in this scenario is local and uniquely specified by a probability vector w=(w_{++},w_{+-},w_{-+},w_{--}) on {+,-}² via

p(a,b|x,y)= Σ_{s∈{+,-}²} w_s 1_{a=s_x}1_{b=s_y}.

Its minimum local quantum dimension d_min (the minimum common dimension bound of both parties, allowing arbitrary mixed states and POVMs) is:
- if exactly k≤3 weights are positive, d_min=k;
- if all four weights are positive and w_{++}=w_{--} and w_{+-}=w_{-+}, d_min=2;
- if all four weights are positive and exactly one of those two equalities holds, d_min=3;
- if all four weights are positive and neither equality holds, d_min=4.

For every k=2,3,4 there is a box in L_k\Q_{k-1}: take any support of exactly k if k≤3, or w=(1,2,3,4)/10 in the above ordering if k=4. Thus the full CHSH specialization of Conjecture 1 is true. Q_1, Q_2, Q_3 are nonconvex. More generally the same witnesses recover the k≤4 part for any bipartite scenario having at least two questions and answers per party (restrict questions, and relabel extra answers with zero mass into an existing answer). No claim on Q_4 convexity or scenarios requiring k>4 is made.

## Proof: synchrony reduction, including mixed states and POVMs

Let ρ be any bipartite density matrix, and E_x,F_x the local effects for answer +, the other effects being I-E_x and I-F_x. Fix a purification ψ of ρ by adding an environment; the following argument analyzes the original local support and does not count the environment as a local resource. Superscripts of effects distinguish their outcome, e.g. E_x^+=E_x and E_x^-=I-E_x; tensor identities are implicit.

Synchrony implies
Trρ(E_x⊗I)=Trρ(I⊗F_x)=Trρ(E_x⊗F_x)=u_x,
because the two mixed-outcome probabilities vanish. As 0≤E_x,F_x≤I,
|| E_x ψ - F_x ψ ||²
 = Trρ(E_x²⊗I)+Trρ(I⊗F_x²)-2u_x ≤0.
Hence equality holds, E_x ψ=F_x ψ, and both nonnegative differences Trρ[(E_x-E_x²)⊗I] and Trρ[I⊗(F_x-F_x²)] vanish.

Write S_A=supp ρ_A, S_B=supp ρ_B. Since ρ_A is strictly positive on its support and E_x-E_x²≥0, this difference vanishes on S_A; similarly for F_x. The mirror relation also implies E_x preserves S_A. Indeed its right-hand side belongs to S_A tensor the remaining systems; applying P_{S_A^⊥} on the first system to E_x ψ gives zero. Expanding ψ in a Schmidt decomposition across A and its complement, all nonzero Schmidt coefficients on S_A imply P_{S_A^⊥} E_x |_{S_A}=0. Hermiticity gives reduction. Likewise F_x preserves S_B. Thus the restrictions of the effects to these spaces are projections. No extra local dimension has been introduced.

The reduced state commutes with E_x. In detail
E_x ρ_A = Tr_{BE}(E_x |ψ><ψ|)
         = Tr_{BE}(F_x |ψ><ψ|)
         = Tr_{BE}(|ψ><ψ| F_x)
         = Tr_{BE}(|ψ><ψ| E_x)
         = ρ_A E_x.
Here the transposition of F_x across the partial trace is its cyclicity for operators on the traced subsystem, and the initial mirror relation and its adjoint justify the substitutions. This applies to both x and both outcome effects.

For every pair of inputs and outcomes the mirror relation gives
p(a,b|x,y)=<ψ| E_x^a F_y^b ψ>=Tr(ρ_A E_x^a E_y^b).
In particular the reversed input pair is the transpose, by cyclic trace and commutation of ρ_A with each effect. At equal inputs the law is the projection diagonal law. The cross table w_{ab}=Tr(ρ_A E_0^a E_1^b)=p(a,b|0,1) is nonnegative and sums to 1. Its marginals determine both equal-input laws, and the transpose determines the other cross law. This already proves the claimed local representation and its uniqueness.

## Proof: low-dimensional obstruction

Apply the elementary two-projection decomposition (Jordan's lemma) to E_0,E_1 on S_A. For clarity, diagonalize E_0 E_1 E_0 on im E_0. For an eigenvector u with eigenvalue r∈(0,1), the orthogonal unit vector v=(E_1u-r u)/√(r(1-r)) belongs to ker E_0. On span(u,v), E_0=diag(1,0) and E_1 has entries r,√(r(1-r)),√(r(1-r)),1-r. Direct multiplication using E_1²=E_1 proves invariance and shows that distinct orthogonal eigenvectors give orthogonal blocks (including repeated r). Eigenvectors with r=0,1 are common eigenvectors; the remaining perpendicular part of ker E_0 is invariant under E_1 and splits into one-dimensional eigenspaces. This gives an orthogonal decomposition into irreducible blocks of sizes 1 or 2. The trace of a block-diagonal product times ρ_A depends only on the diagonal compressions ρ_j; they commute with the two block restrictions. The compression is positive definite on every nonzero block, since ρ_A is positive definite on S_A. Set α_j=Trρ_j>0; Σα_j=1.

A 1D block contributes exactly a deterministic pair s=(s_0,s_1). In a 2D irreducible block, any commuting density matrix is scalar: commutation with E_0 forces it diagonal, and the nonzero off-diagonal entry of E_1 forces equal diagonal entries. Consequently its normalized cross law is
 (r/2,(1-r)/2,(1-r)/2,r/2), 0<r<1.
In particular all four entries are strictly positive, and each opposite pair has equal entries. Total w is the weighted sum of the normalized block tables with weights α_j; no negative cancellation is possible.

If some entry of w is zero, there can be no positive-weight irreducible 2D block. Then each positive entry requires a 1D block, so at least k support dimensions and hence local dimension ≥k. If all four entries are positive, a realization in dimension at most 2 requires an irreducible 2D block and both opposite equalities. A realization in dimension at most 3 requires either a single 2D block or one 2D block and exactly one extra 1D block; using only 1D blocks cannot fill four entries. The extra 1D block modifies only a single entry of the 2D table, so at least one opposite equality persists. These arguments include support dimensions below the nominal local dimension.

## Proof: explicit attainability

For support k, use a diagonal separable shared k-dimensional classical state, i.e. ρ=Σ_s w_s |s,s><s,s| with both parties deterministically outputting s_x. This yields the support-size upper bound ≤k including k=4.

If all entries are positive and opposite equalities both hold, use the maximally entangled two-dimensional state |Φ>=(|00>+|11>)/√2 and the same two real rank-one projections on each side (with complementary projections for the other outcome). Take E_0=|0><0| and E_1=|v><v|, v=√r|0>+√(1-r)|1>, r=2w_{++}∈(0,1). The identity <Φ|A⊗B|Φ>=Tr(AB^T)/2 gives the required box.

If all entries positive and exactly one opposite equality holds, subtract the difference Δ>0 of the unequal pair from its larger entry. Since the smaller entry was positive, the remaining table has all positive entries, both opposite equalities, and total mass 1-Δ>0. Normalize it and use the 2D construction above. Direct-sum this on local dimension 2⊕1 with weight 1-Δ, and use a 1D deterministic block carrying the subtracted entry with weight Δ. The shared density is the corresponding convex combination of states embedded in the orthogonal same-label blocks; measurements are block diagonal. It reproduces the table exactly on local dimensions 3, no outside randomness required. This proves the theorem.

For nonconvexity, all deterministic pair boxes are themselves in Q_1⊆Q_d. Their convex mixtures exhibited above lie outside Q_d for d=1,2,3; hence those fixed-dimension sets cannot be convex. This is the exact source implication in Corollary (2). The Q_3 exclusion holds in the full space of arbitrary POVMs and arbitrary mixed states.

## Prior-aware positioning and further research

The mirror/tracial reduction is a standard phenomenon in synchronous correlations. In particular S. Gribling, D. de Laat and M. Laurent, *Bounds on entanglement dimensions and quantum graph parameters via noncommutative polynomial optimization*, Math. Program. 170/173 (published 2018/2019), DOI 10.1007/s10107-018-1287-z, §2 and Proposition 1, identify synchronous minimum local dimension with completely positive semidefinite rank. https://link.springer.com/article/10.1007/s10107-018-1287-z ; https://pmc.ncbi.nlm.nih.gov/articles/PMC6435212/ . The two-projection decomposition is the classical Jordan lemma; it is not claimed as new. Our direct proof gives the explicit piecewise dimension function above and applies it to the exact Donohue–Wolfe k=4 witness. Their Table I already contains the four deterministic synchronous vertices, and their Proposition 2 already proves Q_2 nonconvexity, so those earlier results must not be attributed to this note.

Conventional source/title/author searches conducted 2026-12-26 for Donohue–Wolfe qutrits, synchronous dimension, CHSH synchronous classical correlations, cpsd rank of a 4-cycle, and the exact source ID in the internal research repository did not identify this explicit dimension classification or qutrit proof; this is not an exhaustive priority certification and no first-proof claim is justified. Additional relevant work includes *Completely positive semidefinite rank*, arXiv:1604.07199, and Sikora–Varvitsiotis–Wei, arXiv:1507.00213; these treat broader matrix factorization ranks and dimension witnesses. Recent arXiv:2610.34364, *Exact Identification of Quantum Correlations in the Minimal Bell Scenario*, Theorem 1, provides a decomposition into a pure two-qubit behavior and a convex combination of local behaviors, and consequently gives a six-dimensional upper bound for the entire CHSH set. That is a separate prior result; the present theorem neither improves that global upper bound nor addresses the full set Q_4. No hardware/experimental claim is made.

Verification status of this text: mathematical proof supplied, two independent internal mathematical audits passed. The classification is exact and elementary, requiring no numerical solver or assumptions on pure states/perfectly projective measurements in the original model. Source-level distinction between local dimension and a freely allowed shared classical variable is essential.
