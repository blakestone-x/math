import Perspective
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
open Set Filter
open scoped Topology
namespace Nobili
noncomputable section
theorem tangent_perspective_second (g dg : ℝ → ℝ) (g₂ r d ε : ℝ)
    (hε : 0<ε) (hr : 0<r) (hpos : ∀ t∈Ioo (-ε) ε,0<g t)
    (hg : ∀ t∈Ioo (-ε) ε,HasDerivAt g (dg t) t)
    (hgg : HasDerivAt dg g₂ 0) (htangent : dg 0=0)
    (hconv : ConvexOn ℝ (Ioo (-ε) ε) (fun t => (r+t*d)*(g t)^(-(1:ℝ)/2))) :
    g₂ ≤ 0 := by
  let S := Ioo (-ε) ε
  let f := fun t : ℝ => (r+t*d)*(g t)^(-(1:ℝ)/2)
  let G := fun t : ℝ => d*(g t)^(-(1:ℝ)/2)+(r+t*d)*((-(1:ℝ)/2)*(g t)^(-(1:ℝ)/2-1))*dg t
  have h0 : (0:ℝ)∈S := ⟨by linarith,hε⟩
  have hG : ∀ t∈S,HasDerivAt f (G t) t := by
    intro t ht
    have h1 : HasDerivAt (fun t : ℝ => r+t*d) d t := by convert (hasDerivAt_const t r).add ((hasDerivAt_id t).mul_const d) using 1; simp
    have h2 := (hg t ht).rpow_const (p := -(1:ℝ)/2) (Or.inl (hpos t ht).ne')
    convert h1.mul h2 using 1
    dsimp [G]
    ring
  have hGmono : MonotoneOn G S := by
    have hm := hconv.monotoneOn_deriv (fun t ht => (hG t ht).differentiableAt)
    change MonotoneOn (deriv f) S at hm
    intro a ha b hb hab
    rw [←(hG a ha).deriv,←(hG b hb).deriv]
    exact hm ha hb hab
  have h1 : HasDerivAt (fun t : ℝ => r+t*d) d 0 := by convert (hasDerivAt_const 0 r).add ((hasDerivAt_id 0).mul_const d) using 1; simp
  have hzero : HasDerivAt g 0 0 := (hg 0 h0).congr_deriv htangent
  have h2 := hzero.rpow_const (p := -(1:ℝ)/2) (Or.inl (hpos 0 h0).ne')
  have h3 := hzero.rpow_const (p := -(1:ℝ)/2-1) (Or.inl (hpos 0 h0).ne')
  have hD : HasDerivAt G (r*((-(1:ℝ)/2)*(g 0)^(-(1:ℝ)/2-1))*g₂) 0 := by
    have ht := (h2.const_mul d).add ((h1.mul (h3.const_mul (-(1:ℝ)/2))).mul hgg)
    rw [htangent] at ht
    convert ht using 1
    simp
  have hS : S∈𝓝 (0:ℝ) := Ioo_mem_nhds h0.1 h0.2
  have hnonneg := hGmono.derivWithin_nonneg (x := (0:ℝ))
  rw [derivWithin_of_mem_nhds hS,hD.deriv] at hnonneg
  have hh : r*((-(1:ℝ)/2)*(g 0)^(-(1:ℝ)/2-1)) < 0 := by
    have hpow : 0 < (g 0)^(-(1:ℝ)/2-1) := Real.rpow_pos_of_pos (hpos 0 h0) _
    exact mul_neg_of_pos_of_neg hr (mul_neg_of_neg_of_pos (by norm_num) hpow)
  exact nonpos_of_mul_nonneg_right hnonneg hh
theorem line_perspective_convex (D : Set Point) (w : Point → ℝ) (x T : Point) (ε : ℝ)
    (hpos : ∀ p∈D,0<w p)
    (hF : ConvexOn ℝ D (fluxPerspective w))
    (hline : ∀ t∈Ioo (-ε) ε,x+t • T∈D) :
    ConvexOn ℝ (Ioo (-ε) ε) (fun t => (x.1+t*T.1)*(w (x+t • T))^(-(1:ℝ)/2)) := by
  refine ⟨convex_Ioo ..,?_⟩
  intro a ha b hb u v hu hv huv
  have h := hF.2 (hline a ha) (hline b hb) hu hv huv
  have hA : u • (x+a • T)+v • (x+b • T)=x+(u*a+v*b) • T := by
    rw [smul_add,smul_add,add_add_add_comm,←add_smul,huv,one_smul,smul_smul,smul_smul,←add_smul]
  rw [hA] at h
  have he : ∀ t ∈ Ioo (-ε) ε, fluxPerspective w (x+t • T) =
      (x.1+t*T.1)*(w (x+t • T))^(-(1:ℝ)/2) := by
    intro t ht
    change (x.1+t*T.1)/Real.sqrt (w (x+t • T)) = _
    rw [Real.sqrt_eq_rpow,div_eq_mul_inv,←Real.rpow_neg (hpos _ (hline t ht)).le,neg_div]
  have hz : u*a+v*b∈Ioo (-ε) ε := (convex_Ioo ..) ha hb hu hv huv
  rw [he _ hz,he _ ha,he _ hb] at h
  exact h
theorem flux_tangent_second_nonpositive (D : Set Point) (w : Point → ℝ)
    (x T : Point) (dg : ℝ→ℝ) (g₂ ε : ℝ)
    (hε : 0<ε) (hr : 0<x.1)
    (hpos : ∀ p∈D,0<w p) (hF : ConvexOn ℝ D (fluxPerspective w))
    (hline : ∀ t∈Ioo (-ε) ε,x+t • T∈D)
    (hg : ∀ t∈Ioo (-ε) ε,HasDerivAt (fun t => w (x+t • T)) (dg t) t)
    (hgg : HasDerivAt dg g₂ 0) (htangent : dg 0=0) : g₂≤0 :=
  tangent_perspective_second _ dg g₂ x.1 T.1 ε hε hr (fun t ht => hpos _ (hline t ht)) hg hgg htangent
    (line_perspective_convex D w x T ε hpos hF hline)
end
end Nobili

#print axioms Nobili.tangent_perspective_second
#print axioms Nobili.line_perspective_convex
#print axioms Nobili.flux_tangent_second_nonpositive
