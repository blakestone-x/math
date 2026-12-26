import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Data.Real.StarOrdered
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Stochastic
import Mathlib.Tactic
open Matrix
open scoped BigOperators
set_option linter.unusedSectionVars false
namespace DLAResolvent
variable {V : Type*} [Fintype V] [DecidableEq V]
noncomputable def principal (R : Matrix V V ℝ) (A : Finset V) :
    Matrix A A ℝ := R.submatrix Subtype.val Subtype.val
noncomputable def zeroExtend (A : Finset V) (q : A → ℝ) (i : V) : ℝ :=
  if h : i ∈ A then q ⟨i,h⟩ else 0

theorem principal_mulVec (R : Matrix V V ℝ) (A : Finset V) (q : A → ℝ) (i : A) :
    (R *ᵥ zeroExtend A q) i = (principal R A *ᵥ q) i := by
  simp only [Matrix.mulVec, dotProduct, principal, Matrix.submatrix_apply]
  rw [← Finset.sum_subset (Finset.subset_univ A) (f:=fun j => R (i:V) j * zeroExtend A q j) (by intro j _ hj; simp [zeroExtend,hj])]
  rw [Finset.sum_subtype (F:=inferInstanceAs (Fintype A)) A (fun _ => Iff.rfl)]
  simp [zeroExtend]

theorem zeroExtend_restrict (A : Finset V) (q : V → ℝ) (hq : ∀ i, i ∉ A → q i = 0) :
    zeroExtend A (fun i => q i) = q := by
  funext i
  by_cases hi : i ∈ A
  · simp [zeroExtend,hi]
  · simp [zeroExtend,hi,hq i hi]

theorem zeroExtend_sum (A : Finset V) (q : A → ℝ) :
    (∑ i, zeroExtend A q i) = ∑ i : A, q i := by
  classical
  rw [← Finset.sum_subset (Finset.subset_univ A) (f:=zeroExtend A q) (by intro j _ hj; simp [zeroExtend,hj])]
  rw [Finset.sum_subtype (F:=inferInstanceAs (Fintype A)) A (fun _ => Iff.rfl)]
  simp [zeroExtend]

theorem finite_hit_resolvent (M : Matrix V V ℝ) (hM : M.PosSemidef)
    (hrow : M *ᵥ (1 : V → ℝ) = 0) (A : Finset V) (g : V → ℝ)
    (hgA : ∀ i ∈ A, g i = 1)
    (hgB : ∀ i ∉ A, ((1+M) *ᵥ g) i = 0) :
    let R := (1+M)⁻¹
    (∑ i, g i) = ∑ i : A, ((principal R A)⁻¹ *ᵥ (1 : A → ℝ)) i := by
  classical
  let H : Matrix V V ℝ := 1+M
  let R := H⁻¹
  have hH : H.PosDef := Matrix.PosDef.one.add_posSemidef hM
  have hR : R.PosDef := hH.inv
  have hHI : IsUnit H.det := (Matrix.isUnit_iff_isUnit_det _).mp hH.isUnit
  have hRA : (principal R A).PosDef := hR.submatrix Subtype.val_injective
  have hRAI : IsUnit (principal R A).det := (Matrix.isUnit_iff_isUnit_det _).mp hRA.isUnit
  let q := H *ᵥ g
  have hrq : R *ᵥ q = g := by
    change H⁻¹ *ᵥ (H *ᵥ g) = g
    rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul H hHI, Matrix.one_mulVec]
  have hqz : zeroExtend A (fun i => q i) = q := zeroExtend_restrict A q hgB
  have hsub : principal R A *ᵥ (fun i => q i) = 1 := by
    funext i
    rw [← principal_mulVec, hqz, hrq]
    exact hgA i i.2
  have hqin : (principal R A)⁻¹ *ᵥ (1 : A → ℝ) = fun i : A => q i := by
    rw [←hsub, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hRAI, Matrix.one_mulVec]
  have hHrow : H *ᵥ (1 : V → ℝ) = 1 := by
    simp [H, Matrix.add_mulVec, hrow]
  have hRrow : R *ᵥ (1 : V → ℝ) = 1 := by
    calc
      _ = R *ᵥ (H *ᵥ (1 : V → ℝ)) := by rw [hHrow]
      _ = 1 := by rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul H hHI, Matrix.one_mulVec]
  have hRcol : (1 : V → ℝ) ᵥ* R = 1 := by
    have ht : Rᵀ = R := by ext i j; simpa using hR.isHermitian.apply i j
    rw [← Matrix.mulVec_transpose, ht, hRrow]
  have hsum : (∑ i, g i) = ∑ i, q i := by
    calc
      _ = (1 : V → ℝ) ⬝ᵥ g := by simp [dotProduct]
      _ = (1 : V → ℝ) ⬝ᵥ (R *ᵥ q) := by rw [hrq]
      _ = ((1 : V → ℝ) ᵥ* R) ⬝ᵥ q := Matrix.dotProduct_mulVec _ _ _
      _ = _ := by simp [hRcol, dotProduct]
  change (∑ i, g i) = _
  rw [hsum, ← hqz, zeroExtend_sum, hqin]


