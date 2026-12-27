# Exact Cholesky Stratonovich–Fisk stationary law: correction to Dunkel–Hänggi Eq.(A7), Eq.(39)

Candidate for independent mathematics and priority audit. Same specified stochastic model as Itô/HK companion, no experimental inference, no claim accepted erratum.

## Primary source exactly verified
J. Dunkel, P. Hänggi, Phys Rev E72, 036106 (2005), DOI10.1103/PhysRevE.72.036106. Direct arXiv https://arxiv.org/pdf/cond-mat/0505532 visually inspected physical p6 Eq23,25a and p15 EqA7; additionally author's actual published journal PDF https://math.mit.edu/~dunkel/Papers/2005DuHa_PRE_RBM2.pdf physical pp4–5 Eq23,25,38–39 and p10 EqA7 (same formulas, directly read). Eq23 explicitly writes A=L^T L as lower matrix times upper matrix L; Eq25a explicitly displays L^-1 as UPPER triangular with positive diagonal, Eq28 uses L^-1 times independent noise vector. Therefore no ambiguity of abstract Cholesky convention: the claimed SQRT factor S=L^-1 has S S^T=A^-1 with S upper triangular. Eq38, App EqA6 explicit contraction C_i=Σ_{k,j}(L^-1)_{ik} ∂_{p_j}(L^-1)^T_{kj}=Σ_{k,j} S_{ik}∂_{p_j}S_{jk}. EqA7 asserts C_i=3p_i/(2γ m²c²), used to obtain Eq39 stationary density γ^-3/2 exp(−χγ). We demonstrate exact contradiction for that literal upper factor, derive the true invariant density. All source wording is mathematical, not claims about real microscopic baths. Author's 2009 review arXiv0812.1996 treats general state-dependent stochastic conversion; no novelty claimed for the known generic fact that a Stratonovich law depends on factorization. Search of exact source ID and Cholesky/Stratonovich stationary anisotropy/erratum found source, later general review, unrelated 2006 separate publication erratum, no matching formula/correction. Priority provisional; no claim accepted erratum.

## Theorem
Use q=p/(mc), γ=sqrt(1+|q|²), χ=νm²c²/D, dimensionless time t=ν physical time. Let B=(I+qq^T)/γ. Fix d≥1 and let S(q) upper triangular with positive diagonal and S S^T=B (exact generalized orientation of source Eq25). Consider literal Stratonovich–Fisk SDE
   dq=−q dt+sqrt(2/χ) S(q) ∘dW.
For any χ>0, its unique invariant probability density with respect to Lebesgue is
   π(q)=Z^-1 exp(−χγ) R1^-1/4 ∏_{k=2}^d R_k^-1/2,                    (1)
where R_i=1+Σ_{k=i}^d q_k², R_{d+1}=1, R1=γ². It is reversible. For d≥2, this law is anisotropic, not the radial γ^-d/2 exp(−χγ) predicted by source 3D analysis; for d=1 both coincide. In particular actual d=3 Eq39 radial density is not invariant for the stated upper Cholesky midpoint SDE. No claim about arbitrary square root S, no general SF diffusion asymptotic, and no changes to exact Itô and source transport-HK currents.

## Exact upper factor
Define U upper triangular by
   U_ii=sqrt(R_i/R_{i+1}),
   U_ij=q_i q_j /sqrt(R_j R_{j+1}), i<j,  U_ij=0, i>j.
Then UU^T=I+qq^T. For i<j, the (i,j) entry is
   q_i q_j/R_{j+1} + Σ_{k>j} q_i q_j q_k²/(R_k R_{k+1})
   = q_i q_j [1/R_{j+1}+Σ_{k>j}(1/R_{k+1}−1/R_k)]
   =q_i q_j.
Diagonal is R_i/R_{i+1}+Σ_{k>i}q_i² q_k²/(R_k R_{k+1})=1+q_i² similarly. Unique upper positive diagonal factor of B (reverse triangular Cholesky) is thus S=γ^-1/2 U, exactly source L^-1. No reliance on numerical symbolic expansion; all formulas are smooth globally and exact.

## Exact correction term
Work in q units so physical ∂_p=(mc)^−1 ∂_q. Let C_i=Σ_k S_{ik} Σ_j ∂_{q_j} S_{jk}. For each column k of U, nonzero terms j≤k each contribute q_k/sqrt(R_k R_{k+1}): for j<k derivative of q_j factor and R_k independent of q_j, for j=k direct derivative U_kk. Therefore Σ_j∂_j U_{jk}=k q_k/sqrt(R_k R_{k+1}). Product rule on S gives 
   C_i=γ^-1 (U div U^T)_i − (1/2)γ^-3 (UU^T q)_i
      =γ^-1 (U div U^T)_i−q_i/(2γ).
