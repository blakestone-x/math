import QRAC.Matrix
namespace QRAC
set_option linter.unusedSectionVars false
open Finset Matrix
noncomputable section
variable {d ι : Type*} [Fintype d] [DecidableEq d] [Fintype ι] [DecidableEq ι]

/-- Literal finite-dimensional norm contraction, relative to the Euclidean squared norm. -/
def Contraction (B:Mat d):Prop :=
  Herm B ∧ ∀ v:d→ℂ, (∑ i,Complex.normSq (B.mulVec v i))≤∑ i,Complex.normSq (v i)

theorem qform_gram (A:Mat d) (v:d→ℂ) :
    qform (A.conjTranspose*A) v=∑ i,Complex.normSq (A.mulVec v i) := by
  unfold qform
  rw [←Matrix.mulVec_mulVec,Matrix.dotProduct_mulVec,Matrix.vecMul_conjTranspose,star_star]
  unfold dotProduct
  rw [Complex.re_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [Pi.star_apply,mul_comm]
  change ((A.mulVec v i)*(starRingEnd ℂ) (A.mulVec v i)).re=_
  rw [Complex.mul_conj]
  simp

theorem qform_sub (A B:Mat d) (v:d→ℂ) :
    qform (A-B) v=qform A v-qform B v := by
  have he:(A-B)=A+(-1:ℝ) • B := by ext i j; simp [Matrix.smul_apply,Complex.real_smul,sub_eq_add_neg]
  rw [he,qform_add,qform_smul]
  ring

theorem contraction_slack (B:Mat d) (h:Contraction B) : PSD (1-B*B) := by
  have hB:B.conjTranspose=B:=h.1
  refine ⟨?_,?_⟩
  · unfold Herm
    rw [Matrix.conjTranspose_sub,Matrix.conjTranspose_one,Matrix.conjTranspose_mul,hB]
  · intro v
    rw [qform_sub,qform_one,←show B.conjTranspose*B=B*B by rw [hB],qform_gram]
    exact sub_nonneg.mpr (h.2 v)

theorem pure_lower_for_contractions (B:ι→Mat d) (hB:∀ i,Contraction (B i))
    (hn:0<Fintype.card ι) (states:Word ι→d→ℂ) (b:ℝ)
    (h:∀ x j,b≤eps x j*qform (B j) (states x)) :
    ∃ E:Word ι→Mat d,POVM E ∧
      ∀ x j,b/(Real.sqrt (Fintype.card ι))≤eps x j*∑ y,eps y j*qform (E y) (states x) :=
  source_pure_bias_lower B (fun i=>(hB i).1) (fun i=>contraction_slack (B i) (hB i)) hn states b h

theorem unitary_slack_zero (B:ι→Mat d) (hB:∀ i,B i*B i=1) : slack B=0 := by
  simp [slack,hB]

theorem sqrt_denom (n:ℕ) (hn:0<n) :
    (1+(n:ℝ)*((Real.sqrt n)⁻¹)^2)=2 := by
  have hnr:(0:ℝ)<n:=by exact_mod_cast hn
  have hs:=Real.sqrt_pos.2 hnr
  have hsq:=Real.sq_sqrt hnr.le
  field_simp
  nlinarith

/-- Exactly the squared-unitary POVM of section 2 of the packed-edge addendum. -/
theorem source_unitary_squared_exact (B:ι→Mat d) (hB:∀ i,B i*B i=1)
    (hn:0<Fintype.card ι) (y:Word ι):
    let t:ℝ:=(Real.sqrt (Fintype.card ι))⁻¹
    effect B t y =
      (((2:ℝ)^(Fintype.card ι+1))⁻¹) • ((1+t • S B y)*(1+t • S B y)) := by
  dsimp
  unfold effect raw denom
  rw [unitary_slack_zero B hB]
  have hz : (Real.sqrt (Fintype.card ι))⁻¹ ^ 2 • (0:Mat d)=0 := by ext i j; simp [Matrix.smul_apply]
  rw [hz,add_zero,sqrt_denom _ hn]
  congr 2
  unfold K
  rw [card_words]
  push_cast
  rw [pow_succ]

theorem source_unitary_povm (B:ι→Mat d) (hH:∀ i,Herm (B i)) (hU:∀ i,B i*B i=1)
    (hn:0<Fintype.card ι) :
    let t:ℝ:=(Real.sqrt (Fintype.card ι))⁻¹
    POVM (effect B t) ∧ ∀ j,∑ y:Word ι,eps y j • effect B t y=t • B j := by
  dsimp
  refine ⟨squared_povm B hH (fun i=>by rw [hU,sub_self]; exact psd_zero) _,?_⟩
  intro j
  rw [sum_eps_effect,sharp_factor _ hn]

end
end QRAC

#print axioms QRAC.qform_gram
#print axioms QRAC.qform_sub
#print axioms QRAC.contraction_slack
#print axioms QRAC.pure_lower_for_contractions
#print axioms QRAC.unitary_slack_zero
#print axioms QRAC.sqrt_denom
#print axioms QRAC.source_unitary_squared_exact
#print axioms QRAC.source_unitary_povm