theorem finite_dirichlet_unique (M : Matrix V V ℝ) (hM : M.PosSemidef) (A : Finset V) :
    ∃! g : V → ℝ, (∀ i ∈ A, g i = 1) ∧ (∀ i ∉ A, ((1+M) *ᵥ g) i = 0) := by
  classical
  let H : Matrix V V ℝ := 1+M
  let R := H⁻¹
  have hH : H.PosDef := Matrix.PosDef.one.add_posSemidef hM
  have hR : R.PosDef := hH.inv
  have hHI : IsUnit H.det := (Matrix.isUnit_iff_isUnit_det _).mp hH.isUnit
  have hRA : (principal R A).PosDef := hR.submatrix Subtype.val_injective
  have hRAI : IsUnit (principal R A).det := (Matrix.isUnit_iff_isUnit_det _).mp hRA.isUnit
  let q := (principal R A)⁻¹ *ᵥ (1 : A → ℝ)
  let g := R *ᵥ zeroExtend A q
  have hsub : principal R A *ᵥ q = 1 := by
    change principal R A *ᵥ ((principal R A)⁻¹ *ᵥ _) = 1
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hRAI, Matrix.one_mulVec]
  have hHg : H *ᵥ g = zeroExtend A q := by
    change H *ᵥ (H⁻¹ *ᵥ zeroExtend A q) = _
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hHI, Matrix.one_mulVec]
  refine ⟨g, ⟨?_,?_⟩, ?_⟩
  · intro i hi
    change (R *ᵥ zeroExtend A q) (⟨i,hi⟩ : A) = 1
    rw [principal_mulVec, hsub]
    rfl
  · intro i hi
    change (H *ᵥ g) i = 0
    rw [hHg]
    simp [zeroExtend,hi]
  · intro f hf
    let qf := H *ᵥ f
    have hRf : R *ᵥ qf = f := by
      change H⁻¹ *ᵥ (H *ᵥ f) = f
      rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hHI, Matrix.one_mulVec]
    have hqz : zeroExtend A (fun i => qf i) = qf := zeroExtend_restrict A qf hf.2
    have hsubf : principal R A *ᵥ (fun i => qf i) = 1 := by
      funext i
      rw [← principal_mulVec,hqz,hRf]
      exact hf.1 i i.2
    have hqin : q = fun i : A => qf i := by
      change (principal R A)⁻¹ *ᵥ 1 = _
      rw [←hsubf, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hRAI, Matrix.one_mulVec]
    change f = R *ᵥ zeroExtend A q
    rw [hqin,hqz,hRf]

/-- The exact second-order projected resolvent identity without a smallness
assumption on the perturbation matrix. Left and right inverses are on P. -/
theorem projected_expansion
    (s : ℝ) (hs : s ≠ 0) (P Q R : Matrix V V ℝ)
    (hleft : (s • P - Q)*R = P)
    (hright : R*(s • P - Q) = P)
    (hPR : P*R = R) (hRP : R*P = R) (hQP : Q*P=Q) :
    R = s⁻¹ • P + (s^2)⁻¹ • Q + (s^2)⁻¹ • (Q*R*Q) := by
  have h1 : s • R = P + Q*R := by
    rw [Matrix.sub_mul, Matrix.smul_mul, hPR] at hleft
    exact sub_eq_iff_eq_add.mp hleft
  have h2 : s • (Q*R) = Q + Q*R*Q := by
    rw [Matrix.mul_sub, Matrix.mul_smul, hRP] at hright
    have h := congrArg (fun X => Q*X) hright
    change Q*(s • R - R*Q) = Q*P at h
    rw [Matrix.mul_sub, Matrix.mul_smul, ← Matrix.mul_assoc, hQP] at h
    exact sub_eq_iff_eq_add.mp h
  ext i j
  have h1' := congrFun (congrFun h1 i) j
  have h2' := congrFun (congrFun h2 i) j
  simp only [Matrix.smul_apply, Matrix.add_apply, smul_eq_mul] at h1' h2' ⊢
  field_simp
  linear_combination s * h1' + h2'


