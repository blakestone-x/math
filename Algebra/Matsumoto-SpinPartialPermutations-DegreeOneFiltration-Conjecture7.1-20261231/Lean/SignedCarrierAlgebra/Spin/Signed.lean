import Spin.Carrier
import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations
namespace Spin
set_option linter.unusedSectionVars false
open MonoidAlgebra
variable {M : Type*} [Monoid M]
abbrev Raw (M : Type*) [Monoid M] := MonoidAlgebra ℂ M
noncomputable def basis (a : M) : Raw M := MonoidAlgebra.of ℂ M a
noncomputable def relation (c a : M) : Raw M := basis (c*a)+basis a
noncomputable def relSpan (c : M) : Submodule ℂ (Raw M) :=
  Submodule.span ℂ (Set.range (relation c))

theorem basis_mul (a b : M) : basis a*basis b=basis (a*b) := (MonoidAlgebra.of ℂ M).map_mul a b |>.symm

theorem relation_mem (c a : M) : relation c a∈relSpan c :=
  Submodule.subset_span ⟨a,rfl⟩

theorem basis_mul_relation (c : M) (hc : ∀ b,c*b=b*c) (a b : M) :
    basis b*relation c a=relation c (b*a) := by
  unfold relation
  rw [mul_add,basis_mul,basis_mul,←mul_assoc,←hc b,mul_assoc]

theorem relation_mul_basis (c a b : M) :
    relation c a*basis b=relation c (a*b) := by
  unfold relation
  rw [add_mul,basis_mul,basis_mul,mul_assoc]

theorem left_basis_span (c : M) (hc : ∀ b,c*b=b*c) (b : M)
    (v : Raw M) (hv : v∈relSpan c) : basis b*v∈relSpan c := by
  induction hv using Submodule.span_induction with
  | mem v hv =>
    obtain ⟨a,rfl⟩ := hv
    rw [basis_mul_relation c hc]
    exact relation_mem _ _
  | zero => simp
  | add x y hx hy ihx ihy => rw [mul_add]; exact (relSpan c).add_mem ihx ihy
  | smul a x hx ih => rw [mul_smul_comm]; exact (relSpan c).smul_mem a ih

theorem right_basis_span (c b : M)
    (v : Raw M) (hv : v∈relSpan c) : v*basis b∈relSpan c := by
  induction hv using Submodule.span_induction with
  | mem v hv =>
    obtain ⟨a,rfl⟩ := hv
    rw [relation_mul_basis]
    exact relation_mem _ _
  | zero => simp
  | add x y hx hy ihx ihy => rw [add_mul]; exact (relSpan c).add_mem ihx ihy
  | smul a x hx ih => rw [smul_mul_assoc]; exact (relSpan c).smul_mem a ih

theorem mul_left_span (c : M) (hc : ∀ b,c*b=b*c)
    (u v : Raw M) (hv : v∈relSpan c) : u*v∈relSpan c := by
  induction u using MonoidAlgebra.induction_on with
  | hM b => exact left_basis_span c hc b v hv
  | hadd x y ihx ihy => rw [add_mul]; exact (relSpan c).add_mem ihx ihy
  | hsmul a x ih => rw [smul_mul_assoc]; exact (relSpan c).smul_mem a ih

theorem mul_right_span (c : M)
    (u v : Raw M) (hu : u∈relSpan c) : u*v∈relSpan c := by
  induction v using MonoidAlgebra.induction_on with
  | hM b => exact right_basis_span c b u hu
  | hadd x y ihx ihy => rw [mul_add]; exact (relSpan c).add_mem ihx ihy
  | hsmul a x ih => rw [mul_smul_comm]; exact (relSpan c).smul_mem a ih

noncomputable def signedIdeal (c : M) (hc : ∀ b,c*b=b*c) : TwoSidedIdeal (Raw M) :=
  TwoSidedIdeal.mk' (relSpan c : Set (Raw M)) (relSpan c).zero_mem
    (fun hx hy=>(relSpan c).add_mem hx hy) (fun hx=>(relSpan c).neg_mem hx)
    (fun hv=>mul_left_span c hc _ _ hv) (fun hu=>mul_right_span c _ _ hu)

theorem signedIdeal_iff (c : M) (hc : ∀ b,c*b=b*c) (v : Raw M) :
    v∈(signedIdeal c hc).asIdeal ↔ v∈relSpan c := by
  rw [TwoSidedIdeal.mem_asIdeal]
  exact TwoSidedIdeal.mem_mk' _ _ _ _ _ _ _

noncomputable def Signed (c : M) (hc : ∀ b,c*b=b*c) : Type _ :=
  Raw M ⧸ (signedIdeal c hc).asIdeal

