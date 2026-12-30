import Mathlib.Tactic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
namespace Switching
set_option maxHeartbeats 0
set_option maxRecDepth 10000
inductive Vtx (I C : Type*) (n : Nat) where
| P : I → Vtx I C n
| Q : I → Vtx I C n
| A : C → Vtx I C n
| B : C → Vtx I C n
| hub : Fin n → Vtx I C n
deriving DecidableEq
open Vtx
variable {I C : Type*} {n : Nat}
def Adj (cls : I→C) : Vtx I C n → Vtx I C n → Prop
| P i,Q j => i=j
| Q i,P j => i=j
| Q i,A c => cls i=c
| A c,Q i => cls i=c
| A c,B d => c=d
| B c,A d => c=d
| B _,hub _ => True
| hub _,B _ => True
| hub j,hub k => j≠k
| _,_ => False
structure LocalMatching (cls : I→C) (X : Finset I) (n : Nat) where
  mate : Vtx I C n → Vtx I C n
  invol : Function.Involutive mate
  fixed : ∀ i, mate (P i)=P i ↔ i∈X
  valid : ∀ v, Adj cls v (mate v) ∨ ∃ i∈X,v=P i ∧ mate v=v
namespace LocalMatching
variable {cls : I→C} {X : Finset I} (M : LocalMatching cls X n)
theorem internal (v : Vtx I C n) (h : ∀ i, v≠P i) : Adj cls v (M.mate v) := by
  rcases M.valid v with h|⟨i,hi,hv,hm⟩
  · exact h
  · exact False.elim (h i hv)
