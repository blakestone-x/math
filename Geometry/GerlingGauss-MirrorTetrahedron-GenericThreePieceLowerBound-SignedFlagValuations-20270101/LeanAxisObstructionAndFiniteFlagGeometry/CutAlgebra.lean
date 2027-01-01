import Witness
open BigOperators
namespace Gerling
noncomputable section
theorem dot_symm (v w : V) : dot v w=dot w v := by unfold dot; ring
theorem dot_neg_right (v n : V) : dot v (-n)= -dot v n := by simp [dot]; ring
theorem triple_neg_middle (v n t : V) : triple v (-n) t= -triple v n t := by simp [triple,cross,dot]; ring
theorem triple_neg_right (v n t : V) : triple v n (-t)= -triple v n t := by simp [triple,cross,dot]; ring
theorem signInt_neg (x : ℝ) : signInt (-x)= -signInt x := by
  rcases lt_trichotomy x 0 with h|h|h
  · simp [signInt,h,neg_pos.mpr h,not_lt_of_ge h.le]
  · simp [signInt,h]
  · simp [signInt,h,neg_lt_zero.mpr h,not_lt_of_ge (neg_nonpos.mpr h.le)]
theorem signInt_pos_scale (a x : ℝ) (ha : 0<a) : signInt (a*x)=signInt x := by
  rcases lt_trichotomy x 0 with h|h|h
  · have hh:=mul_neg_of_pos_of_neg ha h
    simp [signInt,h,hh,not_lt_of_ge h.le,not_lt_of_ge hh.le]
  · simp [signInt,h]
  · have hh:=mul_pos ha h
    simp [signInt,h,hh]
def areaContribution (A : ℝ) (v n : V) (x : ℝ) : ℝ := A*(signedAtom (dot v n) x:ℝ)
def edgeContribution (L : ℝ) (v n t : V) (x : ℝ×ℝ) : ℝ :=
    L*((signInt (triple v n t):ℝ)*(pointMass (|dot v n|,|dot v t|) x:ℝ))
theorem area_normal_flip_cancel (A : ℝ) (v n : V) (x : ℝ) :
    areaContribution A v n x+areaContribution A v (-n) x=0 := by
  simp [areaContribution,dot_neg_right,signedAtom]
  ring
theorem edge_normal_flip_cancel (L : ℝ) (v n t : V) (x : ℝ×ℝ) :
    edgeContribution L v n t x+edgeContribution L v (-n) t x=0 := by
  simp [edgeContribution,dot_neg_right,triple_neg_middle,signInt_neg]
theorem edge_conormal_flip_cancel (L : ℝ) (v n t : V) (x : ℝ×ℝ) :
    edgeContribution L v n t x+edgeContribution L v n (-t) x=0 := by
  simp [edgeContribution,dot_neg_right,triple_neg_right,signInt_neg]
theorem area_splitting_additive (A B : ℝ) (v n : V) (x : ℝ) :
    areaContribution (A+B) v n x=areaContribution A v n x+areaContribution B v n x := by unfold areaContribution; ring
theorem edge_splitting_additive (L M : ℝ) (v n t : V) (x : ℝ×ℝ) :
    edgeContribution (L+M) v n t x=edgeContribution L v n t x+edgeContribution M v n t x := by unfold edgeContribution; ring
theorem cross_sub_right (n u v : V) : cross n (u-v)=cross n u-cross n v := by
  funext i; fin_cases i <;> simp [cross] <;> ring
theorem cross_conormal (n m : V) :
    cross n (conormal n m)=(Real.sqrt (1-(dot n m)^2))⁻¹ • cross n m := by
  rw [conormal,cross_smul_right,cross_sub_right,cross_smul_right,cross_self,smul_zero,sub_zero]
theorem edge_pair_contribution_exact (L : ℝ) (v n m : V) (h : |dot n m|<1) (x : ℝ×ℝ) :
    edgeContribution L v n (conormal n m) x+edgeContribution L v m (conormal m n) x =
    L*((signInt (triple v n m):ℝ)*((pointMass (edgeAtom v n m) x:ℝ)-(pointMass (edgeAtom v m n) x:ℝ))) := by
  have hpos : 0<1-(dot n m)^2 := by have hh:=abs_lt.mp h; nlinarith
  have hα : 0<(Real.sqrt (1-(dot n m)^2))⁻¹ := inv_pos.mpr (Real.sqrt_pos.mpr hpos)
  have h₁ : triple v n (conormal n m)=(Real.sqrt (1-(dot n m)^2))⁻¹*triple v n m := by
    unfold triple
    rw [cross_conormal,dot_smul_right]
  have h₂ : triple v m (conormal m n)= -((Real.sqrt (1-(dot n m)^2))⁻¹*triple v n m) := by
    unfold triple
    rw [cross_conormal,dot_smul_right,dot_symm m n,←triple,triple_swap₂₃]
    simp [triple]
  unfold edgeContribution edgeAtom
  rw [h₁,h₂,signInt_neg,signInt_pos_scale _ _ hα]
  push_cast
  ring
