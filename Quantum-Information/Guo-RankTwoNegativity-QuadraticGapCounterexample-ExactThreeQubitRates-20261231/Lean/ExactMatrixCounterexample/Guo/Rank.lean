import Guo.Parameters
namespace Guo
open scoped BigOperators Matrix

theorem source_rank_two_image (p : Amp) (ha : p.a≠0) (he : p.e≠0) (z : Vec 8) :
    (∃ u : Vec 8,(R p).mulVec u=z) ↔ ∃ a b : ℝ,∀ i,z i=a*v1 p i+b*v2 p i := by
  constructor
  · rintro ⟨u,rfl⟩
    exact ⟨dot (v1 p) u,dot (v2 p) u,fun i=>by rw [source_rank_two_range]; ring⟩
  · rintro ⟨a,b,h⟩
    let u : Vec 8 := ![a/p.a,b/p.e,0,0,0,0,0,0]
    have h1 : dot (v1 p) u=a := by
      simp [dot,v1,u,Fin.sum_univ_succ]
      field_simp
    have h2 : dot (v2 p) u=b := by
      simp [dot,v2,u,Fin.sum_univ_succ]
      field_simp
    refine ⟨u,?_⟩
    funext i
    rw [source_rank_two_range,h1,h2,h]
    ring

theorem source_rank_two_independent (p : Amp) (ha : p.a≠0) (he : p.e≠0) (a b : ℝ)
    (h : ∀ i,a*v1 p i+b*v2 p i=0) : a=0∧b=0 := by
  have h1 := h 0
  have h2 := h 1
  simp [v1,v2] at h1 h2
  exact ⟨h1.resolve_right ha,h2.resolve_right he⟩

noncomputable def rho (p : Amp) : Mat 8 := (Z p)⁻¹ • R p

theorem source_trace_R (p : Amp) : (∑ i : Fin 8,R p i i)=Z p := by
  simp [R,v1,v2,outer,Z,Fin.sum_univ_succ]
  ring

theorem source_trace_rho (p : Amp) (hZ : Z p≠0) : (∑ i : Fin 8,rho p i i)=1 := by
  unfold rho
  change (∑ i : Fin 8,(Z p)⁻¹*R p i i)=1
  rw [←Finset.mul_sum,source_trace_R,inv_mul_cancel₀ hZ]

end Guo

#print axioms Guo.source_rank_two_image
#print axioms Guo.source_rank_two_independent
#print axioms Guo.source_trace_R
#print axioms Guo.source_trace_rho
