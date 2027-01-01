import Witness
noncomputable section
namespace MBGap
open Matrix BigOperators
def reflectionRat : Matrix (Fin 3) (Fin 3) ℚ :=
    (1/9:ℚ)•!![1,-8,4;-8,1,4;4,4,7]
def joinRowsRat : Matrix J (Fin 3) ℚ :=
    fun i=>if i.1=0 then zRow i.2.1 else reflectionRat *ᵥ zRow i.2.1
def joinGramRat : Matrix J J ℚ:=joinRowsRat*joinRowsRatᵀ
def weightRat (i:J):ℚ := (![23,23,11,4,11]:Fin 5→ℚ) i.2.1 / 2
theorem weight_pos_rat : ∀ i:J,0<weightRat i := by unfold weightRat;decide +kernel
theorem weight_pos_real (i:J):0<(weightRat i:ℝ):=by exact_mod_cast weight_pos_rat i
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem join_gram_rat_support : ∀ u v:J,u≠v→(joinGramRat u v≠0↔JoinAdj u v) := by
  unfold joinGramRat joinRowsRat reflectionRat zRow JoinAdj GraphAdj Allowed Adj
  simp only [Matrix.mul_apply,transpose_apply]
  decide +kernel
def frameRat : Matrix (Fin 3) (Fin 3) ℚ:=
    fun a b=>∑ i:J, weightRat i*joinRowsRat i a*joinRowsRat i b
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem frame_rat_exact : ∀ a b:Fin 3,frameRat a b=(68•(1:Matrix (Fin 3) (Fin 3) ℚ)) a b := by
  unfold frameRat weightRat joinRowsRat reflectionRat zRow
  decide +kernel
def joinRows : Matrix J (Fin 3) ℝ :=
    fun i a=>Real.sqrt (weightRat i:ℝ)*(joinRowsRat i a:ℝ)
theorem weighted_frame_exact : joinRowsᵀ*joinRows=(68:ℝ)•(1:Matrix (Fin 3) (Fin 3) ℝ) := by
  ext a b
  rw [Matrix.mul_apply]
  calc
    (∑ i:J,joinRowsᵀ a i*joinRows i b)=∑ i:J,(↑(weightRat i*joinRowsRat i a*joinRowsRat i b):ℝ) := by
      apply Finset.sum_congr rfl
      intro i hi
      change Real.sqrt (weightRat i:ℝ)*(joinRowsRat i a:ℝ)*(Real.sqrt (weightRat i:ℝ)*(joinRowsRat i b:ℝ))=_
      calc
        _=(Real.sqrt (weightRat i:ℝ))^2*(joinRowsRat i a:ℝ)*(joinRowsRat i b:ℝ):=by ring
        _=_:=by rw [Real.sq_sqrt (weight_pos_real i).le];push_cast;ring
    _=(frameRat a b:ℝ):=by unfold frameRat;push_cast;rfl
    _= ((68:ℝ)•(1:Matrix (Fin 3) (Fin 3) ℝ)) a b := by
      rw [frame_rat_exact]
      by_cases h:a=b <;> simp [h]
def projectionJoin:Matrix J J ℝ := (1/68:ℝ)•(joinRows*joinRowsᵀ)
theorem projection_join_symm : projectionJoinᵀ=projectionJoin := by
  rw [projectionJoin,transpose_smul,transpose_mul,transpose_transpose]
theorem projection_join_idem : projectionJoin*projectionJoin=projectionJoin := by
  have H:(joinRows*joinRowsᵀ)*(joinRows*joinRowsᵀ)=(68:ℝ)•(joinRows*joinRowsᵀ) := by
    rw [Matrix.mul_assoc,← Matrix.mul_assoc joinRowsᵀ joinRows joinRowsᵀ,weighted_frame_exact,Matrix.smul_mul,Matrix.one_mul,Matrix.mul_smul]
  unfold projectionJoin
  rw [Matrix.smul_mul,Matrix.mul_smul,H,smul_smul,smul_smul]
  norm_num