noncomputable def uniformJ : Matrix V V ℝ := fun _ _ => (Fintype.card V : ℝ)⁻¹

theorem uniformJ_idempotent [Nonempty V] : uniformJ * uniformJ = (uniformJ : Matrix V V ℝ) := by
  have h : (Fintype.card V : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  ext i j
  simp [uniformJ,Matrix.mul_apply,Finset.sum_const]

theorem mul_uniformJ (H : Matrix V V ℝ) (hrow : H *ᵥ (1 : V → ℝ) = 1) :
    H*uniformJ = uniformJ := by
  ext i j
  have h := congrFun hrow i
  simp [Matrix.mulVec,dotProduct] at h
  simp [uniformJ,Matrix.mul_apply,← Finset.sum_mul,h]

theorem uniformJ_mul (H : Matrix V V ℝ) (hcol : (1 : V → ℝ) ᵥ* H = 1) :
    uniformJ*H = uniformJ := by
  ext i j
  have h := congrFun hcol j
  simp [Matrix.vecMul,dotProduct] at h
  simp [uniformJ,Matrix.mul_apply,← Finset.mul_sum,h]

theorem actual_resolvent_expansion [Nonempty V] (H : Matrix V V ℝ) (hH : H.PosDef)
    (hrow : H *ᵥ (1 : V → ℝ) = 1)
    (s : ℝ) (hs : s ≠ 0) :
    let J : Matrix V V ℝ := uniformJ
    let P := 1-J
    let Q := s • P - H + J
    let R₀ := H⁻¹-J
    R₀ = s⁻¹ • P + (s^2)⁻¹ • Q + (s^2)⁻¹ • (Q*R₀*Q) := by
  let J : Matrix V V ℝ := uniformJ
  let P : Matrix V V ℝ := 1-J
  let Q : Matrix V V ℝ := s • P - H + J
  let R := H⁻¹
  let R₀ := R-J
  have hcol : (1 : V → ℝ) ᵥ* H = 1 := by
    have ht : Hᵀ = H := by ext i j; simpa using hH.isHermitian.apply i j
    rw [←Matrix.mulVec_transpose,ht,hrow]
  have hJ : J*J=J := uniformJ_idempotent
  have hHJ : H*J=J := mul_uniformJ H hrow
  have hJH : J*H=J := uniformJ_mul H hcol
  have hdet := (Matrix.isUnit_iff_isUnit_det _).mp hH.isUnit
  have hHR : H*R=1 := Matrix.mul_nonsing_inv _ hdet
  have hRH : R*H=1 := Matrix.nonsing_inv_mul _ hdet
  have hRJ : R*J=J := by
    calc
      _ = R*(H*J) := by rw [hHJ]
      _ = J := by rw [←Matrix.mul_assoc,hRH,Matrix.one_mul]
  have hJR : J*R=J := by
    calc
      _ = (J*H)*R := by rw [hJH]
      _ = J := by rw [Matrix.mul_assoc,hHR,Matrix.mul_one]
  have hleft : (s • P-Q)*R₀=P := by
    have haux : s • P-Q=H-J := by dsimp [Q]; abel
    rw [haux]
    dsimp [R₀,P]
    rw [Matrix.sub_mul,Matrix.mul_sub,Matrix.mul_sub,hHR,hHJ,hJR,hJ]
    abel
  have hright : R₀*(s • P-Q)=P := by
    have haux : s • P-Q=H-J := by dsimp [Q]; abel
    rw [haux]
    dsimp [R₀,P]
    rw [Matrix.sub_mul,Matrix.mul_sub,Matrix.mul_sub,hRH,hRJ,hJH,hJ]
    abel
  have hPR : P*R₀=R₀ := by
    dsimp [P,R₀]
    rw [Matrix.sub_mul,Matrix.mul_sub,Matrix.mul_sub,Matrix.one_mul,Matrix.one_mul,hJR,hJ]
    abel
  have hRP : R₀*P=R₀ := by
    dsimp [P,R₀]
    rw [Matrix.sub_mul,Matrix.mul_sub,Matrix.mul_sub,Matrix.mul_one,Matrix.mul_one,hRJ,hJ]
    abel
  have hPP : P*P=P := by
    dsimp [P]
    rw [Matrix.sub_mul,Matrix.mul_sub,Matrix.mul_sub,Matrix.one_mul,Matrix.one_mul,Matrix.mul_one,hJ]
    abel
  have hHP : H*P=H-J := by dsimp [P]; rw [Matrix.mul_sub,Matrix.mul_one,hHJ]
  have hJP : J*P=0 := by dsimp [P]; rw [Matrix.mul_sub,Matrix.mul_one,hJ,sub_self]
  have hQP : Q*P=Q := by
    dsimp [Q]
    rw [Matrix.add_mul,Matrix.sub_mul,Matrix.smul_mul,hPP,hHP,hJP]
    abel
  exact projected_expansion s hs P Q R₀ hleft hright hPR hRP hQP


theorem bounded_row_sq (Q : Matrix V V ℝ) (hq : ∀ i j, |Q i j| ≤ 2) (i : V) :
    (∑ j, (Q i j)^2) ≤ 4*(Fintype.card V : ℝ) := by
  calc
    _ ≤ ∑ _j : V, (4:ℝ) := by
      apply Finset.sum_le_sum
      intro j hj
      have hh := abs_le.mp (hq i j)
      nlinarith [mul_nonneg (sub_nonneg.mpr hh.2) (show 0≤Q i j+2 by linarith[hh.1])]
    _ = _ := by simp; ring

theorem bounded_col_sq (Q : Matrix V V ℝ) (hq : ∀ i j, |Q i j| ≤ 2) (j : V) :
    (∑ i, (Q i j)^2) ≤ 4*(Fintype.card V : ℝ) :=
  bounded_row_sq Qᵀ (by intro i j; exact hq j i) j

theorem entrywise_second_order (s L : ℝ) (hs : 0 < s) (hL : 0 ≤ L)
    (P Q R : Matrix V V ℝ)
    (hE : R = s⁻¹ • P + (s^2)⁻¹ • Q + (s^2)⁻¹ • (Q*R*Q))
    (hq : ∀ i j, |Q i j| ≤ 2)
    (hOp : ∀ x y : V → ℝ, |x ⬝ᵥ (R *ᵥ y)| ≤ L*Real.sqrt (∑ i,(x i)^2)*Real.sqrt (∑ i,(y i)^2)) :
    ∀ i j, |R i j - s⁻¹ * P i j| ≤ (2+4*(Fintype.card V:ℝ)*L)/s^2 := by
  intro i j
  have hqq : (Q*R*Q) i j = (fun k => Q i k) ⬝ᵥ (R *ᵥ (fun k => Q k j)) := by
    rw [Matrix.mul_assoc]
    rfl
  have hrow := Real.sqrt_le_sqrt (bounded_row_sq Q hq i)
  have hcol := Real.sqrt_le_sqrt (bounded_col_sq Q hq j)
  have hnorm := hOp (fun k => Q i k) (fun k => Q k j)
  have hbound : |(Q*R*Q) i j| ≤ 4*(Fintype.card V:ℝ)*L := by
    rw [hqq]
    apply hnorm.trans
    have hh := mul_le_mul (mul_le_mul_of_nonneg_left hrow hL) hcol
      (Real.sqrt_nonneg _) (mul_nonneg hL (Real.sqrt_nonneg _))
    have hsqr : (Real.sqrt (4*(Fintype.card V:ℝ)))^2 = 4*(Fintype.card V:ℝ) :=
      Real.sq_sqrt (by positivity)
    calc
      _ ≤ L*Real.sqrt (4*(Fintype.card V:ℝ))*Real.sqrt (4*(Fintype.card V:ℝ)) := hh
      _ = L*(Real.sqrt (4*(Fintype.card V:ℝ)))^2 := by ring
      _ = _ := by rw [hsqr]; ring
  have he := congrFun (congrFun hE i) j
  simp only [Matrix.add_apply,Matrix.smul_apply,smul_eq_mul] at he
  rw [he]
  have hh : s⁻¹*P i j+(s^2)⁻¹*Q i j+(s^2)⁻¹*(Q*R*Q) i j-s⁻¹*P i j =
      (s^2)⁻¹*(Q i j+(Q*R*Q) i j) := by ring
  rw [hh,abs_mul,abs_of_pos (inv_pos.mpr (sq_pos_of_pos hs))]
  calc
    _ ≤ (s^2)⁻¹ * (|Q i j|+|(Q*R*Q) i j|) :=
      mul_le_mul_of_nonneg_left (abs_add_le _ _) (inv_nonneg.mpr (sq_nonneg s))
    _ ≤ (s^2)⁻¹*(2+4*(Fintype.card V:ℝ)*L) :=
      mul_le_mul_of_nonneg_left (add_le_add (hq i j) hbound) (inv_nonneg.mpr (sq_nonneg s))
    _ = _ := by ring


/-- Actual adjacency plus excursion-kernel specialization used in dense DLA.
The bilinear spectral bound of the centered resolvent is an explicit premise;
no operator-smallness assumption is imposed on the adjacency perturbation. -/
theorem dense_trace_entrywise [Nonempty V] (d L : ℝ)
    (hd : 0 ≤ d) (hdn : d+1 ≤ (Fintype.card V:ℝ)) (hL : 0 ≤ L)
    (T K : Matrix V V ℝ)
    (hT : ∀ i j, 0 ≤ T i j ∧ T i j ≤ 1)
    (hK : ∀ i j, 0 ≤ K i j ∧ K i j ≤ 1)
    (hTr : T *ᵥ (1 : V → ℝ) = fun _ => d)
    (hKr : K *ᵥ (1 : V → ℝ) = 1)
    (hH : ((d+2) • (1 : Matrix V V ℝ) - T - K).PosDef)
    (hOp : ∀ x y : V → ℝ,
      |x ⬝ᵥ ((((d+2) • (1 : Matrix V V ℝ) - T - K)⁻¹ - uniformJ) *ᵥ y)| ≤
       L*Real.sqrt (∑ i,(x i)^2)*Real.sqrt (∑ i,(y i)^2)) :
    ∀ i j, let J : Matrix V V ℝ := uniformJ
      let P := 1-J
      let R₀ := ((d+2) • (1 : Matrix V V ℝ) - T - K)⁻¹-J
      |R₀ i j - (d+2)⁻¹ * P i j| ≤ (2+4*(Fintype.card V:ℝ)*L)/(d+2)^2 := by
  let H : Matrix V V ℝ := (d+2) • (1 : Matrix V V ℝ) - T - K
  let J : Matrix V V ℝ := uniformJ
  let P : Matrix V V ℝ := 1-J
  let Q := (d+2) • P-H+J
  let R₀ := H⁻¹-J
  have hrow : H *ᵥ (1 : V → ℝ) = 1 := by
    dsimp [H]
    rw [Matrix.sub_mulVec,Matrix.sub_mulVec,Matrix.smul_mulVec,Matrix.one_mulVec,hTr,hKr]
    ext i
    simp
    ring
  have he := actual_resolvent_expansion H hH hrow (d+2) (by linarith)
  have hQ : Q = T+K-(d+1) • J := by
    dsimp [Q,P,H]
    ext i j
    simp only [Matrix.add_apply,Matrix.sub_apply,Matrix.smul_apply,smul_eq_mul]
    ring
  have hq : ∀ i j, |Q i j| ≤ 2 := by
    intro i j
    rw [hQ]
    simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply,smul_eq_mul]
    change |T i j+K i j-(d+1)*(Fintype.card V:ℝ)⁻¹| ≤ 2
    have hn : 0 < (Fintype.card V:ℝ) := by exact_mod_cast Fintype.card_pos
    have h1 : 0 ≤ (d+1)*(Fintype.card V:ℝ)⁻¹ := mul_nonneg (by linarith) (inv_nonneg.mpr hn.le)
    have h2 : (d+1)*(Fintype.card V:ℝ)⁻¹ ≤ 1 := by
      rw [←div_eq_mul_inv]
      exact (div_le_one hn).mpr hdn
    exact abs_le.mpr ⟨by linarith[(hT i j).1,(hK i j).1],by linarith[(hT i j).2,(hK i j).2]⟩
  exact entrywise_second_order (d+2) L (by linarith) hL P Q R₀ he hq hOp

#print axioms dense_trace_entrywise
#print axioms entrywise_second_order
#print axioms actual_resolvent_expansion
#print axioms finite_dirichlet_unique
#print axioms projected_expansion
#print axioms finite_hit_resolvent
end DLAResolvent
