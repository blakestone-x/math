import Source
namespace Ising
open Real Finset Set
open scoped BigOperators
variable {I:Type*}
theorem decreasing_weight_comparison (s:Finset I) (r d:I→ℝ) (c:ℝ) (h:Separated s r d c)
    (w:ℝ→ℝ) (hw:StrictAntiOn w (Ioi 0)):
    (∑ i∈s,d i*w (r i))>w c*(∑ i∈s,d i):=by
  have hm:StrictMonoOn (fun x=> -w x) (Ioi 0):=by
    intro x hx y hy hxy
    exact neg_lt_neg (hw hx hy hxy)
  have hcmp:=weighted_comparison s r d c h (fun x=> -w x) hm
  simp only [mul_neg,Finset.sum_neg_distrib] at hcmp
  linarith

theorem cooling_weight_decreasing (b:ℝ) (hb:0<b) (h1:b<1):
    StrictAntiOn (fun r:ℝ=>b^(r^2/2)) (Ioi 0):=by
  intro x hx y hy hxy
  have hx':0<x:=hx
  have hy':0<y:=hy
  apply (Real.rpow_lt_rpow_left_iff_of_base_lt_one hb h1).2
  nlinarith

theorem cooling_one_crossing (s:Finset I) (r d:I→ℝ) (c b:ℝ)
    (h:Separated s r d c) (hb:0<b) (h1:b<1)
    (hs:0≤∑ i∈s,d i):
    0<∑ i∈s,d i*b^((r i)^2/2):=by
  have hh:=decreasing_weight_comparison s r d c h
    (fun x=>b^(x^2/2)) (cooling_weight_decreasing b hb h1)
  exact (mul_nonneg (Real.rpow_nonneg hb.le _) hs).trans_lt hh

theorem bracket_strict (A B r:ℝ) (hA:0≤A) (hB:0<B) (hr:0<r):
    StrictMono (fun x:ℝ=>A*exp (x*r)-B*exp (-x*r)):=by
  intro x y hxy
  have hpos:exp (x*r)<exp (y*r):=Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_right hxy hr)
  have hneg:exp (-y*r)<exp (-x*r):=Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_right (neg_lt_neg hxy) hr)
  have hpa:=mul_le_mul_of_nonneg_left hpos.le hA
  have hpb:=mul_lt_mul_of_pos_left hneg hB
  linarith

end Ising

#print axioms Ising.decreasing_weight_comparison
#print axioms Ising.cooling_weight_decreasing
#print axioms Ising.cooling_one_crossing
#print axioms Ising.bracket_strict
