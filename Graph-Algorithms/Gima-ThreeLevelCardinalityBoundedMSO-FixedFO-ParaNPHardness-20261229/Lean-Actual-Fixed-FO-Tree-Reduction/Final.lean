import Tree
import FixedFO
namespace Gima
variable {q c:ℕ} (idx:Occ c→Fin q) (sign:Occ c→Bool)
abbrev ZV := Vert idx sign

def FOOcc (v:ZV idx sign):Prop:=FOTag idx sign 5 v ∨ FOTag idx sign 6 v

def FOGood (X:Finset (ZV idx sign)):Prop:=
  (∀ v∈X,FOOcc idx sign v) ∧
  ∀ k,FOTag idx sign 4 k→∃ a,adj idx sign k a ∧
    ((FOTag idx sign 5 a ∧ a∈X) ∨ (FOTag idx sign 6 a ∧ a∉X))

def FOTest (a b p r:ZV idx sign) (Y:Finset (ZV idx sign)):Prop:=
  FOOcc idx sign a ∧ FOOcc idx sign b ∧ a≠b ∧ FOTag idx sign 7 p ∧ FOTag idx sign 8 r ∧
  adj idx sign a p ∧ adj idx sign b r ∧
  ∀ v,v∈Y ↔ FOLeaf idx sign v ∧ (adj idx sign p v ∨ adj idx sign r v)

def FOConflict (X Y:Finset (ZV idx sign)):Prop:=
  ∃ a b p r,FOTest idx sign a b p r Y ∧ (¬(a∈X ↔ b∈X))

theorem fo_good (X:Finset (ZV idx sign)) : FOGood idx sign X ↔ Good idx sign X := by
  simp [FOGood,Good,FOOcc,IsOcc,fo_tag]
theorem fo_test (a b p r:ZV idx sign) (Y:Finset (ZV idx sign)) :
    FOTest idx sign a b p r Y ↔ Test idx sign a b p r Y := by
  simp [FOTest,Test,FOOcc,IsOcc,fo_tag,fo_leaf]
theorem fo_conflict (X Y:Finset (ZV idx sign)):FOConflict idx sign X Y ↔ Conflict idx sign X Y := by
  simp [FOConflict,Conflict,fo_test]
theorem exact_fixed_fo_reduction :
    (graph idx sign).IsTree ∧
    (∀ v,∃ w:(graph idx sign).Walk v (root idx sign),w.length≤5) ∧
    ((∃ assign,SAT idx sign assign) ↔
      BudgetQuery (FOGood idx sign) (FOConflict idx sign) (Fintype.card (Occ c)) (q+1) q) := by
  have h:=actual_tree_sat_reduction idx sign
  unfold BudgetQuery at h ⊢
  simpa only [fo_good,fo_conflict] using h
end Gima

#print axioms Gima.ZV
#print axioms Gima.FOOcc
#print axioms Gima.FOGood
#print axioms Gima.FOTest
#print axioms Gima.FOConflict
#print axioms Gima.fo_good
#print axioms Gima.fo_test
#print axioms Gima.fo_conflict
#print axioms Gima.exact_fixed_fo_reduction
