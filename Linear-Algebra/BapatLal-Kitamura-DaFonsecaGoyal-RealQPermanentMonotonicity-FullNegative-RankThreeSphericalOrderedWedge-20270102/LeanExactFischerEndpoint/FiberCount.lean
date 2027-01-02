import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Pi
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic
open scoped BigOperators
namespace BapatFischer
variable {I J B : Type*}
abbrev Matching (f : I→B) (g : J→B) := {e : I≃J // ∀ i,f i=g (e i)}
def fiberOfMatching (f : I→B) (g : J→B) (m : Matching f g) (a : B) :
    {i // f i=a}≃{j // g j=a} :=
  m.1.subtypeEquiv (fun i=>by rw [m.2 i])
def matchingFiberEquiv (f : I→B) (g : J→B) :
    Matching f g≃(∀ a : B,{i // f i=a} ≃ {j // g j=a}) where
  toFun m := fiberOfMatching f g m
  invFun e := ⟨Equiv.ofFiberEquiv e,fun i=>(Equiv.ofFiberEquiv_map e i).symm⟩
  left_inv m := by
    apply Subtype.ext
    apply Equiv.ext
    intro i
    rfl
  right_inv e := by
    funext a
    apply Equiv.ext
    rintro ⟨i,hi⟩
    subst a
    rfl
variable [Fintype I] [Fintype J] [Fintype B] [DecidableEq I] [DecidableEq J] [DecidableEq B]
def fiberCount (f : I→B) (a : B) : ℕ := Fintype.card {i // f i=a}
noncomputable def matchingWeight (f : I→B) (g : J→B) : ℕ :=
  if ∀ a,fiberCount f a=fiberCount g a then ∏ a,(fiberCount f a).factorial else 0
theorem card_matching (f : I→B) (g : J→B) :
  Fintype.card (Matching f g)=matchingWeight f g := by
  classical
  unfold matchingWeight
  by_cases h : ∀ a,fiberCount f a=fiberCount g a
  · rw [if_pos h,Fintype.card_congr (matchingFiberEquiv f g),Fintype.card_pi]
    apply Finset.prod_congr rfl
    intro a ha
    exact Fintype.card_equiv (Fintype.equivOfCardEq (h a))
  · rw [if_neg h]
    letI : IsEmpty (Matching f g) := ⟨fun m=>h (fun a=>Fintype.card_congr (fiberOfMatching f g m a))⟩
    simp
theorem card_matching_filter (f : I→B) (g : J→B) :
  ((Finset.univ : Finset (I≃J)).filter (fun e=>∀ i,f i=g (e i))).card=matchingWeight f g := by
  classical
  rw [← card_matching]
  exact (Fintype.card_of_subtype _ (fun e=>by simp)).symm
end BapatFischer

#print axioms BapatFischer.Matching
#print axioms BapatFischer.fiberOfMatching
#print axioms BapatFischer.matchingFiberEquiv
#print axioms BapatFischer.fiberCount
#print axioms BapatFischer.matchingWeight
#print axioms BapatFischer.card_matching
#print axioms BapatFischer.card_matching_filter
