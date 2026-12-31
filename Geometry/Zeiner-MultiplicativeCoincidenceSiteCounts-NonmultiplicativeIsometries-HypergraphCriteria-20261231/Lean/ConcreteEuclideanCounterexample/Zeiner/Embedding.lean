import Zeiner.Counts
import Zeiner.Gram
import Mathlib.GroupTheory.OrderOfElement
namespace Zeiner
open scoped Matrix
abbrev R4 := Fin 4→ℝ

def intReal : Z4→+R4 where
  toFun x i := x i
  map_zero' := by ext i; simp
  map_add' x y := by ext i; simp

theorem intReal_injective : Function.Injective intReal := by
  intro x y h
  funext i
  have H := congrFun h i
  change (x i:ℝ)=(y i:ℝ) at H
  exact_mod_cast H

def LR : AddSubgroup R4 := L.map intReal

def matHom (B : Matrix (Fin 4) (Fin 4) ℝ) : R4→+R4 where
  toFun := B.mulVec
  map_zero' := B.mulVec_zero
  map_add' := B.mulVec_add

def BL (B : Matrix (Fin 4) (Fin 4) ℝ) : AddSubgroup R4 := LR.map (matHom B)

def realCSL (B : Matrix (Fin 4) (Fin 4) ℝ) : AddSubgroup R4 := LR ⊓ BL B

theorem single15_mem (j : Fin 4) : Pi.single j (15:ℤ)∈L := by
  rw [mem_L]
  fin_cases j <;> decide

theorem cast_single15 (j : Fin 4) : intReal (Pi.single j (15:ℤ))=Pi.single j (15:ℝ) := by
  ext i
  by_cases h : i=j <;> simp [intReal,Pi.single_apply,h]

theorem rational_if_commensurate (B : Matrix (Fin 4) (Fin 4) ℝ)
    (h : 0<(realCSL B).relIndex (BL B)) :
    ∃ A : Matrix (Fin 4) (Fin 4) ℚ, rationalReal A=B := by
  let n := (realCSL B).relIndex (BL B)
  have hN : (n:ℝ)≠0 := by exact_mod_cast (Nat.ne_of_gt h)
  have H : ∀ j : Fin 4, ∃ (x : Z4), ∀ i,n*15*B i j=x i := by
    intro j
    let v : R4 := B.mulVec (Pi.single j 15)
    have hv : v∈BL B := by
      refine AddSubgroup.mem_map.mpr ⟨Pi.single j 15,?_,rfl⟩
      exact AddSubgroup.mem_map.mpr ⟨_,single15_mem j,cast_single15 j⟩
    have hmem : n•v∈realCSL B := AddSubgroup.nsmul_relIndex_mem (realCSL B) hv
    have hLR : n•v∈LR := hmem.1
    obtain ⟨x,hx,he⟩:=AddSubgroup.mem_map.mp hLR
    refine ⟨x,?_⟩
    intro i
    have H := congrFun he i
    change (x i:ℝ)= (n•v) i at H
    rw [Pi.smul_apply,nsmul_eq_mul] at H
    dsimp [v] at H
    rw [Matrix.mulVec_single] at H
    simp only [Pi.smul_apply,Matrix.col_apply] at H
    norm_num at H
    linear_combination -H
  choose x hx using H
  refine ⟨fun i j => (x j i:ℚ)/((n:ℚ)*15),?_⟩
  ext i j
  change (((x j i:ℚ)/((n:ℚ)*15):ℚ):ℝ)=B i j
  push_cast
  apply (div_eq_iff (mul_ne_zero hN (by norm_num))).2
  linear_combination -(hx j i)

theorem real_commensurate_gram_only_signs (B : Matrix (Fin 4) (Fin 4) ℝ) (lam : Fin 4→ℝ)
    (hl : LinearIndependent ℚ lam)
    (hG : Bᵀ*Matrix.diagonal lam*B=Matrix.diagonal lam)
    (hI : 0<(realCSL B).relIndex (BL B)) :
    ∃ e : Sign, B=Matrix.diagonal (fun i=>sgn (e i)) := by
  obtain ⟨A,rfl⟩:=rational_if_commensurate B hI
  obtain ⟨e,rfl⟩:=rational_gram_only_signs A lam hl hG
  refine ⟨e,?_⟩
  ext i j
  by_cases h : i=j
  · subst j
    cases hh : e i <;> simp [rationalReal,sgn,hh]
  · simp [rationalReal,Matrix.diagonal_apply_ne _ h]

