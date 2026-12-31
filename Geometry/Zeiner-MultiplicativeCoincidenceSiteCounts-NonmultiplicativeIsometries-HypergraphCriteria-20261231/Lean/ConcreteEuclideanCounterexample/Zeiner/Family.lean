import Zeiner.Lattice
namespace Zeiner
abbrev Shared (r : ℕ) := Fin r→Bool
abbrev Exclusive (t : ℕ) := Fin t→Bool

-- Shared coordinate zero is fixed to +. The remaining r shared
-- sign bits are free; there are t exclusive coordinates.
def sharedZero (r : ℕ) : Shared r := fun _=>false
def allActive (t : ℕ) : Exclusive t := fun _=>true

noncomputable def familyActive {r t : ℕ} (u : Shared r) (v : Exclusive t) : Exclusive t := by
  classical
  exact if u=sharedZero r then v else allActive t

noncomputable def fiber {r t : ℕ} (S : Exclusive t) : Finset (Shared r×Exclusive t) := by
  classical
  exact Finset.univ.filter (fun p=>familyActive p.1 p.2=S)

theorem fiber_mem {r t : ℕ} (S : Exclusive t) (u : Shared r) (v : Exclusive t) :
    (u,v)∈fiber S ↔ familyActive u v=S := by
  classical
  simp [fiber]

theorem proper_fiber {r t : ℕ} (S : Exclusive t) (hS : S≠allActive t) :
    (fiber (r:=r) S)={(sharedZero r,S)} := by
  classical
  ext p
  rcases p with ⟨u,v⟩
  rw [fiber_mem,Finset.mem_singleton,Prod.mk.injEq]
  by_cases hu : u=sharedZero r
  · simp [familyActive,hu]
  · simp [familyActive,hu,Ne.symm hS]

theorem full_fiber {r t : ℕ} :
    (fiber (r:=r) (allActive t))=
      {(sharedZero r,allActive t)} ∪ ((Finset.univ : Finset (Shared r)).erase (sharedZero r) ×ˢ
        (Finset.univ : Finset (Exclusive t))) := by
  classical
  ext p
  rcases p with ⟨u,v⟩
  rw [fiber_mem]
  simp only [Finset.mem_union,Finset.mem_singleton,Prod.mk.injEq,Finset.mem_product,
    Finset.mem_erase,Finset.mem_univ,and_true]
  by_cases hu : u=sharedZero r <;> simp [familyActive,hu]

theorem every_support_realized {r t : ℕ} (S : Exclusive t) : (fiber (r:=r) S).Nonempty := by
  classical
  exact ⟨(sharedZero r,S),(fiber_mem S _ _).mpr (by simp [familyActive])⟩

theorem proper_count {r t : ℕ} (S : Exclusive t) (hS : S≠allActive t) :
    (fiber (r:=r) S).card=1 := by
  classical
  rw [proper_fiber S hS,Finset.card_singleton]

theorem full_count {r t : ℕ} :
    (fiber (r:=r) (allActive t)).card = 1+(2^r-1)*2^t := by
  classical
  rw [full_fiber,Finset.card_union_of_disjoint]
  · rw [Finset.card_singleton,Finset.card_product,Finset.card_erase_of_mem (Finset.mem_univ _)]
    simp [Fintype.card_bool]
  · rw [Finset.disjoint_singleton_left]
    simp

theorem unbounded_defect (r t : ℕ) (hr : 1≤r) :
    2^t < (fiber (r:=r) (allActive t)).card := by
  rw [full_count]
  have H : 2≤2^r := by
    calc
      2=2^1 := by decide
      _≤2^r := Nat.pow_le_pow_right (by decide) hr
  have H' : 2^t≤(2^r-1)*2^t := by
    calc
      2^t=1*2^t := by simp
      _≤_ := Nat.mul_le_mul_right _ (by omega)
  omega

end Zeiner

#print axioms Zeiner.fiber_mem
#print axioms Zeiner.proper_fiber
#print axioms Zeiner.full_fiber
#print axioms Zeiner.every_support_realized
#print axioms Zeiner.proper_count
#print axioms Zeiner.full_count
#print axioms Zeiner.unbounded_defect
