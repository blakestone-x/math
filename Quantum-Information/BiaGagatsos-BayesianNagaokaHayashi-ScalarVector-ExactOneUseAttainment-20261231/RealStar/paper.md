# Exact Bayesian Nagaoka–Hayashi attainability for real star moments without isotropy

Companion to the baseline *Exact Bayesian Nagaoka–Hayashi attainability for scalar–vector moment systems*, SHA256 39c7ae095aaf8161d11d33a7a421505e056c4cd7189ba578985e4d111dccffd5. It removes the full rotational symmetry assumption when the scalar sector has dimension one and the moment data have a real form. The resulting theorem covers a fixed Bell probe in a depolarized SU(2) rotation experiment under arbitrary inversion-symmetric priors and constant positive-definite quadratic weights. It does not claim global probe optimality under anisotropic priors, nor a general NH-attainment theorem.

## 1. Exact class and result

Let ρ(θ) be density operators on H=C|0⟩⊕C^m, with a prior on n real parameters of finite second moments, n,m≥1. Use the Euclidean loss ||hatθ−θ||² (without a factor 1/n in this companion). We use the baseline notation Γ₀=Eρ, Γ_i=Eθ_iρ, P=E||θ||². Suppose in one fixed orthonormal basis the moments have the form

  Γ₀=diag(a,B),   Γ_i=[[0,c_iᵀ],[c_i,0]],

where a≥0, B is real symmetric PSD, a+Tr B=1, and each c_i∈R^m. Let C be the real n×m matrix whose rows are c_iᵀ. There is no isotropy assumption on B,C or on the prior.

**Theorem.** The exact physical risk and the Bayesian NH lower bound coincide and equal

  P + min_(X∈R^(n×m)) [ a||X||_F² + ||XB^(1/2)||_*² −4 Tr(CᵀX) ],       (1)

where ||·||_F is the Frobenius norm and ||·||_* is the nuclear norm (sum of singular values). The minimum is attained and gives an explicit finite real rank-one POVM, with at most 2m nonzero effects on the full support when a>0 and m is the supported vector dimension. Zero first moments admit the trivial zero report. If the prior is supported on a closed convex reporting region, the resulting optimal reports are in that region.

If a=0 or B has a kernel, first compress to the support of Γ₀ as in baseline §1; C vanishes on all missing sectors since ρ(θ) annihilates ker Γ₀ almost surely. If the scalar support is absent or vector support zero there is nothing to estimate beyond the prior mean zero, and the optimal risk is P. Thus assume for the proof a>0 and B positive definite, unless C=0 handled trivially. A positive weight matrix W in place of the Euclidean loss is accommodated by changing parameter and report coordinates by W^(1/2), which transforms the rows c_i linearly and preserves the real star form; one may use the corresponding positive-weight subspace for a semidefinite weight.

## 2. NH lower bound via a partial-transpose witness

Use the baseline NH block definition: Hermitian X_i, Hermitian symmetric L_ij=L_ji, block matrix [[L,X_column],[X_column†,I]]≥0 and objective

  P+Σ_i Tr(Γ₀ L_ii)−2Σ_i Tr(Γ_i X_i).                       (2)

Conjugation by the unitary J=diag(1,−I_m) negates the Γ_i and fixes Γ₀. On SDP variables send X_i to −JX_iJ and L_ij to JL_ijJ; this preserves (2) and feasibility since it is conjugation of the augmented block by diag(−I_n⊗J,J). Average with this transform to make X_i scalar–vector offdiagonal and L_ij block diagonal. Entrywise complex conjugation in the chosen real basis also preserves the objective (the traces in (2) are real), block positivity and index symmetry. Averaging makes all variables real. This needs no symmetry of the full state family.

Therefore at no change in the objective we may write

  X_i=[[0,x_iᵀ],[x_i,0]],  L_ij=diag(α_ij,T_ij),

