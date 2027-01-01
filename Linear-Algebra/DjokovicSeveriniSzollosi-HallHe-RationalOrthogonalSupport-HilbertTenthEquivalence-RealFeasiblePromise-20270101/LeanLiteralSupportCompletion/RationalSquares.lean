import OrthogonalExtension
open scoped BigOperators
open Finset Matrix
namespace RationalSupport
noncomputable section
theorem four_rational_squares (d:ℚ) (hd:0<d) :
    ∃ v:Fin 4→ℚ,dot v v=d := by
  obtain ⟨a,b,c,e,he⟩ := Nat.sum_four_squares (d.num.natAbs*d.den)
  let v:Fin 4→ℚ := ![(a:ℚ)/d.den,(b:ℚ)/d.den,(c:ℚ)/d.den,(e:ℚ)/d.den]
  refine ⟨v,?_⟩
  have hnum : 0<d.num := Rat.num_pos.2 hd
  have H : (a:ℚ)^2+(b:ℚ)^2+(c:ℚ)^2+(e:ℚ)^2=(d.num:ℚ)*(d.den:ℚ) := by
    have hh : (a:ℚ)^2+(b:ℚ)^2+(c:ℚ)^2+(e:ℚ)^2=(d.num.natAbs:ℚ)*(d.den:ℚ) := by exact_mod_cast he
    have hc : (d.num.natAbs:ℚ)=(d.num:ℚ) := by
      rw [←Int.cast_natCast]
      exact congrArg (fun z:ℤ=>(z:ℚ)) (Int.natAbs_of_nonneg hnum.le)
    rwa [hc] at hh
  unfold dot dotProduct v
  simp [Fin.sum_univ_succ]
  have hden: (d.den:ℚ)≠0 := by exact_mod_cast d.den_ne_zero
  conv_rhs => rw [←Rat.num_div_den d]
  field_simp
  nlinarith
theorem four_nonzero_rational_squares (d:ℚ) (hd:0<d) :
    ∃ v:Fin 4→ℚ,dot v v=d ∧ ∀ i,v i≠0 := by
  obtain ⟨v,hv⟩ := four_rational_squares d hd
  have hne : v≠0 := by
    intro H
    rw [H] at hv
    simp [dot] at hv
    linarith
  obtain ⟨f,hf,hDense⟩ := dense_ortho_map (fun _ : Unit=>v) (fun _=>hne)
  exact ⟨f v,(hf v v).trans hv,fun i=>hDense () i⟩
theorem four_nonzero_real_squares (d:ℝ) (hd:0<d) :
    ∃ v:Fin 4→ℝ,dot v v=d ∧ ∀ i,v i≠0 := by
  refine ⟨fun _=>Real.sqrt d/2,?_,fun _=>div_ne_zero (Real.sqrt_pos.2 hd).ne' (by norm_num)⟩
  unfold dot dotProduct
  simp
  nlinarith [Real.sq_sqrt hd.le]
end
end RationalSupport

#print axioms RationalSupport.four_rational_squares
#print axioms RationalSupport.four_nonzero_rational_squares
#print axioms RationalSupport.four_nonzero_real_squares
