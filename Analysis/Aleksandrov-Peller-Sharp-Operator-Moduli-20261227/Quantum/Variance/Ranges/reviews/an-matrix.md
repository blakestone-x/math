# Adversarial review of the matrix-target threshold

I examined va-mat-lower.tex (a14fa9ad), va-mat-extension.tex (24887a64), and the consolidated Ranges/matrix-sharp.tex (d2fe7ecf). The negative sign of B is essential. I find no gap in these versions. The result concerns scalar centers of the full matricial range for complex Hermitian systems with m≥3, d≥2. The examples also give a lower bound for a statement demanding the contraction-to-isometry lifting of the specific straight segment in all dimensions. They do not by themselves prove sharpness when the endpoint has prescribed repeated blocks, nor for m=2.

## Independent reconstruction

* The upper bound in lower.tex, lines 101–125, works with r=m. In its notation XH−M=Z satisfies Z*Z+M*Z+Z*M=(1−t)I. Conjugating equality of the image readings by H gives Z*P*A_iQ+Q*A_iPZ=0. Thus the correction adds no cross term, and P*A_iP=0. This takes an arbitrary endpoint Q and leaves no rank deficiency restriction on the target.
* Matrix-sharp lines 30–73. The two candidate expressions for K are exactly (m+1)h + m−d and (m+1)h+floor((m−1)/2). If m≤2d−1, s=q=m−d and h+s=m−1. If m≥2d−1, s=h, q=floor((m−1)/2) and m−1−2q is 0 or 1. Each w_j is used exactly as a pair of real tests. This includes q=0 and the common boundary m=2d−1. The block Gram matrix of [P,Q] is strictly positive since the norm squared of the prescribed off-diagonal is (1−2c²)/(2−2c²)<1. Thus an invertible basis realizing the prescribed congruences exists.
* Lines 75–87. In column e_j the non-final terms of ΣF_i C_i give f_{j+}+i f_{j−}=μUe_j+E_m e_j. In column v they give precisely f_m. Subtracting F_m gives M. The signs in both assignments matter.
* Lines 89–109. Write b=a/h+2. Pairing the last reading and subtracting the restricted D-trace gives
  \[
   (b-2)\|R_{SS}\|_F^2+(a-c^{-2})\|R_{vS}\|^2+
     b\|R_{Sv}\|^2+a|\rho|^2.
  \]
  Each occupied j contributes \(-2a\Re(R_{jj}\bar\rho)/h\), and the extra cross term occurs only for unpaired j. Direct multiplication of the off-diagonal 2×2 Pauli matrices gives the indicated sign reversal. For singles the determinant after dividing by a is \((1-c^2)(1/h+2c^4)-1/h^2\), strictly positive for small c when h≥2. For h=1 the slot is always paired in the stated range. The coercive constant need only depend on m,d. In particular ΣTr B_i C_i=2h, which fixes the constant in the ensuing trace identity.
* Lines 111–135. An arbitrary isometry T has a unique basis decomposition PA+QB. If B has nonzero kernel, negative definiteness of t(B'_m−W) fails by compression to a vector there. Thus J=√t B^{-1} and Y=AB^{-1} are valid. Multiplying the compression on the two sides by J* and J, cancelling the leading t, and then conjugating by H^{-1}, gives the claimed equations, including the unscaled Ω. The normalization uses \(R^*DR=H^{-1}J^*JH^{-1}\). Pairing gives
  \[
  \sum\mathrm{Tr}(R^*B_iR C_i)-2h+\mathrm{Tr}\Omega=
     2\Re\mathrm{Tr}(M^* Z),\qquad
  \mathrm{Tr}(R^*DR)_{SS}-2h=\|Z_S\|^2_F+
   2\Re\mathrm{Tr}(M^*Z)-2hc^2 .
  \]
  In particular the Ω term has the favorable sign even for unbounded W. No estimate on J^{-1} is needed. These computations specialize to both short drafts with L=1.
* Lines 137–151. The expansion with X=R−ρI has remainder at most \(C a(2|\rho|\|X\|+\|X\|^2)+\|\Omega\|\), of the asserted order since X=O(c³). In f_m*y the minus sign in f_m becomes a plus on conjugation. The coefficient of θ is −a/h per coordinate, whether or not it is paired. The multiplier 2 in the vv equation is crucial. One may get the bound directly by dividing \(\big||\rho|^2-1\big|\le Cc^3(1+|\rho|)\) by \(1+|\rho|\). Thus \(\big||\rho|-1\big|\le Cc^3\). This requires neither an a priori upper bound on ρ nor division by ρ.
* Lines 153–167. First \(\|y\|^2=1+O(c)\), so \(Z_S^*y=O(c)\) and the mixed normalization implies \(U^*y=O(c)\). The compressions imply \((E_i/r)^*y=O(c)\) and \(\Re[(f_i/r)^*y]=O(c)\). For the j− label this bounds the real part, while the j+ label reads \(\Re(iw_j^*y)+O(c)\), giving the imaginary part. In the spare pairs the sign is reversed with the same conclusion. All fixed orthogonal blocks of y tend to zero. The contradiction is uniform in W.
* Lines 168–216. Taking a convergent subsequence before the kernel argument is legitimate by compactness of the larger Stiefel manifold. The limiting ℓ by (d+ℓ) matrix Z has nullity at least d. On its kernel the last limiting equation forces the last ℓ coordinates to vanish. Equality of the kernels follows, so Z_1 is invertible in the limit. The mixed blocks give \((X_i)_0^* Z_1\to0\) at every i, whence \(X_0\to0\) by completeness of the m inclusions. Consequently T_0 has isometric limit. At finite L, V need not be an isometry. It kills Z exactly and tends to inclusion, so TV has the requisite isometric limit. The unscaled last equation bounds \(L\|Z_1^{-1}Z_0\|^2\) as asserted, allowing a positive correction in the limit. This is why exclusion of all W≥0 at the base matters. K+mℓ is the desired threshold minus one at every enlargement from d=m, and smaller zero frames give the remaining lower bounds.

## Checks and scope

As an auxiliary falsification attempt I tested all 152 pairs 3≤m≤18, 2≤d≤m, with ten Gaussian-integer matrices per pair, entries having independent integer parts in [−5,5] (NumPy default_rng seed 1165). For the trace identity I used c=1/3 and multiplied B and D by 2h to remove denominators. For the linear identities I replaced μ by 1 on both sides since that scalar is free there. All 1,520 trace identities, the nonnegativity test, the capacity count, the linear identity and the coefficient −a in the mixed equation passed, including single-only, paired-only, mixed and both spare parity cases. The algebra above is the proof.

No substantive correction required. Optional wording changes are to specify explicitly that an absent E_{j−} in f_m contributes zero, and to use parentheses in \(\Re[(f_i/r)^*y]\). At m=d=2 the normalized determinant is in fact negative for small c. Weakening the positive-definiteness claim to a limit semidefinite claim would not resolve that case.