with x_i∈R^m, α a real symmetric n×n matrix, and T_ij=T_ji real symmetric m×m blocks. Put X the n×m matrix of rows x_iᵀ; distinguish this from the column of operators in (2). By Schur complementation on the identity bottom block, the scalar sector gives α≥XXᵀ. The vector sector gives

  T ≥ |w⟩⟨w|,   w=Σ_i |i⟩⊗x_i ∈ R^n⊗R^m.

In addition T equals its transpose on the first (external-coordinate) tensor factor, written T^τ=T: indeed this operation merely sends block (i,j) to (j,i), which leaves it unchanged. Define

  T̃=(I_n⊗B^(1/2))T(I_n⊗B^(1/2)),
  w̃=(I_n⊗B^(1/2))w.

Then T̃≥|w̃⟩⟨w̃|≥0 and T̃^τ=T̃, because external partial transposition commutes with congruence on the second factor. Its trace is Σ_i Tr(B T_ii).

Take an ordinary real singular value decomposition of the n×m matrix XB^(1/2). Equivalently, w̃=Σ_l d_l u_l⊗v_l with d_l>0 and orthonormal real vectors u_l and v_l. Let Ω=Σ_l u_l⊗v_l. The partial transpose of |Ω⟩⟨Ω| on the first factor is the swap between paired Schmidt directions on span{u_l}⊗span{v_l}, extended by zero on its orthogonal complement. Explicitly it sends u_i⊗v_j to u_j⊗v_i, so has eigenvalues ±1 on that subspace and 0 outside; in particular (|Ω⟩⟨Ω|)^τ ≤ I. Consequently

  ||XB^(1/2)||_*²
    = |⟨Ω,w̃⟩|²
    ≤ ⟨Ω,T̃ Ω⟩
    = Tr[T̃ (|Ω⟩⟨Ω|)^τ]
    ≤ Tr T̃.

The middle equality uses T̃^τ=T̃ and the self-adjointness of partial transposition for the trace pairing; the final inequality uses T̃≥0, so it does not require commutation with the swap. When X=0 the bound is immediate without a nonzero Ω.

Thus the quadratic parts of (2) obey a Tr α≥a||X||_F² and Σ Tr B T_ii≥||XB^(1/2)||_*². The first moment benefit is exactly 4Σ_i c_iᵀ x_i=4 Tr(CᵀX), giving (1) as an NH lower bound. We prove it is a physical value for every X, so no assumption about converting arbitrary NH pseudo-moments to a true measurement is needed.

## 3. Exact physical realization for every real X

Fix a nonzero X. Put H=XᵀX≥0 and introduce the positive semidefinite real symmetric matrix

  K=B^(−1/2) (B^(1/2) H B^(1/2))^(1/2) B^(−1/2).

It satisfies K B K=H exactly. Let v_j be an orthonormal real eigenbasis of K with eigenvalues k_j≥0. Write

  p_j=v_jᵀH v_j=||X v_j||²,  b_j=v_jᵀ B v_j>0.

Then p_j=k_j² b_j, and

  F = Σ_j sqrt(p_j b_j) = Σ_j k_j b_j = Tr(K B)
    = Tr[(B^(1/2) H B^(1/2))^(1/2)] = ||XB^(1/2)||_* > 0.       (3)

This diagonal-measurement identity is the classical Fuchs–Caves root-fidelity construction (C. A. Fuchs and C. M. Caves, *Mathematical Techniques for Quantum Communication Theory*, arXiv:quant-ph/9604001, §II); we give it explicitly here and do not claim it new. The new application is its combination with the NH external-partial-transpose witness and the following paired measurement.

Choose scalar amplitudes s_j≥0 by s_j²=sqrt(p_j b_j)/F. They sum in square to 1, and s_j=0 exactly when X v_j=0 since b_j>0. For each s_j>0, take two rank-one effects and reports

  M_{j,±} = (1/2)|s_j 0 ± v_j⟩⟨s_j 0 ± v_j|,
  t_{j,±} = ± X v_j/s_j.

For each s_j=0 use just the vector effect |v_j⟩⟨v_j| with zero report. Here the vector v_j lies in the C^m sector and is orthogonal to |0⟩. The effects are positive; each paired sum is s_j²|0⟩⟨0|+|v_j⟩⟨v_j|. Summing all pairs and zero-weight effects gives I_H, by orthonormality and Σs_j²=1, so this is a genuine finite POVM. Counting gives at most 2m effects.

