import JoinWitness
import Mathlib.LinearAlgebra.Charpoly.ToMatrix
noncomputable section
namespace MBGap
open Matrix Polynomial
theorem projection_charpoly {ι:Type*} [Fintype ι] [DecidableEq ι] {P:Matrix ι ι ℝ}
    (h:P*P=P) : P.charpoly=(X-1)^P.rank*X^(Fintype.card ι-P.rank) := by
  have hi : IsIdempotentElem P.mulVecLin:=by
    change P.mulVecLin ∘ₗ P.mulVecLin=P.mulVecLin
    rw [← Matrix.mulVecLin_mul,h]
  have H:= (LinearMap.isProj_range_iff_isIdempotentElem P.mulVecLin).mpr hi
  have hdim := LinearMap.finrank_range_add_finrank_ker P.mulVecLin
  rw [← Matrix.rank,Module.finrank_pi] at hdim
  have hker:Module.finrank ℝ (LinearMap.ker P.mulVecLin)=Fintype.card ι-P.rank := by omega
  calc
    P.charpoly=P.mulVecLin.charpoly:=(Matrix.charpoly_mulVecLin _).symm
    _=((LinearMap.id : P.mulVecLin.range→ₗ[ℝ]P.mulVecLin.range).prodMap (0:P.mulVecLin.ker→ₗ[ℝ]P.mulVecLin.ker)).charpoly := by
      conv_lhs=>rw [H.eq_conj_prodMap,LinearEquiv.charpoly_conj]
    _=(X-1)^P.rank*X^(Fintype.card ι-P.rank) := by
      rw [LinearMap.charpoly_prodMap,← Module.End.one_eq_id,LinearMap.charpoly_one,LinearMap.charpoly_zero,hker]
      rfl
theorem all_five_charpoly {P:Matrix V V ℝ} (h:Projection P) (hs:ExactSupport GraphAdj P) :
    P.charpoly=(X-1)^5*X^5 := by
  rw [projection_charpoly h.idem,projection_rank_five h hs]
  norm_num [V]
theorem join_witness_charpoly : projectionJoin.charpoly=(X-1)^3*X^17 := by
  rw [projection_charpoly projection_join_idem,projection_join_rank]
  norm_num [J,V]
theorem graph_diameter_two : ∀ u v:V, u=v ∨ GraphAdj u v ∨ ∃ w,GraphAdj u w ∧ GraphAdj w v := by
  unfold GraphAdj Allowed Adj
  decide +kernel
theorem graph_connected : ∀ u v:V,Relation.ReflTransGen GraphAdj u v := by
  intro u v
  rcases graph_diameter_two u v with rfl|h|⟨w,hw,hw'⟩
  · exact Relation.ReflTransGen.refl
  · exact Relation.ReflTransGen.single h
  · exact (Relation.ReflTransGen.single hw).tail hw'
end MBGap

#print axioms MBGap.projection_charpoly
#print axioms MBGap.all_five_charpoly
#print axioms MBGap.join_witness_charpoly
#print axioms MBGap.graph_diameter_two
#print axioms MBGap.graph_connected