Here UU^T q=γ²q. The remaining sum
   (U div U^T)_i
    =q_i [ i/R_{i+1}+Σ_{k=i+1}^d k q_k²/(R_k R_{k+1}) ]
    =q_i [ d−Σ_{k=i+1}^d R_k^-1 ],
by telescoping q_k²=R_k−R_{k+1}. Thus
   C_i=(q_i/γ)[d−1/2−Σ_{k=i+1}^d R_k^-1].                            (2)
At d=3, q=(r,0,0), r>0, C_1=r/(2γ) whereas EqA7 is 3r/(2γ) in q units. This contradiction also follows immediately from S upper triangular: S along that axis is diag(√γ,1/√γ,1/√γ), C1=S11∂1 S11 (first column only row1 and other row1 entries vanish at axis), equal r/(2γ). This direct one-axis check is independent of telescoping derivation. In p units the actual term is p_1/(2γ m²c²), not 3p_1/(2γm²c²). 

## Actual stationary law and uniqueness
The literal source Eq38 in these units is
   j_i(q)=−q_i F−χ^-1 [ C_i F+(B∇F)_i ].
It also follows from ordinary midpoint-to-Itô conversion: backward drift b_i=−q_i+χ^-1Σ_{j,k} S_{jk} ∂_j S_{ik}. Since div B=C+Σ S_{jk}∂_j S_{ik}, b=−q+(div B−C)/χ. Thus the zero-current equation is B∇log F=−χq−C. As B∇γ=q, need B^-1 C.
Write c_i=d−1/2−Σ_{k>i} 1/R_k, so C_i=q_i c_i/γ. Since B^-1=γ(I−qq^T/γ²),
   (B^-1 C)_i=q_i[c_i−γ^-2Σ_j q_j² c_j].
Compute Σ_j q_j² c_j:
   =(d−1/2)(R1−1)−Σ_{k=2}^d R_k^-1 Σ_{j<k}q_j²
   =(d−1/2)(R1−1)−Σ_{k=2}^d (R1−R_k)/R_k
   =R1[(d−1/2)−Σ_{k=2}^d R_k^-1]−1/2.
Therefore
   (B^-1 C)_i=q_i[(2R1)^−1+Σ_{k=2}^i R_k^-1]
             = ∂_i[(1/4)log R1+(1/2)Σ_{k=2}^d log R_k].
Integrating yields (1), exactly zero current globally. Z finite and strictly positive because each factor R_k≥1 and exp(−χγ) exponentially integrable. Reversibility follows by writing generator χ^-1 π^-1 div(π B∇). 
For uniqueness and invariance: coefficients S smooth and local ellipticity strict at every finite q. Exact b from (2) and div B=dq/γ simplifies b_i=−q_i+(q_i/(χγ))[1/2+Σ_{k>i}R_k^-1]. Thus |b|≤|q|+Cχ,d; diffusion covariance grows at most C(1+|q|). Standard Lyapunov bound on L(1+|q|²)≤C(1+|q|²) and local SDE uniqueness imply conservative nonexplosive solution. Smooth positive finite π with zero current determines symmetric closed diffusion form conservative by this nonexplosion; equivalently integration by parts and approximation of compact supports give π invariant for transition semigroup. For rigor, reversible form process agrees with unique local diffusion (same coefficients on compact balls), hence conservative and invariant on entire space. Smooth locally strictly elliptic coefficient yields positive transition probabilities between open sets by killed-ball heat kernel (within connected ball containing start and target), and strong Feller by local parabolic smoothing/localization using Lyapunov nonexplosion uniform on compact initial points. Standard irreducible strong-Feller uniqueness of invariant probability measure (or positivity of transition density and ergodic decomposition). Thus no other stationary probability density, including any with nonzero current.

For equal radii r>0 along q=r e_1 and q=r e_d, density proportional prefactors are γ^-1/2 and γ^[-1/2−(d−1)], respectively, distinct for d≥2. In d=3 exponents −1/2 and −5/2, whereas printed source radial exponent −3/2. Thus not only does its proposed zero-current calculation fail; the unique invariant stationary density differs. d=1 Eq1 has γ^-1/2 exactly source single-dimensional exponent and no contradiction. Reversing coordinate order reverses hierarchy of R_i, illustrating factor dependence; we do not claim generic Stratonovich factors have this stationary density.

This solves the exact stationary distribution of the literal source midpoint SDE and corrects actual displayed EqA7/Eq39 in both inspected preprint and author-posted journal PDF. Itô and source-defined transport HK depend on tensor B directly, unaffected. No unverified SF spatial diffusion theorem or physical claim.
