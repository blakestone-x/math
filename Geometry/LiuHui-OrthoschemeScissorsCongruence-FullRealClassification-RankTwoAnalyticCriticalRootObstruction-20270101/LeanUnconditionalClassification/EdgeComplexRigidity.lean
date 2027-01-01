import EdgeFieldRigidity
import Mathlib.FieldTheory.AlgebraicClosure
noncomputable section
namespace Orthoscheme
open Polynomial Complex
set_option maxHeartbeats 1000000 in
theorem algebraic_csum_implies_root {y:ℂ} (hy:y≠0) (h: IsAlgebraic ℚ (csum y)) :
    IsAlgebraic ℚ y := by
  let L:=algebraicClosure ℚ ℂ
  have hc : csum y∈L := mem_algebraicClosure_iff.mpr h
  let e : L := ⟨csum y,hc⟩
  have hyI : IsIntegral L y := by
    refine ⟨X^2+(C (-e)*X+1),?_,?_⟩
    · apply Polynomial.monic_X_pow_add
      have H : (C (-e)*X+1:Polynomial L).degree≤1 := by
        exact Polynomial.degree_add_le_of_le (Polynomial.degree_C_mul_X_le _) ((Polynomial.degree_one_le (R:=L)).trans (show (0:WithBot ℕ)≤1 by exact WithBot.coe_le_coe.mpr (by norm_num)))
      exact lt_of_le_of_lt H (by norm_num)
    · simp [Polynomial.eval₂_add,Polynomial.eval₂_mul,Polynomial.eval₂_pow,Polynomial.eval₂_C,Polynomial.eval₂_X,e,csum]
      field_simp
      ring
  letI : Algebra.IsIntegral ℚ L := ⟨fun x => (isIntegral_algebraMap_iff (FaithfulSMul.algebraMap_injective L ℂ)).mp (mem_algebraicClosure_iff'.mp x.property)⟩
  exact (isAlgebraic_iff_isIntegral.mpr (isIntegral_trans (R:=ℚ) (A:=L) y hyI))
theorem complex_edge_phase_rigidity {x y z:ℂ} {N m n:ℕ} {r:ℚ} (hN:2<N) (hx:IsPrimitiveRoot x N)
    (hy:y≠0) (hz:z≠0) (hr:0<r) (hr1:r<1) (hm:0<m) (hn:0<n) (hmn:r=(m:ℚ)/n)
    (hyrel:let S:ℂ := (2-csum x)/4; csum y=2-4*(S-(r:ℂ)^2)/(S*(1-(r:ℂ)^2)))
    (hzrel:let S:ℂ := (2-csum x)/4; csum z=4*(S-(r:ℂ)^2)/(1-(r:ℂ)^2)-2)
    (hphase:∃ k:ℕ,0<k ∧ (y^m*z^n)^k=1)
    (hyim:0<y.im) (hzim:0<z.im)
    (hplaces:AllNormalizedPlaces) :
    (∃ k:ℕ,0<k ∧ y^k=1) ∧ (∃ k:ℕ,0<k ∧ z^k=1) := by
  let L:=algebraicClosure ℚ ℂ
  have hxI : IsIntegral ℚ x := (root_phase_integral ⟨N,by omega,hx.pow_eq_one⟩).1.tower_top
  have hxL : x∈L := mem_algebraicClosure_iff'.mpr hxI
  have hSL : (2-csum x)/4∈L := L.div_mem (L.sub_mem (L.natCast_mem 2) (L.add_mem hxL (L.inv_mem hxL))) (L.natCast_mem 4)
  have hrL : (r:ℂ)∈L := L.algebraMap_mem r
  have hr2 : (r:ℂ)^2∈L := L.pow_mem hrL 2
  have hY : csum y∈L := by
    dsimp only at hyrel
    rw [hyrel]
    exact L.sub_mem (L.natCast_mem 2) (L.div_mem (L.mul_mem (L.natCast_mem 4) (L.sub_mem hSL hr2)) (L.mul_mem hSL (L.sub_mem L.one_mem hr2)))
  have hZ : csum z∈L := by
    dsimp only at hzrel
    rw [hzrel]
    exact L.sub_mem (L.div_mem (L.mul_mem (L.natCast_mem 4) (L.sub_mem hSL hr2)) (L.sub_mem L.one_mem hr2)) (L.natCast_mem 2)
  let S : Set ℂ := {x,y,z}
  let K := IntermediateField.adjoin ℚ S
  letI : Finite S := (show S.Finite by simp [S]).to_subtype
  haveI : FiniteDimensional ℚ K := IntermediateField.finiteDimensional_adjoin (fun v hv => by
    have h : v=x ∨ v=y ∨ v=z := by simpa [S] using hv
    rcases h with rfl|rfl|rfl
    · exact hxI
    · exact (algebraic_csum_implies_root hy (mem_algebraicClosure_iff.mp hY)).isIntegral
    · exact (algebraic_csum_implies_root hz (mem_algebraicClosure_iff.mp hZ)).isIntegral)
  letI : NumberField K := ⟨⟩
  let x' : K := ⟨x,IntermediateField.subset_adjoin ℚ S (show x∈S by simp [S])⟩
  let y' : K := ⟨y,IntermediateField.subset_adjoin ℚ S (show y∈S by simp [S])⟩
  let z' : K := ⟨z,IntermediateField.subset_adjoin ℚ S (show z∈S by simp [S])⟩
  have hx' : IsPrimitiveRoot x' N := by
    refine ⟨Subtype.ext hx.pow_eq_one,?_⟩
    intro l hl
    exact hx.dvd_of_pow_eq_one l (congrArg Subtype.val hl)
  have hY' : let S:K := (2-csum x')/4; csum y'=2-4*(S-(r:K)^2)/(S*(1-(r:K)^2)) := Subtype.ext hyrel
  have hZ' : let S:K := (2-csum x')/4; csum z'=4*(S-(r:K)^2)/(1-(r:K)^2)-2 := Subtype.ext hzrel
  have hP' : ∃ k:ℕ,0<k ∧ (y'^m*z'^n)^k=1 := by
    obtain ⟨k,hk,h⟩:=hphase
    exact ⟨k,hk,Subtype.ext h⟩
  obtain ⟨⟨j,hj,hjy⟩,⟨k,hk,hkz⟩⟩:=numberfield_edge_phase_rigidity hN hx' (by intro H; exact hy (congrArg Subtype.val H))
    (by intro H; exact hz (congrArg Subtype.val H)) hr hr1 hm hn hmn hY' hZ' hP' K.val.toRingHom hyim hzim hplaces
  exact ⟨⟨j,hj,congrArg Subtype.val hjy⟩,⟨k,hk,congrArg Subtype.val hkz⟩⟩
end Orthoscheme
#print axioms Orthoscheme.algebraic_csum_implies_root
#print axioms Orthoscheme.complex_edge_phase_rigidity
