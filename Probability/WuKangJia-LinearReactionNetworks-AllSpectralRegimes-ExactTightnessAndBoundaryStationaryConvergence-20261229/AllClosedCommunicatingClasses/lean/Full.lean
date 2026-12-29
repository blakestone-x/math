import Mathlib.Tactic

namespace ExtinctionBooleanFormal
open Finset
variable {I : Type*} [Fintype I] [DecidableEq I]

/- Finite recursive extinction trees, not a probabilistic assertion.
   A rule records the finite set of child species; multiplicities do not matter. -/
inductive Extinct (R : I→Finset I→Prop) : I→Prop
  | rule (i : I) (cs : Finset I) : R i cs → (∀ j∈cs,Extinct R j) → Extinct R i

noncomputable def step (R : I→Finset I→Prop) (S : Finset I) : Finset I := by
  classical
  exact S∪univ.filter (fun i=>∃ cs, R i cs ∧ cs⊆S)

noncomputable def stages (R : I→Finset I→Prop) : ℕ→Finset I
  | 0 => ∅
  | n+1 => step R (stages R n)

theorem mem_step (R : I→Finset I→Prop) (S : Finset I) (i : I) :
    i∈step R S ↔ i∈S ∨ ∃ cs, R i cs ∧ cs⊆S := by
  classical
  simp [step]

theorem step_inflation (R : I→Finset I→Prop) (S : Finset I) : S⊆step R S := by
  intro i hi
  exact (mem_step R S i).2 (Or.inl hi)

theorem step_mono (R : I→Finset I→Prop) {S T : Finset I} (h : S⊆T) :
    step R S⊆step R T := by
  intro i hi
  rw [mem_step] at hi ⊢
  rcases hi with hi|⟨cs,hr,hc⟩
  · exact Or.inl (h hi)
  · exact Or.inr ⟨cs,hr,hc.trans h⟩

theorem stage_monotone (R : I→Finset I→Prop) : Monotone (stages R) := by
  exact monotone_nat_of_le_succ (fun n => Finset.le_iff_subset.mpr (step_inflation R _))

theorem stage_fixed_forever (R : I→Finset I→Prop) (n : ℕ)
    (h : stages R n=stages R (n+1)) (r : ℕ) :
    stages R (n+r)=stages R n := by
  induction r with
  | zero => simp
  | succ r ih =>
    change step R (stages R (n+r))=stages R n
    rw [ih]
    exact h.symm

theorem stage_fixed_at_card (R : I→Finset I→Prop) :
    stages R (Fintype.card I+1)=stages R (Fintype.card I) := by
  let d := Fintype.card I
  by_contra h
  have hstrict : ∀ n≤d, stages R n⊂stages R (n+1) := by
    intro n hn
    have hsub : stages R n⊆stages R (n+1) := step_inflation R _
    apply ssubset_of_subset_of_ne hsub
    intro he
    have H1 := stage_fixed_forever R n he (d-n)
    have H2 := stage_fixed_forever R n he (d+1-n)
    rw [show n+(d-n)=d by omega] at H1
    rw [show n+(d+1-n)=d+1 by omega] at H2
    exact h (H2.trans H1.symm)
  have hcard : ∀ n≤d+1,n≤(stages R n).card := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      intro hn
      have hh := card_lt_card (hstrict n (by omega))
      have hprev := ih (by omega)
      omega
  have hmax : (stages R (d+1)).card≤d := Finset.card_le_univ _
  have hbig := hcard (d+1) le_rfl
  omega

theorem stage_extinct (R : I→Finset I→Prop) (n : ℕ) (i : I)
    (hi : i∈stages R n) : Extinct R i := by
  induction n generalizing i with
  | zero => simp [stages] at hi
  | succ n ih =>
    change i∈step R (stages R n) at hi
    rcases (mem_step R _ i).1 hi with h|⟨cs,hr,hc⟩
    · exact ih i h
    · exact Extinct.rule i cs hr (fun j hj=>ih j (hc hj))

