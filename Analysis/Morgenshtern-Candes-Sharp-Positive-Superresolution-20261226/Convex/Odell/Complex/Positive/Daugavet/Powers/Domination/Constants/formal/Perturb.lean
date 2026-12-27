import Maximum

noncomputable section
open Filter Set Topology
open scoped InnerProductSpace
namespace Farthest
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

variable [CompleteSpace H] {K : Set H}

theorem perturb (hk : K.Nonempty) (hb : ∀ x ∈ K, ‖x‖ ≤ 1)
    (hc : IsClosed K) (w : H) {δ : ℝ} (hd : 0 < δ) :
    ∃ z : H, dist w z < δ ∧ ∃ y ∈ K,
      ∀ x ∈ K, ‖x‖^2 - 2 * ⟪z,x⟫_ℝ ≤ ‖y‖^2 - 2 * ⟪z,y⟫_ℝ := by
  have a : Dense (⋂ n : ℕ, centers K (1/((n:ℝ)+1))) :=
    dense_iInter_of_isOpen (fun _ => centers_open hb)
       (fun _ => centers_dense hk hb (by positivity))
  obtain ⟨z,hz,hm⟩ := a.exists_dist_lt w hd
  exact ⟨z,hm,attain hk hb hc z hz⟩

end Farthest
#print axioms Farthest.perturb
