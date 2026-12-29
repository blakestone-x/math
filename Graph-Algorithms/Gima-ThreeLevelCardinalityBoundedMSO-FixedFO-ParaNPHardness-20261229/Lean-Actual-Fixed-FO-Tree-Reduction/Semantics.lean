import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic
namespace Gima
variable {q c : ℕ}
abbrev LitOcc (c:ℕ) := Fin c × Fin 3
variable (idx : LitOcc c → Fin q) (sign : LitOcc c→Bool)

def SAT (assign:Fin q→Bool) : Prop :=
  ∀ k:Fin c, ∃ j:Fin 3,assign (idx (k,j))=sign (k,j)

def Local (X:Finset (LitOcc c)) : Prop :=
  ∀ k:Fin c,∃ j:Fin 3, ((k,j)∈X ↔ sign (k,j)=true)

def Consistent (X:Finset (LitOcc c)) : Prop :=
  ∀ a b,idx a=idx b→(a∈X↔b∈X)

theorem sat_iff_local_consistent :
    (∃ assign,SAT idx sign assign) ↔ ∃ X,Local sign X ∧ Consistent idx X := by
  classical
  constructor
  · rintro ⟨assign,hs⟩
    let X:=Finset.univ.filter (fun a=>assign (idx a)=true)
    refine ⟨X,?_,?_⟩
    · intro k
      obtain ⟨j,hj⟩:=hs k
      exact ⟨j,by simp [X,hj]⟩
    · intro a b h
      simp [X,h]
  · rintro ⟨X,hX,hC⟩
    let assign:Fin q→Bool:=fun i=>decide (∃ a∈X,idx a=i)
    have hx (a:LitOcc c):assign (idx a)=true ↔ a∈X := by
      simp only [assign,decide_eq_true_eq]
      constructor
      · rintro ⟨b,hb,hi⟩
        exact (hC b a hi).mp hb
      · intro ha
        exact ⟨a,ha,rfl⟩
    refine ⟨assign,?_⟩
    intro k
    obtain ⟨j,hj⟩:=hX k
    refine ⟨j,?_⟩
    have hiff := (hx (k,j)).trans hj
    cases h:sign (k,j) <;> cases g:assign (idx (k,j)) <;> simp_all

variable {V:Type*} [Fintype V] [DecidableEq V]
def BudgetQuery (Good:Finset V→Prop) (Conflict:Finset V→Finset V→Prop) (kx ky kz:ℕ) : Prop :=
  ∃ X:Finset V,X.card≤kx ∧ ∀ Y:Finset V,Y.card≤ky→
      ∃ Z:Finset V,Z.card≤kz ∧ Good X ∧ (¬Conflict X Y ∨ Y=Z)

omit [Fintype V] [DecidableEq V] in theorem budget_iff (Good:Finset V→Prop) (Conflict:Finset V→Finset V→Prop) (kx ky kz:ℕ) :
    BudgetQuery Good Conflict kx ky kz ↔
      ∃ X:Finset V,X.card≤kx ∧ Good X ∧ ∀ Y:Finset V,Y.card≤ky→Conflict X Y→Y.card≤kz := by
  classical
  constructor
  · rintro ⟨X,hx,h⟩
    obtain ⟨Z,hz,hgood,_⟩:=h ∅ (by simp)
    refine ⟨X,hx,hgood,?_⟩
    intro Y hy hc
    obtain ⟨Z,hz,_,hZ⟩:=h Y hy
    rcases hZ with hn|he
    · contradiction
    · simpa [he] using hz
  · rintro ⟨X,hx,hgood,h⟩
    refine ⟨X,hx,?_⟩
    intro Y hy
    by_cases hc:Conflict X Y
    · exact ⟨Y,h Y hy hc,hgood,Or.inr rfl⟩
    · exact ⟨∅,by simp,hgood,Or.inl hc⟩

theorem equality_budget (a b:Fin q) :
    ((a.val+1)+(q-b.val)≤q+1 ∧ ¬((a.val+1)+(q-b.val)≤q)) ↔ a=b := by
  constructor
  · intro h
    apply Fin.ext
    omega
  · rintro rfl
    omega

end Gima

#print axioms Gima.LitOcc
#print axioms Gima.SAT
#print axioms Gima.Local
#print axioms Gima.Consistent
#print axioms Gima.sat_iff_local_consistent
#print axioms Gima.BudgetQuery
#print axioms Gima.budget_iff
#print axioms Gima.equality_budget
