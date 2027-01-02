import Mathlib.Data.Real.Basic
import Mathlib.Tactic
open scoped BigOperators
namespace Erdos318
variable {A : Type*}
noncomputable def weightSum (w : A→ℝ) (s : Finset A) : ℝ := ∑ x∈s,w x
def Good (ε K a b : ℝ) : Prop := 0<b ∧ (1+ε)*b<a ∧ a≤K*b
noncomputable def greedySub (ε a b w : ℝ) : Bool :=
  decide ((a-w)/(1+ε)≤b)
noncomputable def greedyStep (ε a b w : ℝ) : ℝ×ℝ :=
  (a-w,if greedySub ε a b w then b-w else b)
theorem greedy_step_good {ε K a b w : ℝ} (he : 0<ε) (hK : (1+ε)^2≤K*ε)
    (hw : 0<w) (hmargin : (1+ε)^2*w<a-w) (hg : Good ε K a b) :
    Good ε K (greedyStep ε a b w).1 (greedyStep ε a b w).2 := by
  rcases hg with ⟨hb,hab,hupper⟩
  have he1 : 0<1+ε := by linarith
  unfold greedyStep greedySub Good
  split
  next h =>
    have hsub : a-w≤(1+ε)*b := by
      have hh : (a-w)/(1+ε)≤b := of_decide_eq_true h
      exact (div_le_iff₀ he1).mp hh |>.trans_eq (mul_comm b (1+ε))
    have hbgt : (1+ε)*w<b := by
      by_contra! hn
      have hh := mul_le_mul_of_nonneg_left hn he1.le
      nlinarith [hmargin,hsub]
    have hbpos : 0<b-w := by nlinarith [mul_pos he hw]
    have hKpos : 0<K := by
      by_contra! hn
      nlinarith [mul_nonpos_of_nonpos_of_nonneg hn he.le,sq_nonneg (1+ε)]
    refine ⟨hbpos,?_,?_⟩
    · nlinarith [mul_pos he hw]
    · have h1 : (1+ε)*b≤(1+ε)^2*(b-w)/ε := by
        apply (le_div_iff₀ he).2
        nlinarith [mul_nonneg (sub_nonneg.mpr hbgt.le) he1.le]
      have h2 : (1+ε)^2*(b-w)/ε≤K*(b-w) := by
        apply (div_le_iff₀ he).2
        nlinarith [mul_le_mul_of_nonneg_right hK hbpos.le]
      linarith
  next h =>
    have hh : ¬(a-w)/(1+ε)≤b := by simpa using h
    refine ⟨hb,?_,by linarith⟩
    simpa [mul_comm] using (lt_div_iff₀ he1).mp (lt_of_not_ge hh)
noncomputable def greedy (ε : ℝ) (w : A→ℝ) (a b : ℝ) : List A→List A×ℝ×ℝ
  | [] => ([],a,b)
  | x::xs =>
    let s := greedyStep ε a b (w x)
    let r := greedy ε w s.1 s.2 xs
    (if greedySub ε a b (w x) then x::r.1 else r.1,r.2)
theorem greedy_selected_sublist (ε : ℝ) (w : A→ℝ) (a b : ℝ) (xs : List A) :
    (greedy ε w a b xs).1.Sublist xs := by
  induction xs generalizing a b with
  | nil => simp [greedy]
  | cons x xs ih =>
    unfold greedy
    dsimp only
    split
    · exact List.Sublist.cons_cons x (ih _ _)
    · exact List.Sublist.cons x (ih _ _)
theorem greedy_state_a (ε : ℝ) (w : A→ℝ) (a b : ℝ) (xs : List A) :
    (greedy ε w a b xs).2.1=a-(xs.map w).sum := by
  induction xs generalizing a b with
  | nil => simp [greedy]
  | cons x xs ih =>
    unfold greedy
    dsimp only
    rw [ih]
    simp [greedyStep]
    ring
theorem greedy_state_b (ε : ℝ) (w : A→ℝ) (a b : ℝ) (xs : List A) :
    (greedy ε w a b xs).2.2=b-((greedy ε w a b xs).1.map w).sum := by
  induction xs generalizing a b with
  | nil => simp [greedy]
  | cons x xs ih =>
    unfold greedy
    dsimp only
    rw [ih]
    unfold greedyStep
    dsimp only
    split <;> (simp_all; try ring)
theorem greedy_good {ε K : ℝ} (he : 0<ε) (hK : (1+ε)^2≤K*ε)
    (w : A→ℝ) (xs : List A) (a b : ℝ) (hg : Good ε K a b)
    (hpos : ∀ x∈xs,0<w x)
    (hmargin : ∀ pre x post, xs=pre++x::post→(1+ε)^2*w x<a-(pre.map w).sum-w x) :
    Good ε K (greedy ε w a b xs).2.1 (greedy ε w a b xs).2.2 := by
  induction xs generalizing a b with
  | nil => simpa [greedy] using hg
  | cons x xs ih =>
    unfold greedy
    dsimp only
    apply ih
    · apply greedy_step_good he hK (hpos x (by simp))
      · simpa using hmargin [] x xs rfl
      · exact hg
    · intro y hy
      exact hpos y (by simp [hy])
    · intro pre y post hh
      have h := hmargin (x::pre) y post (by simpa using congrArg (List.cons x) hh)
      simp [greedyStep] at *
      linarith
end Erdos318

#print axioms Erdos318.weightSum
#print axioms Erdos318.Good
#print axioms Erdos318.greedySub
#print axioms Erdos318.greedyStep
#print axioms Erdos318.greedy_step_good
#print axioms Erdos318.greedy
#print axioms Erdos318.greedy_selected_sublist
#print axioms Erdos318.greedy_state_a
#print axioms Erdos318.greedy_state_b
#print axioms Erdos318.greedy_good