theorem mateP_unselected (i : I) (hi : i∉X) : M.mate (P i)=Q i := by
  rcases M.valid (P i) with h|⟨j,hj,he,hm⟩
  · cases hh : M.mate (P i) <;> simp [hh,Adj] at h ⊢
    exact h.symm
  · have he' : i=j := Vtx.P.inj he
    exact False.elim (hi (he' ▸ hj))
theorem selected_Q (i : I) (hi : i∈X) : M.mate (Q i)=A (cls i) := by
  have hh := M.internal (Q i) (by intro j h; cases h)
  cases he : M.mate (Q i) <;> simp [he,Adj] at hh
  · rename_i a
    subst a
    have h := M.invol (Q i)
    rw [he,(M.fixed i).2 hi] at h
    cases h
  · rename_i c
    subst c
    rfl
theorem selected_A (i : I) (hi : i∈X) : M.mate (A (cls i))=Q i := by
  have h := M.invol (Q i)
  rw [M.selected_Q i hi] at h
  exact h
include M in
theorem class_inj : Set.InjOn cls (↑X : Set I) := by
  intro i hi j hj h
  have h1 := M.selected_A i hi
  rw [h,M.selected_A j hj] at h1
  exact Vtx.Q.inj h1.symm
theorem selected_B (i : I) (hi : i∈X) : ∃ h : Fin n, M.mate (B (cls i))=hub h := by
  have hh := M.internal (B (cls i)) (by intro j h; cases h)
  cases he : M.mate (B (cls i)) <;> simp [he,Adj] at hh
  · rename_i c
    subst c
    have h := M.invol (B (cls i))
    rw [he,M.selected_A i hi] at h
    cases h
  · exact ⟨_,rfl⟩
theorem hub_selected (h : Fin n) (c : C) (hc : M.mate (hub h)=B c) :
    ∃ i∈X, cls i=c := by
  have hB := M.invol (hub h)
  rw [hc] at hB
  have hh := M.internal (A c) (by intro j h; cases h)
  cases he : M.mate (A c) <;> simp [he,Adj] at hh
  · rename_i i
    refine ⟨i,?_,hh⟩
    by_contra hn
    have hP := M.mateP_unselected i hn
    have hQ := M.invol (A c)
    rw [he] at hQ
    have hP' := M.invol (P i)
    rw [hP] at hP'
    rw [hQ] at hP'
    cases hP'
  · rename_i d
    subst d
    have hA := M.invol (A c)
    rw [he,hB] at hA
    cases hA
noncomputable def hubOf (i : {i // i∈X}) : Fin n := Classical.choose (M.selected_B i.val i.property)
theorem hubOf_spec (i : {i // i∈X}) : M.mate (B (cls i.val))=hub (M.hubOf i) :=
  Classical.choose_spec (M.selected_B i.val i.property)
theorem hubOf_inj : Function.Injective M.hubOf := by
  intro i j h
  have he : M.mate (B (cls i.val))=M.mate (B (cls j.val)) := by rw [M.hubOf_spec i,M.hubOf_spec j,h]
  have he' := Vtx.B.inj (M.invol.injective he)
  exact Subtype.ext (M.class_inj i.property j.property he')
include M in
theorem card_le : X.card≤n := by
  have h := Fintype.card_le_of_injective M.hubOf M.hubOf_inj
  simpa using h
theorem hubOf_surj_of_all (h : ∀ j : Fin n, ∃ c : C, M.mate (hub j)=B c) :
    Function.Surjective M.hubOf := by
  intro j
  obtain ⟨c,hc⟩ := h j
  obtain ⟨i,hi,hci⟩ := M.hub_selected j c hc
  refine ⟨⟨i,hi⟩,?_⟩
  have hh := M.hubOf_spec ⟨i,hi⟩
  have hB := M.invol (hub j)
  rw [hc] at hB
  change M.mate (B (cls i))=hub (M.hubOf ⟨i,hi⟩) at hh
  rw [hci,hB] at hh
  exact Vtx.hub.inj hh.symm
theorem card_eq_of_all (h : ∀ j : Fin n, ∃ c : C, M.mate (hub j)=B c) : X.card=n := by
  have he := Fintype.card_of_bijective ⟨M.hubOf_inj,M.hubOf_surj_of_all h⟩
  simpa using he
theorem terminal_card (M : LocalMatching cls X 1) : X.card=1 := by
  apply M.card_eq_of_all
  intro j
  have hh := M.internal (hub j) (by intro i h; cases h)
  cases he : M.mate (hub j) <;> simp [he,Adj] at hh
  · exact ⟨_,rfl⟩
  · exact False.elim (hh (Subsingleton.elim _ _))
theorem nonterminal_card (M : LocalMatching cls X 2) : X.card=0 ∨ X.card=2 := by
  classical
  by_cases h : X.Nonempty
  · right
    obtain ⟨i,hi⟩ := h
    obtain ⟨j,hj⟩ := M.selected_B i hi
    have hB := M.invol (B (cls i))
    rw [hj] at hB
    apply M.card_eq_of_all
    intro k
    have hh := M.internal (hub k) (by intro i h; cases h)
    cases he : M.mate (hub k) <;> simp [he,Adj] at hh
    · exact ⟨_,rfl⟩
    · rename_i r
      have hkr := M.invol (hub k)
      rw [he] at hkr
      have hcases : k=j ∨ r=j := by
        fin_cases k <;> fin_cases r <;> fin_cases j <;> simp_all
      rcases hcases with h|h
      · subst k
        rw [hB] at he
        cases he
      · subst r
        rw [hB] at hkr
        cases hkr
  · left
    exact Finset.card_eq_zero.mpr (Finset.not_nonempty_iff_eq_empty.mp h)
end LocalMatching
namespace Construction
variable {cls : I→C} {X : Finset I}
open Classical in
noncomputable def pick (c : C) : Option {i // i∈X} :=
  if h : ∃ i : {i // i∈X}, cls i.val=c then some (Classical.choose h) else none
theorem pick_spec {c : C} {i : {i // i∈X}} (h : pick (cls:=cls) (X:=X) c=some i) :
    cls i.val=c := by
  classical
  unfold pick at h
  split at h
  · rename_i he
    have hh := Classical.choose_spec he
    rw [Option.some.inj h] at hh
    exact hh
  · contradiction
theorem pick_at (hinj : Set.InjOn cls (↑X : Set I)) (i : {i // i∈X}) :
    pick (X:=X) (cls:=cls) (cls i.val)=some i := by
  classical
  unfold pick
  have he : ∃ j : {i // i∈X}, cls j.val=cls i.val := ⟨i,rfl⟩
  rw [dif_pos he]
  congr 1
  apply Subtype.ext
  exact hinj (Classical.choose he).property i.property (Classical.choose_spec he)
open Classical in
noncomputable def fullMate (e : {i // i∈X} ≃ Fin n) : Vtx I C n → Vtx I C n
| P i => if i∈X then P i else Q i
| Q i => if i∈X then A (cls i) else P i
| A c => match pick (cls:=cls) (X:=X) c with | none=>B c | some i=>Q i.val
| B c => match pick (cls:=cls) (X:=X) c with | none=>A c | some i=>hub (e i)
| hub h => B (cls (e.symm h).val)
theorem fullMate_invol (e : {i // i∈X} ≃ Fin n)
    (hinj : Set.InjOn cls (↑X : Set I)) : Function.Involutive (fullMate (cls:=cls) e) := by
  classical
  intro v
  cases v with
  | P i =>
    by_cases hi:i∈X <;> simp [fullMate,hi]
  | Q i =>
    by_cases hi:i∈X
    · have hp := pick_at hinj ⟨i,hi⟩
      simp [fullMate,hi,hp]
    · simp [fullMate,hi]
  | A c =>
    cases hp : pick (cls:=cls) (X:=X) c with
    | none => simp [fullMate,hp]
    | some i =>
      have hc := pick_spec hp
      simp [fullMate,hp,i.property,hc]
  | B c =>
    cases hp : pick (cls:=cls) (X:=X) c with
    | none => simp [fullMate,hp]
    | some i =>
      have hc := pick_spec hp
      simp [fullMate,hp,hc]
  | hub j =>
    have hp := pick_at hinj (e.symm j)
    simp [fullMate,hp]
theorem fullMate_fixed (e : {i // i∈X} ≃ Fin n) (i : I) :
    fullMate (cls:=cls) e (P i)=P i ↔ i∈X := by
  classical
  by_cases hi:i∈X <;> simp [fullMate,hi]
theorem fullMate_valid (e : {i // i∈X} ≃ Fin n) (v : Vtx I C n) :
    Adj cls v (fullMate (cls:=cls) e v) ∨
      ∃ i∈X,v=P i ∧ fullMate (cls:=cls) e v=v := by
  classical
  cases v with
  | P i =>
    by_cases hi:i∈X <;> simp [fullMate,hi,Adj]
  | Q i =>
    by_cases hi:i∈X <;> simp [fullMate,hi,Adj]
  | A c =>
    cases hp : pick (cls:=cls) (X:=X) c with
    | none => simp [fullMate,hp,Adj]
    | some i => simp [fullMate,hp,Adj,pick_spec hp]
  | B c =>
    cases hp : pick (cls:=cls) (X:=X) c <;> simp [fullMate,hp,Adj]
  | hub h => simp [fullMate,Adj]
noncomputable def allHubsMatching (hcard : X.card=n)
    (hinj : Set.InjOn cls (↑X : Set I)) : LocalMatching cls X n :=
  let e := Fintype.equivFinOfCardEq (by simpa using hcard : Fintype.card {i // i∈X}=n)
  ⟨fullMate e,fullMate_invol e hinj,fullMate_fixed e,fullMate_valid e⟩
def emptyMate : Vtx I C 2→Vtx I C 2
| P i=>Q i
| Q i=>P i
| A c=>B c
| B c=>A c
| hub h=>hub (if h=0 then 1 else 0)
def emptyMatching (cls : I→C) : LocalMatching cls ∅ 2 where
  mate := emptyMate
  invol := by
    intro v
    cases v with
    | P i => rfl
    | Q i => rfl
    | A c => rfl
    | B c => rfl
    | hub h => fin_cases h <;> rfl
  fixed := by intro i; simp [emptyMate]
  valid := by
    intro v
    cases v with
    | P i => simp [emptyMate,Adj]
    | Q i => simp [emptyMate,Adj]
    | A c => simp [emptyMate,Adj]
    | B c => simp [emptyMate,Adj]
    | hub h => fin_cases h <;> simp [emptyMate,Adj]
end Construction
theorem terminal_iff (cls : I→C) (X : Finset I) :
    Nonempty (LocalMatching cls X 1) ↔ X.card=1 := by
  constructor
  · rintro ⟨M⟩
    exact M.terminal_card
  · intro h
    refine ⟨Construction.allHubsMatching h ?_⟩
    intro i hi j hj _
    exact (Finset.card_le_one.mp (show X.card≤1 by omega)) i hi j hj
theorem nonterminal_iff (cls : I→C) (X : Finset I) :
    Nonempty (LocalMatching cls X 2) ↔ X.card=0 ∨ (X.card=2 ∧ Set.InjOn cls (↑X : Set I)) := by
  constructor
  · rintro ⟨M⟩
    rcases M.nonterminal_card with h|h
    · exact Or.inl h
    · exact Or.inr ⟨h,M.class_inj⟩
  · rintro (h|⟨h,hinj⟩)
    · have he := Finset.card_eq_zero.mp h
      subst X
      exact ⟨Construction.emptyMatching cls⟩
    · exact ⟨Construction.allHubsMatching h hinj⟩
end Switching
#print axioms Switching.LocalMatching.internal
#print axioms Switching.LocalMatching.mateP_unselected
#print axioms Switching.LocalMatching.selected_Q
#print axioms Switching.LocalMatching.selected_A
#print axioms Switching.LocalMatching.class_inj
#print axioms Switching.LocalMatching.selected_B
#print axioms Switching.LocalMatching.hub_selected
#print axioms Switching.LocalMatching.hubOf_spec
#print axioms Switching.LocalMatching.hubOf_inj
#print axioms Switching.LocalMatching.card_le
#print axioms Switching.LocalMatching.hubOf_surj_of_all
#print axioms Switching.LocalMatching.card_eq_of_all
#print axioms Switching.LocalMatching.terminal_card
#print axioms Switching.LocalMatching.nonterminal_card
#print axioms Switching.Construction.pick_spec
#print axioms Switching.Construction.pick_at
#print axioms Switching.Construction.fullMate_invol
#print axioms Switching.Construction.fullMate_fixed
#print axioms Switching.Construction.fullMate_valid
#print axioms Switching.terminal_iff
#print axioms Switching.nonterminal_iff
