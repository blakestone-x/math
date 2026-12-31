import QRAC.Algebra
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Data.Complex.Basic
namespace QRAC
set_option linter.unusedSectionVars false
open Finset Matrix
open scoped ComplexOrder
noncomputable section
variable {d ι:Type*} [Fintype d] [DecidableEq d] [Fintype ι] [DecidableEq ι]
abbrev Mat (d:Type*) := Matrix d d ℂ

def Herm (A:Mat d) : Prop := A.conjTranspose=A

def qform (A:Mat d) (v:d→ℂ) : ℝ := (star v ⬝ᵥ A.mulVec v).re

def PSD (A:Mat d) : Prop := Herm A ∧ ∀ v,0≤qform A v

theorem herm_zero : Herm (0:Mat d) := by simp [Herm]
theorem herm_one : Herm (1:Mat d) := by simp [Herm]
theorem herm_add {A B:Mat d} (hA:Herm A) (hB:Herm B) : Herm (A+B) := by
  unfold Herm at *; rw [Matrix.conjTranspose_add,hA,hB]

theorem herm_smul (a:ℝ) {A:Mat d} (hA:Herm A) : Herm (a • A) := by
  unfold Herm at *; rw [Matrix.conjTranspose_smul,hA]; simp

theorem herm_sum {α:Type*} (s:Finset α) (A:α→Mat d) (hA:∀ i∈s,Herm (A i)) : Herm (∑ i∈s,A i) := by
  unfold Herm at *
  rw [Matrix.conjTranspose_sum]
  exact Finset.sum_congr rfl hA

theorem qform_zero (v:d→ℂ) : qform 0 v=0 := by simp [qform]
theorem qform_add (A B:Mat d) (v:d→ℂ) : qform (A+B) v=qform A v+qform B v := by
  simp [qform,Matrix.add_mulVec,dotProduct_add]

theorem qform_smul (a:ℝ) (A:Mat d) (v:d→ℂ) : qform (a•A) v=a*qform A v := by
  have ha:a • A=(a:ℂ) • A := by ext i j; simp [Complex.real_smul]
  unfold qform
  rw [ha,Matrix.smul_mulVec,dotProduct_smul]
  change ((a:ℂ)*(star v ⬝ᵥ A.mulVec v)).re=_
  simp [Complex.mul_re]

theorem qform_sum {α:Type*} (s:Finset α) (A:α→Mat d) (v:d→ℂ) :
    qform (∑ i∈s,A i) v=∑ i∈s,qform (A i) v := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [qform_zero]
  | @insert i s hi ih => rw [Finset.sum_insert hi,Finset.sum_insert hi,qform_add,ih]

