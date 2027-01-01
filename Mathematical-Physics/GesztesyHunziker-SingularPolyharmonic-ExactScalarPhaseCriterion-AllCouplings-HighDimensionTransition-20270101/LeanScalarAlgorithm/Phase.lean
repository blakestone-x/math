import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.List.TakeDrop
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic
namespace Polyharmonic
open Complex Real
noncomputable section
def phase (L:List ℂ) : ℝ := (L.map Complex.arg).sum
def positiveFactors (L:List ℂ) : Prop := ∀ z∈L,0<z.im
def prefixSigns (L:List ℂ) : Prop :=
  (∀ j:ℕ,0<j→j<L.length→0<((L.take j).prod).im)∧0≤L.prod.im
theorem positive_im_arg {z:ℂ} (h:0<z.im) : 0<Complex.arg z∧Complex.arg z<π := by
  have h0:0≤Complex.arg z:=Complex.arg_nonneg_iff.mpr h.le
  have hpi:Complex.arg z<π:=Complex.arg_lt_pi_iff.mpr (Or.inr (ne_of_gt h))
  refine ⟨lt_of_le_of_ne h0 (Ne.symm ?_),hpi⟩
  intro H
  have H':Real.sin (Complex.arg z)=z.im/‖z‖ := Complex.sin_arg z
  rw [H,Real.sin_zero] at H'
  have hn:0<‖z‖ := norm_pos_iff.mpr (fun hz=>by rw [hz,Complex.zero_im] at h; exact (lt_irrefl _) h)
  exact (ne_of_gt (div_pos h hn)) H'.symm
theorem product_norm_pos {L:List ℂ} (h:positiveFactors L) : 0<‖L.prod‖ := by
  induction L with
  | nil=>simp
  | cons z zs ih =>
    have hz:0<z.im:=h z (by simp)
    have hn:0<‖z‖ := norm_pos_iff.mpr (fun h0=>by rw [h0,Complex.zero_im] at hz; exact (lt_irrefl _) hz)
    rw [List.prod_cons,norm_mul]
    exact mul_pos hn (ih (fun v hv=>h v (List.mem_cons_of_mem _ hv)))
theorem product_polar (L:List ℂ) :
    (‖L.prod‖:ℂ)*Complex.exp ((phase L:ℂ)*Complex.I)=L.prod := by
  induction L with
  | nil=>simp [phase]
  | cons z zs ih=>
    simp only [List.prod_cons,norm_mul,phase,List.map_cons,List.sum_cons,Complex.ofReal_mul,Complex.ofReal_add,add_mul,Complex.exp_add]
    rw [show ((zs.map Complex.arg).sum:ℝ)=phase zs by rfl]
    calc (‖z‖:ℂ)*‖zs.prod‖*(Complex.exp ((Complex.arg z:ℂ)*Complex.I)*Complex.exp ((phase zs:ℂ)*Complex.I)) =
          ((‖z‖:ℂ)*Complex.exp ((Complex.arg z:ℂ)*Complex.I))*((‖zs.prod‖:ℂ)*Complex.exp ((phase zs:ℂ)*Complex.I)) := by ring
      _=z*zs.prod := by rw [Complex.norm_mul_exp_arg_mul_I,ih]
theorem product_im_phase (L:List ℂ) : L.prod.im=‖L.prod‖*Real.sin (phase L) := by
  calc L.prod.im = ((‖L.prod‖:ℂ)*Complex.exp ((phase L:ℂ)*Complex.I)).im := congrArg Complex.im (product_polar L).symm
    _ = _ := by rw [Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,Complex.exp_ofReal_mul_I_im,zero_mul,add_zero]
theorem phase_append (A B:List ℂ) : phase (A++B)=phase A+phase B := by simp [phase,List.sum_append]
theorem phase_nonneg {L:List ℂ} (h:positiveFactors L) : 0≤phase L := by
  induction L with
  | nil=>simp [phase]
  | cons z zs ih=>
    have hz:0≤Complex.arg z:=(positive_im_arg (h z (by simp))).1.le
    exact add_nonneg hz (ih (fun v hv=>h v (List.mem_cons_of_mem _ hv)))
theorem phase_pos {L:List ℂ} (h:positiveFactors L) (hne:L≠[]) : 0<phase L := by
  cases L with
  | nil=>contradiction
  | cons z zs=>
    have hz:0<Complex.arg z:=(positive_im_arg (h z (by simp))).1
    exact add_pos_of_pos_of_nonneg hz (phase_nonneg (fun v hv=>h v (List.mem_cons_of_mem _ hv)))
theorem prefix_positive {L:List ℂ} (h:positiveFactors L) (j:ℕ) :
    positiveFactors (L.take j) := fun z hz=>h z (List.mem_of_mem_take hz)
