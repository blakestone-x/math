import Mixture
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Slope
namespace Conformal
open Real Filter Set
open scoped Topology

noncomputable def pairMix (d b h22 r:ℝ):ℝ:=
  (1-r)^2*(1+d)+2*r*(1-r)*(1+d-b*d)+r^2*h22
noncomputable def tripleMix (d b h32 h33 r:ℝ):ℝ:=
  (1-r)^3*(2*d)+3*r*(1-r)^2*(2*d+2*b*(1-d)-b^2)+
    3*r^2*(1-r)*h32+r^3*h33

noncomputable def n3Mix (p d b h22 h32 h33 r:ℝ):ℝ:=
  binWeight 3 p 1+binWeight 3 p 2*pairMix d b h22 r+binWeight 3 p 3*tripleMix d b h32 h33 r

noncomputable def n3Derivative (p d b:ℝ):ℝ:=
  -2*binWeight 3 p 2*b*d+3*binWeight 3 p 3*(2*b*(1-d)-b^2)

theorem pairMix_deriv (d b h22:ℝ):
    HasDerivAt (pairMix d b h22) (-2*b*d) 0:=by
  have hr:HasDerivAt (fun r:ℝ=>r) 1 0:=hasDerivAt_id 0
  have h1:=hr.const_sub 1
  have hA:HasDerivAt (fun r=> (1-r)^2*(1+d)) _ 0:=(h1.pow 2).mul_const (1+d)
  have hB:=((hr.const_mul 2).mul h1).mul_const (1+d-b*d)
  have hC:HasDerivAt (fun r=>r^2*h22) _ 0:=(hr.pow 2).mul_const h22
  convert (hA.add hB).add hC using 1; simp; ring

theorem tripleMix_deriv (d b h32 h33:ℝ):
    HasDerivAt (tripleMix d b h32 h33) (3*(2*b*(1-d)-b^2)) 0:=by
  have hr:HasDerivAt (fun r:ℝ=>r) 1 0:=hasDerivAt_id 0
  have h1:=hr.const_sub 1
  have hA:HasDerivAt (fun r=>(1-r)^3*(2*d)) _ 0:=(h1.pow 3).mul_const (2*d)
  have hB:=((hr.const_mul 3).mul (h1.pow 2)).mul_const (2*d+2*b*(1-d)-b^2)
  have hC:=(((hr.pow 2).const_mul 3).mul h1).mul_const h32
  have hD:HasDerivAt (fun r=>r^3*h33) _ 0:=(hr.pow 3).mul_const h33
  convert ((hA.add hB).add hC).add hD using 1; simp; ring

theorem exact_n3_transition_derivative (p d b h22 h32 h33:ℝ):
    HasDerivAt (n3Mix p d b h22 h32 h33) (n3Derivative p d b) 0:=by
  have h1:HasDerivAt (fun _:ℝ=>binWeight 3 p 1) 0 0:=hasDerivAt_const 0 _
  have h2:=(pairMix_deriv d b h22).const_mul (binWeight 3 p 2)
  have h3:=(tripleMix_deriv d b h32 h33).const_mul (binWeight 3 p 3)
  convert (h1.add h2).add h3 using 1; simp [n3Derivative]; ring

theorem derivative_closed (p d b:ℝ):
    n3Derivative p d b=3*p^2*b*(2*(p-d)-p*b):=by
  unfold n3Derivative binWeight
  norm_num
  ring

theorem above_transition_choice (p d:ℝ) (hd:0<d) (hp:d<p):
    ∃ b:ℝ,0<b ∧ b<1 ∧ 0<n3Derivative p d b:=by
  have hp0:0<p:=hd.trans hp
  let b:ℝ:=(p-d)/p
  have hb:0<b:=div_pos (sub_pos.mpr hp) hp0
  have hb1:b<1:=(div_lt_one hp0).2 (by linarith)
  have he:p*b=p-d:=by unfold b; field_simp [hp0.ne']
  refine ⟨b,hb,hb1,?_⟩
  rw [derivative_closed,he,show 2*(p-d)-(p-d)=p-d by ring]
  have hpd:0<p-d:=sub_pos.mpr hp
  positivity

theorem below_transition_nonpositive (p d b:ℝ) (hp:0<p) (hd:p≤d) (hb:0≤b):
    n3Derivative p d b≤0:=by
  rw [derivative_closed]
  have hh:2*(p-d)-p*b≤0:=by nlinarith
  exact mul_nonpos_of_nonneg_of_nonpos (by positivity) hh

theorem positive_deriv_improves (f:ℝ→ℝ) (a:ℝ) (ha:0<a) (h:HasDerivAt f a 0):
    ∃ r:ℝ,0<r ∧ r<1 ∧ f 0<f r:=by
  have ht: Tendsto (fun r:ℝ=>(f r-f 0)/r) (𝓝[>] 0) (𝓝 a):=by
    simpa [div_eq_inv_mul,smul_eq_mul] using h.tendsto_slope_zero_right
  have he:∀ᶠ r:ℝ in 𝓝[>] 0,0<(f r-f 0)/r:=ht.eventually_const_lt ha
  have hp:∀ᶠ r:ℝ in 𝓝[>] 0,0<r:=self_mem_nhdsWithin
  have h1:∀ᶠ r:ℝ in 𝓝[>] 0,r<1:=mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (by norm_num))
  obtain ⟨r,⟨⟨hr,hlt⟩,hs⟩⟩:=((hp.and h1).and he).exists
  refine ⟨r,hr,hlt,?_⟩
  have hdiff:0<f r-f 0:=(div_pos_iff.mp hs).elim (fun h=>h.1) (fun h=>False.elim (not_lt_of_ge hr.le h.2))
  linarith

theorem n3_strictly_improvable (p d h22 h32 h33:ℝ) (hd:0<d) (hp:d<p):
    ∃ b r:ℝ,0<b ∧ b<1 ∧ 0<r ∧ r<1 ∧
      n3Mix p d b h22 h32 h33 0<n3Mix p d b h22 h32 h33 r:=by
  obtain ⟨b,hb,hb1,hdv⟩:=above_transition_choice p d hd hp
  obtain ⟨r,hr,hr1,hinc⟩:=positive_deriv_improves _ _ hdv (exact_n3_transition_derivative p d b h22 h32 h33)
  exact ⟨b,r,hb,hb1,hr,hr1,hinc⟩

end Conformal

#print axioms Conformal.pairMix_deriv
#print axioms Conformal.tripleMix_deriv
#print axioms Conformal.exact_n3_transition_derivative
#print axioms Conformal.derivative_closed
#print axioms Conformal.above_transition_choice
#print axioms Conformal.below_transition_nonpositive
#print axioms Conformal.positive_deriv_improves
#print axioms Conformal.n3_strictly_improvable
