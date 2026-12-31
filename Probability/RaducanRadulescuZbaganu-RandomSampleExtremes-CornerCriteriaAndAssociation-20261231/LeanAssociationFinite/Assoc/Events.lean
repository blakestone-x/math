import Assoc.Weights
namespace Assoc
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {J : Type*} [Fintype J]

def upCandidate (z : Fin n → J → ℝ) (u : J→ℝ) (i : Fin n) : Prop := ∀ j, u j≤z i j

def lowCandidate (z : Fin n → J → ℝ) (l : J→ℝ) (i : Fin n) : Prop := ∀ j, z i j≤l j

def upRegion (z : Fin n → J → ℝ) (u : J→ℝ) (i : Fin n) : Prop := upCandidate z u i ∨ ∃ j, u j<z i j

def lowRegion (z : Fin n → J → ℝ) (l : J→ℝ) (i : Fin n) : Prop := lowCandidate z l i ∨ ∃ j, z i j<l j

def leaderIn (z : Fin n→J→ℝ) (u : J→ℝ) (x : Fin n→Bool) : Prop :=
    ∃ i, upCandidate z u i ∧ x i=true ∧ ∀ k, x k=true → ∀ j, z k j≤z i j

def antiIn (z : Fin n→J→ℝ) (l : J→ℝ) (x : Fin n→Bool) : Prop :=
    ∃ i, lowCandidate z l i ∧ x i=true ∧ ∀ k, x k=true → ∀ j, z i j≤z k j

noncomputable def indicator (P : Prop) : ℝ := by
  classical
  exact if P then 1 else 0

theorem indicator_mono {P Q : Prop} (h : P→Q) : indicator P ≤ indicator Q := by
  classical
  by_cases hp : P <;> by_cases hq : Q <;> simp_all [indicator]

theorem indicator_congr {P Q : Prop} (h : P↔Q) : indicator P = indicator Q := by rw [propext h]

theorem leader_neg (z : Fin n→J→ℝ) (l : J→ℝ) (x : Fin n→Bool) : antiIn z l x ↔ leaderIn (fun i j => -z i j) (fun j => -l j) x := by simp [antiIn,leaderIn,lowCandidate,upCandidate]

theorem region_neg (z : Fin n→J→ℝ) (l : J→ℝ) (i : Fin n) : lowRegion z l i ↔ upRegion (fun i j => -z i j) (fun j => -l j) i := by simp [lowRegion,upRegion,lowCandidate,upCandidate]

theorem candidate_neg (z : Fin n→J→ℝ) (l : J→ℝ) (i : Fin n) : lowCandidate z l i ↔ upCandidate (fun i j => -z i j) (fun j => -l j) i := by simp [upCandidate,lowCandidate]

theorem upper_nonCandidate_decrease (z : Fin n→J→ℝ) (u : J→ℝ) (k : Fin n) (hk : ¬upCandidate z u k) (x : Fin n→Bool) :
    leaderIn z u (Function.update x k true) → leaderIn z u (Function.update x k false) := by
  rintro ⟨i,hi,hxi,hdom⟩
  have hik : i≠k := fun e => hk (e ▸ hi)
  refine ⟨i,hi,by simpa [Function.update,hik] using hxi,?_⟩
  intro r hr j
  have hrk : r≠k := by intro h; subst r; simp [Function.update] at hr
  exact hdom r (by simpa [Function.update,hrk] using hr) j

theorem upper_irrelevant (z : Fin n→J→ℝ) (u : J→ℝ) (k : Fin n) (hk : ¬upRegion z u k) (x : Fin n→Bool) :
    leaderIn z u (Function.update x k true) ↔ leaderIn z u (Function.update x k false) := by
  refine ⟨upper_nonCandidate_decrease z u k (fun h => hk (Or.inl h)) x,?_⟩
  rintro ⟨i,hi,hxi,hdom⟩
  have hik : i≠k := fun e => hk (Or.inl (e ▸ hi))
  refine ⟨i,hi,by simpa [Function.update,hik] using hxi,?_⟩
  intro r hr j
  by_cases hrk : r=k
  · subst r
    have hku : z k j≤u j := le_of_not_gt (fun h => hk (Or.inr ⟨j,h⟩))
    exact le_trans hku (hi j)
  · exact hdom r (by simpa [Function.update,hrk] using hr) j

