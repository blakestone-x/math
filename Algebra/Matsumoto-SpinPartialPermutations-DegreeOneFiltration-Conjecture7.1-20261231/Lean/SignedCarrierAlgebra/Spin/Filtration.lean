import Spin.Maps
namespace Spin
set_option linter.unusedSectionVars false
variable {ι G : Type*} [DecidableEq ι] [Group G]
variable (θ : G→*Equiv.Perm ι) (z : G) (hz : θ z=1) (hc : ∀ g,z*g=g*z)

noncomputable def filtration (d : ℕ) : Submodule ℂ (SpinAlgebra θ z hz hc) :=
  Submodule.span ℂ {v | ∃ a : Carrier θ,degree a≤d ∧ v=spinBasis θ z hz hc a}

theorem source_basis_in_filtration (d : ℕ) (a : Carrier θ) (ha : degree a≤d) :
    spinBasis θ z hz hc a∈filtration θ z hz hc d :=
  Submodule.subset_span ⟨a,ha,rfl⟩

theorem source_filtration_monotone (i j : ℕ) (h : i≤j) :
    filtration θ z hz hc i≤filtration θ z hz hc j := by
  apply Submodule.span_mono
  intro v hv
  obtain ⟨a,ha,rfl⟩ := hv
  exact ⟨a,ha.trans h,rfl⟩

theorem source_filtration_mul (i j : ℕ) (u v : SpinAlgebra θ z hz hc)
    (hu : u∈filtration θ z hz hc i) (hv : v∈filtration θ z hz hc j) :
    u*v∈filtration θ z hz hc (i+j) := by
  induction hu using Submodule.span_induction with
  | mem u hu =>
    obtain ⟨a,ha,rfl⟩ := hu
    induction hv using Submodule.span_induction with
    | mem v hv =>
      obtain ⟨b,hb,rfl⟩ := hv
      rw [source_signed_product]
      exact source_basis_in_filtration _ _ _ _ _ _ ((source_degree_subadditive a b).trans (Nat.add_le_add ha hb))
    | zero => rw [mul_zero]; exact (filtration θ z hz hc (i+j)).zero_mem
    | add x y hx hy ihx ihy => rw [mul_add]; exact (filtration θ z hz hc (i+j)).add_mem ihx ihy
    | smul r x hx ih => rw [mul_smul_comm]; exact (filtration θ z hz hc (i+j)).smul_mem r ih
  | zero => rw [zero_mul]; exact (filtration θ z hz hc (i+j)).zero_mem
  | add x y hx hy ihx ihy => rw [add_mul]; exact (filtration θ z hz hc (i+j)).add_mem ihx ihy
  | smul r x hx ih => rw [smul_mul_assoc]; exact (filtration θ z hz hc (i+j)).smul_mem r ih

theorem source_cut_filtered (T : Finset ι) (d : ℕ) (v : SpinAlgebra θ z hz hc)
    (hv : v∈filtration θ z hz hc d) :
    sourceCut θ z hz hc T v∈filtration θ z hz hc d := by
  induction hv using Submodule.span_induction with
  | mem v hv =>
    obtain ⟨a,ha,rfl⟩ := hv
    rw [source_cut_basis]
    by_cases h : a.set⊆T
    · rw [if_pos h]; exact source_basis_in_filtration _ _ _ _ _ _ ha
    · rw [if_neg h]; exact (filtration θ z hz hc d).zero_mem
  | zero => rw [map_zero]; exact (filtration θ z hz hc d).zero_mem
  | add x y hx hy ihx ihy => rw [map_add]; exact (filtration θ z hz hc d).add_mem ihx ihy
  | smul r x hx ih => rw [map_smul]; exact (filtration θ z hz hc d).smul_mem r ih

theorem source_cut_intersection (T U : Finset ι) (v : SpinAlgebra θ z hz hc) :
    sourceCut θ z hz hc T (sourceCut θ z hz hc U v)=sourceCut θ z hz hc (T∩U) v := by
  obtain ⟨x,rfl⟩ := Ideal.Quotient.mk_surjective v
  change sourceCut θ z hz hc T (sourceCut θ z hz hc U (proj _ _ x))=sourceCut θ z hz hc (T∩U) (proj _ _ x)
  induction x using MonoidAlgebra.induction_on with
  | hM a =>
    change sourceCut θ z hz hc T (sourceCut θ z hz hc U (spinBasis θ z hz hc a))=
      sourceCut θ z hz hc (T∩U) (spinBasis θ z hz hc a)
    rw [source_cut_basis,source_cut_basis]
    by_cases hT : a.set⊆T <;> by_cases hU : a.set⊆U
    · have hTU := Finset.subset_inter_iff.mpr ⟨hT,hU⟩
      rw [if_pos hU,if_pos hTU,source_cut_basis,if_pos hT]
    · have hTU : ¬a.set⊆T∩U := fun h=>hU (Finset.subset_inter_iff.mp h).2
      rw [if_neg hU,if_neg hTU,map_zero]
    · have hTU : ¬a.set⊆T∩U := fun h=>hT (Finset.subset_inter_iff.mp h).1
      rw [if_pos hU,if_neg hTU,source_cut_basis,if_neg hT]
    · have hTU : ¬a.set⊆T∩U := fun h=>hT (Finset.subset_inter_iff.mp h).1
      rw [if_neg hU,if_neg hTU,map_zero]
  | hadd x y ihx ihy => simp only [map_add,ihx,ihy]
  | hsmul r x ih =>
    have hm (x : Raw (Carrier θ)) : proj (centralCarrier θ z hz) (centralCarrier_comm θ z hz hc) (r • x)=
        r • proj (centralCarrier θ z hz) (centralCarrier_comm θ z hz hc) x := by
      exact map_smul (Ideal.Quotient.mkₐ ℂ ((signedIdeal (centralCarrier θ z hz) (centralCarrier_comm θ z hz hc)).asIdeal)) r x
    simp only [hm,map_smul,ih]

end Spin

#print axioms Spin.source_basis_in_filtration
#print axioms Spin.source_filtration_monotone
#print axioms Spin.source_filtration_mul
#print axioms Spin.source_cut_filtered
#print axioms Spin.source_cut_intersection