noncomputable instance (c : M) (hc : ∀ b,c*b=b*c) : Ring (Signed c hc) :=
  inferInstanceAs (Ring (Raw M ⧸ (signedIdeal c hc).asIdeal))

noncomputable def proj (c : M) (hc : ∀ b,c*b=b*c) : Raw M→+*Signed c hc :=
  Ideal.Quotient.mk _

noncomputable def signedBasis (c : M) (hc : ∀ b,c*b=b*c) (a : M) : Signed c hc :=
  proj c hc (basis a)

theorem source_signed_product (c : M) (hc : ∀ b,c*b=b*c) (a b : M) :
    signedBasis c hc a*signedBasis c hc b=signedBasis c hc (a*b) := by
  unfold signedBasis
  rw [←map_mul,basis_mul]

theorem source_signed_relation (c : M) (hc : ∀ b,c*b=b*c) (a : M) :
    signedBasis c hc (c*a)=-(signedBasis c hc a) := by
  apply eq_neg_iff_add_eq_zero.mpr
  change proj c hc (basis (c*a))+proj c hc (basis a)=0
  rw [←map_add]
  exact Ideal.Quotient.eq_zero_iff_mem.mpr ((signedIdeal_iff _ _ _).mpr (relation_mem _ _))

theorem source_exact_linear_relations (c : M) (hc : ∀ b,c*b=b*c) (u v : Raw M) :
    proj c hc u=proj c hc v ↔ u-v∈relSpan c := by
  rw [←sub_eq_zero,←map_sub]
  exact Ideal.Quotient.eq_zero_iff_mem.trans (signedIdeal_iff _ _ _)

theorem relation_annihilates (c : M) (hsq : c*c=1) (a b : M) :
    relation c b a=relation c b (c*a) := by
  classical
  have h (x y : M) : c*x=c*y ↔ x=y := by
    constructor
    · intro h; have h' := congrArg (fun t=>c*t) h; simpa [←mul_assoc,hsq] using h'
    · exact congrArg (fun t=>c*t)
  have he : c*b=a ↔ b=c*a := by
    constructor
    · intro hb; rw [←hb,←mul_assoc,hsq,one_mul]
    · intro hb; rw [hb,←mul_assoc,hsq,one_mul]
  simp [relation,basis,MonoidAlgebra.of_apply]
  simp only [MonoidAlgebra.single_apply,h,he]
  rw [add_comm]

theorem span_annihilates (c : M) (hsq : c*c=1) (v : Raw M) (hv : v∈relSpan c)
    (a : M) : v a=v (c*a) := by
  induction hv using Submodule.span_induction with
  | mem v hv => obtain ⟨b,rfl⟩ := hv; exact relation_annihilates c hsq a b
  | zero => rfl
  | add x y hx hy ihx ihy => simp [ihx,ihy]
  | smul r x hx ih => simp [ih]

theorem source_distinct_lift_nonzero (c : M) (hc : ∀ b,c*b=b*c) (hsq : c*c=1)
    (a : M) (ha : c*a≠a) : signedBasis c hc a≠0 := by
  classical
  intro h
  have hm : basis a∈relSpan c := (signedIdeal_iff _ _ _).mp (Ideal.Quotient.eq_zero_iff_mem.mp h)
  have hh := span_annihilates c hsq _ hm a
  simp [basis,MonoidAlgebra.of_apply,Ne.symm ha] at hh

theorem source_independent_representatives (c : M) (hc : ∀ b,c*b=b*c) (hsq : c*c=1)
    (v : Raw M) (hv : ∀ a,v a≠0→v (c*a)=0)
    (hproj : proj c hc v=0) : v=0 := by
  have hm : v∈relSpan c := (signedIdeal_iff _ _ _).mp (Ideal.Quotient.eq_zero_iff_mem.mp hproj)
  ext a
  by_contra h
  have ha : v a≠0 := by simpa using h
  exact ha ((span_annihilates c hsq v hm a).trans (hv a ha))

end Spin

#print axioms Spin.basis_mul
#print axioms Spin.relation_mem
#print axioms Spin.basis_mul_relation
#print axioms Spin.relation_mul_basis
#print axioms Spin.left_basis_span
#print axioms Spin.right_basis_span
#print axioms Spin.mul_left_span
#print axioms Spin.mul_right_span
#print axioms Spin.signedIdeal_iff
#print axioms Spin.source_signed_product
#print axioms Spin.source_signed_relation
#print axioms Spin.source_exact_linear_relations
#print axioms Spin.relation_annihilates
#print axioms Spin.span_annihilates
#print axioms Spin.source_distinct_lift_nonzero
#print axioms Spin.source_independent_representatives
