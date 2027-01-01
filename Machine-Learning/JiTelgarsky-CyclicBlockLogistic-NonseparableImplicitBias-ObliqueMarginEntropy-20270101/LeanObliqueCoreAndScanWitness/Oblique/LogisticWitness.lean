import Oblique.KKT
import Mathlib.LinearAlgebra.Span.Basic
open scoped BigOperators Matrix
open Matrix
namespace Oblique.Logistic
attribute [local simp] Matrix.cons_val_two Matrix.cons_val_three Matrix.vecHead Matrix.vecTail


noncomputable def u : Fin 3→ℝ := ![1,1,1]
noncomputable def v1 : Fin 3→ℝ := ![1,-1,0]
noncomputable def v2 : Fin 3→ℝ := ![2,0,-2]
noncomputable def data : Fin 4→Fin 3→ℝ := ![u,-u,v1,v2]
noncomputable def H : Matrix (Fin 3) (Fin 3) ℝ := fun _ _ => 1/2
noncomputable def D : Matrix (Fin 3) (Fin 3) ℝ := 1
noncomputable def P : Matrix (Fin 3) (Fin 3) ℝ := fun i j => (if i=j then 1 else 0)-1/3
noncomputable def V : Matrix (Fin 3) (Fin 2) ℝ := fun i j => if j=0 then v1 i else v2 i
noncomputable def orderF : Fin 3→Fin 3 := id
noncomputable def orderR : Fin 3→Fin 3 := fun i => ⟨2-i.val,by omega⟩
noncomputable def Bf := gsMatrix orderF H D
noncomputable def Br := gsMatrix orderR H D
noncomputable def Cf := compress P Bf
noncomputable def Cr := compress P Br
noncomputable def zf : Fin 3→ℝ := ![1/2,-1/2,0]
noncomputable def zr : Fin 3→ℝ := ![5/9,-4/9,-1/9]
noncomputable def lf : Fin 2→ℝ := ![1/3,1/24]
noncomputable def lr : Fin 2→ℝ := ![7/18,0]
noncomputable def invF : Matrix (Fin 3) (Fin 2) ℝ := fun i j =>
  if j=0 then ![8/7,-10/7,2/7] i else ![20/7,-4/7,-16/7] i
noncomputable def invR : Matrix (Fin 3) (Fin 2) ℝ := fun i j =>
  if j=0 then ![10/7,-8/7,-2/7] i else ![16/7,4/7,-20/7] i
noncomputable def Af : Matrix (Fin 2) (Fin 2) ℝ := Vᵀ*invF
noncomputable def Ar : Matrix (Fin 2) (Fin 2) ℝ := Vᵀ*invR

theorem full_span_representation (x : Fin 3→ℝ) :
    x=((x 0+x 1+x 2)/3) • u + ((x 0-2*x 1+x 2)/3) • v1 +
      ((x 0+x 1-2*x 2)/6) • v2 := by
  funext i
  fin_cases i
  · change x 0=_
    norm_num [u,v1,v2,Pi.add_apply,Pi.smul_apply,smul_eq_mul]; ring
  · change x 1=_
    norm_num [u,v1,v2,Pi.add_apply,Pi.smul_apply,smul_eq_mul]; ring
  · change x 2=_
    norm_num [u,v1,v2,Pi.add_apply,Pi.smul_apply,smul_eq_mul]; ring

theorem actual_full_span : Submodule.span ℝ (Set.range data)=⊤ := by
  apply top_unique
  intro x _
  rw [full_span_representation x]
  apply Submodule.add_mem
  · apply Submodule.add_mem
    · apply Submodule.smul_mem
      exact Submodule.subset_span ⟨0,rfl⟩
    · apply Submodule.smul_mem
      exact Submodule.subset_span ⟨2,rfl⟩
  · apply Submodule.smul_mem
    exact Submodule.subset_span ⟨3,rfl⟩

noncomputable def recession (z : Fin 3→ℝ) : Prop := ∀ i,0 ≤ data i⬝ᵥz
noncomputable def separableIndex (i : Fin 4) : Prop := ∃z,recession z ∧ 0<data i⬝ᵥz

