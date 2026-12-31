import Spin.Signed
namespace Spin
set_option linter.unusedSectionVars false
open MonoidAlgebra
variable {M : Type*} [Monoid M]

noncomputable instance (c : M) (hc : ∀ b,c*b=b*c) : Algebra ℂ (Signed c hc) :=
  Ideal.Quotient.algebra ℂ

theorem signedBasis_one (c : M) (hc : ∀ b,c*b=b*c) : signedBasis c hc 1=1 := by
  unfold signedBasis basis
  rw [map_one,map_one]

noncomputable def signedOf (c : M) (hc : ∀ b,c*b=b*c) : M→*Signed c hc where
  toFun := signedBasis c hc
  map_one' := signedBasis_one c hc
  map_mul' a b := (source_signed_product c hc a b).symm

noncomputable def universalMap {A : Type*} [Semiring A] [Algebra ℂ A]
    (c : M) (hc : ∀ b,c*b=b*c) (f : M→*A)
    (hf : ∀ a,f (c*a)+f a=0) : Signed c hc→ₐ[ℂ] A :=
  Ideal.Quotient.liftₐ _ ((MonoidAlgebra.lift ℂ A M) f) (by
    intro v hv
    rw [signedIdeal_iff] at hv
    induction hv using Submodule.span_induction with
    | mem v hv =>
      obtain ⟨a,rfl⟩ := hv
      simp only [relation,basis,map_add,MonoidAlgebra.lift_of,hf]
    | zero => simp
    | add x y hx hy ihx ihy => rw [map_add,ihx,ihy,add_zero]
    | smul r x hx ih => rw [map_smul,ih,smul_zero])

theorem universalMap_basis {A : Type*} [Semiring A] [Algebra ℂ A]
    (c : M) (hc : ∀ b,c*b=b*c) (f : M→*A)
    (hf : ∀ a,f (c*a)+f a=0) (a : M) :
    universalMap c hc f hf (signedBasis c hc a)=f a := by
  change ((MonoidAlgebra.lift ℂ A M) f) (basis a)=f a
  exact MonoidAlgebra.lift_of f a

variable {ι G : Type*} [DecidableEq ι] [Group G]
variable (θ : G→*Equiv.Perm ι) (z : G) (hz : θ z=1) (hc : ∀ g,z*g=g*z)
noncomputable abbrev SpinAlgebra := Signed (centralCarrier θ z hz) (centralCarrier_comm θ z hz hc)
noncomputable abbrev groupSigned := Signed z hc
noncomputable abbrev spinBasis := signedBasis (centralCarrier θ z hz) (centralCarrier_comm θ z hz hc)

noncomputable def sourceForget : SpinAlgebra θ z hz hc→ₐ[ℂ] groupSigned z hc :=
  universalMap _ _ ((signedOf z hc).comp (forget θ)) (by
    intro a
    change signedBasis z hc (z*a.lift)+signedBasis z hc a.lift=0
    rw [source_signed_relation,neg_add_cancel])

theorem source_forget_basis (a : Carrier θ) :
    sourceForget θ z hz hc (spinBasis θ z hz hc a)=signedBasis z hc a.lift :=
  universalMap_basis _ _ _ _ _

noncomputable def cutMono (T : Finset ι) : Carrier θ→*SpinAlgebra θ z hz hc where
  toFun a := if a.set⊆T then spinBasis θ z hz hc a else 0
  map_one' := by simp [spinBasis,signedBasis_one]
  map_mul' a b := by
    simp only [mul_set,Finset.union_subset_iff]
    by_cases ha : a.set⊆T <;> by_cases hb : b.set⊆T <;> simp [ha,hb,source_signed_product]

noncomputable def sourceCut (T : Finset ι) : SpinAlgebra θ z hz hc→ₐ[ℂ] SpinAlgebra θ z hz hc :=
  universalMap _ _ (cutMono θ z hz hc T) (by
    intro a
    change (if (centralCarrier θ z hz*a).set⊆T then spinBasis θ z hz hc (centralCarrier θ z hz*a) else 0)+
      (if a.set⊆T then spinBasis θ z hz hc a else 0)=0
    simp only [mul_set,centralCarrier,Finset.empty_union]
    by_cases h : a.set⊆T
    · simp only [if_pos h]
      exact eq_neg_iff_add_eq_zero.mp (source_signed_relation (centralCarrier θ z hz) (centralCarrier_comm θ z hz hc) a)
    · simp only [if_neg h]
      exact add_zero (0 : SpinAlgebra θ z hz hc))

theorem source_cut_basis (T : Finset ι) (a : Carrier θ) :
    sourceCut θ z hz hc T (spinBasis θ z hz hc a)=if a.set⊆T then spinBasis θ z hz hc a else 0 :=
  universalMap_basis _ _ _ _ _

end Spin

#print axioms Spin.signedBasis_one
#print axioms Spin.universalMap_basis
#print axioms Spin.source_forget_basis
#print axioms Spin.source_cut_basis
