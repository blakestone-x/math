# Real three-eigenvalue spectrum of every singly-even self-orthogonal code quotient

Concise supplement to the all-field independent blowup theorem, January 2, 2027. Parent: https://github.com/blakestone-x/math/blob/838c640362ae34346015d73d03dd8e3d634675b1/Graph-Theory/ZhangDoranEgolfFurst-CodeQuotientCube-ExactRealComplexQuaternionTwoEigenvalueBlowupClassification-CliffordBlockPacking-20270102/proof.md (proof blob 8f3124545a037616d0b0b34ed36aedfef1387879).

Let C≤F_2^n have minimum nonzero weight at least five, and now suppose C is even and self-orthogonal (c·d=0 on C), but not doubly even. For its quotient cube G_C as in the parent theorem, we prove exact
\[
q_{\mathbb C}(G_C)=2,\qquad q_{\mathbb R}(G_C)=3.
\]
By the parent's scalar classification, the first conclusion and lower bound q_R>2 already hold. Indeed B=0 on this code, but Q(c)=binom(wt(c),2) mod2 is nonzero on some c. Since B polarizes Q, the restriction Q|C is now a nonzero linear functional.

Use the induced complex monomial realization T_i in the parent's Clifford group construction. Since B=0, the stabilizer preimage is abelian and the chosen complex unitary character sends central z to −1. For a lift of c∈C, its square is z^{Q(c)}; thus its character is ±1 if Q(c)=0 and ±i if Q(c)=1. The exponent parity of i in that character is exactly Q(c), independently of the sign chosen for the lift.

Extend Q|C linearly to a functional ℓ on F_2^n. Choose representatives r_x∈F_2^n for each vertex x∈F_2^n/C, and their canonical Clifford lifts for the induction. An entry of T_i moving x to y=x+e_i corresponds to a stabilizer element whose code label is e_i^{orig}+r_x+r_y. Its phase therefore has imaginary exponent parity ℓ(e_i^{orig})+ℓ(r_x)+ℓ(r_y). A diagonal unitary basis gauge multiplying the x coordinate by i^{ℓ(r_x)} changes that parity by ℓ(r_x)+ℓ(r_y), leaving precisely ℓ(e_i^{orig}). Thus each whole direction operator is either real (all entries ±1 on its permutation support) or purely imaginary (all entries ±i on its support), according as ℓ(e_i^{orig})=0 or 1. These gauges preserve Hermitian involution and pairwise anticommutation. Let I_0,I_1 denote the two direction sets. Both are nonempty: ℓ cannot be the zero functional because Q|C≠0, and cannot be the all-one functional, which vanishes on every even codeword.

Evenness of C makes the parity grading D_x=(-1)^{wt(r_x)} well-defined on X; D is a real diagonal involution with D T_i=−T_i D for every direction. For i∈I_0 retain R_i=T_i, which is real symmetric involutive. For j∈I_1 write T_j=i S_j, with S_j real. The Hermitian property gives S_j^T=−S_j and T_j²=I gives S_j²=−I. Define R_j=D S_j. Since D anticommutes with S_j, its transpose is S_j^T D=−S_j D=D S_j, and its square is −D² S_j²=I. Thus R_j is real symmetric involutive with the same exact directional support.

For i,j both in I_0 the R_i anticommute. For j,k both in I_1, S_j S_k+S_k S_j=0 by the original anticommutation, and D S_j D S_k=−S_j S_k, so these R_j also anticommute. For i∈I_0,j∈I_1, original T_i S_j=−S_j T_i and T_i D=−D T_i give
\[
 R_i R_j=T_iD S_j=-D T_iS_j=D S_jT_i=R_j R_i.
\]
Thus the real direction operators anti-commute within each class and commute between the classes.

Take positive coefficients a_i, b_j so that Σ_{i∈I_0}a_i²=1=Σ_{j∈I_1}b_j² (e.g. the reciprocal square roots of the two class sizes). Define U=Σ_{i∈I_0}a_i R_i and V=Σ_{j∈I_1}b_j R_j. The anticommutation gives U²=V²=I, and the cross commutation gives UV=VU. These are real symmetric commuting involutions, simultaneously orthogonally diagonalizable. Hence A=U+V has eigenvalues in {-2,0,2}. It is a faithful realization of the original cube quotient: each direction has a disjoint support from all others, and every coefficient is nonzero. The parent's real scalar criterion excludes q_R≤2; therefore q_R=3 exactly.

This is the arbitrary unweighted-pattern minimal spectrum, not a claim restricted to signed adjacency equal magnitudes. The direct real witness may use two different directional coefficient magnitudes. When C is doubly even the real q2 signed classification already follows from Zhang2013 Proposition4.1(3); the present statement concerns the remaining even self-orthogonal codes. No claim for non-even codes or non-self-orthogonal codes is made.

Independent director, prior and comb cold HARD complete proof 4,127 B. Focused direct current source screen 15:59 UTC scoped GREEN for exact real q_R=3 on singly-even self-orthogonal code quotients; closest Zhang signed odd dashing, ordinary unweighted folded-cube spectra, and perfect-state-transfer conditions are distinct. Parent native and own full-tree code gates are recorded in its immutable manuscript. No first odd-dashing claim, external peer review or Lean verification.