theorem extinct_iff_final (R : I→Finset I→Prop) (i : I) :
    Extinct R i ↔ i∈stages R (Fintype.card I) := by
  constructor
  · intro h
    induction h with
    | rule i cs hr hc ih =>
      have H : i∈step R (stages R (Fintype.card I)) :=
        (mem_step R _ i).2 (Or.inr ⟨cs,hr,ih⟩)
      change i∈stages R (Fintype.card I+1) at H
      rwa [stage_fixed_at_card R] at H
  · exact stage_extinct R _ i

omit [Fintype I] [DecidableEq I] in
theorem immortal_rule (R : I→Finset I→Prop) {i : I} {cs : Finset I}
    (hi : ¬Extinct R i) (hr : R i cs) : ∃ j∈cs, ¬Extinct R j := by
  classical
  by_contra h
  apply hi
  exact Extinct.rule i cs hr (by simpa only [not_exists,not_and,not_not] using h)

noncomputable def immortalCount (R : I→Finset I→Prop) (xs : List I) : ℕ := by
  classical
  exact (xs.filter (fun i=>decide (¬Extinct R i))).length

omit [Fintype I] [DecidableEq I] in
theorem immortalCount_append (R : I→Finset I→Prop) (xs ys : List I) :
    immortalCount R (xs++ys)=immortalCount R xs+immortalCount R ys := by
  classical
  simp [immortalCount]

omit [Fintype I] [DecidableEq I] in
theorem immortalCount_cons (R : I→Finset I→Prop) (i : I) (xs : List I) :
    immortalCount R (i::xs)=immortalCount R [i]+immortalCount R xs := by
  exact immortalCount_append R [i] xs

omit [Fintype I] in
theorem immortal_offspring_count (R : I→Finset I→Prop) (i : I) (cs : List I)
    (hi : ¬Extinct R i) (hr : R i cs.toFinset) : 1 ≤ immortalCount R cs := by
  classical
  obtain ⟨j,hj,himm⟩:=immortal_rule R hi hr
  have hmem : j∈cs := List.mem_toFinset.mp hj
  have hf : j∈cs.filter (fun i=>decide (¬Extinct R i)) :=
    List.mem_filter.mpr ⟨hmem,by simp [himm]⟩
  unfold immortalCount
  have hne : cs.filter (fun i=>decide (¬Extinct R i))≠[] := by
    intro h; rw [h] at hf; exact List.not_mem_nil hf
  exact Nat.one_le_iff_ne_zero.mpr (fun h=>hne (List.length_eq_zero_iff.mp h))

inductive ReactionStep (R : I→Finset I→Prop) (B : List I→Prop) :
    List I→List I→Prop
  | replace (pre post : List I) (i : I) (cs : List I) :
      R i cs.toFinset → ReactionStep R B (pre++i::post) (pre++cs++post)
  | immigrate (xs cs : List I) : B cs → ReactionStep R B xs (xs++cs)
  | reorder (xs ys : List I) : xs.Perm ys → ReactionStep R B xs ys

omit [Fintype I] in
theorem immortal_monotone (R : I→Finset I→Prop) (B : List I→Prop)
    {xs ys : List I} (h : ReactionStep R B xs ys) :
    immortalCount R xs ≤ immortalCount R ys := by
  classical
  cases h with
  | replace pre post i cs hr =>
    rw [immortalCount_append,immortalCount_cons,immortalCount_append,immortalCount_append]
    by_cases h : Extinct R i
    · have hh : immortalCount R [i]=0 := by simp [immortalCount,h]
      rw [hh]
      omega
    · have hh : immortalCount R [i]=1 := by simp [immortalCount,h]
      rw [hh]
      have H := immortal_offspring_count R i cs h hr
      omega
  | immigrate xs cs hb => simp [immortalCount_append]
  | reorder xs ys hp =>
    unfold immortalCount
    exact (List.Perm.length_eq (hp.filter _)).le