theorem edgeFlag_as_paired_contributions (L : Fin 6→ℝ) (v : V) (n : Faces→V)
    (hn : ∀ e, |dot (n (edgeI e)) (n (edgeJ e))|<1) (x : ℝ×ℝ) :
    edgeFlag L v n x = ∑ e, (edgeContribution (L e) v (n (edgeI e)) (conormal (n (edgeI e)) (n (edgeJ e))) x+
      edgeContribution (L e) v (n (edgeJ e)) (conormal (n (edgeJ e)) (n (edgeI e))) x) := by
  unfold edgeFlag
  apply Finset.sum_congr rfl
  intro e _
  rw [edge_pair_contribution_exact _ _ _ _ (hn e)]
  unfold edgeCoeff
  push_cast
  ring
theorem unit_nonparallel_abs_dot_lt_one (u v : V) (hu : dot u u=1) (hv : dot v v=1)
    (hn : ¬∃ a : ℝ,u=a • v) :
    |dot u v|<1 := by
  let a := dot u v
  let z := u-a • v
  have hsq : dot z z = 1-a^2 := by
    dsimp [z,a,dot] at *
    nlinarith [congrArg (fun t : ℝ => (u 0*v 0+u 1*v 1+u 2*v 2)^2*t) hv]
  have hz : z≠0 := by intro hz; apply hn; exact ⟨a,sub_eq_zero.mp hz⟩
  have hpos : 0<dot z z := by
    by_contra! h
    unfold dot at h
    have h0 : z 0=0 := by nlinarith [sq_nonneg (z 0),sq_nonneg (z 1),sq_nonneg (z 2)]
    have h1 : z 1=0 := by nlinarith [sq_nonneg (z 0),sq_nonneg (z 1),sq_nonneg (z 2)]
    have h2 : z 2=0 := by nlinarith [sq_nonneg (z 0),sq_nonneg (z 1),sq_nonneg (z 2)]
    apply hz
    funext i; fin_cases i <;> assumption
  rw [hsq] at hpos
  apply abs_lt.mpr
  constructor <;> by_contra! H <;> nlinarith
theorem witness_edgeFlag_actual_pairing (v : V) (x : ℝ×ℝ) :
    edgeFlag edgeLength v unitNormal x = ∑ e, (edgeContribution (edgeLength e) v (unitNormal (edgeI e)) (conormal (unitNormal (edgeI e)) (unitNormal (edgeJ e))) x+
      edgeContribution (edgeLength e) v (unitNormal (edgeJ e)) (conormal (unitNormal (edgeJ e)) (unitNormal (edgeI e))) x) := by
  apply edgeFlag_as_paired_contributions
  intro e
  apply unit_nonparallel_abs_dot_lt_one _ _ (unitNormal_unit _) (unitNormal_unit _)
  apply unitNormal_no_parallel
  fin_cases e <;> decide
end
end Gerling

#print axioms Gerling.dot_symm
#print axioms Gerling.dot_neg_right
#print axioms Gerling.triple_neg_middle
#print axioms Gerling.triple_neg_right
#print axioms Gerling.signInt_neg
#print axioms Gerling.signInt_pos_scale
#print axioms Gerling.areaContribution
#print axioms Gerling.edgeContribution
#print axioms Gerling.area_normal_flip_cancel
#print axioms Gerling.edge_normal_flip_cancel
#print axioms Gerling.edge_conormal_flip_cancel
#print axioms Gerling.area_splitting_additive
#print axioms Gerling.edge_splitting_additive
#print axioms Gerling.cross_sub_right
#print axioms Gerling.cross_conormal
#print axioms Gerling.edge_pair_contribution_exact
#print axioms Gerling.edgeFlag_as_paired_contributions
#print axioms Gerling.unit_nonparallel_abs_dot_lt_one
#print axioms Gerling.witness_edgeFlag_actual_pairing
