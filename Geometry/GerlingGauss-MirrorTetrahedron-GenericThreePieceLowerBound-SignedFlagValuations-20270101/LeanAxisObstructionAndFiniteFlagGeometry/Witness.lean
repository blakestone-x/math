import Approximation
import Flags
open BigOperators
namespace Gerling
noncomputable section
def vertex : Faces→V := ![![0,0,0],![7,6,6],![5,3,3],![8,2,6]]
def rawNormal : Faces→V := ![![12,3,-11],![12,-6,-14],![-24,-6,34],![0,9,-9]]
def faceBase : Faces→Faces := ![1,0,0,0]
def faceNext : Faces→Faces := ![2,2,1,1]
def faceLast : Faces→Faces := ![3,3,3,2]
def orientationFactor : Faces→ℝ := ![-1,1,-1,1]
theorem rawNormal_cross (i : Faces) :
    rawNormal i=orientationFactor i • cross (vertex (faceNext i)-vertex (faceBase i)) (vertex (faceLast i)-vertex (faceBase i)) := by
  funext j
  fin_cases i <;> fin_cases j <;> norm_num [rawNormal,orientationFactor,cross,vertex,faceBase,faceNext,faceLast,Matrix.cons_val_two,Matrix.cons_val_three,Matrix.vecHead,Matrix.vecTail,Function.comp_apply]
theorem rawNormal_outward (i : Faces) :
    dot (rawNormal i) (vertex i-vertex (faceBase i))<0 := by
  fin_cases i <;> norm_num [rawNormal,vertex,faceBase,dot,Matrix.cons_val_two,Matrix.cons_val_three,Matrix.vecHead,Matrix.vecTail,Function.comp_apply]
theorem rawNormal_sq_length (i : Faces) :
    dot (rawNormal i) (rawNormal i)=areaRadicand i := by
  fin_cases i <;> norm_num [rawNormal,areaRadicand,dot,Matrix.cons_val_two,Matrix.cons_val_three,Matrix.vecHead,Matrix.vecTail,Function.comp_apply]
def vertexI : Fin 6→Faces := ![0,2,0,0,1,1]
def vertexJ : Fin 6→Faces := ![1,3,2,3,2,3]
theorem vertex_edge_sq_length (e : Fin 6) :
    dot (vertex (vertexI e)-vertex (vertexJ e)) (vertex (vertexI e)-vertex (vertexJ e))=lengthRadicand e := by
  fin_cases e <;> norm_num [vertex,vertexI,vertexJ,lengthRadicand,dot,Matrix.cons_val_two,Matrix.cons_val_three,Matrix.cons_val_four,Matrix.vecHead,Matrix.vecTail,Function.comp_apply]
theorem vertex_non_degenerate :
    triple (vertex 1-vertex 0) (vertex 2-vertex 0) (vertex 3-vertex 0) ≠ 0 := by
  norm_num [vertex,triple,cross,dot,Matrix.cons_val_two,Matrix.cons_val_three,Matrix.vecHead,Matrix.vecTail,Function.comp_apply]
def normDenom (i : Faces) : ℝ := Real.sqrt (areaRadicand i)
def unitNormal (i : Faces) : V := (normDenom i)⁻¹ • rawNormal i
def faceArea (i : Faces) : ℝ := normDenom i/2
def edgeLength (e : Fin 6) : ℝ := Real.sqrt (lengthRadicand e)
theorem normDenom_pos (i : Faces) : 0<normDenom i := by
  fin_cases i <;> apply Real.sqrt_pos.2 <;> norm_num [areaRadicand]
