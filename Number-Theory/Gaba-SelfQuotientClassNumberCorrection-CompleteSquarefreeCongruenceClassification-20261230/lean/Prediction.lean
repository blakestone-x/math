import Mathlib.Tactic

namespace FiniteCongruencePrediction
open Finset
variable {G Q S : Type*} [Fintype G] [Fintype Q] [Fintype S] [DecidableEq Q] [DecidableEq S]

def score (q : G→Q) (c : G→S) (y : Q) (s : S) : ℕ :=
  (univ.filter fun x => q x=y ∧ c x=s).card

def fiberCount (q : G→Q) (y : Q) : ℕ :=
  (univ.filter fun x => q x=y).card

def best (q : G→Q) (c : G→S) (y : Q) : ℕ :=
  univ.sup (score q c y)

def bestTotal (q : G→Q) (c : G→S) : ℕ := ∑ y, best q c y

def correct (q : G→Q) (c : G→S) (f : Q→S) : ℕ :=
  (univ.filter fun x => c x=f (q x)).card

omit [Fintype Q] [Fintype S] in
theorem score_eq_sum (q : G→Q) (c : G→S) (y : Q) (s : S) :
    score q c y s=∑ x, if q x=y ∧ c x=s then 1 else 0 := by simp only [score,card_filter]

omit [Fintype Q] [Fintype S] in
theorem score_le_fiber (q : G→Q) (c : G→S) (y : Q) (s : S) :
    score q c y s≤fiberCount q y := by
  apply card_le_card
  intro x hx
  exact mem_filter.mpr ⟨mem_univ _,(mem_filter.mp hx).2.1⟩

omit [Fintype Q] in
theorem score_le_best (q : G→Q) (c : G→S) (y : Q) (s : S) :
    score q c y s≤best q c y := le_sup (mem_univ s)

omit [Fintype Q] in
theorem best_le_fiber (q : G→Q) (c : G→S) (y : Q) :
    best q c y≤fiberCount q y := by
  apply Finset.sup_le
  intro s _
  exact score_le_fiber q c y s

theorem fiber_sum (q : G→Q) : ∑ y,fiberCount q y=Fintype.card G := by
  classical
  simp only [fiberCount,card_filter]
  rw [sum_comm]
  simp

