import Fuchs.UnitSpan
import Mathlib.RingTheory.SimpleRing.Basic
namespace Fuchs
variable {R S : Type*} [Ring R] [Ring S]

def CentralKernel (φ : R→+* S) : Prop :=
    ∀ x,φ x=0→∀ r : R,x*r=r*x

theorem central_kernel_annihilates_commutator (φ : R→+* S) (hc : CentralKernel φ)
    {j : R} (hj : φ j=0) (x y : R) : j*(x*y-y*x)=0 := by
  have hJ : φ (j*x)=0 := by rw [map_mul,hj,zero_mul]
  calc
    _ = (j*x)*y-j*(y*x) := by noncomm_ring
    _ = y*(j*x)-j*(y*x) := by rw [hc (j*x) hJ y]
    _ = (y*j)*x-j*(y*x) := by rw [mul_assoc]
    _ = 0 := by rw [← hc j hj y,mul_assoc,sub_self]

def annihilatorImage (φ : R→+* S) (hs : Function.Surjective φ) (j : R)
    (hc : ∀ r : R,j*r=r*j) : TwoSidedIdeal S :=
  TwoSidedIdeal.mk' {z | ∃ x : R,φ x=z ∧ j*x=0}
  (by exact ⟨0,map_zero _,mul_zero _⟩)
  (by rintro _ _ ⟨a,rfl,ha⟩ ⟨b,rfl,hb⟩; exact ⟨a+b,map_add _ _ _,by rw [mul_add,ha,hb,add_zero]⟩)
  (by rintro _ ⟨a,rfl,ha⟩; exact ⟨-a,map_neg _ _,by rw [mul_neg,ha,neg_zero]⟩)
  (by
    rintro x _ ⟨b,rfl,hb⟩
    obtain ⟨a,rfl⟩:=hs x
    exact ⟨a*b,map_mul _ _ _,by rw [← mul_assoc,hc a,mul_assoc,hb,mul_zero]⟩)
  (by
    rintro _ y ⟨a,rfl,ha⟩
    obtain ⟨b,rfl⟩:=hs y
    exact ⟨a*b,map_mul _ _ _,by rw [← mul_assoc,ha,zero_mul]⟩)

theorem annihilatorImage_mem (φ : R→+* S) (hs : Function.Surjective φ) (j : R)
    (hc : ∀ r : R,j*r=r*j) (z : S) :
    z∈annihilatorImage φ hs j hc ↔ ∃ x : R,φ x=z ∧ j*x=0 :=
  TwoSidedIdeal.mem_mk' _ _ _ _ _ _ _

theorem central_kernel_zero_of_simple_noncomm [IsSimpleRing S]
    (φ : R→+* S) (hs : Function.Surjective φ) (hc : CentralKernel φ)
    (hu : ∀ x,φ x=1→IsUnit x)
    (hnc : ∃ x y : S,x*y≠y*x) : Function.Injective φ := by
  intro a b hab
  have hj : φ (a-b)=0 := by rw [map_sub,hab,sub_self]
  let j := a-b
  let I := annihilatorImage φ hs j (hc j hj)
  obtain ⟨x,y,hxy⟩:=hnc
  obtain ⟨u,rfl⟩:=hs x
  obtain ⟨v,rfl⟩:=hs y
  have H : φ u*φ v-φ v*φ u∈I := by
    apply (annihilatorImage_mem φ hs j (hc j hj) _).2
    exact ⟨u*v-v*u,by simp,central_kernel_annihilates_commutator φ hc hj u v⟩
  have H1 : (1:S)∈I := IsSimpleRing.one_mem_of_ne_zero_mem I (sub_ne_zero.mpr hxy) H
  obtain ⟨w,hw,hjw⟩:=(annihilatorImage_mem φ hs j (hc j hj) 1).mp H1
  obtain ⟨wunit,rfl⟩:=hu w hw
  have Hzero : j=0 := by
    calc
      j = j*1 := by simp
      _ = j*((wunit:R)*(↑wunit⁻¹:R)) := by rw [wunit.mul_inv]
      _ = _ := by rw [← mul_assoc,hjw,zero_mul]
  exact sub_eq_zero.mp Hzero

theorem central_quotient_idempotent_lift (φ : R→+* S) (hc : CentralKernel φ)
    (e : R) (he : e*e=e) (hcen : ∀ r : R,φ e*φ r=φ r*φ e) :
    ∀ r : R,e*r=r*e := by
  intro r
  let c := e*r-r*e
  have hφ : φ c=0 := by simp [c,hcen r]
  have H1 : e*c*(1-e)=0 := by
    rw [← hc c hφ e,mul_assoc]
    have H : e*(1-e)=0 := by rw [mul_sub,mul_one,he,sub_self]
    rw [H,mul_zero]
  have H2 : (1-e)*c*e=0 := by
    rw [← hc c hφ (1-e),mul_assoc]
    have H : (1-e)*e=0 := by rw [sub_mul,one_mul,he,sub_self]
    rw [H,mul_zero]
  have H3 : e*c*(1-e)=e*r*(1-e) := by
    dsimp [c]
    calc
      _ = e*e*r*(1-e)-e*r*e*(1-e) := by noncomm_ring
      _ = _ := by rw [he]; noncomm_ring [he]
  have H4 : (1-e)*c*e= -((1-e)*r*e) := by
    dsimp [c]
    calc
      _ = (1-e)*e*r*e-(1-e)*r*(e*e) := by noncomm_ring
      _ = _ := by rw [he]; noncomm_ring [he]
  have h3 : e*r*(1-e)=0 := H3.symm.trans H1
  have h4 : (1-e)*r*e=0 := by rw [H4,neg_eq_zero] at H2; exact H2
  calc
    e*r=e*r*e := sub_eq_zero.mp (by simpa [mul_sub] using h3)
    _=r*e := (sub_eq_zero.mp (by simpa [sub_mul] using h4)).symm

def correctIdempotent (e : R) : R := e-(2*e-1)*(e^2-e)

theorem correction_error (e : R) :
    correctIdempotent e^2-correctIdempotent e=(4*(e^2-e)-3)*(e^2-e)^2 := by
  unfold correctIdempotent
  noncomm_ring

theorem correction_mod_ideal (φ : R→+* S) (e : R) (he : φ e*φ e=φ e) :
    φ (correctIdempotent e)=φ e := by
  simp [correctIdempotent,pow_two,he]

end Fuchs

#print axioms Fuchs.central_kernel_annihilates_commutator
#print axioms Fuchs.annihilatorImage_mem
#print axioms Fuchs.central_kernel_zero_of_simple_noncomm
#print axioms Fuchs.central_quotient_idempotent_lift
#print axioms Fuchs.correction_error
#print axioms Fuchs.correction_mod_ideal