theorem qform_one (v:d→ℂ) : qform (1:Mat d) v=∑ i,Complex.normSq (v i) := by
  simp only [qform,Matrix.one_mulVec,dotProduct,Complex.re_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [Pi.star_apply,mul_comm]
  change (v i * (starRingEnd ℂ) (v i)).re=_
  rw [Complex.mul_conj]
  simp

theorem psd_zero : PSD (0:Mat d) := ⟨herm_zero,fun v=>by rw [qform_zero]⟩

theorem psd_add {A B:Mat d} (hA:PSD A) (hB:PSD B) : PSD (A+B) :=
  ⟨herm_add hA.1 hB.1,fun v=>by rw [qform_add]; exact add_nonneg (hA.2 v) (hB.2 v)⟩
theorem psd_smul (a:ℝ) (ha:0≤a) {A:Mat d} (hA:PSD A) : PSD (a•A) :=
  ⟨herm_smul a hA.1,fun v=>by rw [qform_smul]; exact mul_nonneg ha (hA.2 v)⟩

theorem psd_sum {α:Type*} (s:Finset α) (A:α→Mat d) (hA:∀ i∈s,PSD (A i)) :
    PSD (∑ i∈s,A i) := by
  refine ⟨herm_sum s A (fun i hi=>(hA i hi).1),?_⟩
  intro v; rw [qform_sum]
  exact Finset.sum_nonneg (fun i hi=>(hA i hi).2 v)

theorem gram_psd (A:Mat d) : PSD (A.conjTranspose*A) := by
  constructor
  · unfold Herm; rw [Matrix.conjTranspose_mul,Matrix.conjTranspose_conjTranspose]
  · intro v
    unfold qform
    rw [← Matrix.mulVec_mulVec,Matrix.dotProduct_mulVec,Matrix.vecMul_conjTranspose,star_star]
    unfold dotProduct
    rw [Complex.re_sum]
    apply Finset.sum_nonneg
    intro i _
    rw [Pi.star_apply,mul_comm]
    change 0≤((A.mulVec v i)*(starRingEnd ℂ) (A.mulVec v i)).re
    rw [Complex.mul_conj]
    simp [Complex.normSq_nonneg]

theorem S_herm (B:ι→Mat d) (hB:∀ i,Herm (B i)) (y:Word ι) : Herm (S B y) :=
  herm_sum _ _ (fun i _=>herm_smul _ (hB i))

theorem raw_psd (B:ι→Mat d) (hB:∀ i,Herm (B i))
    (hc:∀ i,PSD ((1:Mat d)-B i*B i)) (t:ℝ) (y:Word ι) : PSD (raw B t y) := by
  have hS:=S_herm B hB y
  have hC:Herm ((1:Mat d)+t • S B y):=herm_add herm_one (herm_smul t hS)
  have hgram:=gram_psd ((1:Mat d)+t • S B y)
  rw [show ((1:Mat d)+t • S B y).conjTranspose=1+t • S B y from hC] at hgram
  unfold raw slack
  exact psd_add hgram (psd_smul _ (sq_nonneg t) (psd_sum _ _ (fun i _=>hc i)))

theorem effect_psd (B:ι→Mat d) (hB:∀ i,Herm (B i))
    (hc:∀ i,PSD ((1:Mat d)-B i*B i)) (t:ℝ) (y:Word ι) : PSD (effect B t y) := by
  unfold effect
  exact psd_smul _ (inv_nonneg.mpr (denom_pos (ι:=ι) t).le) (raw_psd B hB hc t y)

def POVM (E:Word ι→Mat d):Prop := (∀ y,PSD (E y)) ∧ ∑ y,E y=1

theorem squared_povm (B:ι→Mat d) (hB:∀ i,Herm (B i))
    (hc:∀ i,PSD ((1:Mat d)-B i*B i)) (t:ℝ) :
    POVM (effect B t) := ⟨effect_psd B hB hc t,sum_effect B t⟩

theorem povm_total_probability (E:Word ι→Mat d) (hE:POVM E) (v:d→ℂ)
    (hv:∑ i,Complex.normSq (v i)=1) :
    ∑ y,qform (E y) v=1 := by rw [←qform_sum,hE.2,qform_one,hv]

theorem effect_signed_marginal (B:ι→Mat d) (t:ℝ) (j:ι) (v:d→ℂ) :
    ∑ y:Word ι,eps y j*qform (effect B t y) v =
      (2*t/(1+(Fintype.card ι:ℝ)*t^2))*qform (B j) v := by
  simp_rw [←qform_smul]
  rw [←qform_sum,sum_eps_effect,qform_smul]

theorem sharp_factor (n:ℕ) (hn:0<n) :
    2*(Real.sqrt n)⁻¹/(1+(n:ℝ)*((Real.sqrt n)⁻¹)^2)=(Real.sqrt n)⁻¹ := by
  have hn':(0:ℝ)<n:=by exact_mod_cast hn
  have hs:=Real.sqrt_pos.2 hn'
  have hsq:=Real.sq_sqrt hn'.le
  field_simp
  nlinarith

theorem source_pure_bias_lower (B:ι→Mat d) (hB:∀ i,Herm (B i))
    (hc:∀ i,PSD ((1:Mat d)-B i*B i)) (hn:0<Fintype.card ι)
    (states:Word ι→d→ℂ) (b:ℝ)
    (h:∀ x j,b≤eps x j*qform (B j) (states x)) :
    ∃ E:Word ι→Mat d,POVM E ∧
      ∀ x j,b/(Real.sqrt (Fintype.card ι))≤eps x j*∑ y,eps y j*qform (E y) (states x) := by
  let t := (Real.sqrt (Fintype.card ι))⁻¹
  refine ⟨effect B t,squared_povm B hB hc t,?_⟩
  intro x j
  rw [effect_signed_marginal,show 2*t/(1+(Fintype.card ι:ℝ)*t^2)=t from sharp_factor _ hn]
  have ht:0≤t:=inv_nonneg.mpr (Real.sqrt_nonneg _)
  rw [div_eq_mul_inv,show (Real.sqrt (Fintype.card ι))⁻¹=t from rfl]
  calc
    b*t ≤ (eps x j*qform (B j) (states x))*t := mul_le_mul_of_nonneg_right (h x j) ht
    _ = eps x j*(t*qform (B j) (states x)) := by ring

end
end QRAC

#print axioms QRAC.herm_zero
#print axioms QRAC.herm_one
#print axioms QRAC.herm_add
#print axioms QRAC.herm_smul
#print axioms QRAC.herm_sum
#print axioms QRAC.qform_zero
#print axioms QRAC.qform_add
#print axioms QRAC.qform_smul
#print axioms QRAC.qform_sum
#print axioms QRAC.qform_one
#print axioms QRAC.psd_zero
#print axioms QRAC.psd_add
#print axioms QRAC.psd_smul
#print axioms QRAC.psd_sum
#print axioms QRAC.gram_psd
#print axioms QRAC.S_herm
#print axioms QRAC.raw_psd
#print axioms QRAC.effect_psd
#print axioms QRAC.squared_povm
#print axioms QRAC.povm_total_probability
#print axioms QRAC.effect_signed_marginal
#print axioms QRAC.sharp_factor
#print axioms QRAC.source_pure_bias_lower