theorem projection_join_isProj : Projection projectionJoin :=
  ⟨projection_join_symm,projection_join_idem⟩
theorem join_gram_scaling (u v:J) :
    (joinRows*joinRowsᵀ) u v =
      (Real.sqrt (weightRat u:ℝ)*Real.sqrt (weightRat v:ℝ))*(joinGramRat u v:ℝ) := by
  unfold joinGramRat
  rw [Matrix.mul_apply,Matrix.mul_apply]
  push_cast
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k hk
  simp only [joinRows,transpose_apply]
  ring
theorem projection_join_support : ExactSupport JoinAdj projectionJoin := by
  intro u v hne
  unfold projectionJoin
  rw [Matrix.smul_apply,smul_eq_mul,join_gram_scaling]
  have H1 : Real.sqrt (weightRat u:ℝ)≠0:= (Real.sqrt_pos.mpr (weight_pos_real u)).ne'
  have H2 : Real.sqrt (weightRat v:ℝ)≠0:= (Real.sqrt_pos.mpr (weight_pos_real v)).ne'
  rw [mul_ne_zero_iff,mul_ne_zero_iff,mul_ne_zero_iff]
  simp only [H1,H2,true_and,ne_eq,one_div,inv_eq_zero,show (68:ℝ)≠0 by norm_num,not_false_eq_true]
  change (↑(joinGramRat u v):ℝ)≠0 ↔ JoinAdj u v
  rw [Rat.cast_ne_zero]
  exact join_gram_rat_support u v hne
theorem projection_join_rank : projectionJoin.rank=3 := by
  have H:projectionJoin.trace=(3:ℝ) := by
    rw [projectionJoin,trace_smul,trace_mul_comm,weighted_frame_exact,trace_smul]
    norm_num [Matrix.trace_one]
  exact_mod_cast ((matrix_rank_eq_trace projection_join_idem).trans H)
theorem exact_multiplicity_gap_and_join :
    (∃ P:Matrix V V ℝ, Projection P ∧ ExactSupport GraphAdj P ∧ P.rank=5) ∧
    (∀ P:Matrix V V ℝ, Projection P → ExactSupport GraphAdj P → P.rank=5) ∧
    (∃ P:Matrix V V ℝ, P.PosSemidef ∧ ExactSupport GraphAdj P ∧ P.rank=3) ∧
    (∀ P:Matrix V V ℝ, P.PosSemidef → ExactSupport GraphAdj P → 3≤P.rank) ∧
    (∃ P:Matrix J J ℝ, Projection P ∧ ExactSupport JoinAdj P ∧ P.rank=3) ∧
    (∀ P:Matrix J J ℝ, Projection P → ExactSupport JoinAdj P → 3≤P.rank) := by
  exact ⟨⟨projectionFive,projection_five_isProj,projection_five_support,projection_five_rank⟩,
    fun _=>projection_rank_five,
    ⟨gramThree,gram_three_psd,gram_three_support,gram_three_rank⟩,fun _=>psd_rank_three,
    ⟨projectionJoin,projection_join_isProj,projection_join_support,projection_join_rank⟩,
    fun _=>join_projection_rank_lower⟩
end MBGap

#print axioms MBGap.reflectionRat
#print axioms MBGap.joinRowsRat
#print axioms MBGap.joinGramRat
#print axioms MBGap.weightRat
#print axioms MBGap.weight_pos_rat
#print axioms MBGap.weight_pos_real
#print axioms MBGap.join_gram_rat_support
#print axioms MBGap.frameRat
#print axioms MBGap.frame_rat_exact
#print axioms MBGap.joinRows
#print axioms MBGap.weighted_frame_exact
#print axioms MBGap.projectionJoin
#print axioms MBGap.projection_join_symm
#print axioms MBGap.projection_join_idem
#print axioms MBGap.projection_join_isProj
#print axioms MBGap.join_gram_scaling
#print axioms MBGap.projection_join_support
#print axioms MBGap.projection_join_rank
#print axioms MBGap.exact_multiplicity_gap_and_join
