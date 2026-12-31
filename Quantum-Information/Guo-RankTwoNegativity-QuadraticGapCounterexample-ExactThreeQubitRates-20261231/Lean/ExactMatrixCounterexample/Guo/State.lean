import Guo.Gap
namespace Guo

theorem source_rho_psd (p : Amp) (hZ : 0<Z p) (u : Vec 8) :
    0≤quadratic (rho p) u := by
  unfold quadratic rho
  rw [Matrix.smul_mulVec,dot_smul_right]
  change 0≤(Z p)⁻¹*quadratic (R p) u
  rw [source_rank_two_psd]
  positivity

theorem source_rho_rank_two_image (p : Amp) (ha : p.a≠0) (he : p.e≠0) (hZ : Z p≠0) (z : Vec 8) :
    (∃ u : Vec 8,(rho p).mulVec u=z) ↔ ∃ a b : ℝ,∀ i,z i=a*v1 p i+b*v2 p i := by
  constructor
  · rintro ⟨u,rfl⟩
    refine ⟨(Z p)⁻¹*dot (v1 p) u,(Z p)⁻¹*dot (v2 p) u,?_⟩
    intro i
    unfold rho
    rw [Matrix.smul_mulVec]
    change (Z p)⁻¹*(R p).mulVec u i=_
    rw [source_rank_two_range]
    ring
  · intro h
    obtain ⟨u,hu⟩ := (source_rank_two_image p ha he z).mpr h
    refine ⟨Z p • u,?_⟩
    unfold rho
    rw [Matrix.smul_mulVec,Matrix.mulVec_smul,hu,smul_smul,inv_mul_cancel₀ hZ,one_smul]

theorem source_actual_rank_two_state (L : ℝ) (hL : 16≤L) :
    (∑ i : Fin 8,rho (amp L) i i)=1 ∧
    (∀ u : Vec 8,0≤quadratic (rho (amp L)) u) ∧
    (∀ z : Vec 8,(∃ u : Vec 8,(rho (amp L)).mulVec u=z) ↔
      ∃ a b : ℝ,∀ i,z i=a*v1 (amp L) i+b*v2 (amp L) i) ∧
    (∀ a b : ℝ,(∀ i,a*v1 (amp L) i+b*v2 (amp L) i=0)→a=0∧b=0) := by
  have hl : 0<L := by linarith
  have hZ : 0<Z (amp L) := lt_of_lt_of_le (by positivity) (source_explicit_parameter_bounds L hL).1
  have ha : (amp L).a≠0 := by change 4*L≠0; positivity
  have he : (amp L).e≠0 := by change 4*L*L≠0; positivity
  exact ⟨source_trace_rho _ hZ.ne',source_rho_psd _ hZ,source_rho_rank_two_image _ ha he hZ.ne',
    source_rank_two_independent _ ha he⟩

end Guo

#print axioms Guo.source_rho_psd
#print axioms Guo.source_rho_rank_two_image
#print axioms Guo.source_actual_rank_two_state
