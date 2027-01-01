import RankFive
import Mathlib.Analysis.Matrix.Order
noncomputable section
namespace MBGap
open Matrix BigOperators
theorem diagonal_ne_zero_of_entry {ι:Type*} [Fintype ι] [DecidableEq ι] {P:Matrix ι ι ℝ}
    (hp:P.PosSemidef) {i j:ι} (h:P j i≠0) : P i i≠0 := by
  intro H
  let x:ι→ℝ:=Pi.single i 1
  have hs:star x=x := by ext k;by_cases hk:k=i <;> simp [x,hk]
  have H0 : star x ⬝ᵥ P *ᵥ x=0 := by
    rw [hs]
    simp [x,H]
  have H1: P *ᵥ x=0 := (hp.dotProduct_mulVec_zero_iff x).mp H0
  have H2:=congrFun H1 j
  apply h
  simpa [x,mulVec_single_one] using H2
theorem rank_three_minor {ι:Type*} [Fintype ι] {P:Matrix ι ι ℝ} {a b c d:ι}
    (hba:P b a=0) (hbc:P b c=0) (hbb:P b b≠0) (hda:P d a≠0) (hdc:P d c=0) (hac:P a c≠0) :
    3≤P.rank := by
  let r:Fin 3→ι := ![b,d,a]
  let q:Fin 3→ι := ![a,b,c]
  let M:=P.submatrix r q
  have hd:M.det≠0:=by
    rw [Matrix.det_fin_three]
    change P b a*P d b*P a c-P b a*P d c*P a b-P b b*P d a*P a c+
      P b b*P d c*P a a+P b c*P d a*P a b-P b c*P d b*P a a≠0
    rw [hba,hbc,hdc]
    simp [hbb,hda,hac]
  have hM:M.rank=3:=by
    have hu:IsUnit M := (Matrix.isUnit_iff_isUnit_det M).mpr (isUnit_iff_ne_zero.mpr hd)
    simpa using Matrix.rank_of_isUnit M hu
  exact hM ▸ Matrix.rank_submatrix_le P r q
theorem projection_psd {ι:Type*} [Fintype ι] {P:Matrix ι ι ℝ} (h:Projection P) : P.PosSemidef := by
  have H:=Matrix.posSemidef_conjTranspose_mul_self P
  rw [Matrix.conjTranspose_eq_transpose_of_trivial, h.symmetric,h.idem] at H
  exact H
theorem psd_rank_three {P:Matrix V V ℝ} (hp:P.PosSemidef) (h:ExactSupport GraphAdj P) : 3≤P.rank := by
  have get0 (u v:V) (hne:u≠v) (hn:¬GraphAdj u v) : P u v=0 :=
    not_ne_iff.mp (fun H=>hn ((h _ _ hne).mp H))
  have getne (u v:V) (ha:GraphAdj u v) : P u v≠0 := (h _ _ ha.1).mpr ha
  have hba:=get0 (1,0) (0,0) (by decide) (by decide)
  have hbc:=get0 (1,0) (2,0) (by decide) (by decide)
  have hbb:=diagonal_ne_zero_of_entry hp (getne (3,0) (1,0) (by decide))
  have hda:=getne (3,0) (0,0) (by decide)
  have hdc:=get0 (3,0) (2,0) (by decide) (by decide)
  have hac:=getne (0,0) (2,0) (by decide)
  exact rank_three_minor hba hbc hbb hda hdc hac
abbrev J:=Fin 2×V
def JoinAdj (u v:J):Prop := u≠v ∧ (u.1≠v.1 ∨ GraphAdj u.2 v.2)
instance (u v:J):Decidable (JoinAdj u v):=by unfold JoinAdj;infer_instance
theorem join_psd_rank_three {P:Matrix J J ℝ} (hp:P.PosSemidef) (h:ExactSupport JoinAdj P) : 3≤P.rank := by
  have get0 (u v:J) (hne:u≠v) (hn:¬JoinAdj u v) : P u v=0 :=
    not_ne_iff.mp (fun H=>hn ((h _ _ hne).mp H))
  have getne (u v:J) (ha:JoinAdj u v) : P u v≠0 := (h _ _ ha.1).mpr ha
  have hba:=get0 (0,(1,0)) (0,(0,0)) (by decide) (by decide)
  have hbc:=get0 (0,(1,0)) (0,(2,0)) (by decide) (by decide)
  have hbb:=diagonal_ne_zero_of_entry hp (getne (0,(3,0)) (0,(1,0)) (by decide))
  have hda:=getne (0,(3,0)) (0,(0,0)) (by decide)
  have hdc:=get0 (0,(3,0)) (0,(2,0)) (by decide) (by decide)
  have hac:=getne (0,(0,0)) (0,(2,0)) (by decide)
  exact rank_three_minor hba hbc hbb hda hdc hac
theorem join_projection_rank_lower {P:Matrix J J ℝ} (h:Projection P) (hs:ExactSupport JoinAdj P) :
    3≤P.rank := join_psd_rank_three (projection_psd h) hs
end MBGap

#print axioms MBGap.diagonal_ne_zero_of_entry
#print axioms MBGap.rank_three_minor
#print axioms MBGap.projection_psd
#print axioms MBGap.psd_rank_three
#print axioms MBGap.J
#print axioms MBGap.JoinAdj
#print axioms MBGap.join_psd_rank_three
#print axioms MBGap.join_projection_rank_lower
