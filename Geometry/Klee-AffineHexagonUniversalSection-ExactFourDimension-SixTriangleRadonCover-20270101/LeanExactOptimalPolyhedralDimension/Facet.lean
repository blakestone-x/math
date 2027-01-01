import Actual
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.Analysis.Calculus.ContDiff.RCLike
noncomputable section
namespace KleeHexagon
open Set
def targetFinite (v:Fin 6→V):Set V := {x|∀ i,dot (v i) x≤1}
def StrongNormals (v:Fin 6→V):Prop :=
    ∀ i,0<dot (v i) (v i) ∧ ∀ j,j≠i→dot (v j) (v i)<dot (v i) (v i)
def halfspaces {m:ℕ} (w:Fin m→V) (r:Fin m→ℝ):Set V := {x|∀ j,dot (w j) x≤r j}
theorem dot_continuous (a:V) : Continuous (fun x:V=>dot a x) := by unfold dot;fun_prop
theorem dot_comm (a b:V) : dot a b=dot b a := by unfold dot;ring
theorem dot_add_right (a b c:V) : dot a (b+c)=dot a b+dot a c := by simp [dot];ring
theorem dot_sub_right (a b c:V) : dot a (b-c)=dot a b-dot a c := by simp [dot];ring
theorem dot_smul_right (a b:V) (t:ℝ) : dot a (t•b)=t*dot a b := by simp [dot];ring
@[simp] theorem dot_zero_right (a:V):dot a 0=0:=by simp[dot]
@[simp] theorem dot_zero_left (a:V):dot 0 a=0:=by simp[dot]
def perp (a:V):V:=(-a.2,a.1)
theorem dot_perp (a:V):dot a (perp a)=0:=by simp [dot,perp];ring
theorem cross_perp (a:V):cross a (perp a)=dot a a:=by simp [cross,dot,perp]
theorem small_move {x d:V} {eps:ℝ} (heps:0<eps) :
    ∃ t:ℝ,0<t ∧ x+t•d∈Metric.ball x eps ∧ x-t•d∈Metric.ball x eps := by
  let t:=eps/(2*(‖d‖+1))
  have ht:0<t:=by dsimp[t];positivity
  have H: t*‖d‖<eps := by
    have hp:0<2*(‖d‖+1):=by positivity
    dsimp only [t]
    rw [div_mul_eq_mul_div,div_lt_iff₀ hp]
    nlinarith [norm_nonneg d]
  refine ⟨t,ht,?_,?_⟩
  · rw [Metric.mem_ball,dist_eq_norm,add_sub_cancel_left,norm_smul,Real.norm_eq_abs,abs_of_pos ht]
    exact H
  · rw [Metric.mem_ball,dist_eq_norm]
    have h : x-t•d-x= -(t•d) := by abel
    rw [h,norm_neg,norm_smul,Real.norm_eq_abs,abs_of_pos ht]
    exact H