theorem normDenom_sq (i : Faces) : (normDenom i)^2=areaRadicand i := Real.sq_sqrt (by positivity)
theorem unitNormal_unit (i : Faces) : dot (unitNormal i) (unitNormal i)=1 := by
  rw [unitNormal,dot_smul_left,dot_smul_right,rawNormal_sq_length,←normDenom_sq]
  field_simp [(normDenom_pos i).ne']
theorem triple_smul_left (a : ℝ) (u v w : V) : triple (a • u) v w=a*triple u v w := by
  simp [triple,cross,dot]; ring
theorem triple_smul_middle (a : ℝ) (u v w : V) : triple u (a • v) w=a*triple u v w := by
  simp [triple,cross,dot]; ring
theorem triple_smul_right (a : ℝ) (u v w : V) : triple u v (a • w)=a*triple u v w := by
  simp [triple,cross,dot]; ring
theorem rawNormal_span : triple (rawNormal 0) (rawNormal 1) (rawNormal 2)=-1296 := by
  norm_num [rawNormal,triple,cross,dot,Matrix.cons_val_two,Matrix.cons_val_three,Matrix.vecHead,Matrix.vecTail,Function.comp_apply]
theorem unitNormal_span : ∃ i j k,triple (unitNormal i) (unitNormal j) (unitNormal k)≠0 := by
  refine ⟨0,1,2,?_⟩
  simp only [unitNormal,triple_smul_left,triple_smul_middle,triple_smul_right,rawNormal_span]
  exact mul_ne_zero (inv_ne_zero (normDenom_pos _).ne') (mul_ne_zero (inv_ne_zero (normDenom_pos _).ne') (mul_ne_zero (inv_ne_zero (normDenom_pos _).ne') (by norm_num)))
theorem rawNormal_no_parallel (i j : Faces) (hij : i≠j) :
    cross (rawNormal i) (rawNormal j)≠0 := by
  fin_cases i <;> fin_cases j <;> try contradiction
  all_goals
    intro h
    have hh:=congrFun h 0
    norm_num [rawNormal,cross,Matrix.cons_val_two,Matrix.cons_val_three,Matrix.vecHead,Matrix.vecTail,Function.comp_apply] at hh
theorem cross_smul_left (a : ℝ) (u v : V) : cross (a • u) v = a • cross u v := by
  funext k; fin_cases k <;> simp [cross] <;> ring
theorem cross_smul_right (a : ℝ) (u v : V) : cross u (a • v) = a • cross u v := by
  funext k; fin_cases k <;> simp [cross] <;> ring
theorem cross_self (u : V) : cross u u=0 := by funext k; fin_cases k <;> simp [cross] <;> ring
theorem unitNormal_no_parallel (i j : Faces) (hij : i≠j) :
    ¬∃ a : ℝ,unitNormal i=a • unitNormal j := by
  rintro ⟨a,h⟩
  have he : cross (unitNormal i) (unitNormal j)=0 := by rw [h,cross_smul_left,cross_self,smul_zero]
  simp only [unitNormal,cross_smul_left,cross_smul_right,smul_eq_zero,inv_eq_zero,normDenom_pos _ |>.ne',false_or] at he
  exact rawNormal_no_parallel i j hij he
theorem faceArea_balance : ∑ i,faceArea i • unitNormal i=0 := by
  have h (i : Faces) : faceArea i • unitNormal i=(1/2:ℝ) • rawNormal i := by
    rw [faceArea,unitNormal,smul_smul]
    congr 1
    field_simp [(normDenom_pos i).ne']
  simp_rw [h]
  funext j
  fin_cases j <;> norm_num [Fin.sum_univ_succ,rawNormal]
def discriminant (i j k : Faces) : ℝ :=
    (dot (rawNormal i) (rawNormal j))^2*dot (rawNormal k) (rawNormal k)-
    (dot (rawNormal i) (rawNormal k))^2*dot (rawNormal j) (rawNormal j)
theorem equal_cosines_imply_discriminant_zero (i j k : Faces)
    (h : |dot (unitNormal i) (unitNormal j)|=|dot (unitNormal i) (unitNormal k)|) :
    discriminant i j k=0 := by
  have he := congrArg (fun r : ℝ=>r^2) h
  simp only [sq_abs,unitNormal,dot_smul_left,dot_smul_right] at he
  have hi := (normDenom_pos i).ne'
  have hj := (normDenom_pos j).ne'
  have hk := (normDenom_pos k).ne'
  field_simp at he
  unfold discriminant
  rw [rawNormal_sq_length,rawNormal_sq_length,←normDenom_sq,←normDenom_sq]
  nlinarith
theorem discriminant_0 : discriminant 0 1 2 = -35251200 := by norm_num [discriminant,rawNormal,dot,Matrix.cons_val_two,Matrix.cons_val_three,Matrix.vecHead,Matrix.vecTail,Function.comp_apply]
theorem discriminant_1 : discriminant 1 0 2 = -6604416 := by norm_num [discriminant,rawNormal,dot,Matrix.cons_val_two,Matrix.cons_val_three,Matrix.vecHead,Matrix.vecTail,Function.comp_apply]
theorem discriminant_2 : discriminant 2 0 1 = 28646784 := by norm_num [discriminant,rawNormal,dot,Matrix.cons_val_two,Matrix.cons_val_three,Matrix.vecHead,Matrix.vecTail,Function.comp_apply]
theorem discriminant_3 : discriminant 3 0 1 = 4548960 := by norm_num [discriminant,rawNormal,dot,Matrix.cons_val_two,Matrix.cons_val_three,Matrix.vecHead,Matrix.vecTail,Function.comp_apply]
theorem no_equal_cosine_face :
    ¬∃ k : Faces,∀ i j,i≠k → j≠k → |dot (unitNormal k) (unitNormal i)|=|dot (unitNormal k) (unitNormal j)| := by
  rintro ⟨k,hk⟩
  fin_cases k
  · have h:=equal_cosines_imply_discriminant_zero 0 1 2 (hk 1 2 (by decide) (by decide)); linarith [discriminant_0]
  · have h:=equal_cosines_imply_discriminant_zero 1 0 2 (hk 0 2 (by decide) (by decide)); linarith [discriminant_1]
  · have h:=equal_cosines_imply_discriminant_zero 2 0 1 (hk 0 1 (by decide) (by decide)); linarith [discriminant_2]
  · have h:=equal_cosines_imply_discriminant_zero 3 0 1 (hk 0 1 (by decide) (by decide)); linarith [discriminant_3]
theorem explicit_no_axis (v : V) (hv : dot v v=1) : ¬axisAlternatives v unitNormal := by
  intro h
  exact no_equal_cosine_face (plane_alternatives_equal_cosine_face v hv unitNormal faceArea
    unitNormal_unit unitNormal_span unitNormal_no_parallel area_exact_independent faceArea_balance h)
theorem explicit_edgeFlag_nonzero (v : V) (hv : dot v v=1) :
    ¬∀ x,edgeFlag edgeLength v unitNormal x=0 := by
  intro h
  exact explicit_no_axis v hv (edgeFlag_zero_axisAlternatives edgeLength v unitNormal length_exact_independent h)
end
end Gerling

#print axioms Gerling.vertex
#print axioms Gerling.rawNormal
#print axioms Gerling.faceBase
#print axioms Gerling.faceNext
#print axioms Gerling.faceLast
#print axioms Gerling.orientationFactor
#print axioms Gerling.rawNormal_cross
#print axioms Gerling.rawNormal_outward
#print axioms Gerling.rawNormal_sq_length
#print axioms Gerling.vertexI
#print axioms Gerling.vertexJ
#print axioms Gerling.vertex_edge_sq_length
#print axioms Gerling.vertex_non_degenerate
#print axioms Gerling.normDenom
#print axioms Gerling.unitNormal
#print axioms Gerling.faceArea
#print axioms Gerling.edgeLength
#print axioms Gerling.normDenom_pos
#print axioms Gerling.normDenom_sq
#print axioms Gerling.unitNormal_unit
#print axioms Gerling.triple_smul_left
#print axioms Gerling.triple_smul_middle
#print axioms Gerling.triple_smul_right
#print axioms Gerling.rawNormal_span
#print axioms Gerling.unitNormal_span
#print axioms Gerling.rawNormal_no_parallel
#print axioms Gerling.cross_smul_left
#print axioms Gerling.cross_smul_right
#print axioms Gerling.cross_self
#print axioms Gerling.unitNormal_no_parallel
#print axioms Gerling.faceArea_balance
#print axioms Gerling.discriminant
#print axioms Gerling.equal_cosines_imply_discriminant_zero
#print axioms Gerling.discriminant_0
#print axioms Gerling.discriminant_1
#print axioms Gerling.discriminant_2
#print axioms Gerling.discriminant_3
#print axioms Gerling.no_equal_cosine_face
#print axioms Gerling.explicit_no_axis
#print axioms Gerling.explicit_edgeFlag_nonzero
