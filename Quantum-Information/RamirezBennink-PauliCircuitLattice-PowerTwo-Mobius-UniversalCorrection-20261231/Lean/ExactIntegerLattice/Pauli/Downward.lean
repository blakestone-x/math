import Pauli.Index
namespace Pauli
open scoped BigOperators
variable {α ι : Type*} [DecidableEq α] [Fintype ι] [DecidableEq ι]
variable (S : ι→Finset α)

def weight (a : ι) : ℕ := 2^((S a).card-1)

def coordinateScale (m : ι→ℕ) : (ι→ℤ) →ₗ[ℤ] (ι→ℤ) where
  toFun x i := (m i:ℤ)*x i
  map_add' x y := by funext i; simp [mul_add]
  map_smul' c x := by funext i; simp [mul_left_comm]

def coordinateLattice (m : ι→ℕ) : Submodule ℤ (ι→ℤ) := LinearMap.range (coordinateScale m)

omit [Fintype ι] [DecidableEq ι] in theorem coordinateLattice_eq_ker (m : ι→ℕ) :
    (coordinateLattice m).toAddSubgroup=(residue m).ker := by
  ext x
  rw [residue_ker_iff]
  change (∃ y,coordinateScale m y=x) ↔ _
  constructor
  · rintro ⟨y,rfl⟩ i
    exact ⟨y i,rfl⟩
  · intro hx
    choose y hy using hx
    exact ⟨y,funext fun i=>(hy i).symm⟩

omit [DecidableEq ι] in theorem weighted_zeta (x : ι→ℤ) :
    zeta S (coordinateScale (weight S) x)=∑ a,x a • positiveRow S (S a) := by
  change (∑ a,((weight S a:ℤ)*x a) • indicator S (S a))=_
  apply Finset.sum_congr rfl
  intro a ha
  rw [positiveRow,smul_smul,mul_comm]
  simp [weight]

theorem weighted_unit (a : ι) :
    zeta S (coordinateScale (weight S) (unitVec a))=positiveRow S (S a) := by
  rw [weighted_zeta,Finset.sum_eq_single a]
  · simp [unit_apply]
  · intro b hb hba
    simp [unit_apply,hba]
  · simp

theorem downward_diagonal (hn : ∀ i,(S i).Nonempty)
    (hdown : ∀ T, supported S T → ∃ a,S a=T) :
    lattice S=(coordinateLattice (weight S)).map (zeta S) := by
  apply le_antisymm
  · rw [exact_span]
    apply Submodule.span_le.mpr
    rintro v ⟨T,hT,rfl⟩
    obtain ⟨a,rfl⟩:=hdown T hT
    exact ⟨coordinateScale (weight S) (unitVec a),⟨unitVec a,rfl⟩,weighted_unit S a⟩
  · rintro v ⟨y,⟨x,rfl⟩,rfl⟩
    rw [weighted_zeta]
    exact (lattice S).sum_mem (fun a _=>(lattice S).smul_mem _ (supported_row_mem S _ (hn a)))

theorem downward_index_product (hinj : Function.Injective S) (hn : ∀ i,(S i).Nonempty)
    (hdown : ∀ T, supported S T → ∃ a,S a=T)
    (d : ℕ) (hd : ∀ i,(S i).card≤d) :
    periodIndex S=∏ a,weight S a := by
  rw [periodIndex,downward_diagonal S hn hdown,Submodule.map_toAddSubgroup,
      AddSubgroup.index_map_of_injective _ (zeta_injective S hinj)]
  have H : (zeta S).toAddMonoidHom.range=⊤ :=
    AddMonoidHom.range_eq_top_of_surjective _ (zeta_surjective S hinj d hd)
  change (coordinateLattice (weight S)).toAddSubgroup.index*(zeta S).toAddMonoidHom.range.index=_
  rw [H,AddSubgroup.index_top,mul_one,coordinateLattice_eq_ker,residue_index]
  exact fun i=>pow_pos (by decide) _

theorem downward_index_exact (hinj : Function.Injective S) (hn : ∀ i,(S i).Nonempty)
    (hdown : ∀ T, supported S T → ∃ a,S a=T)
    (d : ℕ) (hd : ∀ i,(S i).card≤d) :
    periodIndex S=2^(∑ a,((S a).card-1)) := by
  rw [downward_index_product S hinj hn hdown d hd]
  simp [weight,Finset.prod_pow_eq_pow_sum]

end Pauli

#print axioms Pauli.coordinateLattice_eq_ker
#print axioms Pauli.weighted_zeta
#print axioms Pauli.weighted_unit
#print axioms Pauli.downward_diagonal
#print axioms Pauli.downward_index_product
#print axioms Pauli.downward_index_exact
