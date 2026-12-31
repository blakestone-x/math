import Spin.Counting
namespace Spin
set_option linter.unusedSectionVars false
variable {ι G : Type*} [DecidableEq ι] [Group G]
variable (θ : G→*Equiv.Perm ι) (z : G) (hz : θ z=1) (hc : ∀ g,z*g=g*z)

def relabelCarrier (g : G) (a : Carrier θ) : Carrier θ where
  set := a.set.map (θ g).toEmbedding
  lift := g*a.lift*g⁻¹
  fixes := by
    intro x hx
    have he : (θ g) ((θ g).symm x)=x := (θ g).apply_symm_apply x
    have hn : (θ g).symm x∉a.set := fun h=>hx (Finset.mem_map.mpr ⟨_,h,he⟩)
    have hh := a.fixes _ hn
    rw [map_mul,map_mul,map_inv,Equiv.Perm.mul_apply,Equiv.Perm.mul_apply]
    change θ g (θ a.lift ((θ g).symm x))=x
    rw [hh,he]

def relabelMonoid (g : G) : Carrier θ→*Carrier θ where
  toFun := relabelCarrier θ g
  map_one' := by
    apply carrier_ext
    · simp [relabelCarrier]
    · simp [relabelCarrier]
  map_mul' a b := by
    apply carrier_ext
    · simp [relabelCarrier,Finset.map_union]
    · simp only [relabelCarrier,mul_lift]
      group

include hc in
theorem source_relabel_central (g : G) :
    relabelMonoid θ g (centralCarrier θ z hz)=centralCarrier θ z hz := by
  apply carrier_ext
  · simp [relabelMonoid,relabelCarrier,centralCarrier]
  · change g*z*g⁻¹=z
    rw [←hc g,mul_assoc,mul_inv_cancel, mul_one]

include hz hc in
theorem source_relabel_lift_independent (g : G) (a : Carrier θ) :
    relabelCarrier θ (z*g) a=relabelCarrier θ g a := by
  apply carrier_ext
  · simp [relabelCarrier,map_mul,hz]
  · change z*g*a.lift*(z*g)⁻¹=g*a.lift*g⁻¹
    rw [mul_inv_rev]
    calc
      _ = z*(g*a.lift*g⁻¹)*z⁻¹ := by group
      _ = _ := by rw [hc _,mul_assoc,mul_inv_cancel,mul_one]

noncomputable def sourceRelabel (g : G) : SpinAlgebra θ z hz hc→ₐ[ℂ] SpinAlgebra θ z hz hc :=
  universalMap _ _ ((signedOf _ _).comp (relabelMonoid θ g)) (by
    intro a
    change spinBasis θ z hz hc (relabelMonoid θ g (centralCarrier θ z hz*a))+
      spinBasis θ z hz hc (relabelMonoid θ g a)=0
    rw [map_mul,source_relabel_central θ z hz hc]
    exact eq_neg_iff_add_eq_zero.mp (source_signed_relation _ _ _))

theorem source_relabel_basis (g : G) (a : Carrier θ) :
    sourceRelabel θ z hz hc g (spinBasis θ z hz hc a)=
      spinBasis θ z hz hc (relabelCarrier θ g a) :=
  universalMap_basis _ _ _ _ _

theorem relabelCarrier_one (a : Carrier θ) : relabelCarrier θ 1 a=a := by
  apply carrier_ext
  · ext x
    simp [relabelCarrier]
  · simp [relabelCarrier]

theorem relabelCarrier_mul (g h : G) (a : Carrier θ) :
    relabelCarrier θ g (relabelCarrier θ h a)=relabelCarrier θ (g*h) a := by
  apply carrier_ext
  · ext x
    simp [relabelCarrier,map_mul]
    rfl
  · simp only [relabelCarrier,mul_inv_rev]
    group

end Spin

