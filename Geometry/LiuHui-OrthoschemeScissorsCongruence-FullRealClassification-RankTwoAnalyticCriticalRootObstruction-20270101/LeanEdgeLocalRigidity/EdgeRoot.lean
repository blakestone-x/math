import EdgeReal
noncomputable section
namespace Orthoscheme
open Complex
open scoped ComplexConjugate
theorem root_phase_sine_square {x : ℂ} (hx : ‖x‖=1) (hx1 : x≠1) (hxm : x≠-1) :
    ∃ S:ℝ, 0<S ∧ S<1 ∧ (S:ℂ)=(2-csum x)/4 := by
  have hs : x⁻¹=conj x := Complex.inv_eq_conj hx
  have H := Complex.sq_norm x
  rw [hx,one_pow,Complex.normSq_apply] at H
  have h1 : -1<x.re ∧ x.re<1 := by
    have hl : -1≤x.re := by nlinarith [sq_nonneg x.im]
    have hu : x.re≤1 := by nlinarith [sq_nonneg x.im]
    constructor
    · by_contra! h
      have he : x.re= -1 := by linarith
      have hi : x.im=0 := by rw [he] at H; nlinarith
      exact hxm (Complex.ext (by simpa using he) (by simpa using hi))
    · by_contra! h
      have he : x.re=1 := by linarith
      have hi : x.im=0 := by rw [he] at H; nlinarith
      exact hx1 (Complex.ext (by simpa using he) (by simpa using hi))
  refine ⟨(1-x.re)/2,by linarith [h1.2],by linarith [h1.1],?_⟩
  rw [csum,hs]
  apply Complex.ext <;> simp [Complex.add_re,Complex.add_im,Complex.sub_re,Complex.sub_im]; ring
theorem edge_root_phase_conjugate {x y z : ℂ} {r : ℚ} {m n : ℕ}
    (hx : ∃ k:ℕ,0<k ∧ x^k=1) (hx1 : x≠1) (hxm : x≠-1)
    (hr : 0<r) (hr1 : r<1) (hm : 0<m) (hn : 0<n) (hmn : (r:ℝ)=(m:ℝ)/n)
    (hy : y≠0) (hz : z≠0)
    (hyrel : let S:ℂ := (2-csum x)/4; csum y=2-4*(S-(r:ℂ)^2)/(S*(1-(r:ℂ)^2)))
    (hzrel : let S:ℂ := (2-csum x)/4; csum z=4*(S-(r:ℂ)^2)/(1-(r:ℂ)^2)-2)
    (hphase : ∃ k:ℕ,0<k ∧ (y^m*z^n)^k=1) :
    ∃ S:ℝ, (S:ℂ)=(2-csum x)/4 ∧ (r:ℝ)^2≤S ∧ ‖y‖=1 ∧ ‖z‖=1 := by
  obtain ⟨S,hS,hS1,hSe⟩:=root_phase_sine_square (phase_norm_one hx) hx1 hxm
  dsimp only at hyrel hzrel
  rw [← hSe] at hyrel hzrel
  have h1 : csum y=((2-4*(S-(r:ℝ)^2)/(S*(1-(r:ℝ)^2)):ℝ):ℂ) := by push_cast; exact hyrel
  have h2 : csum z=((4*(S-(r:ℝ)^2)/(1-(r:ℝ)^2)-2:ℝ):ℂ) := by push_cast; exact hzrel
  exact ⟨S,hSe,edge_real_conjugate hS hS1 (by exact_mod_cast hr) (by exact_mod_cast hr1) hm hn hmn hy hz h1 h2 hphase⟩
end Orthoscheme
#print axioms Orthoscheme.root_phase_sine_square
#print axioms Orthoscheme.edge_root_phase_conjugate