theorem suffix_positive {L:List ℂ} (h:positiveFactors L) (j:ℕ) :
    positiveFactors (L.drop j) := fun z hz=>h z (List.mem_of_mem_drop hz)
theorem phase_signs_forward {L:List ℂ} (h:positiveFactors L) (hne:L≠[]) (hp:phase L≤π) :
    prefixSigns L := by
  refine ⟨?_,?_⟩
  · intro j hj hjL
    have htake:(L.take j)≠[] := by
      intro H
      have Hlen:(L.take j).length=j:=by simp [List.length_take,min_eq_left hjL.le]
      rw [H] at Hlen; simp at Hlen; omega
    have hdrop:(L.drop j)≠[] := by
      intro H
      have Hlen:(L.drop j).length=L.length-j:=List.length_drop
      rw [H] at Hlen; simp at Hlen; omega
    have hsum:phase L=phase (L.take j)+phase (L.drop j) := by
      rw [← phase_append,List.take_append_drop]
    have ht:=phase_pos (prefix_positive h j) htake
    have hd:=phase_pos (suffix_positive h j) hdrop
    rw [product_im_phase]
    exact mul_pos (product_norm_pos (prefix_positive h j)) (Real.sin_pos_of_pos_of_lt_pi ht (by linarith))
  · rw [product_im_phase]
    exact mul_nonneg (product_norm_pos h).le (Real.sin_nonneg_of_nonneg_of_le_pi (phase_pos h hne).le hp)
theorem sin_negative_pi_two_pi {x:ℝ} (h1:π<x) (h2:x<2*π) : Real.sin x<0 := by
  have H:0<x-π:=by linarith
  have H':x-π<π:=by linarith
  have Hs:=Real.sin_pos_of_pos_of_lt_pi H H'
  rw [Real.sin_sub_pi] at Hs
  linarith
theorem phase_signs_reverse {L:List ℂ} (h:positiveFactors L) (hs:prefixSigns L) :
    phase L≤π := by
  induction L using List.reverseRecOn with
  | nil=>simp [phase,Real.pi_pos.le]
  | append_singleton A z ih =>
    have hA:positiveFactors A:=fun w hw=>h w (List.mem_append.mpr (Or.inl hw))
    have hz:0<z.im:=h z (by simp)
    have hfp:0<Complex.arg z∧Complex.arg z<π:=positive_im_arg hz
    by_cases hnil:A=[]
    · subst A
      simpa [phase] using hfp.2.le
    have hla:0<A.length:=List.length_pos_iff.mpr hnil
    have hprefix:0<A.prod.im := by
      have H:=hs.1 A.length hla (by simp)
      rwa [List.take_append_of_le_length (le_refl _),List.take_of_length_le (le_refl _)] at H
    have hsub:prefixSigns A := by
      refine ⟨?_,hprefix.le⟩
      intro j hj hjA
      have H:=hs.1 j hj (by simp; omega)
      rwa [List.take_append_of_le_length hjA.le] at H
    have ha:=ih hA hsub
    have hlt:phase A<π := by
      by_contra H
      have heq:phase A=π:=le_antisymm ha (le_of_not_gt H)
      rw [product_im_phase,heq,Real.sin_pi,mul_zero] at hprefix
      exact (lt_irrefl _) hprefix
    rw [phase_append]
    rw [show phase [z]=Complex.arg z by simp [phase]]
    by_contra H
    have hsum:phase A+Complex.arg z<2*π:=by linarith [hfp.2]
    have hp := sin_negative_pi_two_pi (lt_of_not_ge H) hsum
    have hf:=hs.2
    rw [product_im_phase,phase_append] at hf
    rw [show phase [z]=Complex.arg z by simp [phase]] at hf
    exact (not_le_of_gt (mul_neg_of_pos_of_neg (product_norm_pos h) hp)) hf

theorem phase_signs_iff {L:List ℂ} (h:positiveFactors L) (hne:L≠[]) :
    phase L≤π ↔ prefixSigns L :=
  ⟨phase_signs_forward h hne,phase_signs_reverse h⟩
end
end Polyharmonic

#print axioms Polyharmonic.phase
#print axioms Polyharmonic.positiveFactors
#print axioms Polyharmonic.prefixSigns
#print axioms Polyharmonic.positive_im_arg
#print axioms Polyharmonic.product_norm_pos
#print axioms Polyharmonic.product_polar
#print axioms Polyharmonic.product_im_phase
#print axioms Polyharmonic.phase_append
#print axioms Polyharmonic.phase_nonneg
#print axioms Polyharmonic.phase_pos
#print axioms Polyharmonic.prefix_positive
#print axioms Polyharmonic.suffix_positive
#print axioms Polyharmonic.phase_signs_forward
#print axioms Polyharmonic.sin_negative_pi_two_pi
#print axioms Polyharmonic.phase_signs_reverse
#print axioms Polyharmonic.phase_signs_iff
