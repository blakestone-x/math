import Oblique.KKT
import Mathlib.Analysis.SpecialFunctions.Log.Basic
open scoped BigOperators Matrix
namespace Oblique

noncomputable def entropyTerm (a x : ℝ) := x*Real.log (x/a)-x+a
noncomputable def entropyObjective {κ : Type*} [Fintype κ] (a x : κ→ℝ) := ∑ i,entropyTerm (a i) (x i)

theorem entropyTerm_nonnegative {a x : ℝ} (ha : 0<a) (hx : 0 ≤ x) :
    0 ≤ entropyTerm a x := by
  by_cases hz : x=0
  · simp [entropyTerm,hz,ha.le]
  have hxp : 0<x := lt_of_le_of_ne hx (Ne.symm hz)
  have H := mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos (div_pos ha hxp)) hx
  rw [Real.log_div ha.ne' hxp.ne'] at H
  have he : x*(a/x-1)=a-x := by field_simp
  rw [he] at H
  unfold entropyTerm
  rw [Real.log_div hxp.ne' ha.ne']
  nlinarith

theorem entropyTerm_strict {a x : ℝ} (ha : 0<a) (hx : 0 ≤ x) (hneq : x ≠ a) :
    0<entropyTerm a x := by
  by_cases hz : x=0
  · simpa [entropyTerm,hz] using ha
  have hxp : 0<x := lt_of_le_of_ne hx (Ne.symm hz)
  have hratio : a/x ≠ 1 := by
    intro H
    apply hneq
    have he := (div_eq_iff hxp.ne').1 H
    linarith
  have H := mul_lt_mul_of_pos_left (Real.log_lt_sub_one_of_pos (div_pos ha hxp) hratio) hxp
  rw [Real.log_div ha.ne' hxp.ne'] at H
  have he : x*(a/x-1)=a-x := by field_simp
  rw [he] at H
  unfold entropyTerm
  rw [Real.log_div hxp.ne' ha.ne']
  nlinarith

theorem entropy_bregman {a b y : ℝ} (ha : 0<a) (hb : 0<b) (hy : 0 ≤ y) :
    entropyTerm a y-entropyTerm a b-(y-b)*Real.log (b/a)=entropyTerm b y := by
  by_cases h0 : y=0
  · simp [entropyTerm,h0]
  have hyp : 0<y := lt_of_le_of_ne hy (Ne.symm h0)
  unfold entropyTerm
  rw [Real.log_div hyp.ne' ha.ne',Real.log_div hb.ne' ha.ne',Real.log_div hyp.ne' hb.ne']
  ring

theorem entropy_stationarity_difference {κ : Type*} [Fintype κ] (a l y : κ→ℝ)
    (ha : ∀i,0<a i) (hl : ∀i,0 ≤ l i) (hy : ∀i,0 ≤ y i)
    (hsup : ∀i,l i=0 → y i=0)
    (hFOC : (∑ i,(y i-l i)*Real.log (l i/a i))=0) :
    entropyObjective a y-entropyObjective a l = ∑ i,entropyTerm (l i) (y i) := by
  unfold entropyObjective
  have h := Finset.sum_congr (s₁:=Finset.univ) rfl (fun i _ =>
    show entropyTerm (a i) (y i)-entropyTerm (a i) (l i)-
       (y i-l i)*Real.log (l i/a i)=entropyTerm (l i) (y i) from by
      by_cases h0 : l i=0
      · simp [h0,hsup i h0,entropyTerm]
      · exact entropy_bregman (ha i) (lt_of_le_of_ne (hl i) (Ne.symm h0)) (hy i))
  rw [Finset.sum_sub_distrib,Finset.sum_sub_distrib,hFOC,sub_zero] at h
  exact h

-- Strict global minimizer on every comparison set with the feasible support and FOC.
theorem entropy_selection {κ : Type*} [Fintype κ] (a l y : κ→ℝ)
    (ha : ∀i,0<a i) (hl : ∀i,0 ≤ l i) (hy : ∀i,0 ≤ y i)
    (hsup : ∀i,l i=0 → y i=0)
    (hFOC : (∑ i,(y i-l i)*Real.log (l i/a i))=0) :
    entropyObjective a l ≤ entropyObjective a y ∧
      (y ≠ l → entropyObjective a l<entropyObjective a y) := by
  classical
  have h := entropy_stationarity_difference a l y ha hl hy hsup hFOC
  have hnn (i : κ) : 0 ≤ entropyTerm (l i) (y i) := by
    by_cases h0 : l i=0
    · simp [h0,hsup i h0,entropyTerm]
    · exact entropyTerm_nonnegative (lt_of_le_of_ne (hl i) (Ne.symm h0)) (hy i)
  refine ⟨by linarith [Finset.sum_nonneg (fun i _ => hnn i) (s:=Finset.univ)],?_⟩
  intro hneq
  have H : ∃i,y i ≠ l i := by by_contra! H; exact hneq (funext H)
  obtain ⟨i,hi⟩ := H
  have hli : 0<l i := by
    by_contra! hn
    have he := le_antisymm hn (hl i)
    exact hi ((hsup i he).trans he.symm)
  have hp := entropyTerm_strict hli (hy i) hi
  have hsum : 0<∑ i,entropyTerm (l i) (y i) := by
    have H := Finset.single_le_sum (fun j _ => hnn j) (Finset.mem_univ i)
    exact hp.trans_le H
  linarith

theorem kkt_log_balance {ι κ : Type*} [Fintype ι] [Fintype κ]
    {P C : Matrix ι ι ℝ} {V : Matrix ι κ ℝ} {z u : ι→ℝ}
    {l y a : κ→ℝ} (hl : KKT P C V z l) (hy : KKT P C V z y) (ha : ∀i,0<a i) (s : ℝ) :
    (∑ i,(y i-l i)*Real.log ((a i*Real.exp (s-margin V u i))/a i))=0 := by
  have H : ∀ i,(a i*Real.exp (s-margin V u i))/a i=Real.exp (s-margin V u i) := by
    intro i; field_simp [(ha i).ne']
  simp only [H,Real.log_exp]
  exact affine_balance hl hy s
end Oblique

#print axioms Oblique.entropyTerm_nonnegative
#print axioms Oblique.entropyTerm_strict
#print axioms Oblique.entropy_bregman
#print axioms Oblique.entropy_stationarity_difference
#print axioms Oblique.entropy_selection
#print axioms Oblique.kkt_log_balance