theorem exact_separable_index (i : Fin 4) : separableIndex i ↔ i=2 ∨ i=3 := by
  have h0 (z : Fin 3→ℝ) (hz : recession z) : u⬝ᵥz=0 := by
    have h1 := hz 0
    have h2 := hz 1
    change 0 ≤ u⬝ᵥz at h1
    change 0 ≤ (-u)⬝ᵥz at h2
    rw [neg_dotProduct] at h2
    linarith
  have hsep : recession v1 := by
    intro j; fin_cases j <;> norm_num [data,u,v1,v2,dotProduct,Fin.sum_univ_succ,Pi.neg_apply]
  fin_cases i
  · change separableIndex (0:Fin 4) ↔ (0:Fin 4)=2 ∨ (0:Fin 4)=3
    constructor
    · rintro ⟨z,hz,hp⟩
      change 0<u⬝ᵥz at hp
      linarith [h0 z hz]
    · intro h; exact False.elim ((by decide : ¬ ((0:Fin 4)=2 ∨ (0:Fin 4)=3)) h)
  · change separableIndex (1:Fin 4) ↔ (1:Fin 4)=2 ∨ (1:Fin 4)=3
    constructor
    · rintro ⟨z,hz,hp⟩
      change 0<(-u)⬝ᵥz at hp
      rw [neg_dotProduct] at hp
      linarith [h0 z hz]
    · intro h; exact False.elim ((by decide : ¬ ((1:Fin 4)=2 ∨ (1:Fin 4)=3)) h)
  · change separableIndex (2:Fin 4) ↔ (2:Fin 4)=2 ∨ (2:Fin 4)=3
    constructor
    · intro _; exact Or.inl rfl
    · intro _; exact ⟨v1,hsep,by norm_num [data,u,v1,v2,dotProduct,Fin.sum_univ_succ]⟩
  · change separableIndex (3:Fin 4) ↔ (3:Fin 4)=2 ∨ (3:Fin 4)=3
    constructor
    · intro _; exact Or.inr rfl
    · intro _; exact ⟨v1,hsep,by norm_num [data,u,v1,v2,dotProduct,Fin.sum_univ_succ]⟩

theorem active_hessian_literal (i j : Fin 3) :
    H i j=(1/4)*(data 0 i*data 0 j+data 1 i*data 1 j) := by
  fin_cases i <;> fin_cases j <;> norm_num [H,data,u,Pi.neg_apply]

noncomputable def blockL (j : Fin 3) : ℝ := (1/4)*∑ i : Fin 4,data i j^2
theorem block_L_values :
    blockL 0=7/4 ∧ blockL 1=3/4 ∧ blockL 2=3/2 ∧ ∀j,blockL j<2 := by
  refine ⟨?_,?_,?_,?_⟩
  · norm_num [blockL,data,u,v1,v2,Fin.sum_univ_succ,Pi.neg_apply]
  · norm_num [blockL,data,u,v1,v2,Fin.sum_univ_succ,Pi.neg_apply]
  · norm_num [blockL,data,u,v1,v2,Fin.sum_univ_succ,Pi.neg_apply]
  · intro j; fin_cases j <;> norm_num [blockL,data,u,v1,v2,Fin.sum_univ_succ,Pi.neg_apply]

theorem P_sym : Pᵀ=P := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [P]
theorem P_projection : P*P=P := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [P,Matrix.mul_apply,Fin.sum_univ_succ] <;> simp +decide <;> norm_num
theorem P_fixed (x : Fin 3→ℝ) : P*ᵥx=x ↔ x 0+x 1+x 2=0 := by
  constructor
  · intro h
    have he := congrFun h 0
    norm_num [P,mulVec,dotProduct,Fin.sum_univ_succ] at he
    simp +decide at he
    norm_num at he
    linarith
  · intro h
    funext i; fin_cases i <;> norm_num [P,mulVec,dotProduct,Fin.sum_univ_succ] <;> simp +decide <;> norm_num <;> linarith
theorem H_kernel (x : Fin 3→ℝ) (hx : P*ᵥx=x) : H*ᵥx=0 := by
  have h := (P_fixed x).1 hx
  funext i; fin_cases i <;> norm_num [H,mulVec,dotProduct,Fin.sum_univ_succ] <;> simp +decide <;> norm_num <;> linarith
theorem H_sym : Hᵀ=H := by rfl
theorem D_sym : Dᵀ=D := by simp [D]
theorem order_reverse : Br=Bfᵀ := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [Br,Bf,gsMatrix,lowerBlock,orderF,orderR,H,D,Matrix.one_apply] <;> simp +decide
theorem Bf_literal : Bf=!![1,0,0;1/2,1,0;1/2,1/2,1] := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [Bf,gsMatrix,lowerBlock,orderF,H,D,Matrix.one_apply]; simp +decide