theorem lower_nonCandidate_decrease (z : Fin n→J→ℝ) (l : J→ℝ) (k : Fin n) (hk : ¬lowCandidate z l k) (x : Fin n→Bool) :
    antiIn z l (Function.update x k true) → antiIn z l (Function.update x k false) := by
  simp_rw [leader_neg]
  exact upper_nonCandidate_decrease _ _ k (fun h => hk ((candidate_neg z l k).mpr h)) x

theorem lower_irrelevant (z : Fin n→J→ℝ) (l : J→ℝ) (k : Fin n) (hk : ¬lowRegion z l k) (x : Fin n→Bool) :
    antiIn z l (Function.update x k true) ↔ antiIn z l (Function.update x k false) := by
  simp_rw [leader_neg]
  exact upper_irrelevant _ _ k (fun h => hk ((region_neg z l k).mpr h)) x

theorem upper_not_lowRegion [Nonempty J] (z : Fin n→J→ℝ) (l u : J→ℝ) (h : ∀ j,l j<u j) (k : Fin n) :
    upCandidate z u k → ¬lowRegion z l k := by
  intro hA hL
  rcases hL with hB|⟨j,hj⟩
  · obtain ⟨j⟩ := ‹Nonempty J›
    exact (not_le_of_gt (h j)) (le_trans (hA j) (hB j))
  · exact (not_lt_of_ge (hA j)) (lt_trans hj (h j))

theorem lower_not_upRegion [Nonempty J] (z : Fin n→J→ℝ) (l u : J→ℝ) (h : ∀ j,l j<u j) (k : Fin n) :
    lowCandidate z l k → ¬upRegion z u k := by
  intro hB hU
  rcases hU with hA|⟨j,hj⟩
  · exact upper_not_lowRegion z l u h k hA (Or.inl hB)
  · exact (not_lt_of_ge (hB j)) (lt_trans (h j) hj)

theorem candidate_threat_compatible [Nonempty J] (z : Fin n→J→ℝ) (l u : J→ℝ) (h : ∀ j,l j<u j) :
    compatible (fun x => indicator (leaderIn z u x)) (fun x => indicator (antiIn z l x)) := by
  classical
  intro k
  by_cases hU : upRegion z u k
  · by_cases hL : lowRegion z l k
    · refine Or.inr (Or.inr ⟨?_,?_⟩)
      · intro x; apply indicator_mono
        exact upper_nonCandidate_decrease z u k (fun hA => upper_not_lowRegion z l u h k hA hL) x
      · intro x; apply indicator_mono
        exact lower_nonCandidate_decrease z l k (fun hB => lower_not_upRegion z l u h k hB hU) x
    · exact Or.inr (Or.inl (fun x => indicator_congr (lower_irrelevant z l k hL x)))
  · exact Or.inl (fun x => indicator_congr (upper_irrelevant z u k hU x))

theorem indicator_inter (P Q : Prop) : indicator P*indicator Q=indicator (P∧Q) := by
  classical
  by_cases hP : P <;> by_cases hQ : Q <;> simp [indicator,hP,hQ]

theorem truncated_association [Nonempty J] (z : Fin n→J→ℝ) (l u : J→ℝ) (h : ∀ j,l j<u j) (p : Fin n→ℝ) (hp : probParams p) :
    expect p (fun x => indicator (leaderIn z u x))*expect p (fun x => indicator (antiIn z l x)) ≤
      expect p (fun x => indicator (leaderIn z u x ∧ antiIn z l x)) := by
  have H := product_association p hp (fun x => indicator (leaderIn z u x)) (fun x => indicator (antiIn z l x)) (candidate_threat_compatible z l u h)
  simp_rw [indicator_inter] at H
  exact H

end Assoc

#print axioms Assoc.upCandidate
#print axioms Assoc.lowCandidate
#print axioms Assoc.upRegion
#print axioms Assoc.lowRegion
#print axioms Assoc.leaderIn
#print axioms Assoc.antiIn
#print axioms Assoc.indicator
#print axioms Assoc.indicator_mono
#print axioms Assoc.indicator_congr
#print axioms Assoc.leader_neg
#print axioms Assoc.region_neg
#print axioms Assoc.candidate_neg
#print axioms Assoc.upper_nonCandidate_decrease
#print axioms Assoc.upper_irrelevant
#print axioms Assoc.lower_nonCandidate_decrease
#print axioms Assoc.lower_irrelevant
#print axioms Assoc.upper_not_lowRegion
#print axioms Assoc.lower_not_upRegion
#print axioms Assoc.candidate_threat_compatible
#print axioms Assoc.indicator_inter
#print axioms Assoc.truncated_association