theorem real_signed_bridge (e : Sign) :
    (matHom (Matrix.diagonal (fun i=>sgn (e i)))).comp intReal=intReal.comp (signed e) := by
  apply AddMonoidHom.ext
  intro x
  funext i
  change (Matrix.diagonal (fun i=>sgn (e i))).mulVec (intReal x) i=(intReal (signed e x)) i
  rw [Matrix.mulVec_diagonal]
  change sgn (e i)*(x i:ℝ)=((signed e x i:ℤ):ℝ)
  cases h : e i <;> simp [signed,sgn,h]

theorem real_intersection_map (e : Sign) :
    realCSL (Matrix.diagonal (fun i=>sgn (e i)))=(CSL e).map intReal := by
  rw [CSL_actual_intersection,AddSubgroup.map_inf _ _ _ intReal_injective]
  unfold realCSL BL LR
  rw [AddSubgroup.map_map,AddSubgroup.map_map,real_signed_bridge]

theorem real_index_exact (e : Sign) :
    (realCSL (Matrix.diagonal (fun i=>sgn (e i)))).relIndex LR=cIndex e := by
  rw [real_intersection_map]
  exact AddSubgroup.relIndex_map_map_of_injective (CSL e) L intReal_injective

theorem signed_injective (e : Sign) : Function.Injective (signed e) := by
  intro x y h
  rw [← signed_involutive e x,← signed_involutive e y,h]

theorem signed_CSL_fixed (e : Sign) : (CSL e).map (signed e)=CSL e := by
  ext x
  constructor
  · intro h
    obtain ⟨y,hy,rfl⟩:=AddSubgroup.mem_map.mp h
    exact ⟨hy.2,by change signed e (signed e y)∈L; rw [signed_involutive]; exact hy.1⟩
  · intro h
    exact AddSubgroup.mem_map.mpr ⟨signed e x,⟨h.2,by change signed e (signed e x)∈L; rw [signed_involutive]; exact h.1⟩,signed_involutive e x⟩

theorem real_other_index_exact (e : Sign) :
    (realCSL (Matrix.diagonal (fun i=>sgn (e i)))).relIndex
      (BL (Matrix.diagonal (fun i=>sgn (e i))))=cIndex e := by
  have H : BL (Matrix.diagonal (fun i=>sgn (e i)))=(L.map (signed e)).map intReal := by
    unfold BL LR
    rw [AddSubgroup.map_map,AddSubgroup.map_map,real_signed_bridge]
  rw [real_intersection_map,H,AddSubgroup.relIndex_map_map_of_injective _ _ intReal_injective]
  rw [← signed_CSL_fixed e,AddSubgroup.relIndex_map_map_of_injective _ _ (signed_injective e)]
  rfl

theorem commensurate_gram_exact (B : Matrix (Fin 4) (Fin 4) ℝ) (lam : Fin 4→ℝ)
    (hl : LinearIndependent ℚ lam) :
    (Bᵀ*Matrix.diagonal lam*B=Matrix.diagonal lam ∧
      0<(realCSL B).relIndex LR ∧ 0<(realCSL B).relIndex (BL B)) ↔
    ∃ e : Sign, B=Matrix.diagonal (fun i=>sgn (e i)) := by
  constructor
  · rintro ⟨hG,hI,hJ⟩
    exact real_commensurate_gram_only_signs B lam hl hG hJ
  · rintro ⟨e,rfl⟩
    have hreal : rationalReal (Matrix.diagonal (fun i=>sgn (e i)))=Matrix.diagonal (fun i=>sgn (e i)) := by
      ext i j
      by_cases h : i=j
      · subst j
        cases hh : e i <;> simp [rationalReal,sgn,hh]
      · simp [rationalReal,Matrix.diagonal_apply_ne _ h]
    have hG := sign_preserves_gram e lam
    rw [hreal] at hG
    refine ⟨hG,?_,?_⟩
    · rw [real_index_exact,actual_index]
      cases active3 e <;> cases active5 e <;> decide
    · rw [real_other_index_exact,actual_index]
      cases active3 e <;> cases active5 e <;> decide

end Zeiner

#print axioms Zeiner.intReal_injective
#print axioms Zeiner.single15_mem
#print axioms Zeiner.cast_single15
#print axioms Zeiner.rational_if_commensurate
#print axioms Zeiner.real_commensurate_gram_only_signs
#print axioms Zeiner.real_signed_bridge
#print axioms Zeiner.real_intersection_map
#print axioms Zeiner.real_index_exact
#print axioms Zeiner.signed_injective
#print axioms Zeiner.signed_CSL_fixed
#print axioms Zeiner.real_other_index_exact
#print axioms Zeiner.commensurate_gram_exact