theorem forward_inverse_columns : Cf*invF=V ∧ P*invF=invF := by
  constructor
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [Cf,compress,Bf_literal,invF,V,v1,v2,P,Matrix.mul_apply,Fin.sum_univ_succ] <;> simp +decide <;> norm_num
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [P,invF,Matrix.mul_apply,Fin.sum_univ_succ] <;> simp +decide <;> norm_num
theorem reverse_inverse_columns : Cr*invR=V ∧ P*invR=invR := by
  constructor
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [Cr,compress,order_reverse,Bf_literal,invR,V,v1,v2,P,Matrix.mul_apply,Fin.sum_univ_succ] <;> simp +decide <;> norm_num
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [P,invR,Matrix.mul_apply,Fin.sum_univ_succ] <;> simp +decide <;> norm_num
theorem exact_interactions :
    Af=!![18/7,24/7;12/7,72/7] ∧ Ar=!![18/7,12/7;24/7,72/7] := by
  constructor
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [Af,invF,V,v1,v2,Matrix.mul_apply,Fin.sum_univ_succ]
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [Ar,invR,V,v1,v2,Matrix.mul_apply,Fin.sum_univ_succ]

theorem forward_margin_exact : margin V zf=![1,1] := by
  funext i; fin_cases i <;> norm_num [margin,V,zf,v1,v2,mulVec,dotProduct,Fin.sum_univ_succ]
theorem reverse_margin_exact : margin V zr=![1,4/3] := by
  funext i; fin_cases i <;> norm_num [margin,V,zr,v1,v2,mulVec,dotProduct,Fin.sum_univ_succ]
theorem forward_kkt : KKT P Cf V zf lf := by
  refine ⟨⟨(P_fixed zf).2 (by norm_num [zf]),?_⟩,?_,?_,?_⟩
  · rw [forward_margin_exact]; intro i; fin_cases i <;> norm_num
  · intro i; fin_cases i <;> norm_num [lf]
  · funext i; fin_cases i <;>
      norm_num [V,v1,v2,lf,zf,Cf,compress,Bf_literal,P,mulVec,dotProduct,Matrix.mul_apply,Fin.sum_univ_succ] <;> simp +decide <;> norm_num
  · rw [forward_margin_exact]; intro i; fin_cases i <;> norm_num [lf]
theorem reverse_kkt : KKT P Cr V zr lr := by
  refine ⟨⟨(P_fixed zr).2 (by norm_num [zr]),?_⟩,?_,?_,?_⟩
  · rw [reverse_margin_exact]; intro i; fin_cases i <;> norm_num
  · intro i; fin_cases i <;> norm_num [lr]
  · funext i; fin_cases i <;>
      norm_num [V,v1,v2,lr,zr,Cr,compress,order_reverse,Bf_literal,P,mulVec,dotProduct,Matrix.mul_apply,Fin.sum_univ_succ] <;> simp +decide <;> norm_num
  · rw [reverse_margin_exact]; intro i; fin_cases i <;> norm_num [lr]

theorem forward_coercivity (x : Fin 3→ℝ) (hx : P*ᵥx=x) :
    quad Cf x=(3/4)*normSq x := by
  have h := compressed_gs_identity orderF H D P H_sym D_sym P_sym x hx (H_kernel x hx)
  change 2*quad Cf x=quad ((2:ℝ) • D-blockDiag orderF H) x at h
  have hD : ((2:ℝ) • D-blockDiag orderF H) = diagonal (fun _ : Fin 3 => (3/2:ℝ)) := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [D,blockDiag,orderF,H,Matrix.one_apply]
  rw [hD,diag_quad] at h
  have he : (∑ i : Fin 3,(3/2:ℝ)*x i^2)=(3/2)*normSq x := by rw [normSq,Finset.mul_sum]
  rw [he] at h
  linarith

theorem reverse_coercivity (x : Fin 3→ℝ) (hx : P*ᵥx=x) :
    quad Cr x=(3/4)*normSq x := by
  have h := compressed_gs_identity orderR H D P H_sym D_sym P_sym x hx (H_kernel x hx)
  change 2*quad Cr x=quad ((2:ℝ) • D-blockDiag orderR H) x at h
  have hD : ((2:ℝ) • D-blockDiag orderR H) = diagonal (fun _ : Fin 3 => (3/2:ℝ)) := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [D,blockDiag,orderR,H,Matrix.one_apply]
  rw [hD,diag_quad] at h
  have he : (∑ i : Fin 3,(3/2:ℝ)*x i^2)=(3/2)*normSq x := by rw [normSq,Finset.mul_sum]
  rw [he] at h
  linarith

