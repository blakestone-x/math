import RationalTrace
import Mathlib.LinearAlgebra.Matrix.Trace
open scoped BigOperators
namespace RationalRep
open RationalFilter RationalTrace
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable (F : ι→Type*) [∀ i,Field (F i)] [∀ i,Fintype (F i)] [∀ i,DecidableEq (F i)]
variable (ψ : ∀ i,AddChar (F i) ℂ)
noncomputable def rho (g : Affine F) : Matrix (H F) (H F) ℂ := by
  classical
  exact fun i j=>if i=g.h*j then lam F ψ (act F i⁻¹ g.a) else 0
omit [DecidableEq ι] in
theorem rho_apply (g : Affine F) (i j : H F) :
    rho F ψ g i j=if i=g.h*j then lam F ψ (act F i⁻¹ g.a) else 0 := by
  classical
  rfl
omit [DecidableEq ι] in
theorem rho_one : rho F ψ 1=1 := by
  classical
  ext i j
  rw [rho_apply,Matrix.one_apply,aff_one_h,one_mul,aff_one_a]
  by_cases h:i=j
  · subst j
    have he : act F i⁻¹ 0=0 := by funext x; simp [act]
    simp [he,lam_zero]
  · simp [h]
omit [DecidableEq ι] in
theorem rho_mul (g k : Affine F) : rho F ψ (g*k)=(rho F ψ g)*(rho F ψ k) := by
  classical
  ext i j
  rw [rho_apply,Matrix.mul_apply,Finset.sum_eq_single (k.h*j)]
  · rw [rho_apply,rho_apply]
    simp only [aff_mul_h,aff_mul_a,mul_assoc,if_true]
    by_cases hi : i=g.h*(k.h*j)
    · rw [if_pos hi,if_pos hi,act_add,←act_mul,lam_add]
      congr 1
      have he : i⁻¹*g.h=(k.h*j)⁻¹ := by rw [hi,mul_inv_rev,mul_assoc,inv_mul_cancel,mul_one]
      simp [he]
    · simp [hi]
  · intro a ha hne
    rw [rho_apply,rho_apply,if_neg hne,mul_zero]
  · intro hn
    exact False.elim (hn (Finset.mem_univ _))
noncomputable def representation : Affine F→*Matrix (H F) (H F) ℂ where
  toFun:=rho F ψ
  map_one':=rho_one F ψ
  map_mul':=rho_mul F ψ
omit [DecidableEq ι] in
theorem trace_translation (a : ∀ i,F i) :
    Matrix.trace (rho F ψ (translation F a))=tr F ψ a := by
  classical
  unfold Matrix.trace Matrix.diag tr
  simp only [rho_apply,translation,one_mul,if_true]
  exact Equiv.sum_comp (Equiv.inv _) (fun h=>lam F ψ (act F h a))
omit [DecidableEq ι] in
theorem trace_nontranslation (g : Affine F) (hg : g.h≠1) : Matrix.trace (rho F ψ g)=0 := by
  classical
  unfold Matrix.trace Matrix.diag
  apply Finset.sum_eq_zero
  intro i hi
  rw [rho_apply,if_neg]
  intro he
  have h : (1:H F)*i=g.h*i := by simpa using he
  exact hg (mul_right_cancel h).symm
omit [Fintype ι] [DecidableEq ι] [∀ i,DecidableEq (F i)] in
theorem scaled_char_sum (i : ι) (u : F i) (hu : u≠0) (hψ : ψ i≠1) :
    (∑ a:F i,ψ i (u*a))=0 := by
  calc
    _ = ∑ a:F i,ψ i a := Equiv.sum_comp (Equiv.mulLeft₀ u hu) (ψ i)
    _ = 0 := AddChar.sum_eq_zero_of_ne_one hψ
theorem sum_lam_scaled (u : ∀ i,F i) (hψ : ∀ i,ψ i≠1) :
    (∑ a:∀ i,F i,lam F ψ (fun i=>u i*a i))=
        if u=0 then (Fintype.card (∀ i,F i):ℂ) else 0 := by
  classical
  unfold lam
  have he := Finset.prod_univ_sum (fun i=>Finset.univ : ∀ i,Finset (F i)) (fun i a=>ψ i (u i*a))
  rw [Fintype.piFinset_univ] at he
  rw [←he]
  by_cases hu:u=0
  · subst u
    simp [AddChar.map_zero_eq_one,Fintype.card_pi]
  · rw [if_neg hu]
    obtain ⟨i,hi⟩ : ∃ i,u i≠0 := by
      by_contra! hh
      exact hu (funext hh)
    exact Finset.prod_eq_zero (Finset.mem_univ i) (scaled_char_sum F ψ i (u i) hi (hψ i))
