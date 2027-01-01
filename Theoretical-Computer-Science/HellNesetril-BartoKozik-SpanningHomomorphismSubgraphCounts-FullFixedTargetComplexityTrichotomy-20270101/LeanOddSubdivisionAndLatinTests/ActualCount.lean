import Path
import Count
namespace HSubdivision
open scoped BigOperators
variable {V E:Type*} [Fintype E] [DecidableEq E]

def originalFeasible (src dst:E→V) (A:Finset E) : Prop :=
  ∃color:V→ZMod 2,∀e∈A,color (dst e)≠color (src e)

def expandedFeasible {t:ℕ} (src dst:E→V) (S:E→Finset (Fin t)) : Prop :=
  ∃color:V→ZMod 2,∃paths:E→ℕ→ZMod 2, ∀e,
    paths e 0=color (src e) ∧ paths e t=color (dst e) ∧
      ∀i<t,i∈(S e).image Fin.val→paths e (i+1)≠paths e i

theorem all_retained_iff {t:ℕ} (S:Finset (Fin t)) :
    (∀i<t,i∈S.image Fin.val)↔S=Finset.univ := by
  constructor
  · intro h
    apply Finset.eq_univ_of_forall
    intro i
    obtain ⟨j,hj,he⟩:=Finset.mem_image.mp (h i.val i.isLt)
    have H:j=i:=Fin.ext he
    simpa [H] using hj
  · intro h i hi
    exact Finset.mem_image.mpr ⟨⟨i,hi⟩,by simp [h],rfl⟩

omit [DecidableEq E] in
theorem expanded_iff_original {t:ℕ} (src dst:E→V) (ht:0<t) (hodd:(t:ZMod 2)=1)
    (S:E→Finset (Fin t)) :
    expandedFeasible src dst S ↔ originalFeasible src dst (fullSet S) := by
  unfold expandedFeasible originalFeasible
  rw [odd_subdivision_feasible src dst t ht hodd]
  simp only [all_retained_iff,fullSet_mem]

theorem odd_subdivision_count {t:ℕ} (src dst:E→V) (ht:0<t) (hodd:(t:ZMod 2)=1)
    [DecidablePred (originalFeasible src dst)] [DecidablePred (expandedFeasible (t:=t) src dst)] :
    Fintype.card {S:E→Finset (Fin t) // expandedFeasible src dst S} =
      ∑A:{A:Finset E // originalFeasible src dst A},(2^t-1)^(Fintype.card E-A.val.card) := by
  have EQ : {S:E→Finset (Fin t) // expandedFeasible src dst S} ≃
      {S:E→Finset (Fin t) // originalFeasible src dst (fullSet S)} :=
    Equiv.subtypeEquivRight (expanded_iff_original src dst ht hodd)
  rw [Fintype.card_congr EQ,exact_state_count t (originalFeasible src dst)]

end HSubdivision

#print axioms HSubdivision.all_retained_iff
#print axioms HSubdivision.expanded_iff_original
#print axioms HSubdivision.odd_subdivision_count
