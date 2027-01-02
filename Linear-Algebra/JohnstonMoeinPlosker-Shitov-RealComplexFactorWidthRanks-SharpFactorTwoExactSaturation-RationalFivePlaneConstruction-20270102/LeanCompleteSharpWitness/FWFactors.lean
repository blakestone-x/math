import FWGroupLower

noncomputable section
open scoped Matrix

namespace FactorWidth
open Matrix
open scoped Matrix

def A (K : Type*) [Ring K] : Matrix Row Row K := WK K * (WK K)ᵀ

theorem matrix_rank_W {K : Type*} [Field K] [CharZero K] : (WK K).rank=5 := by
  have h := Matrix.rank_mul_le_right (LK K) (WK K)
  rw [left_inverse_K,Matrix.rank_one] at h
  have h' := Matrix.rank_le_card_width (WK K)
  simpa using Nat.le_antisymm h' h

theorem real_A_rank : (A ℝ).rank=5 := by
  rw [A,Matrix.rank_self_mul_transpose,matrix_rank_W]

theorem W_complex_star : (WK ℂ)ᴴ=(WK ℂ)ᵀ := by
  ext a b
  simp [WK,Matrix.conjTranspose_apply,Matrix.transpose_apply ]

theorem matrix_rank_A {K : Type*} [Field K] [CharZero K] : (A K).rank=5 := by
  have h : LK K * A K * (LK K)ᵀ = 1 := by
    calc
      _ = (LK K*WK K)*(LK K*WK K)ᵀ := by simp [A,Matrix.transpose_mul,Matrix.mul_assoc]
      _ = 1 := by simp [left_inverse_K]
  have h1 := Matrix.rank_mul_le_left (LK K*A K) (LK K)ᵀ
  rw [h,Matrix.rank_one] at h1
  have h2 := Matrix.rank_mul_le_right (LK K) (A K)
  have h3 := Matrix.rank_mul_le_left (WK K) (WK K)ᵀ
  rw [matrix_rank_W] at h3
  exact Nat.le_antisymm h3 (h1.trans h2)

theorem complex_A_rank : (A ℂ).rank=5 := matrix_rank_A

theorem A_is_real : A ℂ = (A ℝ).map Complex.ofReal := by
  ext a b
  simp [A,WK,Matrix.mul_apply,Matrix.transpose_apply,Complex.ofReal_sum,Complex.ofReal_mul]

theorem gram_zero_real {m n : Type*} [Fintype n] (Q : Matrix m n ℝ)
    (h : Q*Qᵀ=0) : Q=0 := by
  ext a b
  have hh := congrFun (congrFun h a) a
  change (∑ l : n,Q a l*Q a l)=0 at hh
  have he := (Finset.sum_eq_zero_iff_of_nonneg (fun i _=>mul_self_nonneg (Q a i))).mp hh b (Finset.mem_univ b)
  exact (mul_eq_zero.mp he).elim id id

theorem real_factor_lift {m : Type*} [Fintype m] (Q : Matrix Row m ℝ) (h : Q*Qᵀ=A ℝ) :
    Q = WK ℝ * (LK ℝ*Q) := by
  let P0 : Matrix Row Row ℝ := 1-WK ℝ*LK ℝ
  have hp : P0*WK ℝ=0 := by
    dsimp [P0]
    rw [Matrix.sub_mul,Matrix.one_mul,Matrix.mul_assoc,left_inverse_K,Matrix.mul_one,sub_self]
  have hg : (P0*Q)*(P0*Q)ᵀ=0 := by
    calc
      _ = P0*(Q*Qᵀ)*P0ᵀ := by simp [Matrix.transpose_mul,Matrix.mul_assoc]
      _ = P0*(WK ℝ*(WK ℝ)ᵀ)*P0ᵀ := by rw [h,A]
      _ = (P0*WK ℝ)*(WK ℝ)ᵀ*P0ᵀ := by simp [Matrix.mul_assoc]
      _ = 0 := by simp [hp]
  have hz := gram_zero_real _ hg
  change (1-WK ℝ*LK ℝ)*Q=0 at hz
  rw [Matrix.sub_mul,Matrix.one_mul,Matrix.mul_assoc] at hz
  exact sub_eq_zero.mp hz