theorem lam_cross_sum (h k : H F) (hψ : ∀ i,ψ i≠1) :
    ∑ a:∀ i,F i,lam F ψ (act F h a)*lam F ψ (act F k (-a))=
      if h=k then (Fintype.card (∀ i,F i):ℂ) else 0 := by
  classical
  let u : ∀ i,F i := fun i=>(h.val i:F i)-(k.val i:F i)
  have he : ∀ a : (∀ i,F i),act F h a+act F k (-a)=(fun i=>u i*a i) := by
    intro a
    funext i
    change (h.val i:F i)*a i+(k.val i:F i)*(-a i)=_
    dsimp [u]
    ring
  have hu : u=0 ↔ h=k := by
    constructor
    · intro hh
      apply Subtype.ext
      funext i
      apply Units.ext
      have hi := congrFun hh i
      change (h.val i:F i)-(k.val i:F i)=0 at hi
      exact sub_eq_zero.1 hi
    · rintro rfl
      funext i
      simp [u]
  simp_rw [←lam_add,he]
  rw [sum_lam_scaled F ψ u hψ]
  simp [hu]
theorem inverse_row_sum (hψ : ∀ i,ψ i≠1) :
    (∑ a:∀ i,F i,tr F ψ a*tr F ψ (-a))=
       (Fintype.card (H F):ℂ)*(Fintype.card (∀ i,F i):ℂ) := by
  classical
  unfold tr
  simp_rw [Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  have he : ∀ h:H F,
      (∑ a:∀ i,F i,∑ k:H F,lam F ψ (act F h a)*lam F ψ (act F k (-a)))=
      (Fintype.card (∀ i,F i):ℂ) := by
    intro h
    rw [Finset.sum_comm]
    simp_rw [lam_cross_sum F ψ h _ hψ]
    simp
  simp_rw [he]
  simp [nsmul_eq_mul]
omit [DecidableEq ι] in
theorem trace_inverse_translation (a : ∀ i,F i) :
    Matrix.trace (rho F ψ (translation F a)⁻¹)=tr F ψ (-a) := by
  have he : (translation F a)⁻¹=translation F (-a) := by
    apply Affine.ext F
    · rw [aff_inv_a]
      change -(act F (1:H F)⁻¹ a)=-a
      rw [inv_one,act_one]
    · simp [aff_inv_h,translation]
  rw [he,trace_translation]
theorem full_inverse_trace_norm (hψ : ∀ i,ψ i≠1) :
    (∑ g:Affine F,Matrix.trace (rho F ψ g)*Matrix.trace (rho F ψ g⁻¹))=Fintype.card (Affine F) := by
  classical
  let e : Affine F≃((∀ i,F i)×H F) :=
    {toFun:=fun g=>(g.a,g.h),invFun:=fun p=>⟨p.1,p.2⟩,left_inv:=fun _=>rfl,right_inv:=fun _=>rfl}
  have he : ∀ a : (∀ i,F i),∀ h : H F,
      Matrix.trace (rho F ψ (e.symm (a,h)))*Matrix.trace (rho F ψ (e.symm (a,h))⁻¹)=
        if h=1 then tr F ψ a*tr F ψ (-a) else 0 := by
    intro a h
    by_cases hh:h=1
    · subst h
      rw [if_pos rfl]
      change Matrix.trace (rho F ψ (translation F a))*Matrix.trace (rho F ψ (translation F a)⁻¹)=_
      rw [trace_translation,trace_inverse_translation]
    · rw [if_neg hh,trace_nontranslation F ψ _ hh,zero_mul]
  calc
    _ = ∑ q:((∀ i,F i)×H F),Matrix.trace (rho F ψ (e.symm q))*Matrix.trace (rho F ψ (e.symm q)⁻¹) := by
      exact Fintype.sum_equiv e _ _ (fun g=>by simp)
    _ = ∑ a:∀ i,F i,∑ h:H F,Matrix.trace (rho F ψ (e.symm (a,h)))*Matrix.trace (rho F ψ (e.symm (a,h))⁻¹) := by rw [Fintype.sum_prod_type]
    _ = ∑ a:∀ i,F i,tr F ψ a*tr F ψ (-a) := by simp_rw [he]; simp
    _ = _ := by
      rw [inverse_row_sum F ψ hψ]
      rw [affine_card,Fintype.card_pi]
      push_cast
      ring
theorem normalized_inverse_trace_norm (hψ : ∀ i,ψ i≠1) :
    ((∑ g:Affine F,Matrix.trace (rho F ψ g)*Matrix.trace (rho F ψ g⁻¹))/(Fintype.card (Affine F):ℂ))=1 := by
  rw [full_inverse_trace_norm F ψ hψ]
  have hpos : 0<Fintype.card (Affine F) := Fintype.card_pos_iff.2 ⟨1⟩
  have hn : (Fintype.card (Affine F):ℂ)≠0 := by exact_mod_cast (Nat.ne_of_gt hpos)
  exact div_self hn
omit [DecidableEq ι] in
theorem trace_degree : Matrix.trace (rho F ψ 1)=Fintype.card (H F) := by
  rw [←translation_one F,trace_translation,tr_zero]
open RationalFilter.Examples
theorem concrete_degree4 : Matrix.trace (rho F4 ψ4 1)=60 := by rw [trace_degree,H4_card]; norm_num
theorem concrete_degree5 : Matrix.trace (rho F5 ψ5 1)=576 := by rw [trace_degree,H5_card]; norm_num
theorem concrete_inverse_norm4 :
    (∑ g:Affine F4,Matrix.trace (rho F4 ψ4 g)*Matrix.trace (rho F4 ψ4 g⁻¹))=69300 := by
  rw [full_inverse_trace_norm F4 ψ4 ψ4_nontrivial,G4_card]; norm_num
theorem concrete_inverse_norm5 :
    (∑ g:Affine F5,Matrix.trace (rho F5 ψ5 g)*Matrix.trace (rho F5 ψ5 g⁻¹))=13366080 := by
  rw [full_inverse_trace_norm F5 ψ5 ψ5_nontrivial,G5_card]; norm_num
noncomputable def matrixOrbitRow (P : Finset (Finset ι)) : ℂ :=
    ∑ S∈P,∑ O∈orbitSets F S,(∑ a∈O,Matrix.trace (rho F ψ (translation F a)))/(O.card:ℂ)
theorem matrixOrbitRow_eq (P : Finset (Finset ι)) :
    matrixOrbitRow F ψ P=∑ S∈P,stratumRow F ψ S := by
  unfold matrixOrbitRow stratumRow orbitValue
  simp_rw [trace_translation]
theorem actual_matrix_row4 : matrixOrbitRow F4 ψ4 ExamplesTrace.rationalSupports=-1 := by
  rw [matrixOrbitRow_eq]
  exact concrete_row4
theorem actual_matrix_row5 : matrixOrbitRow F5 ψ5 ExamplesTrace.jointSupports=-12 := by
  rw [matrixOrbitRow_eq]
  exact concrete_row5
end RationalRep

#print axioms RationalRep.rho_apply
#print axioms RationalRep.rho_one
#print axioms RationalRep.rho_mul
#print axioms RationalRep.trace_translation
#print axioms RationalRep.trace_nontranslation
#print axioms RationalRep.scaled_char_sum
#print axioms RationalRep.sum_lam_scaled
#print axioms RationalRep.lam_cross_sum
#print axioms RationalRep.inverse_row_sum
#print axioms RationalRep.trace_inverse_translation
#print axioms RationalRep.full_inverse_trace_norm
#print axioms RationalRep.normalized_inverse_trace_norm
#print axioms RationalRep.trace_degree
#print axioms RationalRep.concrete_degree4
#print axioms RationalRep.concrete_degree5
#print axioms RationalRep.concrete_inverse_norm4
#print axioms RationalRep.concrete_inverse_norm5
#print axioms RationalRep.matrixOrbitRow_eq
#print axioms RationalRep.actual_matrix_row4
#print axioms RationalRep.actual_matrix_row5