inductive Reach (R : I→Finset I→Prop) (B : List I→Prop) :
    List I→List I→Prop
  | refl xs : Reach R B xs xs
  | next {xs ys zs} : Reach R B xs ys → ReactionStep R B ys zs → Reach R B xs zs

omit [Fintype I] in
theorem reachable_monotone (R : I→Finset I→Prop) (B : List I→Prop)
    {xs ys : List I} (h : Reach R B xs ys) :
    immortalCount R xs ≤ immortalCount R ys := by
  induction h with
  | refl => rfl
  | next _ hh ih => exact ih.trans (immortal_monotone R B hh)

omit [Fintype I] in
theorem mutual_constant (R : I→Finset I→Prop) (B : List I→Prop)
    {xs ys : List I} (h : Reach R B xs ys) (h' : Reach R B ys xs) :
    immortalCount R xs=immortalCount R ys :=
  le_antisymm (reachable_monotone R B h) (reachable_monotone R B h')

omit [Fintype I] in
theorem communicating_replacement_count (R : I→Finset I→Prop) (B : List I→Prop)
    (pre post cs : List I) (i : I) (hr : R i cs.toFinset)
    (hback : Reach R B (pre++cs++post) (pre++i::post)) :
    immortalCount R cs=immortalCount R [i] := by
  have hforward : Reach R B (pre++i::post) (pre++cs++post) :=
    Reach.next (Reach.refl _) (ReactionStep.replace pre post i cs hr)
  have H := mutual_constant R B hforward hback
  rw [immortalCount_append,immortalCount_cons,immortalCount_append,immortalCount_append] at H
  omega

omit [Fintype I] in
theorem communicating_immortal_rule (R : I→Finset I→Prop) (B : List I→Prop)
    (pre post cs : List I) (i : I) (hr : R i cs.toFinset) (hi : ¬Extinct R i)
    (hback : Reach R B (pre++cs++post) (pre++i::post)) :
    immortalCount R cs=1 := by
  classical
  rw [communicating_replacement_count R B pre post cs i hr hback]
  simp [immortalCount,hi]

omit [Fintype I] in
theorem communicating_immigration (R : I→Finset I→Prop) (B : List I→Prop)
    (xs cs : List I) (hb : B cs) (hback : Reach R B (xs++cs) xs) :
    immortalCount R cs=0 := by
  have H := mutual_constant R B (Reach.next (Reach.refl xs) (ReactionStep.immigrate xs cs hb)) hback
  rw [immortalCount_append] at H
  omega

end ExtinctionBooleanFormal
#print axioms ExtinctionBooleanFormal.mem_step
#print axioms ExtinctionBooleanFormal.step_inflation
#print axioms ExtinctionBooleanFormal.step_mono
#print axioms ExtinctionBooleanFormal.stage_monotone
#print axioms ExtinctionBooleanFormal.stage_fixed_forever
#print axioms ExtinctionBooleanFormal.stage_fixed_at_card
#print axioms ExtinctionBooleanFormal.stage_extinct
#print axioms ExtinctionBooleanFormal.extinct_iff_final
#print axioms ExtinctionBooleanFormal.immortal_rule
#print axioms ExtinctionBooleanFormal.immortalCount_append
#print axioms ExtinctionBooleanFormal.immortalCount_cons
#print axioms ExtinctionBooleanFormal.immortal_offspring_count
#print axioms ExtinctionBooleanFormal.immortal_monotone
#print axioms ExtinctionBooleanFormal.reachable_monotone
#print axioms ExtinctionBooleanFormal.mutual_constant
#print axioms ExtinctionBooleanFormal.communicating_replacement_count
#print axioms ExtinctionBooleanFormal.communicating_immortal_rule
#print axioms ExtinctionBooleanFormal.communicating_immigration