theorem contact_point {v:Fin 6→V} (h:StrongNormals v) (i:Fin 6) :
    let x:V:=(dot (v i) (v i))⁻¹•v i
    dot (v i) x=1 ∧ ∀ j,j≠i→dot (v j) x<1 := by
  dsimp only
  have hi:0<dot (v i) (v i):=(h i).1
  constructor
  · rw [dot_smul_right,inv_mul_cancel₀ hi.ne']
  · intro j hj
    rw [dot_smul_right,← div_eq_inv_mul]
    exact (div_lt_one hi).mpr ((h i).2 j hj)
theorem contact_not_interior {v:Fin 6→V} (h:StrongNormals v) (i:Fin 6) {x:V}
    (hx:dot (v i) x=1) : x∉interior (targetFinite v) := by
  intro H
  obtain ⟨eps,heps,hball⟩:=Metric.isOpen_iff.mp isOpen_interior x H
  obtain ⟨t,ht,hp,hm⟩:=small_move (x:=x) (d:=v i) heps
  have HH:=interior_subset (hball hp)
  have H':dot (v i) (x+t•v i)≤1:=HH i
  rw [dot_add_right,dot_smul_right,hx] at H'
  nlinarith [mul_pos ht (h i).1]
theorem active_nonzero {m:ℕ} {w:Fin m→V} {r:Fin m→ℝ} {x:V}
    (hx:x∈halfspaces w r) (hb:x∉interior (halfspaces w r)) :
    ∃ j,w j≠0 ∧ dot (w j) x=r j := by
  classical
  by_contra! H
  let U:Fin m→Set V:=fun j=>if w j=0 then univ else {y|dot (w j) y<r j}
  have hU:IsOpen (⋂ j,U j):=isOpen_iInter_of_finite (fun j=>by
    unfold U
    split
    · exact isOpen_univ
    · exact isOpen_lt (dot_continuous _) continuous_const)
  have hsub:(⋂ j,U j)⊆halfspaces w r:=by
    intro y hy j
    have hj:=mem_iInter.mp hy j
    dsimp [U] at hj
    by_cases h:w j=0
    · have Hx:=hx j
      simpa [h] using Hx
    · simpa [h] using (show dot (w j) y<r j from by simpa [h] using hj).le
  have hmem:x∈⋂ j,U j:=by
    apply mem_iInter.mpr
    intro j
    dsimp [U]
    by_cases h:w j=0
    · simp [h]
    · simp only [h,if_false,mem_setOf_eq]
      exact lt_of_le_of_ne (hx j) (H j h)
  exact hb (interior_maximal hsub hU hmem)
theorem tangent_moves {v:Fin 6→V} (_h:StrongNormals v) (i:Fin 6) {x:V}
    (hx:dot (v i) x=1) (hstrict:∀ j,j≠i→dot (v j) x<1) :
    ∃ t:ℝ,0<t ∧ x+t•perp (v i)∈targetFinite v ∧ x-t•perp (v i)∈targetFinite v := by
  classical
  let U:Fin 6→Set V:=fun j=>if j=i then univ else {y|dot (v j) y<1}
  have hU:IsOpen (⋂ j,U j):=isOpen_iInter_of_finite fun j=>by
    unfold U
    split
    · exact isOpen_univ
    · exact isOpen_lt (dot_continuous _) continuous_const
  have hxU:x∈⋂ j,U j:=by
    apply mem_iInter.mpr
    intro j
    by_cases hj:j=i
    · simp [U,hj]
    · simpa [U,hj] using hstrict j hj
  obtain ⟨eps,heps,hball⟩:=Metric.isOpen_iff.mp hU x hxU
  obtain ⟨t,ht,hplus,hminus⟩:=small_move (x:=x) (d:=perp (v i)) heps
  refine ⟨t,ht,?_,?_⟩
  · intro j
    by_cases hj:j=i
    · rw [hj,dot_add_right,dot_smul_right,hx,dot_perp,mul_zero,add_zero]
    · have HH:=mem_iInter.mp (hball hplus) j
      exact (show dot (v j) (x+t•perp (v i))<1 by simpa [U,hj] using HH).le
  · intro j
    by_cases hj:j=i
    · rw [hj,dot_sub_right,dot_smul_right,hx,dot_perp,mul_zero,sub_zero]
    · have HH:=mem_iInter.mp (hball hminus) j
      exact (show dot (v j) (x-t•perp (v i))<1 by simpa [U,hj] using HH).le
theorem normal_recovery {m:ℕ} {v:Fin 6→V} (h:StrongNormals v) {w:Fin m→V} {r:Fin m→ℝ}
    (he:halfspaces w r=targetFinite v) (i:Fin 6) :
    ∃ j,0<r j∧v i=(r j)⁻¹•w j := by
  let a:=v i
  let x:V:=(dot a a)⁻¹•a
  have hh:=contact_point h i
  change dot a x=1 ∧ _ at hh
  obtain ⟨hx,hstrict⟩:=hh
  have hxf:x∈targetFinite v:=by
    intro j
    by_cases hj:j=i
    · rw [hj]; exact hx.le
    · exact (hstrict j hj).le
  have hxw:x∈halfspaces w r:=he.symm ▸ hxf
  have hxb:x∉interior (halfspaces w r):=by rw [he];exact contact_not_interior h i hx
  obtain ⟨j,hw,hr⟩:=active_nonzero hxw hxb
  obtain ⟨t,ht,hplus,hminus⟩:=tangent_moves h i hx hstrict
  have hp:= (show x+t•perp a∈halfspaces w r from he.symm ▸ hplus) j
  have hm:= (show x-t•perp a∈halfspaces w r from he.symm ▸ hminus) j
  rw [dot_add_right,hr,dot_smul_right] at hp
  rw [dot_sub_right,hr,dot_smul_right] at hm
  have htang : dot (w j) (perp a)=0 := by
    apply le_antisymm
    · exact nonpos_of_mul_nonpos_right (by linarith : t*dot (w j) (perp a)≤0) ht
    · exact nonneg_of_mul_nonneg_right (by linarith : 0≤t*dot (w j) (perp a)) ht
  have ha:0<dot a a:=(h i).1
  have hn:dot (w j) a=r j*dot a a := by
    change dot (w j) ((dot a a)⁻¹•a)=r j at hr
    rw [dot_smul_right,← div_eq_inv_mul,div_eq_iff ha.ne'] at hr
    exact hr
  have hwe:w j=r j•a := by
    apply dot_separating
    · rw [cross_perp];exact ha.ne'
    · rw [dot_smul_right, dot_comm a (w j)]
      exact hn
    · rw [dot_smul_right,dot_comm (perp a) (w j),htang,dot_comm (perp a) a,dot_perp,mul_zero]
  have hpos:0<r j := by
    have h0:(0:V)∈targetFinite v:=by intro j;simp
    have H:= (show (0:V)∈halfspaces w r from he.symm ▸ h0) j
    rw [dot_zero_right] at H
    apply lt_of_le_of_ne H
    intro HH
    apply hw
    rw [hwe,← HH,zero_smul]
  refine ⟨j,hpos,?_⟩
  rw [hwe,smul_smul,inv_mul_cancel₀ hpos.ne',one_smul]
end KleeHexagon

#print axioms KleeHexagon.targetFinite
#print axioms KleeHexagon.StrongNormals
#print axioms KleeHexagon.halfspaces
#print axioms KleeHexagon.dot_continuous
#print axioms KleeHexagon.dot_comm
#print axioms KleeHexagon.dot_add_right
#print axioms KleeHexagon.dot_sub_right
#print axioms KleeHexagon.dot_smul_right
#print axioms KleeHexagon.dot_zero_right
#print axioms KleeHexagon.perp
#print axioms KleeHexagon.dot_perp
#print axioms KleeHexagon.cross_perp
#print axioms KleeHexagon.small_move
#print axioms KleeHexagon.contact_point
#print axioms KleeHexagon.contact_not_interior
#print axioms KleeHexagon.active_nonzero
#print axioms KleeHexagon.tangent_moves
#print axioms KleeHexagon.normal_recovery
