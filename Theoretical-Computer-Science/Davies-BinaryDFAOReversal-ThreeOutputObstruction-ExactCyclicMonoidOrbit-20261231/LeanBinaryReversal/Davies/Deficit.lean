import Davies.CyclicMonoid
open Equiv Equiv.Perm
namespace Davies
noncomputable section
set_option linter.unusedSectionVars false
variable {Q : Type*} [Fintype Q] [DecidableEq Q]
def pairProperColors {k : ℕ} (a : Perm Q) (p q : Q) : Finset (Q → Fin k) := by
  classical
  exact Finset.univ.filter (proper a p q)
theorem actual_orbit_subset {k : ℕ} (a : Perm Q) (b : Q → Q) (p q : Q)
    (hb : b p = b q) (τ : Q → Fin k) :
    colorOrbit a b τ ⊆ (Finset.univ \ pairProperColors (k := k) a p q) ∪ translations a τ := by
  classical
  intro g hg
  have hr : reachable a b τ g := (Finset.mem_filter.mp hg).2
  by_cases hp : proper a p q g
  · obtain ⟨w,hw⟩ := hr
    rw [← hw] at hp
    obtain ⟨i,hi⟩ := proper_word a b p q hb τ w hp
    exact Finset.mem_union_right _ (by simp [translations]; exact ⟨i,by simpa using hw.symm.trans hi⟩)
  · exact Finset.mem_union_left _ (by simp [pairProperColors,hp])
theorem actual_deficit {k : ℕ} (a : Perm Q) (b : Q → Q) (p q : Q)
    (hb : b p = b q) (τ : Q → Fin k) :
    (pairProperColors (k := k) a p q).card ≤
       k ^ Fintype.card Q - (colorOrbit a b τ).card + (translations a τ).card := by
  classical
  have hc := Finset.card_le_card (actual_orbit_subset a b p q hb τ)
  have hu := Finset.card_union_le (Finset.univ \ pairProperColors (k := k) a p q) (translations a τ)
  rw [Finset.card_sdiff] at hu
  simp only [Finset.inter_univ,Finset.card_univ,Fintype.card_fun,Fintype.card_fin] at hu
  have hp := Finset.card_le_univ (pairProperColors (k := k) a p q)
  have hq := Finset.card_le_univ (colorOrbit a b τ)
  simp only [Fintype.card_fun,Fintype.card_fin] at hp hq
  omega
end
end Davies

#print axioms Davies.pairProperColors
#print axioms Davies.actual_orbit_subset
#print axioms Davies.actual_deficit
