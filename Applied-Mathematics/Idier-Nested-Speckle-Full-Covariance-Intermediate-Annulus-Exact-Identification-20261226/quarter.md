# Sharp quarter-Hölder stability of positive cross-Gram completion

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `5566e151065892090a00d352648828054c653a0d4181238a4b26e9a19c6a580f`. General PSD matrix class sharp; convolutional object subclass upper bound only. Ideal deconvolved operator norm, not raw detector/finite samples.

Internally mathematically audited, 2026-12-26. Companion to Idier–Labouesse–Allain–Liu–Bourguignon–Sentenac nested-support full covariance theorem, exact main 17489 bytes SHA256 3fe2d0aa1add8e88d39d17c05b5aa8efa3b28c51bbf4e10d789704265a98d39c. This manuscript replaces its valid, but weaker, one-sixth exponent by a one-quarter exponent and establishes sharpness in the general positive-operator/matrix class. Sharpness is NOT asserted for the convolutional imaging subclass where the object operator is multiplication by a real nonnegative function. Neither raw detector error nor finite-sample inversion or hardware claims are made.

Primary model: Idier et al., On the Superresolution Capacity of Imagers Using Unknown Speckle Illuminations, IEEE TCI 4 (2018), 87–98, DOI 10.1109/TCI.2017.2771729, https://arxiv.org/pdf/1512.06260. Their §IV.A Property 3 and §V.B recover a positive compressed object by a square root, and expressly distinguish exact identifiability from precision in noisy finite data. The main companion exploits the retained full cross block; this note studies its abstract uniform modulus. The classical square-root inequality, Sylvester equation/semigroup representation, and operator majorization/factorization are standard ingredients, not novel. Indexed searches for positive cross-Gram completion Hölder inverse, cross covariance Sylvester, and Idier/Labouesse speckle covariance one-quarter stability found the primary paper and distinct variance-only and generic matrix methods, not an exact matching sharp theorem. This is provisional, not a first-priority claim.

## 1. Abstract theorem

Let ℱ and ℰ be arbitrary real or complex Hilbert spaces. For j=1,2, let B_j be a bounded positive self-adjoint operator on ℱ and A_j:ℱ→ℰ bounded. Assume, for a common L≥0,
    A_j* A_j ≤ L B_j                                          (1)
in operator order. Given the exact data
    F_j=B_j², G_j=B_j A_j*,
set ε=max(||F_1−F_2||,||G_1−G_2||) in operator norm. If 0≤ε≤1, then
    ||A_1−A_2|| ≤ [1+√L(1+√2+√(π/(2e)))] ε^(1/4).          (2)
The numerical constant is not claimed optimal. No uniform lower spectral bound, dimension bound, injectivity, compactness, trace-class or Hilbert–Schmidt assumption is required. The exponent 1/4 is optimal on the general finite-dimensional positive matrix class even when the full Gram A_j A_j*, rather than just its two data blocks, is observed; the witness below uses dimension three and fixed Q,H. No claim of exponent optimality for the scalar object/convolutional subclass is made.

Proof. Write X=B_1−B_2 and E=F_1−F_2, so
    B_1 X+X B_2=E.                                           (3)
Recall ||B_1−B_2||≤√||E||≤√ε. Indeed F_1≤F_2+εI and operator monotonicity of the positive square root give B_1≤√(F_2+ε I)≤B_2+√ε I, the second inequality by scalar spectral calculus for F_2; exchange indices.

By (1) there is a bounded T_j:ℰ→ℱ with
    A_j*=B_j^(1/2) T_j, ||T_j||≤√L.                           (4)
For a self-contained factorization, define T_j* on ran B_j^(1/2) by T_j*(B_j^(1/2)f)=A_j f, which is well-defined and bounded by √L exactly by (1), and extend continuously to its closure and by zero on its orthogonal complement.

Fix η>0 and let P=1_[η,∞)(B_1) and P^⊥=I−P. The key weighted Sylvester bound is
    ||P X B_2^(1/2)|| ≤ √(π/(2e)) ε η^(−1/2).                (5)
To see it, since B_j bounded, differentiate in norm
    −d/dt [e^(−t B_1) P X e^(−t B_2) B_2^(1/2)]
      = e^(−t B_1) P E e^(−t B_2) B_2^(1/2).
The bracket tends to zero in norm as t→∞ because ||e^(−t B_1)P||≤e^(−ηt), while e^(−t B_2) is a contraction and the other factors bounded. Thus integrating gives the equality with P X B_2^(1/2) as the operator-norm integral over t∈[0,∞). For t>0, the integrand norm is ≤ε e^(−ηt) sup_{x≥0} x^(1/2)e^(−tx)= ε e^(−ηt)(2et)^−1/2. This integrable bound, including t near zero, yields (5) using ∫_0^∞ e^(−η t)t^−1/2 dt=√π/√η. No invertibility assumption on B_2.

Now B_1(A_1*−A_2*)=(G_1−G_2)−X A_2*. On ran P, B_1's inverse is bounded by η⁻¹. Equations (4)–(5) therefore imply
    ||P(A_1*−A_2*)||≤ ε/η+√L√(π/(2e)) ε η^(−3/2).
The low-spectrum part is handled without division:
    ||P^⊥ A_1*||²=||P^⊥ A_1* A_1 P^⊥||≤Lη,
    ||P^⊥ A_2*||²≤ L ||P^⊥ B_2 P^⊥||≤L(η+√ε).
