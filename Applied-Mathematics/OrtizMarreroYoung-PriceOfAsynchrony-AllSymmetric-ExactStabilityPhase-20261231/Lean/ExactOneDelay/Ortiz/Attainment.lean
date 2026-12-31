import Ortiz.RankOne
open scoped BigOperators Matrix
namespace Ortiz
variable {ι β : Type*} [Fintype ι] [DecidableEq ι] [Fintype β] [DecidableEq β]

theorem balanced_exists (B : ι → β) (hB : Function.Surjective B) (hcard : 2 ≤ Fintype.card β) :
    ∃ u : ι → ℝ, (∑ i,u i^2=1) ∧
      ∀ i, ∑ j, (if B i=B j then u j^2 else 0)=1/(Fintype.card β:ℝ) := by
  classical
  let r := Function.surjInv hB
  have hr : ∀ b, B (r b)=b := Function.rightInverse_surjInv hB
  let c : ℝ := 1/(Fintype.card β:ℝ)
  have hc : 0 ≤ c := by dsimp [c]; positivity
  let u : ι → ℝ := fun i => if i=r (B i) then Real.sqrt c else 0
  have hmass (b : β) : ∑ j, (if B j=b then u j^2 else 0)=c := by
    rw [Finset.sum_eq_single (r b)]
    · simp [u,hr,Real.sq_sqrt hc]
    · intro j hj hne
      by_cases hb : B j=b
      · simp [u,hb,hne]
      · simp [hb]
    · simp
  refine ⟨u,?_,?_⟩
  · rw [←Finset.sum_fiberwise Finset.univ B (fun i=>u i^2)]
    have h (b : β) : ∑ i ∈ Finset.univ.filter (fun i=>B i=b),u i^2=c := by
      rw [Finset.sum_filter]; exact hmass b
    simp_rw [h]
    simp [c,ne_of_gt (show 0 < (Fintype.card β:ℝ) by exact_mod_cast (show 0 < Fintype.card β by omega))]
  · intro i
    simpa [c,eq_comm] using hmass (B i)

theorem companion_attainment (a b : ℝ) (hab : a < b) (B : ι → β)
    (hB : Function.Surjective B) (hcard : 2 ≤ Fintype.card β) :
    ∃ u : ι → ℝ, (∑ i,u i^2=1) ∧
      (∀ i j, rankOne a b u i j=rankOne a b u j i) ∧
      (∀ v : ι → ℝ, a*(∑ i,v i^2) ≤ ∑ i,v i*((rankOne a b u).mulVec v i) ∧
        ∑ i,v i*((rankOne a b u).mulVec v i) ≤ b*(∑ i,v i^2)) ∧
      (∀ z ∈ ({qp a b (Fintype.card β),-qm a b (Fintype.card β)} : Finset ℝ),
        companion B (rankOne a b u) ((fun i=>z*u i),u) =
          ((fun i=>z*(z*u i)),fun i=>z*u i) ∧ ((fun i=>z*u i),u) ≠ (0,0)) := by
  classical
  obtain ⟨u,hu,hblock⟩ := balanced_exists B hB hcard
  refine ⟨u,hu,rankOne_symm a b u,rankOne_interval a b hab.le u hu,?_⟩
  intro z hz
  have hc : (2:ℝ) ≤ Fintype.card β := by exact_mod_cast hcard
  have hroot : z^2=b+center a b (Fintype.card β)*(z-1) := by
    have h := exact_roots hab hc
    simp only [Finset.mem_insert,Finset.mem_singleton] at hz
    rcases hz with rfl|rfl
    · exact h.1
    · exact h.2
  refine ⟨companion_rankOne_root a b B u hu hblock hroot,?_⟩
  intro h
  have hu' : u=0 := congrArg Prod.snd h
  rw [hu'] at hu
  simp at hu

end Ortiz

#print axioms Ortiz.balanced_exists
#print axioms Ortiz.companion_attainment
