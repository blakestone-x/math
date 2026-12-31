import WF.Tensor
open scoped BigOperators
open Matrix Real
namespace WF
noncomputable section
variable {ι κ : Type*} [Fintype ι] [Fintype κ]

def vnorm (x : ι→ℝ) : ℝ := Real.sqrt (sqnorm x)

theorem vnorm_nonneg (x : ι→ℝ) : 0≤vnorm x := Real.sqrt_nonneg _

theorem vnorm_sq (x : ι→ℝ) : vnorm x^2=sqnorm x := Real.sq_sqrt (sqnorm_nonnegative x)

theorem vnorm_zero : vnorm (0 : ι→ℝ)=0 := by simp [vnorm,sqnorm,dot]

theorem dot_sq_le (x y : ι→ℝ) : dot x y^2≤sqnorm x*sqnorm y := by
  unfold sqnorm dot
  simpa [pow_two] using Finset.sum_mul_sq_le_sq_mul_sq Finset.univ x y

theorem dot_le_norm (x y : ι→ℝ) : dot x y≤vnorm x*vnorm y := by
  have hp : 0≤vnorm x*vnorm y := mul_nonneg (vnorm_nonneg _) (vnorm_nonneg _)
  have h := dot_sq_le x y
  rw [←vnorm_sq x,←vnorm_sq y] at h
  nlinarith

theorem sqnorm_add (x y : ι→ℝ) : sqnorm (x+y)=sqnorm x+2*dot x y+sqnorm y := by
  unfold sqnorm dot
  simp only [Pi.add_apply]
  rw [Finset.mul_sum,←Finset.sum_add_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem vnorm_add (x y : ι→ℝ) : vnorm (x+y)≤vnorm x+vnorm y := by
  have h := sqnorm_add x y
  rw [←vnorm_sq _,←vnorm_sq x,←vnorm_sq y] at h
  have hdot := dot_le_norm x y
  have hx := vnorm_nonneg x
  have hy := vnorm_nonneg y
  have hxy := vnorm_nonneg (x+y)
  nlinarith

theorem sqnorm_smul (c : ℝ) (x : ι→ℝ) : sqnorm (c • x)=c^2*sqnorm x := by
  unfold sqnorm dot
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  simp only [Pi.smul_apply,smul_eq_mul]
  ring

theorem vnorm_smul (c : ℝ) (x : ι→ℝ) : vnorm (c•x)=|c| *vnorm x := by
  have h := sqnorm_smul c x
  rw [←vnorm_sq _,←vnorm_sq x] at h
  have hc := abs_nonneg c
  have hx := vnorm_nonneg x
  have hcx := vnorm_nonneg (c•x)
  apply (sq_eq_sq₀ hcx (mul_nonneg hc hx)).mp
  rw [h,mul_pow,sq_abs]

theorem vnorm_sum {α : Type*} (s : Finset α) (f : α→ι→ℝ) :
    vnorm (∑ i∈s,f i) ≤ ∑ i∈s,vnorm (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [vnorm_zero]
  | insert a s ha ih =>
    simp only [Finset.sum_insert ha]
    exact (vnorm_add _ _).trans (add_le_add (le_refl _) ih)

def OpBound (A : Matrix ι κ ℝ) (C : ℝ) : Prop :=
  0≤C ∧ ∀ x : κ→ℝ,vnorm (A.mulVec x)≤C*vnorm x

theorem opBound_iff_sq (A : Matrix ι κ ℝ) (C : ℝ) (hc : 0≤C) :
    OpBound A C ↔ ∀ x : κ→ℝ,sqnorm (A.mulVec x)≤C^2*sqnorm x := by
  constructor
  · intro h x
    have he := h.2 x
    rw [←vnorm_sq _,←vnorm_sq x]
    have ho : 0≤vnorm (A.mulVec x) := vnorm_nonneg _
    nlinarith [vnorm_nonneg x]
  · intro h
    refine ⟨hc,fun x=>?_⟩
    have he := h x
    rw [←vnorm_sq _,←vnorm_sq x] at he
    nlinarith [vnorm_nonneg x,vnorm_nonneg (A.mulVec x),mul_nonneg hc (vnorm_nonneg x)]

theorem opBound_from_frob (A : Matrix ι ι ℝ) : OpBound A (sqrt (frobSq A)) := by
  rw [opBound_iff_sq _ _ (sqrt_nonneg _),sq_sqrt (frobSq_nonnegative A)]
  intro x
  unfold sqnorm at *
  unfold dot frobSq
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i _
  have h := dot_sq_le (A i) x
  simpa [dot,sqnorm,Matrix.mulVec,dotProduct,pow_two] using h

theorem opBound_average {Ω : Type*} (s : Finset Ω) (w : Ω→ℝ) (A : Ω→Matrix ι κ ℝ) (C : Ω→ℝ)
    (hw : ∀ o∈s,0≤w o) (hA : ∀ o∈s,OpBound (A o) (C o)) :
    OpBound (∑ o∈s,w o•A o) (∑ o∈s,w o*C o) := by
  refine ⟨Finset.sum_nonneg fun o ho=>mul_nonneg (hw o ho) (hA o ho).1,?_⟩
  intro x
  rw [Matrix.sum_mulVec]
  simp only [Matrix.smul_mulVec]
  apply (vnorm_sum s (fun o=>w o•(A o).mulVec x)).trans
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro o ho
  rw [vnorm_smul,abs_of_nonneg (hw o ho),mul_assoc]
  exact mul_le_mul_of_nonneg_left ((hA o ho).2 x) (hw o ho)

theorem opBound_mono (A : Matrix ι κ ℝ) {C D : ℝ} (h : OpBound A C) (hle : C≤D) :
    OpBound A D := ⟨h.1.trans hle,fun x=>(h.2 x).trans (mul_le_mul_of_nonneg_right hle (vnorm_nonneg _))⟩

theorem opBound_delta_pairing [DecidableEq ι] (A : Matrix (Index ι 2) (Index ι 2) ℝ) {C : ℝ} (h : OpBound A C) :
    dot delta (A.mulVec delta)≤(Fintype.card ι:ℝ)*C := by
  have he := (dot_le_norm delta (A.mulVec delta)).trans
    (mul_le_mul_of_nonneg_left (h.2 delta) (vnorm_nonneg _))
  rw [←mul_assoc, mul_comm (vnorm delta) C, mul_assoc,←pow_two,vnorm_sq,delta_sqnorm] at he
  simpa [mul_comm] using he

end
end WF

#print axioms WF.vnorm
#print axioms WF.vnorm_nonneg
#print axioms WF.vnorm_sq
#print axioms WF.vnorm_zero
#print axioms WF.dot_sq_le
#print axioms WF.dot_le_norm
#print axioms WF.sqnorm_add
#print axioms WF.vnorm_add
#print axioms WF.sqnorm_smul
#print axioms WF.vnorm_smul
#print axioms WF.vnorm_sum
#print axioms WF.OpBound
#print axioms WF.opBound_iff_sq
#print axioms WF.opBound_from_frob
#print axioms WF.opBound_average
#print axioms WF.opBound_mono
#print axioms WF.opBound_delta_pairing
