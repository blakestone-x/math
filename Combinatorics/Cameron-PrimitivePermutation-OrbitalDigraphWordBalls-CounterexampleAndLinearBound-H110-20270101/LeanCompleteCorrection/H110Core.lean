import Mathlib.GroupTheory.Perm.Sign
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
namespace CameronH110
open Relation
variable {α:Type*}
def act : List (Equiv.Perm α)→α→α
  | []=>id
  | g::w=>fun x=>act w (g x)
theorem act_nil (x:α):act [] x=x:=rfl
theorem act_append (u v:List (Equiv.Perm α)) (x:α):
    act (u++v) x=act v (act u x) := by
  induction u generalizing x with
  | nil => rfl
  | cons g u ih => exact ih (g x)
theorem act_injective (w:List (Equiv.Perm α)):Function.Injective (act w) := by
  induction w with
  | nil => exact Function.injective_id
  | cons g w ih => exact ih.comp g.injective
def Valid (S:Set (Equiv.Perm α)) (w:List (Equiv.Perm α)):Prop:=∀ g∈w,g∈S
def Edge (S:Set (Equiv.Perm α)) (x y:α) (l:ℕ) (u v:α):Prop:=
  ∃ w:List (Equiv.Perm α),Valid S w∧w.length≤l∧act w x=u∧act w y=v
def Reach (R:α→α→Prop):α→α→Prop:=ReflTransGen R
def Strong (R:α→α→Prop):Prop:=∀ u v,Reach R u v
theorem edge_mono {S:Set (Equiv.Perm α)} {x y u v:α} {l m:ℕ} (h:l≤m)
    (he:Edge S x y l u v):Edge S x y m u v := by
  obtain ⟨w,hw,hl,hx,hy⟩:=he
  exact ⟨w,hw,hl.trans h,hx,hy⟩
theorem edge_no_loop {S:Set (Equiv.Perm α)} {x y:α} (hxy:x≠y) (l:ℕ) (u:α):
    ¬Edge S x y l u u := by
  rintro ⟨w,_,_,hx,hy⟩
  exact hxy (act_injective w (hx.trans hy.symm))
theorem edge_image {S:Set (Equiv.Perm α)} {g:Equiv.Perm α} (hg:g∈S) {x y u v:α} {l:ℕ}
    (he:Edge S x y l u v):Edge S x y (l+1) (g u) (g v) := by
  obtain ⟨w,hw,hl,hx,hy⟩:=he
  refine ⟨w++[g],?_ ,by simpa using Nat.succ_le_succ hl,?_,?_⟩
  · intro t ht
    rcases List.mem_append.mp ht with ht|ht
    · exact hw t ht
    · have H:t=g:=by simpa using ht
      simpa [H] using hg
  · rw [act_append,hx];rfl
  · rw [act_append,hy];rfl
theorem reach_mono {R T:α→α→Prop} (h:∀ u v,R u v→T u v) {u v:α}
    (hr:Reach R u v):Reach T u v := by
  induction hr with
  | refl => exact ReflTransGen.refl
  | tail _ e ih=> exact ih.tail (h _ _ e)
theorem reach_map {R T:α→α→Prop} (f:α→α) (h:∀ u v,R u v→T (f u) (f v)) {u v:α}
    (hr:Reach R u v):Reach T (f u) (f v) := by
  induction hr with
  | refl=>exact ReflTransGen.refl
  | tail _ e ih=>exact ih.tail (h _ _ e)
theorem sink_reach {R:α→α→Prop} (C:Set α) (h:∀ u v,u∈C→R u v→v∈C) {u v:α}
    (hu:u∈C) (hr:Reach R u v):v∈C := by
  induction hr with
  | refl=>exact hu
  | tail _ e ih=>exact h _ _ ih e
theorem sink_not_strong {R:α→α→Prop} (C:Set α) (h:∀ u v,u∈C→R u v→v∈C)
    {u v:α} (hu:u∈C) (hv:v∉C):¬Strong R := fun H=>hv (sink_reach C h hu (H u v))
theorem strong_of_hub {R:α→α→Prop} (z:α)
    (h:∀ x,Reach R x z∧Reach R z x):Strong R :=
  fun u v=>(h u).1.trans (h v).2
end CameronH110

#print axioms CameronH110.act
#print axioms CameronH110.act_nil
#print axioms CameronH110.act_append
#print axioms CameronH110.act_injective
#print axioms CameronH110.Valid
#print axioms CameronH110.Edge
#print axioms CameronH110.Reach
#print axioms CameronH110.Strong
#print axioms CameronH110.edge_mono
#print axioms CameronH110.edge_no_loop
#print axioms CameronH110.edge_image
#print axioms CameronH110.reach_mono
#print axioms CameronH110.reach_map
#print axioms CameronH110.sink_reach
#print axioms CameronH110.sink_not_strong
#print axioms CameronH110.strong_of_hub
