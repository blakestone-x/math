import Guo.Parameters
namespace Guo
open scoped BigOperators Matrix

theorem proj2_explicit : proj2=!![0,0,0,0;0,0,0,0;0,0,1,0;0,0,0,0] := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [proj2,Fin.ext_iff]

noncomputable def oddNeg (p : Amp) (u : Vec 4) : ℝ :=
  p.c*u 0+p.d*u 2-(p.b*u 1+p.a*u 3)
noncomputable def evenNeg (p : Amp) (u : Vec 4) : ℝ :=
  p.g*u 0+p.h*u 2-(p.f*u 1+p.e*u 3)

theorem source_odd_one_negative_square (p : Amp) (t : ℝ) (ht : 0≤t) (u : Vec 4) :
    0≤2*quadratic (yOdd p t) u+(oddNeg p u)^2 := by
  have he : 2*quadratic (yOdd p t) u+(oddNeg p u)^2 =
      2*(p.e*u 0+p.f*u 2)^2+2*(p.h*u 1+p.g*u 3)^2+
      (p.c*u 0+p.d*u 2+p.b*u 1+p.a*u 3)^2+2*t*(u 2)^2 := by
    simp [quadratic,dot,Matrix.mulVec,dotProduct,yOdd,oddBlock,proj2_explicit,oddNeg,
      Fin.sum_univ_succ]
    ring
  rw [he]
  positivity

theorem source_even_one_negative_square (p : Amp) (u : Vec 4) :
    0≤2*quadratic (evenBlock p) u+(evenNeg p u)^2 := by
  have he : 2*quadratic (evenBlock p) u+(evenNeg p u)^2 =
      2*(p.a*u 0+p.b*u 2)^2+2*(p.d*u 1+p.c*u 3)^2+
      (p.g*u 0+p.h*u 2+p.f*u 1+p.e*u 3)^2 := by
    simp [quadratic,dot,Matrix.mulVec,dotProduct,evenBlock,evenNeg,Fin.sum_univ_succ]
    ring
  rw [he]; positivity

noncomputable def w (r : ℝ) : Vec 4 := ![0,0,1,-r]

theorem source_odd_eigen (L : ℝ) (hL : 0<L) :
    (yOdd (amp L) (t L)).mulVec (w (r L))=(-q0 L) • w (r L) := by
  obtain ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9⟩ := source_parameter_identities L hL
  have hr := ne_of_gt (r_pos L hL)
  have hh5 := (eq_div_iff hr).mp h5
  have hh7 := (eq_div_iff hr).mp h7
  have h9r := congrArg (fun v : ℝ=>v*r L) h9
  funext i
  fin_cases i <;> simp [Matrix.mulVec,dotProduct,yOdd,oddBlock,proj2_explicit,w,Fin.sum_univ_succ] <;> nlinarith

theorem source_even_eigen (L : ℝ) (hL : 0<L) :
    (evenBlock (amp L)).mulVec (w (r L))=(-q1 L) • w (r L) := by
  obtain ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9⟩ := source_parameter_identities L hL
  have hr := ne_of_gt (r_pos L hL)
  have hh5 := (eq_div_iff hr).mp h5
  have hh7 := (eq_div_iff hr).mp h7
  have h9r := congrArg (fun v : ℝ=>v*r L) h9
  funext i
  fin_cases i <;> simp [Matrix.mulVec,dotProduct,evenBlock,w,Fin.sum_univ_succ] <;> nlinarith

theorem norm_w (r : ℝ) : normSq (w r)=1+r^2 := by simp [normSq,dot,w,Fin.sum_univ_succ]; ring

theorem quad_w_eigen {M : Mat 4} {r q : ℝ} (h : M.mulVec (w r)=(-q) • w r) :
    quadratic M (w r)=(-q)*(1+r^2) := by
  unfold quadratic
  rw [h]
  simp [dot,w,Fin.sum_univ_succ]
  ring

theorem source_q_positive (L : ℝ) (hL : 0<L) : 0<q0 L ∧ 0<q1 L ∧ 0≤t L := by
  have hr := r_pos L hL
  have hr1 := r_gt L hL
  refine ⟨by unfold q0; positivity,by unfold q1; positivity,?_⟩
  have hi : (r L)⁻¹≤1 := (inv_le_one₀ hr).mpr hr1.le
  have hip : 0≤(r L)⁻¹ := inv_nonneg.mpr hr.le
  have hp : ((r L)⁻¹)^4≤1 := by
    simpa using (pow_le_pow_left₀ hip hi 4)
  unfold t
  exact mul_nonneg (by positivity) (sub_nonneg.mpr hp)

end Guo

#print axioms Guo.proj2_explicit
#print axioms Guo.source_odd_one_negative_square
#print axioms Guo.source_even_one_negative_square
#print axioms Guo.source_odd_eigen
#print axioms Guo.source_even_eigen
#print axioms Guo.norm_w
#print axioms Guo.quad_w_eigen
#print axioms Guo.source_q_positive
