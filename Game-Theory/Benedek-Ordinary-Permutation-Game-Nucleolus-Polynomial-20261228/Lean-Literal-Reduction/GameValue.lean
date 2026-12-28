import X3CGrand
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Finset.Max

open scoped BigOperators
namespace X3CGraph

abbrev Owner (m : ℕ) := Fin (3*m) ⊕ (Fin (6*m) ⊕ Occ m)

def owner {m : ℕ} : V m → Owner m
  | .a i | .b i => .inl i
  | .x i | .y i => .inr (.inl i)
  | .s i | .t i => .inr (.inr i)

variable {m : ℕ} (elem : Occ m → Fin (3*m))

def aset (S : Finset (Owner m)) : Finset (Fin (3*m)) := S.toLeft
def xset (S : Finset (Owner m)) : Finset (Fin (6*m)) := S.toRight.toLeft
def tset (S : Finset (Owner m)) : Finset (Occ m) := S.toRight.toRight

theorem owner_present (S : Finset (Owner m)) (v : V m) :
    owner v ∈ S ↔ Present (aset S) (xset S) (tset S) v := by
  cases v <;> simp [owner,Present,aset,xset,tset]

theorem original_feasible_equiv (S : Finset (Owner m)) (σ : Equiv.Perm (V m)) :
    CloneChain.OwnerFeasible owner (Arc elem) S σ ↔ Feasible elem σ (aset S) (xset S) (tset S) := by
  constructor
  · rintro ⟨h1,h2⟩
    exact ⟨h1,fun v hv => (owner_present S v).mp (h2 v hv)⟩
  · rintro ⟨h1,h2⟩
    exact ⟨h1,fun v hv => (owner_present S v).mpr (h2 v hv)⟩

theorem owner_card_split (S : Finset (Owner m)) :
    S.card = (aset S).card+(xset S).card+(tset S).card := by
  have h1 := Finset.card_toLeft_add_card_toRight (u := S)
  have h2 := Finset.card_toLeft_add_card_toRight (u := S.toRight)
  simp [aset,xset,tset]
  omega

noncomputable def originalPerms (S : Finset (Owner m)) : Finset (Equiv.Perm (V m)) := by
  classical
  exact Finset.univ.filter (CloneChain.OwnerFeasible owner (Arc elem) S)

noncomputable def originalCounts (S : Finset (Owner m)) : Finset ℕ :=
  (originalPerms elem S).image movedCount

theorem mem_originalPerms (S : Finset (Owner m)) (σ : Equiv.Perm (V m)) :
    σ ∈ originalPerms elem S ↔ CloneChain.OwnerFeasible owner (Arc elem) S σ := by
  classical
  simp [originalPerms]

theorem originalCounts_nonempty (S : Finset (Owner m)) : (originalCounts elem S).Nonempty := by
  classical
  refine ⟨movedCount (Equiv.refl _),Finset.mem_image.mpr ⟨Equiv.refl _,?_ ,rfl⟩⟩
  apply (mem_originalPerms elem S _).mpr
  constructor
  · intro a; exact Or.inl rfl
  · intro a h; exact False.elim (h rfl)

noncomputable def originalValue (S : Finset (Owner m)) : ℕ :=
  (originalCounts elem S).max' (originalCounts_nonempty elem S)

theorem originalValue_witness (S : Finset (Owner m)) :
    ∃ σ : Equiv.Perm (V m), CloneChain.OwnerFeasible owner (Arc elem) S σ ∧
      movedCount σ = originalValue elem S := by
  classical
  have h := Finset.max'_mem (originalCounts elem S) (originalCounts_nonempty elem S)
  obtain ⟨σ,hσ,hv⟩ := Finset.mem_image.mp h
  exact ⟨σ,(mem_originalPerms elem S σ).mp hσ,hv⟩

theorem originalValue_ge (S : Finset (Owner m)) (σ : Equiv.Perm (V m))
    (hf : CloneChain.OwnerFeasible owner (Arc elem) S σ) : movedCount σ ≤ originalValue elem S := by
  classical
  exact Finset.le_max' _ _ (Finset.mem_image.mpr ⟨σ,(mem_originalPerms elem S σ).mpr hf,rfl⟩)

theorem original_greatest (S : Finset (Owner m)) :
    IsGreatest (CloneChain.ownerValues owner (fun _ _ => (1:ℚ)) (Arc elem) S)
      (originalValue elem S : ℚ) := by
  constructor
  · obtain ⟨σ,hσ,hv⟩ := originalValue_witness elem S
    exact ⟨σ,hσ,by rw [actual_moved_count,hv]⟩
  · intro v hv
    obtain ⟨σ,hσ,he⟩ := hv
    rw [← he,actual_moved_count]
    exact_mod_cast originalValue_ge elem S σ hσ

theorem originalValue_grand (hm : 1≤m) (hsurj : Function.Surjective elem) :
    originalValue elem Finset.univ = 36*m := by
  obtain ⟨σ,_,hσ⟩ := originalValue_witness elem Finset.univ
  have hup := grand_count_upper σ
  rw [hσ] at hup
  have hlow := originalValue_ge elem Finset.univ (grandPerm elem hsurj) (by
    constructor
    · exact (grand_feasible elem hsurj).1
    · intro v _; simp)
  rw [grand_count elem hsurj hm] at hlow
  omega

theorem originalValue_owner_upper (S : Finset (Owner m)) :
    originalValue elem S ≤ 2*S.card := by
  obtain ⟨σ,hσ,hv⟩ := originalValue_witness elem S
  have hf := (original_feasible_equiv elem S σ).mp hσ
  have ha := Finset.card_le_card (active_bound σ V.a (aset S) (fun i h => hf.2 (.a i) h))
  have hb := Finset.card_le_card (active_bound σ V.b (aset S) (fun i h => hf.2 (.b i) h))
  have hx := Finset.card_le_card (active_bound σ V.x (xset S) (fun i h => hf.2 (.x i) h))
  have hy := Finset.card_le_card (active_bound σ V.y (xset S) (fun i h => hf.2 (.y i) h))
  have hs := Finset.card_le_card (active_bound σ V.s (tset S) (fun i h => hf.2 (.s i) h))
  have ht := Finset.card_le_card (active_bound σ V.t (tset S) (fun i h => hf.2 (.t i) h))
  rw [← hv,owner_card_split S]
  unfold movedCount
  omega

theorem originalValue_empty : originalValue elem ∅ = 0 := by
  have h := originalValue_owner_upper elem ∅
  simpa using h

end X3CGraph

#print axioms X3CGraph.Owner
#print axioms X3CGraph.owner
#print axioms X3CGraph.aset
#print axioms X3CGraph.xset
#print axioms X3CGraph.tset
#print axioms X3CGraph.owner_present
#print axioms X3CGraph.original_feasible_equiv
#print axioms X3CGraph.owner_card_split
#print axioms X3CGraph.originalPerms
#print axioms X3CGraph.originalCounts
#print axioms X3CGraph.mem_originalPerms
#print axioms X3CGraph.originalCounts_nonempty
#print axioms X3CGraph.originalValue
#print axioms X3CGraph.originalValue_witness
#print axioms X3CGraph.originalValue_ge
#print axioms X3CGraph.original_greatest
#print axioms X3CGraph.originalValue_grand
#print axioms X3CGraph.originalValue_owner_upper
#print axioms X3CGraph.originalValue_empty
