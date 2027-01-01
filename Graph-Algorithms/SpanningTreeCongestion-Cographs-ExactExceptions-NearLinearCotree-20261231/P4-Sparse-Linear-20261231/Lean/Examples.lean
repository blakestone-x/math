import Rooted
/- Concrete regressions for the model. -/
namespace Congestion.Examples
open Congestion
abbrev V := Fin 6
def E (x y : V) := (x.val < 4 ∧ 4 ≤ y.val) ∨ (y.val < 4 ∧ 4 ≤ x.val) ∨
  (x.val < 4 ∧ y.val < 4 ∧ x.val / 2 = y.val / 2 ∧ x ≠ y)

instance : DecidableRel E := fun x y => by unfold E; infer_instance

def graph : List V := [4,5,0,1,2,3]
def base : List V := [0,1,2,3]

theorem sym : ∀ x y, E x y → E y x := by decide
theorem irr : ∀ x, ¬ E x x := by decide
theorem nd : graph.Nodup := by decide
theorem univ : ∀ x, x ∈ graph := by decide

theorem join4 : Cross E [4,5] base := by
  intro x hx y hy
  revert y x
  decide
theorem two : TwoHubs E graph 4 5 base := by
  refine ⟨.refl _,?_,join4,[0,1],[2,3],.refl _,by simp,by simp,?_⟩
  · decide
  · intro x hx y hy
    revert y x
    decide
theorem ed (a b : V) (e : E a b) : Cotree E [a,b] :=
  .join (L:=[a]) (R:=[b]) (by simpa [Cross] using e) (.leaf _) (.leaf _)
theorem root : ConnectedCotree E graph := by
  have l : Cotree E [4,5] := .union (L:=[4]) (R:=[5])
    (by simp [Cross]; decide) (.leaf _) (.leaf _)
  have b : Cotree E base := by
    apply Cotree.union (L:=[0,1]) (R:=[2,3])
    · intro x hx y hy; revert y x; decide
    · exact ed _ _ (by decide)
    · exact ed _ _ (by decide)
  exact .inr ⟨_,_,.refl _,join4,l,b⟩

theorem base_degree (x : V) (hx : x ∈ base) : degree E base x = 1 := by
  simp [base] at hx
  rcases hx with rfl|rfl|rfl|rfl <;> simp [degree,hits,E,base] <;> decide

theorem counterexample :
    Optimum (SpansAt E graph) 4 ∧
    Optimum (fun k => Quasi E (degree E graph) k graph) 5 := by
  obtain ⟨a,x,h,_,b⟩ := (concrete_classification sym irr nd univ root).2 4 5 base two
  rw [base_degree x h] at b
  exact ⟨a,b⟩
end Congestion.Examples
#print axioms Congestion.Examples.counterexample
#check Congestion.Examples.counterexample
