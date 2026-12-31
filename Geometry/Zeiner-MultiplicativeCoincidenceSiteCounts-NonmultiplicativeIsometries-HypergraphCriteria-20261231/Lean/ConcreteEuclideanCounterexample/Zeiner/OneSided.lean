import Zeiner.Explicit
namespace Zeiner
open scoped Matrix

theorem one_sided_rational_right_inverse (B : Matrix (Fin 4) (Fin 4) ℝ)
    (h : 0<(realCSL B).relIndex LR) :
    ∃ A : Matrix (Fin 4) (Fin 4) ℚ, B*rationalReal A=1 := by
  let n := (realCSL B).relIndex LR
  have hN : (n:ℝ)≠0 := by exact_mod_cast (Nat.ne_of_gt h)
  have H : ∀ j : Fin 4, ∃ (x : Z4), B.mulVec (intReal x)=n•Pi.single j (15:ℝ) := by
    intro j
    have hv : Pi.single j (15:ℝ)∈LR := AddSubgroup.mem_map.mpr ⟨_,single15_mem j,cast_single15 j⟩
    have hmem : n•Pi.single j (15:ℝ)∈realCSL B := AddSubgroup.nsmul_relIndex_mem (realCSL B) hv
    have hBL : n•Pi.single j (15:ℝ)∈BL B := hmem.2
    obtain ⟨v,hv,hv'⟩:=AddSubgroup.mem_map.mp hBL
    obtain ⟨x,hx,rfl⟩:=AddSubgroup.mem_map.mp hv
    exact ⟨x,hv'⟩
  choose x hx using H
  refine ⟨fun i j => (x j i:ℚ)/((n:ℚ)*15),?_⟩
  ext i j
  have hh := congrFun (hx j) i
  change (B.mulVec (intReal (x j))) i=(n•(Pi.single j (15:ℝ):R4)) i at hh
  simp only [Matrix.mulVec,dotProduct,intReal,Pi.smul_apply,nsmul_eq_mul,Pi.single_apply] at hh
  change (∑ k, B i k*(x j k:ℝ))=(n:ℝ)*(if i=j then 15 else 0) at hh
  have Hnz : (n:ℝ)*15≠0 := mul_ne_zero hN (by norm_num)
  rw [Matrix.mul_apply,Matrix.one_apply]
  simp only [rationalReal,Rat.cast_div,Rat.cast_intCast,Rat.cast_mul,Rat.cast_natCast,Rat.cast_ofNat]
  simp only [← mul_div_assoc,← Finset.sum_div]
  rw [hh]
  by_cases hij : i=j <;> simp [hij,Hnz]

theorem sign_square (e : Sign) :
    (Matrix.diagonal (fun i=>sgn (e i)) : Matrix (Fin 4) (Fin 4) ℝ)*
      Matrix.diagonal (fun i=>sgn (e i))=1 := by
  rw [Matrix.diagonal_mul_diagonal]
  ext i j
  by_cases h : i=j
  · subst j
    cases hh : e i <;> simp [sgn,hh]
  · simp [h]

theorem one_sided_gram_exact (B : Matrix (Fin 4) (Fin 4) ℝ) (lam : Fin 4→ℝ)
    (hl : LinearIndependent ℚ lam) :
    (Bᵀ*Matrix.diagonal lam*B=Matrix.diagonal lam ∧
      0<(realCSL B).relIndex LR) ↔
    ∃ e : Sign, B=Matrix.diagonal (fun i=>sgn (e i)) := by
  constructor
  · rintro ⟨hG,hI⟩
    obtain ⟨A,hBA⟩:=one_sided_rational_right_inverse B hI
    have hAG : (rationalReal A)ᵀ*Matrix.diagonal lam*rationalReal A=Matrix.diagonal lam := by
      calc
        _ = (rationalReal A)ᵀ*(Bᵀ*Matrix.diagonal lam*B)*rationalReal A := by rw [hG]
        _ = (B*rationalReal A)ᵀ*Matrix.diagonal lam*(B*rationalReal A) := by
          rw [Matrix.transpose_mul]
          simp only [Matrix.mul_assoc]
        _ = _ := by rw [hBA]; simp
    obtain ⟨e,rfl⟩:=rational_gram_only_signs A lam hl hAG
    have H : rationalReal (Matrix.diagonal (fun i=>sgn (e i)))=Matrix.diagonal (fun i=>sgn (e i)) := by
      ext i j
      by_cases h : i=j
      · subst j
        cases hh : e i <;> simp [rationalReal,sgn,hh]
      · simp [rationalReal,Matrix.diagonal_apply_ne _ h]
    rw [H] at hBA
    refine ⟨e,?_⟩
    calc
      B = B*1 := by simp
      _ = B*(Matrix.diagonal (fun i=>sgn (e i))*Matrix.diagonal (fun i=>sgn (e i))) := by rw [sign_square]
      _ = _ := by rw [← Matrix.mul_assoc,hBA,Matrix.one_mul]
  · intro h
    exact ⟨((commensurate_gram_exact B lam hl).2 h).1,((commensurate_gram_exact B lam hl).2 h).2.1⟩

theorem explicit_one_sided_gram_exact (B : Matrix (Fin 4) (Fin 4) ℝ) :
    (Bᵀ*Matrix.diagonal explicitGram*B=Matrix.diagonal explicitGram ∧
      0<(realCSL B).relIndex LR) ↔
    ∃ e : Sign, B=Matrix.diagonal (fun i=>sgn (e i)) :=
      one_sided_gram_exact B explicitGram explicitGram_independent

end Zeiner

#print axioms Zeiner.one_sided_rational_right_inverse
#print axioms Zeiner.sign_square
#print axioms Zeiner.one_sided_gram_exact
#print axioms Zeiner.explicit_one_sided_gram_exact