For each positive-weight pair the first moment of coordinate i is

  (Xv_j)_i ( |0⟩⟨v_j|+|v_j⟩⟨0| ).

Summing gives exactly X_i=[[0,x_iᵀ],[x_i,0]] since the omitted j satisfy Xv_j=0. The sum of second diagonal moments has scalar contribution Σ_j ||Xv_j||²=||X||_F² and vector contribution Σ_(s_j>0) (p_j/s_j²)|v_j⟩⟨v_j|. Thus the quadratic cost in (2) is

  a||X||_F² + Σ_(s_j>0) p_j b_j/s_j²
   = a||X||_F² + F Σ_j sqrt(p_j b_j)
   = a||X||_F² + ||XB^(1/2)||_*².

The first moment benefit is exactly 4 Tr(CᵀX). This produces the cost on the right of (1) for every nonzero X. For X=0 take the zero report, which has risk P. The reduced objective in (1) is continuous and coercive since a>0 and the linear term is bounded by 4||C||_F||X||_F, so a minimizer exists. By the prior lower bound this finite physical measurement achieves the NH minimum exactly. The baseline posterior-mean argument applies: on any outcome of positive probability, an optimal report must be the posterior mean, else replacing it strictly improves the unrestricted physical optimum. Thus closed convex reporting constraints containing the prior are automatically respected. QED.

## 4. Fixed Bell probe with arbitrary inversion-symmetric rotation priors

Retain Bia–Gagatsos's channel U_θ=exp(−iθ·σ) followed by known depolarization strength λ. For a Bell input, in the rephased real basis of the baseline, the normalized Choi state is

  ρ(θ)=(1−λ)|v(θ)⟩⟨v(θ)|+λ I₄/4,
  v(θ)=cos||θ|| |0⟩ + (sin||θ||/||θ||) Σ_i θ_i|i⟩,

with the continuous convention at zero. If the prior law is invariant under θ→−θ (not assumed rotationally invariant), the cross-block term in Γ₀ vanishes by oddness, while the diagonal terms of each Γ_i vanish for the same reason. The remaining first moment cross term is real. In the star theorem take m=n=3 and

  a=(1−λ)E cos² r+λ/4,
  B=(1−λ)E[sin² r n̂ n̂ᵀ]+λ I₃/4,
  C_{ij}=(1−λ)E[θ_i cos r sin r n̂_j],

where r=||θ|| and the r=0 expression has its continuous limiting value. These satisfy the theorem for any inversion-symmetric prior of finite second moment. Any constant real positive-definite quadratic weight W is handled by whitening the coordinate loss as in §1: replace C by W^(1/2)C, P by E θᵀWθ and transform the reports back by W^(-1/2). The exact fixed-Bell Bayesian NH bound is attained by a real POVM of at most six nonzero effects in the case of a full support.

The optimized-over-all-probes result in the baseline rests on full radial symmetry and is not asserted here for anisotropic priors. Similarly this theorem does not apply freely to multiple channel calls or complex/non-star moment operators.

## 5. Prior scope

Suzuki's arXiv:2302.14223 Bayesian NH relaxation, Bia–Gagatsos arXiv:2607.15398v2 numerical near-attainment for rotational models, and Fuchs–Caves quant-ph/9604001 §II root-fidelity measurement construction are explicitly credited. Exact source and own repository checks and WRS register searches preceding the baseline found no exact scalar–vector attainment theorem; additional scoped searches for star/arrowhead/nuclear-norm Bayesian NH returned no exact real-star theorem. The general fixed-weight gap (Qihang Wang, Zenodo DOI 10.5281/zenodo.23489570) and weighted qutrit gap (He WRS-P004000-v1) show that the present class limitation is essential. The recent Zhao–Yamagata–Suzuki work arXiv:2607.07031 treats attainable Bayesian Gill–Massar bounds for qubit state models, a different bound/class; no generic first qubit attainment claim is made.
