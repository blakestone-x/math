import Mathlib.GroupTheory.Index
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic
namespace Fuchs

variable {R S Q : Type*} [Ring R] [Ring S] [Ring Q]

theorem multiple_kernel_zero (φ : R→+* S) (m : ℕ)
    (hAnn : ∀ x,φ x=0→m•x=0)
    (hFree : ∀ y : S,m•y=0→y=0) (a : R) (h : φ (m•a)=0) :
    m•a=0 := by
  rw [map_nsmul] at h
  exact hAnn a (hFree _ h)

theorem inverse_congruent (m : ℕ) (u : Sˣ) (a : S) (h : (u:S)=1+m•a) :
    ∃ b : S, ((u⁻¹:Sˣ):S)=1+m•b := by
  refine ⟨-(a*((u⁻¹:Sˣ):S)),?_⟩
  have H : (u:S)*((u⁻¹:Sˣ):S)=1 := u.mul_inv
  rw [h,add_mul,one_mul,smul_mul_assoc] at H
  rw [smul_neg]
  abel_nf at H ⊢
  rw [← H]
  abel

theorem pair_product_multiple (m : ℕ) (a b : R) :
    (1+m•a)*(1+m•b)-1=m•(a+b+a*(m•b)) := by
  rw [add_mul,mul_add,mul_add,one_mul,one_mul,mul_one,smul_mul_assoc,nsmul_add,nsmul_add]
  abel

theorem lift_congruence_unit (φ : R→+* S) (hs : Function.Surjective φ)
    (m : ℕ) (hAnn : ∀ x,φ x=0→m•x=0)
    (hFree : ∀ y : S,m•y=0→y=0)
    (u : Sˣ) (hc : ∃ a : S,(u:S)=1+m•a) :
    ∃ v : Rˣ, Units.map φ.toMonoidHom v=u := by
  obtain ⟨a,ha⟩:=hc
  obtain ⟨b,hb⟩:=inverse_congruent m u a ha
  obtain ⟨A,hA⟩:=hs a
  obtain ⟨B,hB⟩:=hs b
  let x : R:=1+m•A
  let y : R:=1+m•B
  have hx : φ x=(u:S) := by simp [x,hA,ha]
  have hy : φ y=((u⁻¹:Sˣ):S) := by simp [y,hB,hb]
  have hxy : φ (x*y-1)=0 := by rw [map_sub,map_mul,map_one,hx,hy,u.mul_inv,sub_self]
  have hyx : φ (y*x-1)=0 := by rw [map_sub,map_mul,map_one,hx,hy,u.inv_mul,sub_self]
  have hxy' : x*y-1=0 := by
    change (1+m•A)*(1+m•B)-1=0
    rw [pair_product_multiple]
    apply multiple_kernel_zero φ m hAnn hFree
    rw [← pair_product_multiple]
    exact hxy
  have hyx' : y*x-1=0 := by
    change (1+m•B)*(1+m•A)-1=0
    rw [pair_product_multiple]
    apply multiple_kernel_zero φ m hAnn hFree
    rw [← pair_product_multiple]
    exact hyx
  refine ⟨⟨x,y,sub_eq_zero.mp hxy',sub_eq_zero.mp hyx'⟩,?_⟩
  apply Units.ext
  exact hx

theorem finite_units_of_congruence_lift (φ : R→+* S) (hs : Function.Surjective φ)
    (m : ℕ) (hAnn : ∀ x,φ x=0→m•x=0)
    (hFree : ∀ y : S,m•y=0→y=0) (ψ : S→+* Q)
    (hKer : ∀ y : S,ψ y=0→∃ a : S,y=m•a)
    [Finite Rˣ] [Finite Q] : Finite Sˣ := by
  let f := Units.map ψ.toMonoidHom
  have hk : Finite f.ker := by
    let E := {v : Rˣ // f (Units.map φ.toMonoidHom v)=1}
    let g : E→f.ker := fun v=>⟨Units.map φ.toMonoidHom v.1,v.2⟩
    have hsurj : Function.Surjective g := by
      intro u
      have hu : ψ (u.1:S)=1 := congrArg (fun v : Qˣ=>(v:Q)) u.2
      have H : ψ ((u.1:S)-1)=0 := by rw [map_sub,map_one,hu,sub_self]
      obtain ⟨a,ha⟩ := hKer _ H
      obtain ⟨v,hv⟩ := lift_congruence_unit φ hs m hAnn hFree u.1 ⟨a,by abel_nf at ha ⊢; rw [← ha]; abel⟩
      exact ⟨⟨v,by rw [hv]; exact u.2⟩,Subtype.ext hv⟩
    exact Finite.of_surjective g hsurj
  letI : Finite Qˣ := Finite.of_injective _ Units.val_injective
  exact (MonoidHom.finite_iff_finite_ker_range f).mpr ⟨hk,inferInstance⟩

end Fuchs

#print axioms Fuchs.multiple_kernel_zero
#print axioms Fuchs.inverse_congruent
#print axioms Fuchs.pair_product_multiple
#print axioms Fuchs.lift_congruence_unit
#print axioms Fuchs.finite_units_of_congruence_lift