The final estimate uses the square-root inequality and P^⊥ B_1 P^⊥≤ηP^⊥. Adding the three bounds, take η=√ε for ε>0. The first high term becomes ε^(1/2)≤ε^(1/4), the second and both low terms are constants times ε^(1/4). For ε=0 let η↓0 in the same bounds, giving equality of A's. This proves (2).

## 2. Sharp finite positive matrix example, with all cross Gram data

Work in R³; H=I_3, Q=diag(1,1,0) is fixed, P=I_3. For 0<s≤1, take real symmetric positive object operators
    R_j(s) = [ s B_j    √s v_j ; √s v_j^T    4 ],
where the displayed B_j, v_j are fixed two-dimensional blocks
    B_1=I_2, v_1=(1,0)^T,
    B_2=[3,-1; -1,3/4], v_2=(3/5,4/5)^T.
Both v_j are unit, B_j positive definite, and B_2−(1/4)I positive definite because leading entry 11/4>0 and determinant 3/8>0. In particular v_j^T B_j^−1 v_j<4. By the Schur complement of s B_j, each R_j is positive definite for s>0. Directly, B_1 v_1=B_2 v_2=(1,0)^T, since 9/5−4/5=1 and −3/5+(3/4)4/5=0.

The uniform norm bound ||R_j(s)||≤tr R_j(s)≤4+15/4<8 follows from positivity. Thus put R'_j=R_j/8 so 0≤R'_j≤I_3. Define A'_j=R'_j Q and compressed B'_j=Q R'_j Q. Then A'_j* A'_j=Q (R'_j)² Q≤Q R'_j Q=B'_j, establishing (1) with L=1. Exact full unreflected covariance is C'_j=A'_j A'_j* = R'_j Q R'_j (since Q²=Q). Its blocks are
    64 C'_j = [ s² B_j²      s^(3/2) B_j v_j ;
                s^(3/2) v_j^T B_j     s ].
The cross and bottom blocks coincide for the two examples. The top difference is precisely s²(B_1²−B_2²), nonzero because their positive square roots differ. Consequently
    ||C'_1−C'_2|| = (s²/64)||B_1²−B_2²||.
On the other hand the bottom-left block of A'_1−A'_2 has norm (√s/8)||v_1−v_2||>0, so ||A'_1−A'_2|| is at least this. For any exponent α>1/4, the ratio of A' difference to covariance difference^(α) is at least a positive constant times s^(1/2−2α)→∞. Hence no uniform input-output Hölder exponent larger than 1/4 is possible even with exact full Gram and fixed Q,H under the general class 0≤R≤I. This is not a nonidentifiability counterexample: each positive s has distinct data, and the premise of the uniqueness theorem is respected.

The data of §1 are themselves bounded compressions of full C'_j: F'_j=Q C'_j Q, G'_j=Q C'_j. Thus this witness also disproves larger exponents for those data. Conversely for any bounded positive R_j≤L I on a Hilbert space, any fixed bounded positive Q, and projection P containing ran Q in its range, A_j=P R_j Q, B_j=Q R_j Q satisfy (1) because Q R_j P R_j Q≤Q R_j² Q≤L Q R_j Q; and F_j=Q C_j Q, G_j=Q C_j for C_j=A_j A_j*. Therefore (2) applies to deconvolved full covariance op-norm error up to fixed Q-dependent scaling. H may be rectangular in finite dimensions; P=H^+H and C=H^+Y(H^+)^* as in the main paper. No uniform bound on H^+ claimed.

## 3. Consequence for the continuous nested-support imaging theorem

Use the main paper's measure-space operators A_j:L²(μ)→L²(D), B_j on L²(μ), with A_j kernel ρhat_j(u−s), B_j kernel ρhat_j(s−s') and finite covariance spectrum concentrated on detector nonzero set D. Let 0≤ρ_j≤L, ∫ρ_j finite. For f∈L²(μ), φ_f(x)=∫exp(2πis·x)f(s) μ(ds) is bounded and
    ||A_j f||²≤∫ |ρ_j φ_f|²≤L∫ρ_j|φ_f|²=L⟨f,B_j f⟩,
by Parseval, proving (1). The full data C_j(u,v)=∫ρhat_j(u−s)conjugate[ρhat_j(v−s)] μ(ds) determine F_j and G_j by restriction to μ×μ and μ×Lebesgue. If δ= sup_{u,v∈D}|C_1−C_2|, then
    ||F_1−F_2||≤μtotal δ,   ||G_1−G_2||≤√(μtotal |D|) δ.
Thus, with D and μ fixed, for sufficiently small δ, (2) gives the improved uniform bound
    ||A_1−A_2|| ≤ C(L,D,μ) δ^(1/4).
No L¹ uniform bound is required in this estimate, just each object's integrability and the common L∞ bound. In the zero spectrum case A=0. If δ up to 1 and a uniform L¹ object bound is also given, the remaining δ range is covered by elementary HS bound as in the main paper. The estimate concerns the already deconvolved covariance kernel on D×D. We do not infer a raw PSF inverse estimate, noisy finite detector estimate, sharp exponent for this specialized Fourier structure, pointwise Fourier stability or actual imaging performance.

This strengthens the main result's stability component without changing its exact identifiable support theorem or claiming a separate source problem. All proofs are dimension-free in the abstract operator upper bound, and sharpness requires only a three-dimensional positive matrix class.
