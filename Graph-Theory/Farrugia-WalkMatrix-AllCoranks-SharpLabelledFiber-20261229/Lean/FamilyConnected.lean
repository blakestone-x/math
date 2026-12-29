import FamilyLift
namespace WalkFiber
open Finset
open scoped BigOperators

theorem chosen_parameter (k:ℕ):((k%2=1 ∧ chosenFlag k-1= -1)∨(k%2=0∧chosenFlag k-1=0)):=by
  by_cases h:k%2=0
  · right; simp [chosenFlag,h]
  · left; exact ⟨by omega,by simp [chosenFlag,h]⟩

def center (k:ℕ) (hk:0<k):Vertex k:=.inr ⟨0,hk⟩

theorem all_vertices_close_to_center (k:ℕ) (hk:0<k) (b:Fin k→Fin k→Bool)
    (v:Vertex k):
    v=center k hk ∨ familyAdj k b v (center k hk)=1 ∨
      ∃ w:Vertex k,familyAdj k b v w=1 ∧ familyAdj k b w (center k hk)=1:=by
  cases v with
  | inl p=>
    obtain ⟨i,s⟩:=p
    right;left
    simp [center,familyAdj]
  | inr j=>
    right;right
    let i:Fin k:=⟨k-1,by omega⟩
    refine ⟨.inl (i,false),?_,?_⟩
    · have h:j.val ≤ i.val:=by dsimp [i]; have hi:=j.isLt; omega
      simp [familyAdj,h]
    · simp [center,familyAdj]

def cellWeight {k:ℕ}:Cell k→ℝ
  | .inl _=>2
  | .inr _=>1

theorem quotient_weighted_symmetric (k:ℕ) (c:ℝ) (i j:Cell k):
    cellWeight i*quotient k c i j=cellWeight j*quotient k c j i:=by
  cases i <;> cases j
  · rename_i i j
    by_cases h:i=j
    · subst j; rfl
    · simp [cellWeight,quotient,h,Ne.symm h]
  · rename_i i j
    by_cases h:j.val ≤ i.val <;> simp [cellWeight,quotient,h]
  · rename_i i j
    by_cases h:i.val ≤ j.val <;> simp [cellWeight,quotient,h]
  · rfl

theorem family_quotient_no_eigenvector (k:ℕ) (hk:0<k) (lam:ℝ)
    (z:Cell k→ℝ) (he:∀ i,mulVec (quotient k (chosenFlag k-1)) z i=lam*z i)
    (horth:∑ i,cellWeight i*z i=0):z=0:=by
  rw [Fintype.sum_sum_type] at horth
  simp only [cellWeight,one_mul,←Finset.mul_sum] at horth
  exact literal_quotient_no_eigenvector k hk (chosenFlag k-1) lam (chosen_parameter k) z he horth

end WalkFiber

#print axioms WalkFiber.chosen_parameter
#print axioms WalkFiber.all_vertices_close_to_center
#print axioms WalkFiber.quotient_weighted_symmetric
#print axioms WalkFiber.family_quotient_no_eigenvector