omit [Fintype S] in
theorem correct_eq_sum (q : G→Q) (c : G→S) (f : Q→S) :
    correct q c f=∑ y,score q c y (f y) := by
  simp only [correct,card_filter,score_eq_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro x hx
  have hh : (∑ y, if q x=y ∧ c x=f y then (1:ℕ) else 0) =
      (if c x=f (q x) then 1 else 0) := by
    rw [sum_eq_single (q x)]
    · simp
    · intro y _ hy; simp [hy.symm]
    · simp
  exact hh.symm

theorem correct_le_best (q : G→Q) (c : G→S) (f : Q→S) :
    correct q c f≤bestTotal q c := by
  rw [correct_eq_sum]
  exact sum_le_sum (fun y _ => score_le_best q c y (f y))

theorem best_attained [Nonempty S] (q : G→Q) (c : G→S) :
    ∃ f : Q→S, correct q c f=bestTotal q c := by
  classical
  have h (y : Q) : ∃ s, best q c y=score q c y s := by
    obtain ⟨s,_,hs⟩ := exists_mem_eq_sup (univ : Finset S) univ_nonempty (score q c y)
    exact ⟨s,hs⟩
  choose f hf using h
  exact ⟨f,by rw [correct_eq_sum]; simp [bestTotal,← hf]⟩

omit [Fintype Q] [Fintype S] [DecidableEq Q] in
theorem correct_le_card (q : G→Q) (c : G→S) (f : Q→S) :
    correct q c f≤Fintype.card G := card_le_univ _

theorem bestTotal_le_card (q : G→Q) (c : G→S) :
    bestTotal q c≤Fintype.card G := by
  calc
    _ ≤ ∑ y,fiberCount q y := sum_le_sum fun y _ => best_le_fiber q c y
    _ = _ := fiber_sum q

omit [Fintype Q] [Fintype S] [DecidableEq Q] in
theorem correct_full_iff (q : G→Q) (c : G→S) (f : Q→S) :
    correct q c f=Fintype.card G ↔ ∀ x,c x=f (q x) := by
  constructor
  · intro h x
    by_contra hn
    have hh : (univ.filter fun x => c x=f (q x)) ⊂ (univ : Finset G) := by
      apply Finset.ssubset_iff_subset_ne.mpr
      refine ⟨subset_univ _,?_⟩
      intro he
      have hx : x∈univ.filter (fun x => c x=f (q x)) := by rw [he]; exact mem_univ _
      exact hn (mem_filter.mp hx).2
    have hlt := card_lt_card hh
    unfold correct at h
    rw [card_univ] at hlt
    omega
  · intro h
    have he : (univ.filter fun x => c x=f (q x))=(univ : Finset G) := by ext x; simp [h]
    rw [correct,he,card_univ]

theorem best_full_iff_factors [Nonempty S] (q : G→Q) (c : G→S) :
    bestTotal q c=Fintype.card G ↔ ∃ f : Q→S, ∀ x,c x=f (q x) := by
  constructor
  · intro h
    obtain ⟨f,hf⟩ := best_attained q c
    exact ⟨f,(correct_full_iff q c f).mp (hf.trans h)⟩
  · rintro ⟨f,hf⟩
    have hc := (correct_full_iff q c f).mpr hf
    have hb := correct_le_best q c f
    have hle := bestTotal_le_card q c
    omega

theorem best_error_positive [Nonempty S] (q : G→Q) (c : G→S)
    (h : ¬∃ f : Q→S, ∀ x,c x=f (q x)) :
    1≤Fintype.card G-bestTotal q c := by
  have hn := (best_full_iff_factors q c).not.mpr h
  have hle := bestTotal_le_card q c
  omega

theorem coarse_best_le {I : Type*} [Fintype I] [DecidableEq I] [Nonempty S]
    (q : G→Q) (a : Q→I) (c : G→S) :
    bestTotal (a∘q) c≤bestTotal q c := by
  obtain ⟨f,hf⟩ := best_attained (a∘q) c
  rw [← hf]
  exact correct_le_best q c (f∘a)

section Joint
variable {B I : Type*} [Fintype B] [DecidableEq I]

def jointCorrect (q : G→Q) (a : Q→I) (b : B→I) (c : G→S) (f : B→S) : ℕ :=
  ∑ z, ∑ x, if a (q x)=b z ∧ c x=f z then 1 else 0

omit [Fintype S] in
theorem jointCorrect_eq_sum (q : G→Q) (a : Q→I) (b : B→I) (c : G→S) (f : B→S) :
    jointCorrect q a b c f = ∑ z, ∑ y, if a y=b z then score q c y (f z) else 0 := by
  unfold jointCorrect
  apply sum_congr rfl
  intro z hz
  have he : (∑ y, if a y=b z then score q c y (f z) else 0)=
      ∑ y, ∑ x, if q x=y ∧ a y=b z ∧ c x=f z then (1:ℕ) else 0 := by
    apply sum_congr rfl
    intro y _
    by_cases h : a y=b z
    · rw [if_pos h,score_eq_sum]
      apply sum_congr rfl
      intro x _
      simp [h]
    · simp [h]
  rw [he,sum_comm]
  apply sum_congr rfl
  intro x hx
  rw [sum_eq_single (q x)]
  · simp
  · intro y _ hne
    simp [hne.symm]
  · simp

theorem joint_correct_bound (q : G→Q) (a : Q→I) (b : B→I) (c : G→S) (f : B→S) (C : ℕ)
    (h : ∀ y : Q, (univ.filter fun z : B => a y=b z).card=C) :
    jointCorrect q a b c f≤C*bestTotal q c := by
  rw [jointCorrect_eq_sum]
  calc
    _ ≤ ∑ z, ∑ y, if a y=b z then best q c y else 0 := by
      apply sum_le_sum
      intro z _
      apply sum_le_sum
      intro y _
      split
      · exact score_le_best q c y (f z)
      · rfl
    _ = _ := by
      rw [sum_comm,bestTotal,mul_sum]
      apply sum_congr rfl
      intro y _
      rw [← sum_filter]
      simp [h y]

omit [Fintype Q] [DecidableEq Q] in
theorem joint_total_count (q : G→Q) (a : Q→I) (b : B→I) (C : ℕ)
    (h : ∀ y : Q, (univ.filter fun z : B => a y=b z).card=C) :
    (∑ z, ∑ x, if a (q x)=b z then (1:ℕ) else 0)=C*Fintype.card G := by
  rw [sum_comm]
  simp_rw [← card_filter,h]
  simp [mul_comm]

theorem joint_error_bound (q : G→Q) (a : Q→I) (b : B→I) (c : G→S) (f : B→S) (C : ℕ)
    (h : ∀ y : Q, (univ.filter fun z : B => a y=b z).card=C) :
    C*(Fintype.card G-bestTotal q c)≤
      (∑ z, ∑ x, if a (q x)=b z then (1:ℕ) else 0)-jointCorrect q a b c f := by
  rw [joint_total_count q a b C h,Nat.mul_sub_left_distrib]
  have hh := joint_correct_bound q a b c f C h
  omega

theorem joint_fine_attained [Nonempty S] (q : G→Q) (b : B→Q) (c : G→S) (C : ℕ)
    (h : ∀ y : Q, (univ.filter fun z : B => y=b z).card=C) :
    ∃ f : B→S, jointCorrect q id b c f=C*bestTotal q c := by
  classical
  have hh (y : Q) : ∃ s, best q c y=score q c y s := by
    obtain ⟨s,_,hs⟩ := exists_mem_eq_sup (univ : Finset S) univ_nonempty (score q c y)
    exact ⟨s,hs⟩
  choose g hg using hh
  let f := g∘b
  refine ⟨f,?_⟩
  rw [jointCorrect_eq_sum]
  have he : (∑ z, ∑ y, if id y=b z then score q c y (f z) else 0) =
      ∑ z, ∑ y, if y=b z then best q c y else 0 := by
    apply sum_congr rfl
    intro z _
    apply sum_congr rfl
    intro y _
    change (if y=b z then score q c y (g (b z)) else 0)=_
    split
    · rename_i heq
      rw [← heq,← hg]
    · rfl
  rw [he,sum_comm,bestTotal,mul_sum]
  apply sum_congr rfl
  intro y _
  rw [← sum_filter]
  simp [h y]

theorem joint_normalized_error_bound (q : G→Q) (a : Q→I) (b : B→I) (c : G→S)
    (f : B→S) (C : ℕ) (hC : 0<C) (hG : 0<Fintype.card G)
    (h : ∀ y : Q, (univ.filter fun z : B => a y=b z).card=C) :
    1-((bestTotal q c : ℕ):ℝ)/Fintype.card G ≤
      (((∑ z, ∑ x, if a (q x)=b z then (1:ℕ) else 0)-jointCorrect q a b c f : ℕ):ℝ)/
        ((C:ℝ)*Fintype.card G) := by
  have hc : (0:ℝ)<C := by exact_mod_cast hC
  have hg : (0:ℝ)<Fintype.card G := by exact_mod_cast hG
  have hbest := bestTotal_le_card q c
  have hbound := joint_error_bound q a b c f C h
  apply (le_div_iff₀ (mul_pos hc hg)).mpr
  have hcast : ((C*(Fintype.card G-bestTotal q c):ℕ):ℝ) ≤
      (((∑ z, ∑ x, if a (q x)=b z then (1:ℕ) else 0)-jointCorrect q a b c f : ℕ):ℝ) := by
    exact_mod_cast hbound
  rw [Nat.cast_mul,Nat.cast_sub hbest] at hcast
  calc
    _ = (C:ℝ)*((Fintype.card G:ℝ)-bestTotal q c) := by field_simp
    _ ≤ _ := hcast

theorem nonfactor_uniform_error [Nonempty S] (q : G→Q) (a : Q→I) (b : B→I) (c : G→S)
    (f : B→S) (C : ℕ) (hC : 0<C) (hG : 0<Fintype.card G)
    (h : ∀ y : Q, (univ.filter fun z : B => a y=b z).card=C)
    (hn : ¬∃ f : Q→S, ∀ x,c x=f (q x)) :
    (1:ℝ)/Fintype.card G ≤
      (((∑ z, ∑ x, if a (q x)=b z then (1:ℕ) else 0)-jointCorrect q a b c f : ℕ):ℝ)/
        ((C:ℝ)*Fintype.card G) := by
  have hg : (0:ℝ)<Fintype.card G := by exact_mod_cast hG
  apply le_trans _ (joint_normalized_error_bound q a b c f C hC hG h)
  have hh := best_error_positive q c hn
  have hbest := bestTotal_le_card q c
  have hcast : (1:ℝ)≤((Fintype.card G-bestTotal q c:ℕ):ℝ) := by exact_mod_cast hh
  rw [Nat.cast_sub hbest] at hcast
  apply (mul_le_mul_iff_of_pos_right hg).mp
  field_simp
  linarith

end Joint
end FiniteCongruencePrediction

#print axioms FiniteCongruencePrediction.score_eq_sum
#print axioms FiniteCongruencePrediction.score_le_fiber
#print axioms FiniteCongruencePrediction.score_le_best
#print axioms FiniteCongruencePrediction.best_le_fiber
#print axioms FiniteCongruencePrediction.fiber_sum
#print axioms FiniteCongruencePrediction.correct_eq_sum
#print axioms FiniteCongruencePrediction.correct_le_best
#print axioms FiniteCongruencePrediction.best_attained
#print axioms FiniteCongruencePrediction.correct_le_card
#print axioms FiniteCongruencePrediction.bestTotal_le_card
#print axioms FiniteCongruencePrediction.correct_full_iff
#print axioms FiniteCongruencePrediction.best_full_iff_factors
#print axioms FiniteCongruencePrediction.best_error_positive
#print axioms FiniteCongruencePrediction.coarse_best_le
#print axioms FiniteCongruencePrediction.jointCorrect_eq_sum
#print axioms FiniteCongruencePrediction.joint_correct_bound
#print axioms FiniteCongruencePrediction.joint_total_count
#print axioms FiniteCongruencePrediction.joint_error_bound
#print axioms FiniteCongruencePrediction.joint_fine_attained
#print axioms FiniteCongruencePrediction.joint_normalized_error_bound
#print axioms FiniteCongruencePrediction.nonfactor_uniform_error