theorem real_lift_gram {m : Type*} [Fintype m] (Q : Matrix Row m ℝ) (h : Q*Qᵀ=A ℝ) :
    (LK ℝ*Q)*(LK ℝ*Q)ᵀ=1 := by
  calc
    _ = LK ℝ*(Q*Qᵀ)*(LK ℝ)ᵀ := by simp [Matrix.transpose_mul,Matrix.mul_assoc]
    _ = LK ℝ*(WK ℝ*(WK ℝ)ᵀ)*(LK ℝ)ᵀ := by rw [h,A]
    _ = (LK ℝ*WK ℝ)*(LK ℝ*WK ℝ)ᵀ := by simp [Matrix.transpose_mul,Matrix.mul_assoc]
    _ = 1 := by simp [left_inverse_K]

theorem real_factor_lower {m : Type*} [Fintype m] (Q : Matrix Row m ℝ)
    (h : Q*Qᵀ=A ℝ) (hw : ∀ l, width (fun a=>Q a l) ≤ 44) : 10≤Fintype.card m := by
  classical
  let Z := LK ℝ*Q
  have he : Q = WK ℝ*Z := real_factor_lift Q h
  have hz : Z*Zᵀ=1 := real_lift_gram Q h
  have hh (l : m) : ∃ j : Fin 5,∃ u : Fin 2→ℝ,PK ℝ j *ᵥ u=(fun a=>Z a l) := by
    apply (width_iff_plane (fun a=>Z a l)).mp
    have hw' := hw l
    rw [he] at hw'
    exact hw'
  choose group u hgroup using hh
  apply at_least_ten group u
  intro a b
  have h' := congrFun (congrFun hz a) b
  change (∑ l : m,Z a l*Z b l)=_ at h'
  simp_rw [hgroup]
  exact h'

theorem complex_factor_lower {m : Type*} [Fintype m] (Q : Matrix Row m ℂ)
    (h : Q*Qᴴ=A ℂ) : 5≤Fintype.card m := by
  have hh := Matrix.rank_mul_le_left Q Qᴴ
  rw [h,complex_A_rank] at hh
  exact hh.trans (Matrix.rank_le_card_width Q)

theorem real_factor_upper :
    ∃ Q : Matrix Row (Fin 5 × Fin 2) ℝ, Q*Qᵀ=A ℝ ∧ ∀ l,width (fun a=>Q a l)≤44 := by
  classical
  refine ⟨WK ℝ*realU,?_,?_⟩
  · calc
      _ = WK ℝ*(realU*realUᵀ)*(WK ℝ)ᵀ := by simp [Matrix.transpose_mul,Matrix.mul_assoc]
      _ = A ℝ := by rw [realU_gram,Matrix.mul_one,A]
  · rintro ⟨j,k⟩
    change width (WK ℝ *ᵥ (fun a=>realU a (j,k)))≤44
    apply (width_iff_plane _).mpr
    refine ⟨j,fun k'=>if k'=k then (D:ℝ)⁻¹ else 0,?_⟩
    funext a
    fin_cases k <;> simp [Matrix.mulVec,dotProduct,realU,div_eq_mul_inv]

theorem complex_factor_upper :
    ∃ Q : Matrix Row (Fin 5) ℂ, Q*Qᴴ=A ℂ ∧ ∀ l,width (fun a=>Q a l)≤44 := by
  classical
  refine ⟨WK ℂ*complexU,?_,?_⟩
  · calc
      _ = WK ℂ*(complexU*complexUᴴ)*(WK ℂ)ᴴ := by simp [Matrix.conjTranspose_mul,Matrix.mul_assoc]
      _ = A ℂ := by rw [complexU_gram,Matrix.mul_one,W_complex_star,A]
  · intro l
    change width (WK ℂ *ᵥ (fun a=>complexU a l))≤44
    exact (width_iff_plane _).mpr ⟨l,_,(complexU_plane l).symm⟩

end FactorWidth

#print axioms FactorWidth.A
#print axioms FactorWidth.matrix_rank_W
#print axioms FactorWidth.real_A_rank
#print axioms FactorWidth.W_complex_star
#print axioms FactorWidth.matrix_rank_A
#print axioms FactorWidth.complex_A_rank
#print axioms FactorWidth.A_is_real
#print axioms FactorWidth.gram_zero_real
#print axioms FactorWidth.real_factor_lift
#print axioms FactorWidth.real_lift_gram
#print axioms FactorWidth.real_factor_lower
#print axioms FactorWidth.complex_factor_lower
#print axioms FactorWidth.real_factor_upper
#print axioms FactorWidth.complex_factor_upper
