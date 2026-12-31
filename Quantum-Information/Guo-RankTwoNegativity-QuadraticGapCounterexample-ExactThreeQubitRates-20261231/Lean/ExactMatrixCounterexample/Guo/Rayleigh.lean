import Guo.Perturbation
namespace Guo
open scoped BigOperators Matrix

noncomputable def wAB (r : ℝ) : Vec 4 := ![0,1,-r,0]
noncomputable def onesAC : Vec 4 := ![1,0,0,1]

theorem norm_wAB (r : ℝ) : normSq (wAB r)=1+r^2 := by simp [normSq,dot,wAB,Fin.sum_univ_succ]; ring
theorem norm_onesAC : normSq onesAC=2 := by norm_num [normSq,dot,onesAC,Fin.sum_univ_succ]

theorem source_ab_rayleigh_formula (p : Amp) (r : ℝ) :
    quadratic (trC (X p)) (wAB r)=
      p.f^2+p.b^2-2*r*(p.a*p.d+p.e*p.h)+r^2*(p.g^2+p.c^2) := by
  norm_num [quadratic,dot,Matrix.mulVec,dotProduct,trC,abIndex,X,R,outer,swapA,Fin.ofNat,
      v1,v2,wAB,Fin.sum_univ_succ]
  ring

theorem source_ab_rayleigh (L : ℝ) (hL : 0<L) :
    quadratic (trC (X (amp L))) (wAB (r L))=-(q0 L+q1 L)*(1+(r L)^2)-t L := by
  rw [source_ab_rayleigh_formula]
  obtain ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9⟩ := source_parameter_identities L hL
  have hr := ne_of_gt (r_pos L hL)
  have hh5 := congrArg (fun v : ℝ=>v*r L) ((eq_div_iff hr).mp h5)
  have hh7 := congrArg (fun v : ℝ=>v*r L) ((eq_div_iff hr).mp h7)
  have hh9 := congrArg (fun v : ℝ=>v*r L) h9
  nlinarith

theorem source_ac_rayleigh_formula (p : Amp) :
    quadratic (trB (X p)) onesAC=
      p.a^2+p.f^2+p.c^2+p.h^2+2*(p.b*p.d+p.e*p.g) := by
  norm_num [quadratic,dot,Matrix.mulVec,dotProduct,trB,acIndex,X,R,outer,swapA,Fin.ofNat,
      v1,v2,onesAC,Fin.sum_univ_succ]
  ring

end Guo

#print axioms Guo.norm_wAB
#print axioms Guo.norm_onesAC
#print axioms Guo.source_ab_rayleigh_formula
#print axioms Guo.source_ab_rayleigh
#print axioms Guo.source_ac_rayleigh_formula