namespace Spin
set_option linter.unusedSectionVars false
variable {M : Type*} [Monoid M]

theorem signedAlgHom_ext {A : Type*} [Semiring A] [Algebra ℂ A] (c : M) (hc : ∀ b,c*b=b*c)
    (f g : Signed c hc→ₐ[ℂ] A) (h : ∀ a,f (signedBasis c hc a)=g (signedBasis c hc a)) : f=g := by
  ext v
  obtain ⟨x,rfl⟩ := Ideal.Quotient.mk_surjective v
  change f (proj c hc x)=g (proj c hc x)
  induction x using MonoidAlgebra.induction_on with
  | hM a => exact h a
  | hadd x y ihx ihy => simp only [map_add,ihx,ihy]
  | hsmul r x ih =>
    have hm : proj c hc (r • x)=r • proj c hc x :=
      map_smul (Ideal.Quotient.mkₐ ℂ ((signedIdeal c hc).asIdeal)) r x
    simp only [hm,map_smul,ih]

variable {ι G : Type*} [DecidableEq ι] [Group G]
variable (θ : G→*Equiv.Perm ι) (z : G) (hz : θ z=1) (hc : ∀ g,z*g=g*z)

theorem source_relabel_identity :
    sourceRelabel θ z hz hc 1=AlgHom.id ℂ (SpinAlgebra θ z hz hc) := by
  apply signedAlgHom_ext
  intro a
  rw [source_relabel_basis,relabelCarrier_one]
  rfl

theorem source_relabel_comp (g h : G) :
    (sourceRelabel θ z hz hc g).comp (sourceRelabel θ z hz hc h)=sourceRelabel θ z hz hc (g*h) := by
  apply signedAlgHom_ext
  intro a
  simp only [AlgHom.comp_apply,source_relabel_basis,relabelCarrier_mul]

theorem source_relabel_independent (g : G) :
    sourceRelabel θ z hz hc (z*g)=sourceRelabel θ z hz hc g := by
  apply signedAlgHom_ext
  intro a
  rw [source_relabel_basis,source_relabel_basis,source_relabel_lift_independent θ z hz hc]

theorem source_relabel_same_projection (hker : ∀ g : G,θ g=1→g=1∨g=z) (g h : G)
    (he : θ g=θ h) : sourceRelabel θ z hz hc g=sourceRelabel θ z hz hc h := by
  have hk : θ (g*h⁻¹)=1 := by rw [map_mul,map_inv,he,mul_inv_cancel]
  rcases hker _ hk with h1|hz1
  · have hg : g=h := by
      calc
        g = (g*h⁻¹)*h := by group
        _ = h := by rw [h1,one_mul]
    rw [hg]
  · have hg : g=z*h := by
      calc
        g = (g*h⁻¹)*h := by group
        _ = z*h := by rw [hz1]
    rw [hg,source_relabel_independent]

noncomputable def sourceInvariantAlgebra : Subalgebra ℂ (SpinAlgebra θ z hz hc) where
  carrier := {v | ∀ g : G,sourceRelabel θ z hz hc g v=v}
  mul_mem' := by intro a b ha hb g; rw [map_mul,ha g,hb g]
  add_mem' := by intro a b ha hb g; rw [map_add,ha g,hb g]
  algebraMap_mem' := by intro r g; exact AlgHom.commutes _ _
  zero_mem' := by intro g; exact map_zero _
  one_mem' := by intro g; exact map_one _

end Spin

#print axioms Spin.source_relabel_central
#print axioms Spin.source_relabel_lift_independent
#print axioms Spin.source_relabel_basis
#print axioms Spin.relabelCarrier_one
#print axioms Spin.relabelCarrier_mul
#print axioms Spin.signedAlgHom_ext
#print axioms Spin.source_relabel_identity
#print axioms Spin.source_relabel_comp
#print axioms Spin.source_relabel_independent
#print axioms Spin.source_relabel_same_projection