theorem forward_unique_vi : VI P Cf V zf ∧ ∀z, VI P Cf V z → z=zf := by
  have h := kkt_implies_vi forward_kkt
  exact ⟨h,fun z hz => vi_unique (μ:=3/4) (by norm_num) (fun x hx => (forward_coercivity x hx).ge) hz h⟩

theorem reverse_unique_vi : VI P Cr V zr ∧ ∀z, VI P Cr V z → z=zr := by
  have h := kkt_implies_vi reverse_kkt
  exact ⟨h,fun z hz => vi_unique (μ:=3/4) (by norm_num) (fun x hx => (reverse_coercivity x hx).ge) hz h⟩

theorem multiplier_injective : Function.Injective (fun l : Fin 2→ℝ => V*ᵥl) := by
  intro x y h
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  norm_num [V,v1,v2,mulVec,dotProduct,Fin.sum_univ_succ] at h1 h2
  funext i
  fin_cases i
  · exact h1
  · change x 1=y 1; linarith

theorem exact_scan_difference :
    Submodule.span ℝ (Set.range data)=⊤ ∧
    (∀i,separableIndex i ↔ i=2 ∨ i=3) ∧
    (∀j,blockL j<2) ∧
    KKT P Cf V zf lf ∧ KKT P Cr V zr lr ∧
    (∀z,VI P Cf V z ↔ z=zf) ∧ (∀z,VI P Cr V z ↔ z=zr) ∧
    (∀l,KKT P Cf V zf l → l=lf) ∧ (∀l,KKT P Cr V zr l → l=lr) ∧
    margin V zf=![1,1] ∧ margin V zr=![1,4/3] ∧
    (∑i,lf i)=3/8 ∧ (∑i,lr i)=7/18 ∧ zf ≠ zr := by
  refine ⟨actual_full_span,exact_separable_index,block_L_values.2.2.2,forward_kkt,reverse_kkt,?_,?_,?_,?_,forward_margin_exact,reverse_margin_exact,?_,?_,?_⟩
  · intro z; constructor
    · exact forward_unique_vi.2 z
    · rintro rfl; exact forward_unique_vi.1
  · intro z; constructor
    · exact reverse_unique_vi.2 z
    · rintro rfl; exact reverse_unique_vi.1
  · intro l h; exact multiplier_injective (h.2.2.1.trans forward_kkt.2.2.1.symm)
  · intro l h; exact multiplier_injective (h.2.2.1.trans reverse_kkt.2.2.1.symm)
  · norm_num [lf,Fin.sum_univ_succ]
  · norm_num [lr,Fin.sum_univ_succ]
  · intro h; have H := congrFun h 0; norm_num [zf,zr] at H

end Oblique.Logistic

#print axioms Oblique.Logistic.full_span_representation
#print axioms Oblique.Logistic.actual_full_span
#print axioms Oblique.Logistic.exact_separable_index
#print axioms Oblique.Logistic.active_hessian_literal
#print axioms Oblique.Logistic.block_L_values
#print axioms Oblique.Logistic.P_sym
#print axioms Oblique.Logistic.P_projection
#print axioms Oblique.Logistic.P_fixed
#print axioms Oblique.Logistic.H_kernel
#print axioms Oblique.Logistic.H_sym
#print axioms Oblique.Logistic.D_sym
#print axioms Oblique.Logistic.order_reverse
#print axioms Oblique.Logistic.Bf_literal
#print axioms Oblique.Logistic.forward_inverse_columns
#print axioms Oblique.Logistic.reverse_inverse_columns
#print axioms Oblique.Logistic.exact_interactions
#print axioms Oblique.Logistic.forward_margin_exact
#print axioms Oblique.Logistic.reverse_margin_exact
#print axioms Oblique.Logistic.forward_kkt
#print axioms Oblique.Logistic.reverse_kkt
#print axioms Oblique.Logistic.forward_coercivity
#print axioms Oblique.Logistic.reverse_coercivity
#print axioms Oblique.Logistic.forward_unique_vi
#print axioms Oblique.Logistic.reverse_unique_vi
#print axioms Oblique.Logistic.multiplier_injective
#print axioms Oblique.Logistic.exact_scan_difference
