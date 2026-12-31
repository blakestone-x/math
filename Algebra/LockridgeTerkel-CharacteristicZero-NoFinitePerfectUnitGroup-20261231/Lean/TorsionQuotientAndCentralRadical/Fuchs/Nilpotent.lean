import Fuchs.Central
import Mathlib.RingTheory.Nilpotent.Basic
namespace Fuchs
open scoped IsMulCommutative
variable {R S : Type*} [Ring R] [Ring S]

theorem unit_over_one (φ : R→+* S) (hNil : ∀ x,φ x=0→IsNilpotent x)
    (r : R) (h : φ r=1) : IsUnit r := by
  have H : φ (r-1)=0 := by rw [map_sub,map_one,h,sub_self]
  have H' := (hNil (r-1) H).isUnit_add_one
  simpa using H'

theorem nilpotent_kernel_unit_surj (φ : R→+* S) (hs : Function.Surjective φ)
    (hNil : ∀ x,φ x=0→IsNilpotent x) :
    Function.Surjective (Units.map φ.toMonoidHom) := by
  intro u
  obtain ⟨x,hx⟩:=hs (u:S)
  obtain ⟨y,hy⟩:=hs ((u⁻¹:Sˣ):S)
  have hxy : φ (x*y)=1 := by rw [map_mul,hx,hy,u.mul_inv]
  have hyx : φ (y*x)=1 := by rw [map_mul,hx,hy,u.inv_mul]
  obtain ⟨a,ha⟩:=unit_over_one φ hNil (x*y) hxy
  obtain ⟨b,hb⟩:=unit_over_one φ hNil (y*x) hyx
  let r := y*(↑a⁻¹:R)
  let l := (↑b⁻¹:R)*y
  have hr : x*r=1 := by
    change x*(y*(↑a⁻¹:R))=1
    rw [← mul_assoc,← ha,a.mul_inv]
  have hl : l*x=1 := by
    change (↑b⁻¹:R)*y*x=1
    rw [mul_assoc,← hb,b.inv_mul]
  have H : l=r := by
    calc
      l=l*(x*r) := by rw [hr,mul_one]
      _=(l*x)*r := (mul_assoc l x r).symm
      _=r := by rw [hl,one_mul]
  refine ⟨⟨x,r,hr,by rw [← H]; exact hl⟩,Units.ext hx⟩

theorem comm_idempotent_lift {C : Type*} [CommRing C] (φ : C→+* S)
    (n : ℕ) (e : C) (hφ : φ e*φ e=φ e) (he : (e^2-e)^(n+1)=0) :
    ∃ f : C,f*f=f ∧ φ f=φ e := by
  induction n generalizing e with
  | zero =>
    refine ⟨e,?_,rfl⟩
    simp only [Nat.zero_add,pow_one] at he
    simpa [pow_two] using sub_eq_zero.mp he
  | succ n ih =>
    let f := correctIdempotent e
    have hφf : φ f=φ e := correction_mod_ideal φ e hφ
    have hφidem : φ f*φ f=φ f := by rw [hφf]; exact hφ
    have hf : (f^2-f)^(n+1)=0 := by
      change (correctIdempotent e^2-correctIdempotent e)^(n+1)=0
      have Hpow : (e^2-e)^(2*(n+1))=0 := by
        rw [show 2*(n+1)=n+1+1+n by omega,pow_add,he,zero_mul]
      rw [correction_error,mul_pow,← pow_mul,Hpow,mul_zero]
    obtain ⟨g,hg,hgφ⟩:=ih f hφidem hf
    exact ⟨g,hg,hgφ.trans hφf⟩

theorem nilpotent_error_idempotent_lift (φ : R→+* S) (e : R)
    (hφ : φ e*φ e=φ e) (he : IsNilpotent (e^2-e)) :
    ∃ f : R,f*f=f ∧ φ f=φ e := by
  let C := Subring.closure ({e}:Set R)
  letI : IsMulCommutative C := Subring.isMulCommutative_closure (by
    intro x hx y hy
    simp only [Set.mem_singleton_iff] at hx hy
    rw [hx,hy])
  letI : CommRing C := inferInstance
  let x : C := ⟨e,Subring.subset_closure (Set.mem_singleton e)⟩
  let ψ := φ.comp C.subtype
  have hxφ : ψ x*ψ x=ψ x := hφ
  obtain ⟨n,hn⟩:=he
  have H : (x^2-x)^(n+1)=0 := by
    apply Subtype.ext
    change (e^2-e)^(n+1)=0
    rw [pow_succ,hn,zero_mul]
  obtain ⟨f,hf,hfφ⟩:=comm_idempotent_lift ψ n x hxφ H
  exact ⟨f,congrArg Subtype.val hf,hfφ⟩

theorem nilpotent_kernel_idempotent_lift (φ : R→+* S) (hs : Function.Surjective φ)
    (hNil : ∀ x,φ x=0→IsNilpotent x)
    (u : S) (hu : u*u=u) : ∃ e : R,e*e=e ∧ φ e=u := by
  obtain ⟨x,hx⟩:=hs u
  have H : φ (x^2-x)=0 := by rw [map_sub,map_pow,hx,pow_two,hu,sub_self]
  obtain ⟨e,he,hφ⟩:=nilpotent_error_idempotent_lift φ x (by rw [hx]; exact hu) (hNil _ H)
  exact ⟨e,he,hφ.trans hx⟩

theorem central_nilpotent_kernel_zero [IsSimpleRing S]
    (φ : R→+* S) (hs : Function.Surjective φ) (hc : CentralKernel φ)
    (hNil : ∀ x,φ x=0→IsNilpotent x)
    (hnc : ∃ x y : S,x*y≠y*x) : Function.Injective φ :=
      central_kernel_zero_of_simple_noncomm φ hs hc (unit_over_one φ hNil) hnc

end Fuchs

#print axioms Fuchs.unit_over_one
#print axioms Fuchs.nilpotent_kernel_unit_surj
#print axioms Fuchs.comm_idempotent_lift
#print axioms Fuchs.nilpotent_error_idempotent_lift
#print axioms Fuchs.nilpotent_kernel_idempotent_lift
#print axioms Fuchs.central_nilpotent_kernel_zero
